//! ALTER TABLE application: applying alter actions
//! to a modeled table.

const std = @import("std");
const ast = @import("ast");
const span_mod = @import("span");
const mem = @import("mem");
const model = @import("model.zig");
const context_mod = @import("context.zig");
const machine_mod = @import("machine.zig");
const textscan = @import("textscan.zig");
const tableSpan = context_mod.tableSpan;
const DdlExprRules = context_mod.DdlExprRules;

const Span = span_mod.Span;
const SmallVector = mem.SmallVector;
const TypeClass = model.TypeClass;
const Table = model.Table;
const Column = model.Column;
const Diagnostic = model.Diagnostic;
const ResultColumn = model.ResultColumn;
const Expr = ast.Expr;
const Statement = ast.Statement;

const ColInfo = context_mod.ColInfo;
const Scope = context_mod.Scope;
const ExprInfo = context_mod.ExprInfo;
const CheckError = context_mod.CheckError;

/// SQLite rejects DROP COLUMN when dependent objects
/// (indexes, generated columns, CHECK constraints,
/// views, foreign keys) reference the column, or
/// when no non-generated column would remain.
pub fn dropColumnBlocked(self: anytype, table: *const Table, columns: []const Column, drop_index: usize, span: Span) CheckError!bool {
    const dropped = columns[drop_index];
    var has_stored = false;
    for (columns, 0..) |c, i| {
        if (i != drop_index and !c.generated) has_stored = true;
    }
    if (!has_stored) {
        try self.fail(span, .constraint_violation, dropped.name, "error in table {s} after drop column: must have at least one non-generated column", .{table.name});
        return true;
    }
    for (self.indexes) |idx| {
        if (!std.mem.eql(u8, idx.table_key, table.key)) continue;
        var references = false;
        for (idx.columns) |ck| {
            if (std.mem.eql(u8, ck, dropped.key)) references = true;
        }
        for (idx.expr_texts) |et| {
            if (et.len > 0 and try textscan.referencesKey(self.alloc, self.dialect, et, dropped.key)) references = true;
        }
        if (idx.where_text.len > 0 and try textscan.referencesKey(self.alloc, self.dialect, idx.where_text, dropped.key)) references = true;
        if (references) {
            try self.fail(span, .constraint_violation, dropped.name, "error in index {s} after drop column: no such column: {s}", .{ idx.name, dropped.name });
            return true;
        }
    }
    for (columns, 0..) |c, i| {
        if (i == drop_index) continue;
        if (c.generated_expr.len > 0 and try textscan.referencesKey(self.alloc, self.dialect, c.generated_expr, dropped.key)) {
            try self.fail(span, .constraint_violation, dropped.name, "error in table {s} after drop column: no such column: {s}", .{ table.name, dropped.name });
            return true;
        }
    }
    for (table.checks) |chk| {
        if (try textscan.referencesKey(self.alloc, self.dialect, chk, dropped.key)) {
            try self.fail(span, .constraint_violation, dropped.name, "error in table {s} after drop column: no such column: {s}", .{ table.name, dropped.name });
            return true;
        }
    }
    const identity: model.Identity = .{ .table = table.key, .column = dropped.key };
    for (self.tables) |*t| {
        for (t.view_refs) |ref| {
            if (ref.eql(identity)) {
                try self.fail(span, .constraint_violation, dropped.name, "error in view {s} after drop column: no such column: {s}", .{ t.name, dropped.name });
                return true;
            }
        }
        for (t.fk_refs) |ref| {
            if (ref.eql(identity)) {
                try self.fail(span, .constraint_violation, dropped.name, "error in table {s} after drop column: foreign key mismatch", .{t.name});
                return true;
            }
        }
    }
    return false;
}

