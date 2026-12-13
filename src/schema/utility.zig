//! PostgreSQL utility statement validation:
//! transaction control beyond BEGIN, CALL, DO,
//! cursors, COPY, LOCK, notifications,
//! maintenance, SECURITY LABEL, owned-object,
//! and foreign-schema statements. Decidable
//! verdicts (unknown relations, columns, roles,
//! procedures, and cursors, invalid option
//! combinations) mirror PostgreSQL 19.0 at
//! prepare; installation properties the modeled
//! schema does not carry are reported unchecked.

const std = @import("std");
const ast = @import("ast");
const span_mod = @import("span");
const mem = @import("mem");
const model = @import("model.zig");
const context_mod = @import("context.zig");
const pg_catalog = @import("pg_catalog.zig");

const Span = span_mod.Span;
const SmallVector = mem.SmallVector;
const CheckError = context_mod.CheckError;
const ResultColumn = model.ResultColumn;

/// Check one utility statement and return its
/// result columns (FETCH and CALL return rows;
/// the rest return none).
pub fn checkUtility(
    self: anytype,
    stmt: *const ast.Utility,
) CheckError![]const ResultColumn {
    switch (stmt.kind) {
        .abort, .start_transaction => return &.{},
        .commit_prepared, .rollback_prepared, .prepare_transaction => {
            // Prepared-transaction existence is
            // installation state.
            try self.noteUnchecked(stmt.span, "prepared transaction");
            return &.{};
        },
        .call => |*call| return checkCall(self, stmt, call),
        .declare_cursor => |*decl| {
            _ = try checkDeclareCursor(self, decl);
            return &.{};
        },
        .fetch => |*fetch| {
            const cursor = try checkCursorExists(self, fetch.cursor) orelse return &.{};
            return if (fetch.move) &.{} else cursor.result_columns;
        },
        .close_cursor => |cursor| {
            if (cursor) |name| _ = try checkCursorExists(self, name);
            return &.{};
        },
        .do_ => |*do_stmt| {
            if (do_stmt.language) |language| {
                const key = try self.nameKey(language);
                if (!pg_catalog.containsName(&pg_catalog.languages, key)) {
                    try self.fail(language.span, .constraint_violation, self.nameText(language), "language does not exist: {s}", .{self.nameText(language)});
                }
            }
            try self.noteUnchecked(stmt.span, "DO body");
            return &.{};
        },
    }
}

