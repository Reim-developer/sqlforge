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
        .copy => |*copy| return checkCopy(self, stmt, copy),
        .lock => |*lock| {
            for (lock.tables.constItems()) |*ref| {
                _ = try self.resolveTable(ref.name);
            }
            return &.{};
        },
        .listen, .notify, .unlisten, .discard, .checkpoint => return &.{},
        .load => {
            try self.noteUnchecked(stmt.span, "LOAD library");
            return &.{};
        },
        .cluster => |*cluster| return checkCluster(self, cluster, false),
        .repack => |*repack| return checkCluster(self, repack, true),
        .wait_for_lsn => |*wait| return checkWait(self, stmt.span, wait),
        .security_label => |*label| {
            const comment: ast.Comment = .{
                .span = stmt.span,
                .target = label.target,
                .text = label.label,
            };
            try self.checkComment(&comment);
            // No security label provider is modeled;
            // provider existence is installation
            // state.
            try self.noteUnchecked(stmt.span, "security label provider");
            return &.{};
        },
        .reassign_owned => |*reassign| {
            for (reassign.from.constItems()) |*role| {
                try checkOwnedRole(self, role);
            }
            try checkOwnedRole(self, &reassign.to);
            return &.{};
        },
        .drop_owned => |*drop| {
            for (drop.roles.constItems()) |*role| {
                try checkOwnedRole(self, role);
            }
            if (!drop.cascade) {
                try checkDropOwnedDependents(self, drop);
            }
            return &.{};
        },
        .import_foreign_schema => |*import| {
            // The server is modeled and must
            // exist; the remote schema and its
            // tables are the unchecked part.
            _ = try self.checkServerName(import.server);
            try self.noteUnchecked(import.remote.span, "remote schema");
            const local_key = try self.nameKey(import.local);
            if (!self.knownSchema(local_key)) {
                try self.fail(import.local.span, .unknown_schema, self.nameText(import.local), "no such schema: {s}", .{self.nameText(import.local)});
            }
            for (import.options.constItems()) |*option| {
                const value = option.value orelse {
                    try failOption(self, option, "IMPORT FOREIGN SCHEMA option requires a string value");
                    continue;
                };
                if (value != .string) {
                    try failOption(self, option, "IMPORT FOREIGN SCHEMA option requires a string value");
                }
            }
            return &.{};
        },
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

/// The lower-case name of an option, for table
/// dispatch.
fn optionKey(self: anytype, option: *const ast.Utility.Option) CheckError![]const u8 {
    return self.nameKey(option.name);
}

/// Find an option by lower-case name.
fn findOption(
    self: anytype,
    options: []const ast.Utility.Option,
    name: []const u8,
) CheckError!?*const ast.Utility.Option {
    for (options) |*option| {
        if (std.mem.eql(u8, try optionKey(self, option), name)) return option;
    }
    return null;
}

/// The word or string value of an option,
/// lower-cased, or null for other shapes.
fn optionWord(self: anytype, option: *const ast.Utility.Option) CheckError!?[]const u8 {
    const value = option.value orelse return null;
    return switch (value) {
        .word => |word| try self.rawKey(word),
        .string => |string| try self.rawKey(string),
        else => null,
    };
}

/// The Boolean value of an option: true when the
/// option is present without a value, the parsed
/// value for true/false/on/off/1/0 forms, and
/// null for a value PostgreSQL rejects.
fn optionBool(self: anytype, option: *const ast.Utility.Option) CheckError!?bool {
    const value = option.value orelse return true;
    return switch (value) {
        .word, .string => blk: {
            const word = (try optionWord(self, option)).?;
            if (std.mem.eql(u8, word, "true") or std.mem.eql(u8, word, "on")) break :blk true;
            if (std.mem.eql(u8, word, "false") or std.mem.eql(u8, word, "off")) break :blk false;
            break :blk null;
        },
        .number => |number| blk: {
            const parsed = std.fmt.parseInt(i64, number, 10) catch break :blk null;
            break :blk parsed != 0;
        },
        .columns, .star => null,
    };
}