pub fn applyAlter(self: anytype, alter: *const ast.AlterTable) CheckError!?Table {
    const parts = alter.name.parts.constItems();
    const key = try self.nameKey(parts[parts.len - 1]);
    const table = self.findTable(key) orelse {
        if (!alter.if_exists) {
            const display = try self.qualifiedText(alter.name);
            try self.fail(alter.name.span, .unknown_table, display, "no such table: {s}", .{display});
            try self.recordResolution(alter.name.span, .table, .unresolved, "", "", 0);
        } else {
            try self.recordResolution(alter.name.span, .table, .unchecked, "", "", 0);
        }
        return null;
    };
    try self.recordResolution(alter.name.span, .table, .resolved, table.name, "", 0);
    if (table.is_view) {
        try self.fail(alter.span, .constraint_violation, table.name, "view {s} may not be altered", .{table.name});
        return null;
    }
    var state: AlterState = .{ .name = table.name, .table_key = table.key };
    for (table.columns) |c| try state.columns.append(self.alloc, c);
    for (alter.actions.constItems()) |action| {
        if (table.virtual and action != .rename_to) {
            // SQLite permits only RENAME TO on a virtual
            // table; every other alteration is rejected.
            const message: []const u8 = switch (action) {
                .rename_column => "cannot rename columns of virtual table",
                .drop_column => "cannot drop column from virtual table",
                else => "virtual tables may not be altered",
            };
            try self.fail(alter.span, .constraint_violation, table.name, "{s}: {s}", .{ message, table.name });
            continue;
        }
        switch (action) {
            .add_column => |add| try alterAddColumn(self, table, alter, &state, add),
            .drop_column => |drop_col| try alterDropColumn(self, table, alter, &state, drop_col),
            .rename_to => |new_name| try alterRenameTo(self, table, alter, &state, new_name),
            .rename_column => |rename| try alterRenameColumn(self, table, alter, &state, rename),
            .alter_column => |alter_col| try alterAlterColumn(self, table, alter, &state, alter_col),
            .add_constraint => |constraint| try alterAddConstraint(self, table, alter, &state, constraint),
            .drop_constraint => try alterDropConstraint(self, alter),
            // Partition attach/detach is a PostgreSQL
            // form; the schema layer does not model
            // partitions yet, so it reports the action
            // rather than silently accepting it.
            .attach_partition, .detach_partition => {
                try self.fail(alter.span, .constraint_violation, state.name, "partition attach/detach is not supported by schema checking: {s}", .{state.name});
            },
        }
    }
    return try finishAlteredTable(self, table, &state);
}

/// One column rename applied during an ALTER TABLE,
/// carried so dependent definitions follow it.
const AlterRename = struct { from: []const u8, to: []const u8, to_name: []const u8 };

/// The mutable table state one ALTER TABLE statement
/// threads through its actions.
const AlterState = struct {
    columns: SmallVector(Column, 8) = .{},
    renames: SmallVector(AlterRename, 2) = .{},
    name: []const u8,
    table_key: []const u8,
};

/// ADD COLUMN: append the column after the
/// duplicate, capacity, and constraint checks.
fn alterAddColumn(self: anytype, table: *const Table, alter: *const ast.AlterTable, state: *AlterState, add: @FieldType(ast.AlterTable.Action, "add_column")) CheckError!void {
    _ = alter;
    const ckey = try self.nameKey(add.column.name);
    var exists = false;
    for (state.columns.constItems()) |c| {
        if (std.mem.eql(u8, c.key, ckey)) exists = true;
    }
    if (exists) {
        if (!add.if_not_exists) {
            try self.fail(add.column.name.span, .duplicate_column, self.nameText(add.column.name), "duplicate column name: {s}", .{self.nameText(add.column.name)});
        }
        return;
    }
    // SQLITE_MAX_COLUMN (2000) caps ADD COLUMN.
    if (!self.dialect.strict_types and state.columns.len >= machine_mod.max_columns) {
        try self.fail(add.column.name.span, .too_many_columns, table.name, "too many columns on {s}", .{table.name});
        return;
    }
    const col = try self.columnFromDefPass1(add.column, table.strict, &state.columns);
    if (col.primary_key) {
        try self.fail(add.column.span, .constraint_violation, col.name, "cannot add a PRIMARY KEY column: {s}", .{col.name});
    }
    for (add.column.constraints.constItems()) |constraint| {
        if (constraint.kind == .unique) {
            try self.fail(constraint.span, .constraint_violation, col.name, "cannot add a UNIQUE column: {s}", .{col.name});
        }
    }
    if (!col.nullable and !col.has_default) {
        // Both dialects accept this at
        // prepare time and fail only when
        // the table is non-empty.
        try self.noteUnchecked(add.column.span, "ADD COLUMN NOT NULL without default on a possibly non-empty table");
    }
    try state.columns.append(self.alloc, col);
    const scope = try self.scopeFromColumns(state.name, state.table_key, state.columns.constItems());
    const provisional: Table = .{
        .name = state.name,
        .key = state.table_key,
        .columns = state.columns.constItems(),
        .without_rowid = table.without_rowid,
        .strict = table.strict,
        .is_view = table.is_view,
    };
    try self.validateColumnDefExprs(add.column, state.columns.len - 1, state.columns.items(), scope, &provisional);
}

