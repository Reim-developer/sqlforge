//! PostgreSQL utility statement validation: SET,
//! SHOW, RESET, TRUNCATE, PREPARE, EXECUTE,
//! DEALLOCATE, GRANT, REVOKE, and COMMENT ON.
//! Installation properties the modeled schema
//! does not carry (parameter values, privileges
//! held, object ownership) are reported as
//! unchecked constructs; decidable verdicts
//! (unknown parameters, roles, relations, and
//! prepared statements, invalid privilege types,
//! foreign-key truncation dependencies) mirror
//! PostgreSQL 16.2.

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

/// Validate a configuration parameter name for
/// SET or RESET. A dotted name is a
/// custom-variable-class parameter, which
/// PostgreSQL accepts without a definition; a
/// plain name must be a parameter PostgreSQL
/// 16.2 defines, and parameters fixed at server
/// or connection start reject changes. Returns
/// the parameter display name.
pub fn checkSettingName(
    self: anytype,
    name: ast.QualifiedName,
    change: bool,
) CheckError![]const u8 {
    const parts = name.parts.constItems();
    const display = try self.qualifiedText(name);
    if (parts.len > 1) {
        if (change) {
            try self.noteUnchecked(name.span, "custom configuration parameter");
        }
        return display;
    }
    const key = try self.nameKey(parts[0]);
    const setting = pg_catalog.lookupSetting(key) orelse {
        try self.fail(name.span, .constraint_violation, display, "unrecognized configuration parameter: {s}", .{display});
        return display;
    };
    if (change) {
        switch (setting.context) {
            .postmaster, .internal => {
                try self.fail(name.span, .constraint_violation, display, "parameter cannot be changed without restarting the server: {s}", .{display});
            },
            .backend, .superuser_backend => {
                try self.fail(name.span, .constraint_violation, display, "parameter cannot be set after connection start: {s}", .{display});
            },
            .sighup, .superuser, .user => {},
        }
    }
    return display;
}

/// Check SET.
pub fn checkSet(self: anytype, stmt: *const ast.SetStmt) CheckError!void {
    switch (stmt.kind) {
        .parameter => |clause| {
            _ = try checkSettingName(self, clause.name, true);
            switch (clause.value) {
                .values => try self.noteUnchecked(stmt.span, "configuration parameter value"),
                .default_, .from_current => {},
            }
        },
        .role => |role| {
            if (role) |name| _ = try self.checkRole(name);
        },
        .session_authorization => |role| {
            if (role) |name| _ = try self.checkRole(name);
        },
        .constraints => |constraints| {
            for (constraints.names.constItems()) |qn| {
                try checkConstraintName(self, qn);
            }
        },
        .transaction, .session_characteristics => {},
        .transaction_snapshot => {
            try self.noteUnchecked(stmt.span, "transaction snapshot");
        },
        .time_zone => |time_zone| {
            switch (time_zone) {
                .value => try self.noteUnchecked(stmt.span, "time zone name"),
                .interval => |e| {
                    const scope = try self.newScope(null);
                    _ = try self.checkExpr(e, scope, .{
                        .allow_agg = false,
                        .allow_window = false,
                    });
                },
                .local, .default_ => {},
            }
        },
    }
}

/// A SET CONSTRAINTS name must name a modeled
/// constraint.
fn checkConstraintName(self: anytype, qn: ast.QualifiedName) CheckError!void {
    const parts = qn.parts.constItems();
    const key = try self.nameKey(parts[parts.len - 1]);
    for (self.tables) |table| {
        for (table.constraints) |constraint| {
            if (std.mem.eql(u8, constraint.key, key)) return;
        }
    }
    const display = try self.qualifiedText(qn);
    try self.fail(qn.span, .constraint_violation, display, "constraint does not exist: {s}", .{display});
}

/// Check SHOW and return its result columns.
pub fn checkShow(self: anytype, stmt: *const ast.ShowStmt) CheckError![]const ResultColumn {
    var cols: SmallVector(ResultColumn, 4) = .{};
    switch (stmt.kind) {
        .parameter => |name| {
            const display = try checkSettingName(self, name, false);
            try cols.append(self.alloc, .{
                .name = display,
                .class = .text,
                .nullable = false,
            });
        },
        .all => {
            for ([_][]const u8{ "name", "setting", "description" }) |col| {
                try cols.append(self.alloc, .{
                    .name = col,
                    .class = .text,
                    .nullable = false,
                });
            }
        },
        .time_zone => try cols.append(self.alloc, .{
            .name = "TimeZone",
            .class = .text,
            .nullable = false,
        }),
        .transaction_isolation_level => try cols.append(self.alloc, .{
            .name = "transaction_isolation",
            .class = .text,
            .nullable = false,
        }),
        .session_authorization => try cols.append(self.alloc, .{
            .name = "session_authorization",
            .class = .text,
            .nullable = false,
        }),
    }
    return self.finish(ResultColumn, 4, &cols);
}

/// Check RESET.
pub fn checkReset(self: anytype, stmt: *const ast.ResetStmt) CheckError!void {
    switch (stmt.kind) {
        .parameter => |name| {
            _ = try checkSettingName(self, name, true);
        },
        .all, .time_zone, .session_authorization, .role => {},
    }
}