/// Reject an option with a diagnostic.
fn failOption(
    self: anytype,
    option: *const ast.Utility.Option,
    message: []const u8,
) CheckError!void {
    try self.fail(option.name.span, .constraint_violation, self.nameText(option.name), "{s}: {s}", .{ message, self.nameText(option.name) });
}

/// Check COPY: the relation and columns resolve,
/// the query form checks, and every option is
/// recognized and applicable to the direction
/// and format, as PostgreSQL validates at
/// prepare.
fn checkCopy(
    self: anytype,
    stmt: *const ast.Utility,
    copy: *const ast.Utility.Copy,
) CheckError![]const ResultColumn {
    _ = stmt;
    var table: ?*const model.Table = null;
    var copy_columns: SmallVector([]const u8, 4) = .{};
    switch (copy.target) {
        .statement => |inner| {
            switch (inner.kind) {
                .query => |query| _ = try self.checkQuery(query, null),
                .insert => |insert| _ = try self.checkInsert(insert),
                .update => |update| _ = try self.checkUpdate(update),
                .delete => |delete| _ = try self.checkDelete(delete),
                .merge => |merge| _ = try self.checkMerge(merge),
                else => try self.fail(inner.span, .constraint_violation, "", "COPY query must be a SELECT, VALUES, TABLE, or data-modifying statement with RETURNING", .{}),
            }
        },
        .table => |*target| {
            table = try self.resolveTable(target.name);
            if (table) |resolved| {
                if (resolved.is_view or resolved.is_sequence or
                    (resolved.is_materialized_view and copy.direction == .from))
                {
                    try self.fail(target.name.span, .constraint_violation, resolved.name, "cannot copy {s} relation: {s}", .{ if (copy.direction == .to) "from" else "to", resolved.name });
                }
                if (target.columns.len != 0) {
                    for (target.columns.constItems()) |column| {
                        const key = try self.nameKey(column);
                        for (copy_columns.constItems()) |seen| {
                            if (std.mem.eql(u8, seen, key)) {
                                try self.fail(column.span, .duplicate_object, self.nameText(column), "column specified more than once: {s}", .{self.nameText(column)});
                            }
                        }
                        if (!resolved.unknown_columns and resolved.column(key) == null) {
                            try self.fail(column.span, .unknown_column, self.nameText(column), "column does not exist: {s}", .{self.nameText(column)});
                        }
                        try copy_columns.append(self.alloc, key);
                    }
                } else {
                    for (resolved.columns) |column| {
                        try copy_columns.append(self.alloc, column.key);
                    }
                }
            }
        },
    }
    if (copy.where) |where| {
        if (copy.direction == .to) {
            try self.fail(where.span, .constraint_violation, "", "WHERE clause not allowed with COPY TO", .{});
        } else if (table) |resolved| {
            var scope: context_mod.Scope = .{};
            try scope.bindings.append(self.alloc, self.makeBinding(resolved.key, resolved.name, try self.tableCols(resolved), resolved));
            _ = try self.checkExpr(where, &scope, .{ .allow_agg = false, .allow_window = false });
        }
    }
    try checkCopyOptions(self, copy, table, copy_columns.constItems());
    return &.{};
}