/// DROP COLUMN: remove the column when no
/// dependency blocks the drop.
fn alterDropColumn(self: anytype, table: *const Table, alter: *const ast.AlterTable, state: *AlterState, drop_col: @FieldType(ast.AlterTable.Action, "drop_column")) CheckError!void {
    _ = alter;
    const ckey = try self.nameKey(drop_col.name);
    var index: ?usize = null;
    for (state.columns.constItems(), 0..) |c, i| {
        if (std.mem.eql(u8, c.key, ckey)) index = i;
    }
    if (index == null) {
        if (!drop_col.if_exists) {
            try self.fail(drop_col.name.span, .unknown_column, self.nameText(drop_col.name), "no such column: {s}", .{self.nameText(drop_col.name)});
            try self.recordResolution(drop_col.name.span, .column, .unresolved, state.name, "", 0);
        } else {
            try self.recordResolution(drop_col.name.span, .column, .unchecked, state.name, "", 0);
        }
        return;
    }
    try self.recordResolution(drop_col.name.span, .column, .resolved, state.name, state.columns.constItems()[index.?].name, 0);
    if (state.columns.constItems()[index.?].primary_key) {
        try self.fail(drop_col.name.span, .constraint_violation, self.nameText(drop_col.name), "cannot drop a PRIMARY KEY column: {s}", .{self.nameText(drop_col.name)});
        return;
    }
    if (state.columns.len == 1) {
        try self.fail(drop_col.name.span, .constraint_violation, self.nameText(drop_col.name), "cannot drop the only column of a table: {s}", .{self.nameText(drop_col.name)});
        return;
    }
    if (try self.dropColumnBlocked(table, state.columns.constItems(), index.?, drop_col.name.span)) {
        return;
    }
    var kept: SmallVector(Column, 8) = .{};
    for (state.columns.constItems(), 0..) |c, i| {
        if (i != index.?) try kept.append(self.alloc, c);
    }
    state.columns = kept;
}

/// RENAME TO: move the table to its new name
/// when the name is free.
fn alterRenameTo(self: anytype, table: *const Table, alter: *const ast.AlterTable, state: *AlterState, new_name: @FieldType(ast.AlterTable.Action, "rename_to")) CheckError!void {
    _ = table;
    _ = alter;
    const new_key = try self.nameKey(new_name);
    if (self.findTable(new_key) != null and !std.mem.eql(u8, new_key, state.table_key)) {
        try self.fail(new_name.span, .duplicate_table, self.nameText(new_name), "table already exists: {s}", .{self.nameText(new_name)});
    } else {
        state.name = self.nameText(new_name);
        state.table_key = new_key;
    }
}

/// RENAME COLUMN: rename in place and record
/// the rename for dependent definitions.
fn alterRenameColumn(self: anytype, table: *const Table, alter: *const ast.AlterTable, state: *AlterState, rename: @FieldType(ast.AlterTable.Action, "rename_column")) CheckError!void {
    _ = table;
    _ = alter;
    const from_key = try self.nameKey(rename.from);
    const to_key = try self.nameKey(rename.to);
    var index: ?usize = null;
    for (state.columns.constItems(), 0..) |c, i| {
        if (std.mem.eql(u8, c.key, from_key)) index = i;
        if (std.mem.eql(u8, c.key, to_key) and !std.mem.eql(u8, c.key, from_key)) {
            try self.fail(rename.to.span, .duplicate_column, self.nameText(rename.to), "duplicate column name: {s}", .{self.nameText(rename.to)});
        }
    }
    if (index == null) {
        try self.fail(rename.from.span, .unknown_column, self.nameText(rename.from), "no such column: {s}", .{self.nameText(rename.from)});
        try self.recordResolution(rename.from.span, .column, .unresolved, state.name, "", 0);
    } else {
        try self.recordResolution(rename.from.span, .column, .resolved, state.name, state.columns.constItems()[index.?].name, 0);
        state.columns.items()[index.?].name = self.nameText(rename.to);
        state.columns.items()[index.?].key = to_key;
        try state.renames.append(self.alloc, .{ .from = from_key, .to = to_key, .to_name = self.nameText(rename.to) });
    }
}