/// Check CALL: the name resolves to a modeled
/// procedure accepting the arguments; a function
/// match rejects, as PostgreSQL rejects CALL of
/// a function. Result columns are the OUT and
/// INOUT parameters.
fn checkCall(
    self: anytype,
    stmt: *const ast.Utility,
    call: *const ast.Utility.Call,
) CheckError![]const ResultColumn {
    const parts = call.name.parts.constItems();
    const display = self.nameText(parts[parts.len - 1]);
    const key = try self.nameKey(parts[parts.len - 1]);
    var schema_key: ?[]const u8 = null;
    var qualifier_catalog = false;
    if (parts.len >= 2) {
        const qualifier = try self.nameKey(parts[parts.len - 2]);
        if (std.mem.eql(u8, qualifier, "pg_catalog")) {
            qualifier_catalog = true;
            schema_key = qualifier;
        } else if (self.knownSchema(qualifier)) {
            schema_key = self.relationSchemaKey(qualifier);
        } else {
            try self.fail(call.name.span, .unknown_schema, self.nameText(parts[parts.len - 2]), "schema does not exist: {s}", .{self.nameText(parts[parts.len - 2])});
            return &.{};
        }
    }
    var infos: SmallVector(context_mod.ExprInfo, 4) = .{};
    var names: SmallVector(?[]const u8, 4) = .{};
    const scope = try self.newScope(null);
    for (call.args.constItems()) |arg| {
        switch (arg) {
            .expr, .variadic => |expr| {
                try infos.append(self.alloc, try self.checkExpr(expr, scope, .{
                    .allow_agg = false,
                    .allow_window = false,
                    .allow_set_returning = false,
                }));
                try names.append(self.alloc, null);
            },
            .named => |named| {
                try infos.append(self.alloc, try self.checkExpr(named.value, scope, .{
                    .allow_agg = false,
                    .allow_window = false,
                    .allow_set_returning = false,
                }));
                try names.append(self.alloc, try self.nameKey(named.name));
            },
        }
    }
    const variadic_last = call.args.len > 0 and
        call.args.constItems()[call.args.len - 1] == .variadic;
    const match = if (qualifier_catalog)
        .none
    else
        self.matchProcedure(key, schema_key, infos.constItems(), names.constItems(), variadic_last);
    switch (match) {
        .matched => |matched| {
            const procedure = matched.function;
            try self.recordResolution(call.name.span, .function, .resolved, procedure.name, "", 0);
            var cols: SmallVector(ResultColumn, 4) = .{};
            for (procedure.params) |param| {
                if (param.mode != .out and param.mode != .inout) continue;
                try cols.append(self.alloc, .{
                    .name = if (param.name.len > 0) param.name else "?column?",
                    .class = param.class,
                    .nullable = true,
                });
            }
            return self.finish(ResultColumn, 4, &cols);
        },
        .ambiguous => {
            try self.fail(call.name.span, .constraint_violation, display, "procedure is not unique: {s}", .{display});
            try self.recordResolution(call.name.span, .function, .ambiguous, "", "", 0);
            return &.{};
        },
        .procedure => |function| {
            try self.fail(call.name.span, .constraint_violation, display, "{s} is not a procedure: {s}", .{ function.name, display });
            try self.recordResolution(call.name.span, .function, .resolved, function.name, "", 0);
            return &.{};
        },
        .none => {},
    }
    // A catalog function match is a function, not
    // a procedure.
    if (schema_key == null or qualifier_catalog) {
        const fn_key = try self.rawKey(display);
        if (self.matchPgFunction(fn_key, infos.constItems(), names.constItems(), null, variadic_last) != null) {
            try self.fail(call.name.span, .constraint_violation, display, "{s} is not a procedure: {s}", .{ display, display });
            return &.{};
        }
    }
    if (self.options.unknown_functions == .unchecked and
        !self.userFunctionNameVisible(key, schema_key))
    {
        try self.noteUnchecked(stmt.span, "unknown procedure");
        try self.recordResolution(call.name.span, .function, .unchecked, "", "", 0);
        return &.{};
    }
    try self.fail(call.name.span, .unknown_function, display, "procedure does not exist: {s}", .{display});
    try self.recordResolution(call.name.span, .function, .unresolved, "", "", 0);
    return &.{};
}

/// Find a modeled cursor by key.
pub fn findCursor(self: anytype, key: []const u8) ?*const model.Cursor {
    for (self.cursors) |*cursor| {
        if (std.mem.eql(u8, cursor.key, key)) return cursor;
    }
    return null;
}

/// Validate a cursor reference (FETCH, MOVE,
/// CLOSE, WHERE CURRENT OF).
pub fn checkCursorExists(
    self: anytype,
    name: ast.Name,
) CheckError!?*const model.Cursor {
    const key = try self.nameKey(name);
    const cursor = findCursor(self, key) orelse {
        try self.fail(name.span, .constraint_violation, self.nameText(name), "cursor does not exist: {s}", .{self.nameText(name)});
        return null;
    };
    return cursor;
}

/// Check DECLARE CURSOR and return the cursor
/// record derivation registers. A duplicate name
/// rejects, as in PostgreSQL.
pub fn checkDeclareCursor(
    self: anytype,
    decl: *const ast.Utility.DeclareCursor,
) CheckError!?model.Cursor {
    const key = try self.nameKey(decl.name);
    if (findCursor(self, key) != null) {
        try self.fail(decl.name.span, .duplicate_object, self.nameText(decl.name), "cursor already exists: {s}", .{self.nameText(decl.name)});
        return null;
    }
    const outcome = try self.checkQuery(decl.query, null);
    return .{
        .name = self.nameText(decl.name),
        .key = key,
        .hold = decl.hold orelse false,
        .result_columns = outcome.cols,
    };
}