/// Validate the COPY option list.
fn checkCopyOptions(
    self: anytype,
    copy: *const ast.Utility.Copy,
    table: ?*const model.Table,
    copy_columns: []const []const u8,
) CheckError!void {
    const options = copy.options.constItems();
    const known = [_][]const u8{
        "format",         "freeze",        "delimiter", "null",
        "header",         "quote",         "escape",    "force_quote",
        "force_not_null", "force_null",    "encoding",  "on_error",
        "reject_limit",   "log_verbosity", "default",
    };
    for (options, 0..) |*option, i| {
        const key = try optionKey(self, option);
        var recognized = false;
        for (known) |name| {
            if (std.mem.eql(u8, key, name)) recognized = true;
        }
        if (!recognized) {
            try failOption(self, option, "COPY option not recognized");
        }
        for (options[0..i]) |*earlier| {
            if (std.mem.eql(u8, try optionKey(self, earlier), key)) {
                try failOption(self, option, "conflicting or redundant COPY options");
            }
        }
    }
    var format: []const u8 = "text";
    if (try findOption(self, options, "format")) |option| {
        const word = try optionWord(self, option);
        if (word == null or !(std.mem.eql(u8, word.?, "text") or
            std.mem.eql(u8, word.?, "csv") or std.mem.eql(u8, word.?, "binary")))
        {
            try failOption(self, option, "COPY format not recognized");
        } else {
            format = word.?;
        }
    }
    const csv = std.mem.eql(u8, format, "csv");
    const binary = std.mem.eql(u8, format, "binary");
    const to = copy.direction == .to;
    if (try findOption(self, options, "freeze")) |option| {
        const value = try optionBool(self, option);
        if (value == null) {
            try failOption(self, option, "freeze requires a Boolean value");
        } else if (value.? and to) {
            try failOption(self, option, "FREEZE cannot be used with COPY TO");
        }
    }
    if (try findOption(self, options, "header")) |option| {
        const word = try optionWord(self, option);
        if (word != null and std.mem.eql(u8, word.?, "match")) {
            if (to) try failOption(self, option, "HEADER MATCH cannot be used with COPY TO");
            if (binary) try failOption(self, option, "HEADER MATCH cannot be used with binary format");
        } else {
            const value = try optionBool(self, option);
            if (value == null) {
                try failOption(self, option, "header requires a Boolean value or match");
            } else if (value.? and binary) {
                try failOption(self, option, "HEADER cannot be used with binary format");
            }
        }
    }
    for ([_][]const u8{ "delimiter", "quote", "escape" }) |name| {
        if (try findOption(self, options, name)) |option| {
            const value = option.value orelse {
                try failOption(self, option, "COPY option requires a string value");
                continue;
            };
            switch (value) {
                .string => |string| {
                    if (string.len != 1) {
                        try failOption(self, option, "COPY character option must be a single one-byte character");
                    }
                },
                else => try failOption(self, option, "COPY option requires a string value"),
            }
            if (binary and std.mem.eql(u8, name, "delimiter")) {
                try failOption(self, option, "cannot specify DELIMITER in BINARY mode");
            }
            if (!csv and !std.mem.eql(u8, name, "delimiter")) {
                try failOption(self, option, "COPY option requires CSV mode");
            }
        }
    }
    for ([_][]const u8{ "null", "default" }) |name| {
        if (try findOption(self, options, name)) |option| {
            const value = option.value orelse {
                try failOption(self, option, "COPY option requires a string value");
                continue;
            };
            if (value != .string) {
                try failOption(self, option, "COPY option requires a string value");
            }
            if (std.mem.eql(u8, name, "default") and to) {
                try failOption(self, option, "DEFAULT cannot be used with COPY TO");
            }
        }
    }
    if (try findOption(self, options, "encoding")) |option| {
        const value = option.value orelse {
            try failOption(self, option, "encoding requires a string value");
            return;
        };
        if (value != .string) {
            try failOption(self, option, "encoding requires a valid encoding name");
        } else {
            // Encoding-name validity is installation
            // state the modeled schema does not carry.
            try self.noteUnchecked(option.name.span, "COPY encoding");
        }
    }
    for ([_][]const u8{ "force_quote", "force_not_null", "force_null" }) |name| {
        if (try findOption(self, options, name)) |option| {
            if (!csv) try failOption(self, option, "COPY option requires CSV mode");
            if (std.mem.eql(u8, name, "force_quote") and !to) {
                try failOption(self, option, "FORCE_QUOTE cannot be used with COPY FROM");
            }
            if (!std.mem.eql(u8, name, "force_quote") and to) {
                try failOption(self, option, "COPY option cannot be used with COPY TO");
            }
            const value = option.value orelse {
                try failOption(self, option, "COPY option requires a column list");
                continue;
            };
            switch (value) {
                .star => {
                    if (!std.mem.eql(u8, name, "force_quote")) {
                        try failOption(self, option, "COPY option requires a column list");
                    }
                },
                .columns => |columns| {
                    for (columns.constItems()) |column| {
                        const key = try self.nameKey(column);
                        if (table) |resolved| {
                            if (!resolved.unknown_columns and resolved.column(key) == null) {
                                try self.fail(column.span, .unknown_column, self.nameText(column), "column does not exist: {s}", .{self.nameText(column)});
                                continue;
                            }
                        }
                        var referenced = false;
                        for (copy_columns) |copy_column| {
                            if (std.mem.eql(u8, copy_column, key)) referenced = true;
                        }
                        if (table != null and !referenced) {
                            try self.fail(column.span, .constraint_violation, self.nameText(column), "COPY option column not referenced by COPY: {s}", .{self.nameText(column)});
                        }
                    }
                },
                else => try failOption(self, option, "COPY option requires a column list"),
            }
        }
    }
    var on_error: ?[]const u8 = null;
    if (try findOption(self, options, "on_error")) |option| {
        if (to) try failOption(self, option, "ON_ERROR cannot be used with COPY TO");
        const word = try optionWord(self, option);
        if (word == null or !(std.mem.eql(u8, word.?, "stop") or
            std.mem.eql(u8, word.?, "ignore") or std.mem.eql(u8, word.?, "set_null")))
        {
            try failOption(self, option, "COPY ON_ERROR value not recognized");
        } else {
            on_error = word.?;
        }
    }
    if (try findOption(self, options, "reject_limit")) |option| {
        if (on_error == null or !std.mem.eql(u8, on_error.?, "ignore")) {
            try failOption(self, option, "REJECT_LIMIT requires ON_ERROR ignore");
        }
        const value = option.value orelse {
            try failOption(self, option, "REJECT_LIMIT requires a positive integer");
            return;
        };
        switch (value) {
            .number => |number| {
                const parsed = std.fmt.parseInt(i64, number, 10) catch 0;
                if (parsed <= 0) {
                    try failOption(self, option, "REJECT_LIMIT requires a positive integer");
                }
            },
            else => try failOption(self, option, "REJECT_LIMIT requires a positive integer"),
        }
    }
    if (try findOption(self, options, "log_verbosity")) |option| {
        const word = try optionWord(self, option);
        if (word == null or !(std.mem.eql(u8, word.?, "default") or
            std.mem.eql(u8, word.?, "verbose") or std.mem.eql(u8, word.?, "silent")))
        {
            try failOption(self, option, "COPY LOG_VERBOSITY value not recognized");
        }
    }
}