/// ALTER COLUMN: apply a type, default, or
/// nullability change to one column.
fn alterAlterColumn(self: anytype, table: *const Table, alter: *const ast.AlterTable, state: *AlterState, alter_col: @FieldType(ast.AlterTable.Action, "alter_column")) CheckError!void {
    _ = table;
    _ = alter;
    const ckey = try self.nameKey(alter_col.name);
    var index: ?usize = null;
    for (state.columns.constItems(), 0..) |c, i| {
        if (std.mem.eql(u8, c.key, ckey)) index = i;
    }
    if (index == null) {
        try self.fail(alter_col.name.span, .unknown_column, self.nameText(alter_col.name), "no such column: {s}", .{self.nameText(alter_col.name)});
        try self.recordResolution(alter_col.name.span, .column, .unresolved, state.name, "", 0);
        return;
    }
    try self.recordResolution(alter_col.name.span, .column, .resolved, state.name, state.columns.constItems()[index.?].name, 0);
    switch (alter_col.action) {
        .set_type => |set_type| {
            state.columns.items()[index.?].declared = try self.typeNameText(set_type.type_name);
            state.columns.items()[index.?].class = try self.typeNameClass(set_type.type_name);
            if (set_type.using) |using| {
                const scope = try self.scopeFromColumns(state.name, state.table_key, state.columns.constItems());
                _ = try self.checkDdlExpr(using, scope, .{ .allow_column_refs = true, .what = "USING" });
            }
        },
        .set_default => |e| {
            const scope = try self.scopeFromColumns(state.name, state.table_key, state.columns.constItems());
            _ = try self.checkDdlExpr(e, scope, .{ .allow_column_refs = false, .what = "DEFAULT" });
            state.columns.items()[index.?].has_default = true;
        },
        .drop_default => state.columns.items()[index.?].has_default = false,
        .set_not_null => state.columns.items()[index.?].nullable = false,
        .drop_not_null => state.columns.items()[index.?].nullable = true,
        // Identity actions: the column gains or loses
        // a generated default.
        .add_identity => {
            state.columns.items()[index.?].generated = true;
            state.columns.items()[index.?].has_default = true;
        },
        .drop_identity => {
            state.columns.items()[index.?].generated = false;
            state.columns.items()[index.?].has_default = false;
        },
        .set_identity => {},
    }
}

/// ADD CONSTRAINT: validate and apply a table
/// constraint against the current columns.
fn alterAddConstraint(self: anytype, table: *const Table, alter: *const ast.AlterTable, state: *AlterState, constraint: @FieldType(ast.AlterTable.Action, "add_constraint")) CheckError!void {
    _ = alter;
    const scope = try self.scopeFromColumns(state.name, state.table_key, state.columns.constItems());
    switch (constraint.kind) {
        .primary_key => |k| {
            var pk_exists = false;
            for (state.columns.constItems()) |c| {
                if (c.primary_key) pk_exists = true;
            }
            if (pk_exists) {
                try self.fail(constraint.span, .constraint_violation, state.name, "table has more than one primary key", .{});
            }
            for (k.columns.constItems()) |indexed| {
                switch (indexed.kind) {
                    .column => |col_name| {
                        const ckey = try self.nameKey(col_name);
                        var found = false;
                        for (state.columns.items()) |*c| {
                            if (std.mem.eql(u8, c.key, ckey)) {
                                c.primary_key = true;
                                if (self.dialect.primary_key_implies_not_null) c.nullable = false;
                                found = true;
                            }
                        }
                        if (!found) {
                            try self.fail(col_name.span, .unknown_column, self.nameText(col_name), "no such column: {s}", .{self.nameText(col_name)});
                            try self.recordResolution(col_name.span, .column, .unresolved, state.name, "", 0);
                        } else {
                            try self.recordResolution(col_name.span, .column, .resolved, state.name, self.nameText(col_name), 0);
                        }
                    },
                    .expr => |e| {
                        try self.fail(e.span, .constraint_violation, state.name, "expression in primary key", .{});
                    },
                }
            }
        },
        .unique => |k| {
            for (k.columns.constItems()) |indexed| {
                try self.checkIndexedColumn(indexed, scope);
            }
        },
        .check => |chk| {
            _ = try self.checkDdlExpr(chk.expr, scope, .{ .allow_column_refs = true, .what = "CHECK constraint" });
        },
        .foreign_key => |fkc| {
            for (fkc.columns.constItems()) |col_name| {
                const ckey = try self.nameKey(col_name);
                var found = false;
                for (state.columns.constItems()) |c| {
                    if (std.mem.eql(u8, c.key, ckey)) found = true;
                }
                if (!found) {
                    try self.fail(col_name.span, .unknown_column, self.nameText(col_name), "no such column: {s}", .{self.nameText(col_name)});
                    try self.recordResolution(col_name.span, .column, .unresolved, state.name, "", 0);
                } else {
                    try self.recordResolution(col_name.span, .column, .resolved, state.name, self.nameText(col_name), 0);
                }
            }
            const provisional: Table = .{
                .name = state.name,
                .key = state.table_key,
                .columns = state.columns.constItems(),
                .without_rowid = table.without_rowid,
                .strict = table.strict,
                .is_view = table.is_view,
            };
            try self.validateForeignKey(fkc.fk, fkc.columns.len, constraint.span, &provisional);
        },
        .empty => {},
    }
}