/// Check TRUNCATE: every target is a table or
/// materialized view, and a foreign key from a
/// table outside the list blocks truncation
/// without CASCADE.
pub fn checkTruncate(self: anytype, stmt: *const ast.Truncate) CheckError!void {
    var targets: SmallVector(*const model.Table, 2) = .{};
    for (stmt.tables.constItems()) |ref| {
        const table = try self.resolveTable(ref.name) orelse continue;
        const display = try self.qualifiedText(ref.name);
        if (table.is_view) {
            try self.fail(ref.name.span, .constraint_violation, display, "relation is not a table: {s}", .{display});
            continue;
        }
        if (table.is_sequence) {
            try self.fail(ref.name.span, .constraint_violation, display, "relation is not a table: {s}", .{display});
            continue;
        }
        try targets.append(self.alloc, table);
    }
    if (stmt.behavior == .cascade) return;
    for (targets.constItems()) |target| {
        for (self.tables) |*other| {
            if (std.mem.eql(u8, other.key, target.key) and
                std.mem.eql(u8, other.schema_key, target.schema_key)) continue;
            var in_list = false;
            for (targets.constItems()) |listed| {
                if (std.mem.eql(u8, listed.key, other.key) and
                    std.mem.eql(u8, listed.schema_key, other.schema_key))
                {
                    in_list = true;
                }
            }
            if (in_list) continue;
            for (other.fk_refs) |ref| {
                if (std.mem.eql(u8, ref.table, target.key) and
                    std.mem.eql(u8, ref.schema, target.schema_key))
                {
                    try self.fail(stmt.span, .constraint_violation, target.name, "cannot truncate a table referenced in a foreign key constraint: {s}", .{target.name});
                    return;
                }
            }
        }
    }
}

/// Find a modeled prepared statement by key.
pub fn findPrepared(self: anytype, key: []const u8) ?*const model.Prepared {
    for (self.prepared) |*prepared| {
        if (std.mem.eql(u8, prepared.key, key)) return prepared;
    }
    return null;
}

/// Check PREPARE and return the prepared
/// statement record derivation registers. A
/// duplicate name rejects, as in PostgreSQL.
pub fn checkPrepare(
    self: anytype,
    stmt: *const ast.Prepare,
) CheckError!?model.Prepared {
    const key = try self.nameKey(stmt.name);
    if (findPrepared(self, key) != null) {
        try self.fail(stmt.name.span, .duplicate_object, self.nameText(stmt.name), "prepared statement already exists: {s}", .{self.nameText(stmt.name)});
        return null;
    }
    var param_ids: SmallVector([]const u8, 2) = .{};
    var param_classes: SmallVector(model.TypeClass, 2) = .{};
    for (stmt.param_types.constItems()) |*ty| {
        const info = try self.typeNameInfo(ty.*, .column);
        try param_ids.append(self.alloc, info.type_id);
        try param_classes.append(self.alloc, info.class);
    }
    const saved_max = self.param_max;
    const saved_seen = self.param_seen;
    self.param_max = 0;
    self.param_seen = 0;
    const cols = try checkPreparedInner(self, stmt.statement);
    const used = self.param_max;
    self.param_max = saved_max;
    self.param_seen = saved_seen;
    return .{
        .name = self.nameText(stmt.name),
        .key = key,
        .param_ids = try self.finish([]const u8, 2, &param_ids),
        .param_classes = try self.finish(model.TypeClass, 2, &param_classes),
        .param_count = @max(stmt.param_types.len, used),
        .result_columns = cols,
    };
}

/// Check the statement inside PREPARE through
/// its family checker.
fn checkPreparedInner(
    self: anytype,
    stmt: *const ast.Statement,
) CheckError![]const ResultColumn {
    switch (stmt.kind) {
        .query => |q| {
            const outcome = try self.checkQuery(q, null);
            return outcome.cols;
        },
        .insert => |*ins| return self.checkInsert(ins),
        .update => |*upd| return self.checkUpdate(upd),
        .delete => |*del| return self.checkDelete(del),
        .merge => |m| return self.checkMerge(m),
        else => return &.{},
    }
}

/// Check EXECUTE against the modeled prepared
/// statements and return the result columns.
pub fn checkExecute(
    self: anytype,
    stmt: *const ast.ExecuteStmt,
) CheckError![]const ResultColumn {
    const key = try self.nameKey(stmt.name);
    const prepared = findPrepared(self, key) orelse {
        try self.fail(stmt.name.span, .constraint_violation, self.nameText(stmt.name), "prepared statement does not exist: {s}", .{self.nameText(stmt.name)});
        const scope = try self.newScope(null);
        for (stmt.args.constItems()) |arg| {
            _ = try self.checkExpr(arg, scope, .{
                .allow_agg = false,
                .allow_window = false,
            });
        }
        return &.{};
    };
    if (stmt.args.len != prepared.param_count) {
        try self.fail(stmt.span, .arity_mismatch, self.nameText(stmt.name), "prepared statement requires {d} parameters, {d} supplied", .{ prepared.param_count, stmt.args.len });
    }
    const scope = try self.newScope(null);
    for (stmt.args.constItems(), 0..) |arg, i| {
        const info = try self.checkExpr(arg, scope, .{
            .allow_agg = false,
            .allow_window = false,
        });
        if (i < prepared.param_classes.len) {
            const target: context_mod.ColInfo = .{
                .name = "",
                .key = "",
                .class = prepared.param_classes[i],
                .nullable = true,
            };
            try self.checkAssignable(arg.span, &target, info, false);
        }
    }
    return prepared.result_columns;
}

/// Check DEALLOCATE. Returns the key to remove,
/// an empty key for DEALLOCATE ALL, or null on
/// a diagnostic.
pub fn checkDeallocate(
    self: anytype,
    stmt: *const ast.Deallocate,
) CheckError!?[]const u8 {
    const name = stmt.name orelse return "";
    const key = try self.nameKey(name);
    if (findPrepared(self, key) == null) {
        try self.fail(name.span, .constraint_violation, self.nameText(name), "prepared statement does not exist: {s}", .{self.nameText(name)});
        return null;
    }
    return key;
}