/// Validate a Boolean option list against the
/// recognized names, rejecting unknown options
/// and non-Boolean values. Duplicates are
/// admitted where `allow_duplicates` holds
/// (CLUSTER, VACUUM), rejected otherwise
/// (REPACK, WAIT, COPY).
fn checkBoolOptions(
    self: anytype,
    options: []const ast.Utility.Option,
    known: []const []const u8,
    label: []const u8,
    allow_duplicates: bool,
) CheckError!void {
    for (options, 0..) |*option, i| {
        const key = try optionKey(self, option);
        var recognized = false;
        for (known) |name| {
            if (std.mem.eql(u8, key, name)) recognized = true;
        }
        if (!recognized) {
            try self.fail(option.name.span, .constraint_violation, self.nameText(option.name), "unrecognized {s} option: {s}", .{ label, self.nameText(option.name) });
            continue;
        }
        if (!allow_duplicates) {
            for (options[0..i]) |*earlier| {
                if (std.mem.eql(u8, try optionKey(self, earlier), key)) {
                    try failOption(self, option, "conflicting or redundant options");
                }
            }
        }
        if (try optionBool(self, option) == null) {
            try self.fail(option.name.span, .constraint_violation, self.nameText(option.name), "{s} requires a Boolean value", .{self.nameText(option.name)});
        }
    }
}