/// DROP CONSTRAINT: constraint names are not
/// modeled, so the action is noted unchecked.
fn alterDropConstraint(self: anytype, alter: *const ast.AlterTable) CheckError!void {
    try self.noteUnchecked(alter.span, "DROP CONSTRAINT (constraint names are not modeled)");
}

/// Finish an altered table: unique sets and stored
/// expression texts follow drops and renames.
fn finishAlteredTable(self: anytype, table: *const Table, state: *AlterState) CheckError!Table {
    // Unique sets follow column drops and renames.
    var uniques: SmallVector([]const []const u8, 2) = .{};
    for (table.uniques) |set| {
        var kept_set: SmallVector([]const u8, 4) = .{};
        var dropped_member = false;
        for (set) |ck| {
            var mapped = ck;
            for (state.renames.constItems()) |r| {
                if (std.mem.eql(u8, mapped, r.from)) mapped = r.to;
            }
            var still_present = false;
            for (state.columns.constItems()) |c| {
                if (std.mem.eql(u8, c.key, mapped)) still_present = true;
            }
            if (still_present) {
                try kept_set.append(self.alloc, mapped);
            } else {
                dropped_member = true;
            }
        }
        if (!dropped_member) {
            try uniques.append(self.alloc, try self.finish([]const u8, 4, &kept_set));
        }
    }
    // Stored expression texts follow renames, as
    // SQLite rewrites dependent definitions.
    var checks: SmallVector([]const u8, 2) = .{};
    for (table.checks) |chk| {
        var text = chk;
        for (state.renames.constItems()) |r| {
            text = try textscan.renameKey(self.alloc, self.dialect, text, r.from, r.to_name);
        }
        try checks.append(self.alloc, text);
    }
    for (state.columns.items()) |*c| {
        if (c.generated_expr.len == 0) continue;
        var text = c.generated_expr;
        for (state.renames.constItems()) |r| {
            text = try textscan.renameKey(self.alloc, self.dialect, text, r.from, r.to_name);
        }
        c.generated_expr = text;
    }
    return .{
        .name = state.name,
        .key = state.table_key,
        .columns = try self.finish(Column, 8, &state.columns),
        .without_rowid = table.without_rowid,
        .strict = table.strict,
        .is_view = table.is_view,
        .virtual = table.virtual,
        .module = table.module,
        .uniques = try self.finish([]const []const u8, 2, &uniques),
        .unknown_columns = table.unknown_columns,
        .view_error = table.view_error,
        .view_error_diag = table.view_error_diag,
        .temp = table.temp,
        .checks = try self.finish([]const u8, 2, &checks),
        .view_refs = table.view_refs,
        .fk_refs = table.fk_refs,
        .read_only = table.read_only,
    };
}