/// Check CLUSTER and REPACK: options, the table,
/// and the index belonging to it.
fn checkCluster(
    self: anytype,
    cluster: *const ast.Utility.Cluster,
    repack: bool,
) CheckError![]const ResultColumn {
    if (repack) {
        try checkBoolOptions(self, cluster.options.constItems(), &.{ "verbose", "concurrently" }, "REPACK", false);
    } else {
        try checkBoolOptions(self, cluster.options.constItems(), &.{"verbose"}, "CLUSTER", true);
    }
    if (cluster.table) |name| {
        const table = try self.resolveTable(name);
        if (cluster.index) |index_name| {
            const key = try self.nameKey(index_name);
            const index = self.findIndex(key);
            if (index == null or (table != null and
                !std.mem.eql(u8, index.?.table_key, table.?.key)))
            {
                try self.fail(index_name.span, .constraint_violation, self.nameText(index_name), "index does not exist for table: {s}", .{self.nameText(index_name)});
            }
        }
    }
    return &.{};
}

/// True for a well-formed LSN literal
/// (hex/hex).
fn validLsn(text: []const u8) bool {
    const slash = std.mem.indexOfScalar(u8, text, '/') orelse return false;
    if (slash == 0 or slash == text.len - 1) return false;
    for (text[0..slash]) |c| {
        if (!std.ascii.isHex(c)) return false;
    }
    for (text[slash + 1 ..]) |c| {
        if (!std.ascii.isHex(c)) return false;
    }
    return true;
}

/// True for a timeout value PostgreSQL accepts:
/// a non-negative number of milliseconds, or an
/// interval string of a number with an optional
/// unit.
fn validTimeout(text: []const u8) bool {
    if (text.len == 0) return false;
    var i: usize = 0;
    var digits = false;
    while (i < text.len and (std.ascii.isDigit(text[i]) or text[i] == '.')) : (i += 1) {
        if (std.ascii.isDigit(text[i])) digits = true;
    }
    if (!digits) return false;
    const rest = std.mem.trim(u8, text[i..], " ");
    if (rest.len == 0) return true;
    for ([_][]const u8{ "ms", "s", "sec", "secs", "second", "seconds", "min", "mins", "minute", "minutes", "h", "hour", "hours", "d", "day", "days" }) |unit| {
        if (std.ascii.eqlIgnoreCase(rest, unit)) return true;
    }
    return false;
}

/// Check WAIT FOR LSN.
fn checkWait(
    self: anytype,
    wait_span: Span,
    wait: *const ast.Utility.Wait,
) CheckError![]const ResultColumn {
    if (!validLsn(wait.lsn)) {
        try self.fail(wait_span, .constraint_violation, wait.lsn, "invalid LSN: {s}", .{wait.lsn});
    }
    const options = wait.options.constItems();
    for (options, 0..) |*option, i| {
        const key = try optionKey(self, option);
        for (options[0..i]) |*earlier| {
            if (std.mem.eql(u8, try optionKey(self, earlier), key)) {
                try failOption(self, option, "conflicting or redundant options");
            }
        }
        if (std.mem.eql(u8, key, "mode")) {
            const word = try optionWord(self, option);
            if (word == null or !std.mem.eql(u8, word.?, "standby_replay")) {
                try failOption(self, option, "unrecognized WAIT mode value");
            }
        } else if (std.mem.eql(u8, key, "timeout")) {
            const value = option.value orelse {
                try failOption(self, option, "timeout requires a value");
                continue;
            };
            const ok = switch (value) {
                .number => |number| validTimeout(number),
                .string => |string| validTimeout(string),
                else => false,
            };
            if (!ok) try failOption(self, option, "invalid timeout value");
        } else if (std.mem.eql(u8, key, "no_throw")) {
            if (try optionBool(self, option) == null) {
                try failOption(self, option, "no_throw requires a Boolean value");
            }
        } else {
            try self.fail(option.name.span, .constraint_violation, self.nameText(option.name), "unrecognized WAIT option: {s}", .{self.nameText(option.name)});
        }
    }
    return &.{};
}

/// The Boolean value of the last occurrence of
/// an option, or null when absent.
fn lastBoolOption(
    self: anytype,
    options: []const ast.Utility.Option,
    name: []const u8,
) CheckError!?bool {
    var result: ?bool = null;
    for (options) |*option| {
        if (std.mem.eql(u8, try optionKey(self, option), name)) {
            result = try optionBool(self, option);
        }
    }
    return result;
}

/// True for a BUFFER_USAGE_LIMIT value: a
/// non-negative number, or a size string with an
/// optional unit.
fn validBufferLimit(text: []const u8) bool {
    if (text.len == 0 or text[0] == '-') return false;
    var i: usize = 0;
    var digits = false;
    while (i < text.len and std.ascii.isDigit(text[i])) : (i += 1) {
        digits = true;
    }
    if (!digits) return false;
    const rest = std.mem.trim(u8, text[i..], " ");
    if (rest.len == 0) return true;
    for ([_][]const u8{ "kB", "MB", "GB", "TB" }) |unit| {
        if (std.ascii.eqlIgnoreCase(rest, unit)) return true;
    }
    return false;
}

/// Validate VACUUM and ANALYZE options and the
/// table list. `analyze` selects the ANALYZE
/// option set; otherwise the VACUUM set and its
/// combination rules apply.
fn checkMaintenance(
    self: anytype,
    options: []const ast.Utility.Option,
    tables: []const ast.Statement.MaintenanceTable,
    analyze: bool,
) CheckError!void {
    const vacuum_bools = [_][]const u8{
        "verbose",             "analyze",             "full",         "freeze",
        "skip_locked",         "process_toast",       "process_main", "truncate",
        "skip_database_stats", "only_database_stats",
    };
    const analyze_bools = [_][]const u8{ "verbose", "skip_locked" };
    const bools: []const []const u8 = if (analyze) &analyze_bools else &vacuum_bools;
    const label = if (analyze) "ANALYZE" else "VACUUM";
    for (options) |*option| {
        const key = try optionKey(self, option);
        var is_bool = false;
        for (bools) |name| {
            if (std.mem.eql(u8, key, name)) is_bool = true;
        }
        if (is_bool) {
            if (try optionBool(self, option) == null) {
                try self.fail(option.name.span, .constraint_violation, self.nameText(option.name), "{s} requires a Boolean value", .{self.nameText(option.name)});
            }
        } else if (std.mem.eql(u8, key, "buffer_usage_limit")) {
            const value = option.value orelse {
                try failOption(self, option, "buffer_usage_limit requires a value");
                continue;
            };
            const ok = switch (value) {
                .number => |number| validBufferLimit(number),
                .string => |string| validBufferLimit(string),
                else => false,
            };
            if (!ok) try failOption(self, option, "buffer_usage_limit out of range");
        } else if (!analyze and std.mem.eql(u8, key, "parallel")) {
            const value = option.value orelse {
                try failOption(self, option, "parallel requires an integer value");
                continue;
            };
            const ok = switch (value) {
                .number => |number| blk: {
                    const parsed = std.fmt.parseInt(i64, number, 10) catch break :blk false;
                    break :blk parsed >= 0 and parsed <= 1024;
                },
                else => false,
            };
            if (!ok) {
                try failOption(self, option, "parallel must be between 0 and 1024");
            }
        } else if (!analyze and std.mem.eql(u8, key, "index_cleanup")) {
            const word = try optionWord(self, option);
            const bool_value = try optionBool(self, option);
            if (bool_value == null and !(word != null and
                (std.mem.eql(u8, word.?, "auto") or std.mem.eql(u8, word.?, "on") or
                    std.mem.eql(u8, word.?, "off"))))
            {
                try failOption(self, option, "index_cleanup requires a Boolean value or auto");
            }
        } else {
            try self.fail(option.name.span, .constraint_violation, self.nameText(option.name), "unrecognized {s} option: {s}", .{ label, self.nameText(option.name) });
        }
    }
    const analyze_option = analyze or
        (try lastBoolOption(self, options, "analyze")) == true;
    if (!analyze) {
        const full = (try lastBoolOption(self, options, "full")) == true;
        var parallel: i64 = 0;
        for (options) |*option| {
            if (std.mem.eql(u8, try optionKey(self, option), "parallel")) {
                if (option.value) |value| {
                    if (value == .number) {
                        parallel = std.fmt.parseInt(i64, value.number, 10) catch 0;
                    }
                }
            }
        }
        if (full and parallel > 0) {
            try self.fail(options[0].name.span, .constraint_violation, "", "VACUUM FULL cannot be performed in parallel", .{});
        }
        if ((try lastBoolOption(self, options, "only_database_stats")) == true) {
            if (tables.len != 0) {
                try self.fail(tables[0].name.span, .constraint_violation, "", "ONLY_DATABASE_STATS cannot be specified with a table list", .{});
            }
            if (options.len > 1) {
                try self.fail(options[0].name.span, .constraint_violation, "", "ONLY_DATABASE_STATS cannot be combined with other options", .{});
            }
        }
    }
    for (tables) |*table| {
        if (table.columns.len != 0 and !analyze_option) {
            try self.fail(table.name.span, .constraint_violation, "", "ANALYZE option must be specified when a column list is provided", .{});
            continue;
        }
        const resolved = try self.resolveTable(table.name);
        if (resolved) |relation| {
            for (table.columns.constItems()) |column| {
                const key = try self.nameKey(column);
                if (!relation.unknown_columns and relation.column(key) == null) {
                    try self.fail(column.span, .unknown_column, self.nameText(column), "column does not exist: {s}", .{self.nameText(column)});
                }
            }
        }
    }
}

/// Check PostgreSQL VACUUM.
pub fn checkVacuumPg(
    self: anytype,
    vac: *const ast.Statement.Vacuum,
) CheckError![]const ResultColumn {
    try checkMaintenance(self, vac.options.constItems(), vac.tables.constItems(), false);
    return &.{};
}

/// Check PostgreSQL ANALYZE.
pub fn checkAnalyzePg(
    self: anytype,
    analyze: *const ast.Statement.Analyze,
) CheckError![]const ResultColumn {
    try checkMaintenance(self, analyze.options.constItems(), analyze.tables.constItems(), true);
    return &.{};
}

/// DROP OWNED BY without CASCADE rejects when
/// an owned foreign server or foreign data
/// wrapper has dependents owned by other
/// roles, as PostgreSQL rejects it atomically.
fn checkDropOwnedDependents(
    self: anytype,
    drop: *const ast.Utility.DropOwned,
) CheckError!void {
    var keys: mem.SmallVector([]const u8, 2) = .{};
    for (drop.roles.constItems()) |*role| {
        switch (role.kind) {
            .role => |name| try keys.append(self.alloc, try self.nameKey(name)),
            else => {},
        }
    }
    const owned = struct {
        fn has(list: []const []const u8, key: []const u8) bool {
            for (list) |candidate| {
                if (std.mem.eql(u8, candidate, key)) return true;
            }
            return false;
        }
    }.has;
    for (self.foreign_servers) |server| {
        if (!owned(keys.constItems(), server.owner_key)) continue;
        var blocked = false;
        for (self.user_mappings) |mapping| {
            if (std.mem.eql(u8, mapping.server_key, server.key) and
                !owned(keys.constItems(), mapping.role_key)) blocked = true;
        }
        for (self.subscriptions) |subscription| {
            if (std.mem.eql(u8, subscription.server_key, server.key) and
                !owned(keys.constItems(), subscription.owner_key)) blocked = true;
        }
        for (self.tables) |table| {
            if (table.is_foreign and
                std.mem.eql(u8, table.foreign_server_key, server.key) and
                !owned(keys.constItems(), table.owner_key)) blocked = true;
        }
        if (blocked) {
            try self.fail(drop.roles.constItems()[0].span, .constraint_violation, server.name, "cannot drop owned objects because other objects depend on server: {s}", .{server.name});
        }
    }
    for (self.foreign_data_wrappers) |fdw| {
        if (!owned(keys.constItems(), fdw.owner_key)) continue;
        for (self.foreign_servers) |server| {
            if (std.mem.eql(u8, server.fdw_key, fdw.key) and
                !owned(keys.constItems(), server.owner_key))
            {
                try self.fail(drop.roles.constItems()[0].span, .constraint_violation, fdw.name, "cannot drop owned objects because other objects depend on foreign data wrapper: {s}", .{fdw.name});
            }
        }
    }
}

/// Validate one role specification of REASSIGN
/// OWNED BY and DROP OWNED BY. PUBLIC is not a
/// role here, as PostgreSQL rejects it.
fn checkOwnedRole(
    self: anytype,
    grantee: *const ast.Grant.Grantee,
) CheckError!void {
    switch (grantee.kind) {
        .role => |name| _ = try self.checkRole(name),
        .public => try self.fail(grantee.span, .constraint_violation, "public", "role does not exist: public", .{}),
        .current_role, .current_user, .session_user => {},
    }
}

/// Validate character set and collation names a
/// MySQL utility statement carries (SET NAMES,
/// SET CHARACTER SET, CREATE and ALTER DATABASE
/// options) against the server catalog.
pub fn checkMysqlUtilityCharsets(
    self: anytype,
    utility: *const ast.MysqlUtility,
) CheckError!void {
    switch (utility.kind) {
        .set => |set| {
            for (set.assignments.constItems()) |assignment| {
                switch (assignment) {
                    .names, .character_set => |names| {
                        if (names.charset) |cs|
                            try self.validateMysqlCharset(cs.span, self.nameText(cs));
                        if (names.collate) |col|
                            try self.validateMysqlCollation(
                                col.span,
                                self.nameText(col),
                                if (names.charset) |cs| self.nameText(cs) else null,
                            );
                    },
                    else => {},
                }
            }
        },
        .create_database => |db| try checkMysqlOptionCharsets(self, db.options),
        .alter_database => |db| try checkMysqlOptionCharsets(self, db.options),
        else => {},
    }
}

fn checkMysqlOptionCharsets(
    self: anytype,
    options: []const ast.MysqlOption,
) CheckError!void {
    var charset: ?[]const u8 = null;
    for (options) |opt| {
        const oname = self.nameText(opt.name);
        if (std.ascii.eqlIgnoreCase(oname, "charset") or
            std.ascii.eqlIgnoreCase(oname, "character set") or
            std.ascii.eqlIgnoreCase(oname, "default charset") or
            std.ascii.eqlIgnoreCase(oname, "default character set"))
        {
            if (opt.value == .name) {
                charset = self.nameText(opt.value.name);
                try self.validateMysqlCharset(opt.span, charset.?);
            }
        }
    }
    for (options) |opt| {
        const oname = self.nameText(opt.name);
        if (std.ascii.eqlIgnoreCase(oname, "collate") or
            std.ascii.eqlIgnoreCase(oname, "default collate"))
        {
            if (opt.value == .name)
                try self.validateMysqlCollation(opt.span, self.nameText(opt.value.name), charset);
        }
    }
}
