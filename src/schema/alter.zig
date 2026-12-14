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
    if (self.dialect.stored_column_required and !has_stored) {
        try self.fail(span, .constraint_violation, dropped.name, "error in table {s} after drop column: must have at least one non-generated column", .{table.name});
        return true;
    }
    for (self.indexes) |idx| {
        if (!std.mem.eql(u8, idx.table_key, table.key) or
            !std.mem.eql(u8, idx.schema_key, table.schema_key)) continue;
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
    const identity: model.Identity = .{ .table = table.key, .column = dropped.key, .schema = table.schema_key };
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
    for (self.publications) |publication| {
        for (publication.tables) |member| {
            if (!std.mem.eql(u8, member.table_key, table.key) or
                !std.mem.eql(u8, member.schema_key, table.schema_key)) continue;
            for (member.columns) |column_key| {
                if (std.mem.eql(u8, column_key, dropped.key)) {
                    try self.fail(span, .constraint_violation, dropped.name, "cannot drop column {s} because publication {s} depends on it", .{ dropped.name, publication.name });
                    return true;
                }
            }
        }
    }
    return false;
}

pub fn applyAlter(self: anytype, alter: *const ast.AlterTable) CheckError!?Table {
    return applyAlterForm(self, alter, false);
}

/// Apply an ALTER TABLE or ALTER FOREIGN TABLE
/// statement. The foreign form requires a
/// foreign table target; both forms reject the
/// actions PostgreSQL does not support on
/// foreign tables.
pub fn applyAlterForm(self: anytype, alter: *const ast.AlterTable, foreign_form: bool) CheckError!?Table {
    if (alter.all_in_tablespace) |tablespace| {
        try self.checkTablespaceName(tablespace);
        for (alter.actions.constItems()) |action| {
            if (action == .set_tablespace) {
                try self.checkTablespaceName(action.set_tablespace);
            }
        }
        try self.noteUnchecked(alter.span, "ALTER TABLE ALL IN TABLESPACE");
        return null;
    }
    const parts = alter.name.parts.constItems();
    const key = try self.nameKey(parts[parts.len - 1]);
    const found_table = if (parts.len == 2) blk: {
        const schema_key = try self.nameKey(parts[0]);
        if (!self.knownSchema(schema_key) and !self.dialect.isCatalogSchema(schema_key)) {
            if (!alter.if_exists) {
                try self.fail(alter.name.span, .unknown_schema, self.nameText(parts[0]), "schema does not exist: {s}", .{self.nameText(parts[0])});
            }
            return null;
        }
        break :blk self.findTableInSchema(key, schema_key);
    } else self.findTable(key);
    const table = found_table orelse {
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
    if (foreign_form and !table.is_foreign) {
        try self.fail(alter.span, .constraint_violation, table.name, "relation is not a foreign table: {s}", .{table.name});
        return null;
    }
    var state: AlterState = .{ .name = table.name, .table_key = table.key, .schema_key = table.schema_key, .temp = table.temp, .owner_key = table.owner_key, .foreign_options = table.foreign_options, .access_method_key = table.access_method_key, .tablespace_key = table.tablespace_key };
    for (table.columns) |c| try state.columns.append(self.alloc, c);
    for (table.constraints) |c| try state.constraints.append(self.alloc, c);
    for (table.uniques) |set| try state.uniques.append(self.alloc, set);
    for (table.checks) |chk| try state.checks.append(self.alloc, chk);
    for (table.fk_refs) |ref| try state.fk_refs.append(self.alloc, ref);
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
            .mysql_add_columns => |columns| {
                for (columns.constItems()) |column| {
                    try alterAddColumn(self, table, alter, &state, .{
                        .if_not_exists = false,
                        .column = column,
                    });
                }
            },
            .drop_column => |drop_col| try alterDropColumn(self, table, alter, &state, drop_col),
            .rename_to => |new_name| try alterRenameTo(self, table, alter, &state, new_name),
            .rename_column => |rename| try alterRenameColumn(self, table, alter, &state, rename),
            .alter_column => |alter_col| try alterAlterColumn(self, table, alter, &state, alter_col),
            .add_constraint => |constraint| try alterAddConstraint(self, table, alter, &state, constraint),
            .drop_constraint => |drop_c| try alterDropConstraint(self, table, &state, drop_c),
            .attach_partition => |attach| try alterAttachPartition(self, table, &state, attach),
            .detach_partition => |detach| try alterDetachPartition(self, table, &state, detach),
            .validate_constraint => |cname| {
                const ckey = try self.nameKey(cname);
                var found = false;
                var not_enforced = false;
                for (state.constraints.constItems()) |c| {
                    if (std.mem.eql(u8, c.key, ckey)) {
                        found = true;
                        if (!c.enforced) not_enforced = true;
                    }
                }
                if (!found) {
                    try self.fail(cname.span, .constraint_violation, self.nameText(cname), "constraint does not exist: {s}", .{self.nameText(cname)});
                } else if (not_enforced) {
                    try self.fail(cname.span, .constraint_violation, self.nameText(cname), "cannot validate NOT ENFORCED constraint: {s}", .{self.nameText(cname)});
                }
            },
            .rename_constraint => |rename| {
                const from_key = try self.nameKey(rename.from);
                var found = false;
                for (state.constraints.items()) |*c| {
                    if (std.mem.eql(u8, c.key, from_key)) {
                        c.name = self.nameText(rename.to);
                        c.key = try self.nameKey(rename.to);
                        found = true;
                    }
                }
                if (!found) {
                    try self.fail(rename.from.span, .constraint_violation, self.nameText(rename.from), "constraint does not exist: {s}", .{self.nameText(rename.from)});
                }
            },
            .alter_constraint => |ac| {
                const ckey = try self.nameKey(ac.name);
                var found: ?*model.Constraint = null;
                for (state.constraints.items()) |*c| {
                    if (std.mem.eql(u8, c.key, ckey)) found = c;
                }
                if (found == null) {
                    try self.fail(ac.name.span, .constraint_violation, self.nameText(ac.name), "constraint does not exist: {s}", .{self.nameText(ac.name)});
                } else if (found.?.kind != .foreign_key) {
                    try self.fail(ac.name.span, .constraint_violation, self.nameText(ac.name), "constraint is not a foreign key constraint: {s}", .{self.nameText(ac.name)});
                } else if (ac.deferrable) |d| {
                    found.?.deferrable = d;
                } else if (ac.initially == .deferred) {
                    found.?.deferrable = true;
                }
            },
            .owner_to => |role| {
                if (try self.checkRole(role)) {
                    state.owner_key = try self.nameKey(role);
                }
            },
            .set_schema => |schema_name| {
                const schema_key = try self.nameKey(schema_name);
                if (self.dialect.isCatalogSchema(schema_key)) {
                    try self.fail(schema_name.span, .constraint_violation, self.nameText(schema_name), "permission denied for schema: {s}", .{self.nameText(schema_name)});
                } else if (!self.knownSchema(schema_key)) {
                    try self.fail(schema_name.span, .unknown_schema, self.nameText(schema_name), "schema does not exist: {s}", .{self.nameText(schema_name)});
                } else if (state.temp and !std.mem.eql(u8, schema_key, self.dialect.temp_schema)) {
                    try self.fail(schema_name.span, .constraint_violation, self.nameText(schema_name), "cannot move temporary relation to non-temporary schema", .{});
                } else if (!state.temp and std.mem.eql(u8, schema_key, self.dialect.temp_schema)) {
                    try self.fail(schema_name.span, .constraint_violation, self.nameText(schema_name), "cannot move relation to temporary schema", .{});
                } else {
                    const target_schema = self.relationSchemaKey(schema_key);
                    if (!std.mem.eql(u8, target_schema, state.schema_key) and
                        self.relationNameTaken(state.table_key, target_schema))
                    {
                        try self.fail(schema_name.span, .duplicate_table, state.name, "relation already exists in schema: {s}", .{state.name});
                    } else {
                        state.schema_key = target_schema;
                    }
                }
            },
            .fdw_options => |options| {
                if (!table.is_foreign) {
                    try self.fail(alter.span, .constraint_violation, table.name, "relation is not a foreign table: {s}", .{table.name});
                } else {
                    state.foreign_options = try self.applyForeignOptions(
                        state.foreign_options,
                        options.constItems(),
                    );
                }
            },
            .set_without_oids => {},
            .trigger_state => |trigger_state| {
                switch (trigger_state.target) {
                    .name => |tname| {
                        const tkey = try self.nameKey(tname);
                        var found = false;
                        for (self.triggers) |trg| {
                            if (std.mem.eql(u8, trg.key, tkey) and
                                std.mem.eql(u8, trg.table_key, table.key) and
                                std.mem.eql(u8, trg.table_schema_key, table.schema_key))
                            {
                                found = true;
                            }
                        }
                        if (!found) {
                            try self.fail(tname.span, .constraint_violation, self.nameText(tname), "trigger does not exist for relation: {s}", .{self.nameText(tname)});
                        }
                    },
                    .all, .user => {},
                }
            },
            .inherit => |parent_name| {
                const parent = try self.resolveTable(parent_name);
                if (parent) |p| {
                    if (p.partitioned) {
                        try self.fail(parent_name.span, .constraint_violation, p.name, "cannot inherit from partitioned table: {s}", .{p.name});
                    } else if (p.is_view) {
                        try self.fail(parent_name.span, .constraint_violation, p.name, "inherited relation is not a table: {s}", .{p.name});
                    }
                }
            },
            .no_inherit => |parent_name| {
                _ = try self.resolveTable(parent_name);
            },
            .set_tablespace => |name| {
                if (table.is_foreign) {
                    try self.fail(alter.span, .constraint_violation, table.name, "ALTER action cannot be performed on foreign table: {s}", .{table.name});
                } else {
                    try self.checkTablespaceName(name);
                    state.tablespace_key = try self.nameKey(name);
                }
            },
            .set_access_method => |name| {
                if (table.is_foreign) {
                    try self.fail(alter.span, .constraint_violation, table.name, "ALTER action cannot be performed on foreign table: {s}", .{table.name});
                } else {
                    const method_key = try self.nameKey(name);
                    const kind = self.accessMethodKind(method_key);
                    if (kind == null) {
                        try self.fail(name.span, .constraint_violation, self.nameText(name), "access method does not exist: {s}", .{self.nameText(name)});
                    } else if (kind.? != .table) {
                        try self.fail(name.span, .constraint_violation, self.nameText(name), "access method is not of type TABLE: {s}", .{self.nameText(name)});
                    } else {
                        state.access_method_key = method_key;
                    }
                }
            },
            .mysql_add_index,
            .mysql_alter_column,
            .mysql_change_column,
            .mysql_modify_column,
            .mysql_drop_index,
            .mysql_drop_primary_key,
            .mysql_drop_foreign_key,
            .mysql_drop_check,
            .mysql_rename_to,
            .mysql_rename_index,
            .mysql_convert_charset,
            .mysql_table_options,
            .mysql_force,
            .mysql_order_by,
            .mysql_discard_tablespace,
            .mysql_import_tablespace,
            .mysql_algorithm,
            .mysql_lock,
            .mysql_partition,
            .mysql_remove_partitioning,
            .mysql_partition_by,
            .mysql_alter_index,
            .mysql_secondary,
            .row_level_security,
            .cluster_on,
            .set_without_cluster,
            .set_storage_params,
            .reset_storage_params,
            .set_logged,
            .replica_identity,
            .rule_state,
            .of_type,
            .not_of,
            => {
                if (table.is_foreign) {
                    try self.fail(alter.span, .constraint_violation, table.name, "ALTER action cannot be performed on foreign table: {s}", .{table.name});
                } else {
                    try self.noteUnchecked(alter.span, "ALTER TABLE action");
                }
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
    constraints: SmallVector(model.Constraint, 4) = .{},
    uniques: SmallVector([]const []const u8, 2) = .{},
    checks: SmallVector([]const u8, 2) = .{},
    fk_refs: SmallVector(model.Identity, 2) = .{},
    name: []const u8,
    table_key: []const u8,
    schema_key: []const u8 = "",
    temp: bool = false,
    owner_key: []const u8 = "",
    foreign_options: []const model.ForeignOption = &.{},
    access_method_key: []const u8 = "",
    tablespace_key: []const u8 = "",
};

fn alterAttachPartition(self: anytype, table: *const Table, state: *AlterState, attach: @FieldType(ast.AlterTable.Action, "attach_partition")) CheckError!void {
    _ = state;
    if (!table.partitioned) {
        try self.fail(attach.name.span, .constraint_violation, table.name, "table is not partitioned: {s}", .{table.name});
        return;
    }
    const child = try self.resolveTable(attach.name) orelse return;
    if (child.partition_parent_key.len > 0) {
        try self.fail(attach.name.span, .constraint_violation, child.name, "table is already a partition: {s}", .{child.name});
    }
    // Columns must match the parent exactly in name
    // and type.
    for (table.columns) |pc| {
        const cc = child.column(pc.key) orelse {
            try self.fail(attach.name.span, .constraint_violation, pc.name, "child table is missing column: {s}", .{pc.name});
            continue;
        };
        if (cc.class != pc.class or (pc.class == .other and !std.mem.eql(u8, cc.declared, pc.declared))) {
            try self.fail(attach.name.span, .type_mismatch, pc.name, "child table has different type for column: {s}", .{pc.name});
        }
    }
    for (child.columns) |cc| {
        if (table.column(cc.key) == null) {
            try self.fail(attach.name.span, .constraint_violation, cc.name, "child table has extra column not found in parent: {s}", .{cc.name});
        }
    }
    try self.validatePartitionBound(table, attach.bound, attach.name.span);
}

fn alterDetachPartition(self: anytype, table: *const Table, state: *AlterState, detach: @FieldType(ast.AlterTable.Action, "detach_partition")) CheckError!void {
    _ = state;
    const child = try self.resolveTable(detach.name) orelse return;
    if (!std.mem.eql(u8, child.partition_parent_key, table.key)) {
        try self.fail(detach.name.span, .constraint_violation, child.name, "table is not a partition of {s}: {s}", .{ table.name, child.name });
    }
}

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
    if (self.dialect.max_table_columns != null and state.columns.len >= self.dialect.max_table_columns.?) {
        try self.fail(add.column.name.span, .too_many_columns, table.name, "too many columns on {s}", .{table.name});
        return;
    }
    if (add.column.foreign_options_present and !table.is_foreign) {
        try self.fail(add.column.name.span, .constraint_violation, table.name, "relation is not a foreign table: {s}", .{table.name});
    }
    if (table.is_foreign) {
        for (add.column.constraints.constItems()) |constraint| {
            switch (constraint.kind) {
                .primary_key => try self.fail(constraint.span, .constraint_violation, table.name, "primary key constraints are not supported on foreign tables", .{}),
                .unique => try self.fail(constraint.span, .constraint_violation, table.name, "unique constraints are not supported on foreign tables", .{}),
                .references => try self.fail(constraint.span, .constraint_violation, table.name, "foreign key constraints are not supported on foreign tables", .{}),
                else => {},
            }
        }
    }
    var col = try self.columnFromDefPass1(add.column, table.strict, &state.columns);
    if (col.primary_key) {
        if (self.dialect.alter_add_pk_reject) {
            try self.fail(add.column.span, .constraint_violation, col.name, "cannot add a PRIMARY KEY column: {s}", .{col.name});
        } else {
            var pk_exists = false;
            for (state.columns.constItems()) |c| {
                if (c.primary_key) pk_exists = true;
            }
            if (pk_exists) {
                try self.fail(add.column.span, .constraint_violation, col.name, "table has more than one primary key", .{});
            }
            col.nullable = false;
            try state.constraints.append(self.alloc, .{
                .name = try std.fmt.allocPrint(self.alloc, "{s}_pkey", .{state.table_key}),
                .key = try std.fmt.allocPrint(self.alloc, "{s}_pkey", .{state.table_key}),
                .kind = .primary_key,
                .columns = try mem.finishSlice(self.alloc, []const u8, &.{col.key}),
            });
        }
    }
    for (add.column.constraints.constItems()) |constraint| {
        if (constraint.kind == .unique) {
            if (self.dialect.alter_add_unique_reject) {
                try self.fail(constraint.span, .constraint_violation, col.name, "cannot add a UNIQUE column: {s}", .{col.name});
            } else {
                const set = try mem.finishSlice(self.alloc, []const u8, &.{col.key});
                try state.uniques.append(self.alloc, set);
                const cname = if (constraint.name) |n| self.nameText(n) else try std.fmt.allocPrint(self.alloc, "{s}_{s}_key", .{ state.table_key, col.key });
                try state.constraints.append(self.alloc, .{
                    .name = cname,
                    .key = try self.rawKey(cname),
                    .kind = .unique,
                    .columns = set,
                });
            }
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
        .temp = state.temp,
        .schema_key = state.schema_key,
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
    if (self.dialect.drop_pk_column_reject and state.columns.constItems()[index.?].primary_key) {
        try self.fail(drop_col.name.span, .constraint_violation, self.nameText(drop_col.name), "cannot drop a PRIMARY KEY column: {s}", .{self.nameText(drop_col.name)});
        return;
    }
    if (self.dialect.drop_only_column_reject and state.columns.len == 1) {
        try self.fail(drop_col.name.span, .constraint_violation, self.nameText(drop_col.name), "cannot drop the only column of a table: {s}", .{self.nameText(drop_col.name)});
        return;
    }
    if (drop_col.behavior == .cascade and !self.dialect.drop_pk_column_reject) {
        try self.noteUnchecked(drop_col.name.span, "DROP COLUMN CASCADE dependent objects");
    } else if (try self.dropColumnBlocked(table, state.columns.constItems(), index.?, drop_col.name.span)) {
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
    const collides = if (self.dialect.object_namespace == .postgres)
        !std.mem.eql(u8, new_key, state.table_key) and
            self.relationNameTaken(new_key, if (state.temp) self.dialect.temp_schema else state.schema_key)
    else
        self.findTable(new_key) != null and !std.mem.eql(u8, new_key, state.table_key);
    if (collides) {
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
            const ti = try self.typeNameInfo(set_type.type_name, .column);
            const old = state.columns.constItems()[index.?];
            if (set_type.using) |using| {
                const scope = try self.scopeFromColumns(state.name, state.table_key, state.columns.constItems());
                const info = try self.checkDdlExpr(using, scope, .{ .allow_column_refs = true, .what = "USING" });
                if (self.dialect.default_type_checked) {
                    try self.checkAssignable(using.span, &.{
                        .name = old.name,
                        .key = old.key,
                        .class = ti.class,
                        .nullable = old.nullable,
                        .element_class = ti.element_class,
                        .type_key = ti.type_key,
                        .type_schema_key = ti.type_schema_key,
                    }, info, false);
                }
            } else if (self.dialect.default_type_checked) {
                if (!self.autoCastCompat(old.class, old.declared, ti.class, ti.declared)) {
                    try self.fail(alter_col.name.span, .type_mismatch, old.name, "column cannot be cast automatically to type {s}: {s}", .{ ti.declared, old.name });
                }
            }
            if (self.dialect.drop_dependent_reject) {
                const identity: model.Identity = .{ .table = state.table_key, .column = old.key, .schema = state.schema_key };
                for (self.tables) |*t| {
                    for (t.view_refs) |ref| {
                        if (ref.eql(identity)) {
                            try self.fail(alter_col.name.span, .constraint_violation, old.name, "cannot alter type of a column used by a view: {s}", .{t.name});
                        }
                    }
                }
            }
            state.columns.items()[index.?].declared = ti.declared;
            state.columns.items()[index.?].class = ti.class;
            state.columns.items()[index.?].element_class = ti.element_class;
            state.columns.items()[index.?].type_key = ti.type_key;
            state.columns.items()[index.?].type_schema_key = ti.type_schema_key;
        },
        .set_default => |e| {
            const scope = try self.scopeFromColumns(state.name, state.table_key, state.columns.constItems());
            const info = try self.checkDdlExpr(e, scope, .{ .allow_column_refs = false, .what = "DEFAULT" });
            if (self.dialect.default_type_checked) {
                const col = state.columns.constItems()[index.?];
                try self.checkAssignable(e.span, &.{
                    .name = col.name,
                    .key = col.key,
                    .class = col.class,
                    .nullable = col.nullable,
                    .element_class = col.element_class,
                    .type_key = col.type_key,
                    .type_schema_key = col.type_schema_key,
                }, info, false);
            }
            state.columns.items()[index.?].has_default = true;
        },
        .drop_default => state.columns.items()[index.?].has_default = false,
        .set_not_null => state.columns.items()[index.?].nullable = false,
        .drop_not_null => {
            if (self.dialect.primary_key_implies_not_null and state.columns.constItems()[index.?].primary_key) {
                try self.fail(alter_col.name.span, .constraint_violation, state.columns.constItems()[index.?].name, "column is in a primary key: {s}", .{state.columns.constItems()[index.?].name});
            } else {
                state.columns.items()[index.?].nullable = true;
            }
        },
        .add_identity => |add_id| {
            const col = state.columns.constItems()[index.?];
            if (self.dialect.generated_rules == .postgres) {
                const ok_type = std.mem.eql(u8, col.declared, "smallint") or
                    std.mem.eql(u8, col.declared, "integer") or
                    std.mem.eql(u8, col.declared, "bigint") or
                    std.mem.eql(u8, col.declared, "int2") or
                    std.mem.eql(u8, col.declared, "int4") or
                    std.mem.eql(u8, col.declared, "int8") or
                    std.mem.eql(u8, col.declared, "int");
                if (!ok_type) {
                    try self.fail(alter_col.name.span, .constraint_violation, col.name, "identity column type must be smallint, integer, or bigint: {s}", .{col.name});
                }
                if (col.generated_kind == .identity_always or col.generated_kind == .identity_by_default) {
                    try self.fail(alter_col.name.span, .constraint_violation, col.name, "column is already an identity column: {s}", .{col.name});
                }
            }
            state.columns.items()[index.?].generated = true;
            state.columns.items()[index.?].generated_kind = if (add_id.always) .identity_always else .identity_by_default;
            state.columns.items()[index.?].has_default = true;
            state.columns.items()[index.?].nullable = false;
        },
        .drop_identity => |drop_id| {
            const col = state.columns.constItems()[index.?];
            const is_identity = col.generated_kind == .identity_always or col.generated_kind == .identity_by_default;
            if (self.dialect.generated_rules == .postgres and !is_identity and !drop_id.if_exists) {
                try self.fail(alter_col.name.span, .constraint_violation, col.name, "column is not an identity column: {s}", .{col.name});
            }
            state.columns.items()[index.?].generated = false;
            state.columns.items()[index.?].generated_kind = .none;
            state.columns.items()[index.?].has_default = false;
        },
        .fdw_options => |options| {
            if (!table.is_foreign) {
                try self.fail(alter_col.name.span, .constraint_violation, table.name, "relation is not a foreign table: {s}", .{table.name});
            } else {
                state.columns.items()[index.?].foreign_options =
                    try self.applyForeignOptions(
                        state.columns.items()[index.?].foreign_options,
                        options.constItems(),
                    );
            }
        },
        .set_storage, .set_statistics, .set_options, .reset_options => {
            try self.noteUnchecked(alter_col.name.span, "ALTER COLUMN option");
        },
        .drop_expression => {
            state.columns.items()[index.?].generated = false;
            state.columns.items()[index.?].generated_kind = .none;
        },
        .set_expression => |e| {
            const col = state.columns.constItems()[index.?];
            if (col.generated_kind != .stored and col.generated_kind != .virtual) {
                try self.fail(alter_col.name.span, .constraint_violation, col.name, "column is not a generated column: {s}", .{col.name});
            } else {
                const scope = try self.scopeFromColumns(state.name, state.table_key, state.columns.constItems());
                const info = try self.checkDdlExpr(e, scope, .{
                    .allow_column_refs = true,
                    .what = "generation expression",
                });
                try self.checkDeterministic(e, "generation expression");
                for (info.refs.constItems()) |ref| {
                    const ref_index = ref.resolved.col_index;
                    if (ref_index < state.columns.constItems().len and
                        state.columns.constItems()[ref_index].generated)
                    {
                        try self.fail(e.span, .constraint_violation, col.name, "cannot use generated column in generation expression: {s}", .{col.name});
                        break;
                    }
                }
                if (self.dialect.default_type_checked) {
                    try self.checkAssignable(e.span, &.{
                        .name = col.name,
                        .key = col.key,
                        .class = col.class,
                        .nullable = col.nullable,
                        .element_class = col.element_class,
                        .type_key = col.type_key,
                        .type_schema_key = col.type_schema_key,
                    }, info, false);
                }
            }
        },
        .set_identity => |set_id| {
            const col = state.columns.constItems()[index.?];
            const is_identity = col.generated_kind == .identity_always or col.generated_kind == .identity_by_default;
            if (self.dialect.generated_rules == .postgres and !is_identity) {
                try self.fail(alter_col.name.span, .constraint_violation, col.name, "column is not an identity column: {s}", .{col.name});
            }
            if (set_id.generated_always) |always| {
                state.columns.items()[index.?].generated_kind = if (always) .identity_always else .identity_by_default;
            }
        },
    }
}

/// ADD CONSTRAINT: validate and apply a table
/// constraint against the current columns.
fn alterAddConstraint(self: anytype, table: *const Table, alter: *const ast.AlterTable, state: *AlterState, constraint: @FieldType(ast.AlterTable.Action, "add_constraint")) CheckError!void {
    _ = alter;
    const scope = try self.scopeFromColumns(state.name, state.table_key, state.columns.constItems());
    if (constraint.name) |cname| {
        const ckey = try self.nameKey(cname);
        var duplicate = self.findTable(ckey) != null or self.findIndex(ckey) != null;
        for (state.constraints.constItems()) |existing| {
            if (std.mem.eql(u8, existing.key, ckey)) duplicate = true;
        }
        if (duplicate and self.dialect.object_namespace == .postgres) {
            try self.fail(cname.span, .duplicate_object, self.nameText(cname), "relation already exists: {s}", .{self.nameText(cname)});
        }
    }
    if (table.is_foreign) {
        switch (constraint.kind) {
            .primary_key => try self.fail(constraint.span, .constraint_violation, table.name, "primary key constraints are not supported on foreign tables", .{}),
            .unique => try self.fail(constraint.span, .constraint_violation, table.name, "unique constraints are not supported on foreign tables", .{}),
            .foreign_key => try self.fail(constraint.span, .constraint_violation, table.name, "foreign key constraints are not supported on foreign tables", .{}),
            .exclude => try self.fail(constraint.span, .constraint_violation, table.name, "exclusion constraints are not supported on foreign tables", .{}),
            else => {},
        }
    }
    switch (constraint.kind) {
        .primary_key => |k| {
            if (self.dialect.max_index_columns) |cap| {
                if (k.columns.len + k.include.len > cap)
                    try self.fail(constraint.span, .too_many_columns, state.name, "cannot use more than {d} columns in an index", .{cap});
            }
            try self.validateIndexOptions(k.storage_params, k.tablespace);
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
            var pk_cols: SmallVector([]const u8, 4) = .{};
            for (k.columns.constItems()) |indexed| {
                if (indexed.kind == .column) {
                    try pk_cols.append(self.alloc, try self.nameKey(indexed.kind.column));
                }
            }
            const cname = if (constraint.name) |n| self.nameText(n) else try std.fmt.allocPrint(self.alloc, "{s}_pkey", .{state.table_key});
            try state.constraints.append(self.alloc, .{
                .name = cname,
                .key = try self.rawKey(cname),
                .kind = .primary_key,
                .columns = try self.finish([]const u8, 4, &pk_cols),
            });
        },
        .unique => |k| {
            if (self.dialect.max_index_columns) |cap| {
                if (k.columns.len + k.include.len > cap)
                    try self.fail(constraint.span, .too_many_columns, state.name, "cannot use more than {d} columns in an index", .{cap});
            }
            try self.validateIndexOptions(k.storage_params, k.tablespace);
            var set: SmallVector([]const u8, 4) = .{};
            for (k.columns.constItems()) |indexed| {
                try self.checkIndexedColumn(indexed, scope);
                if (indexed.kind == .column) {
                    try set.append(self.alloc, try self.nameKey(indexed.kind.column));
                }
            }
            if (set.len > 0) {
                const finished = try self.finish([]const u8, 4, &set);
                try state.uniques.append(self.alloc, finished);
                const cname = if (constraint.name) |n| self.nameText(n) else try std.fmt.allocPrint(self.alloc, "{s}_{s}_key", .{ state.table_key, finished[0] });
                try state.constraints.append(self.alloc, .{
                    .name = cname,
                    .key = try self.rawKey(cname),
                    .kind = .unique,
                    .columns = finished,
                });
            }
        },
        .check => |chk| {
            const info = try self.checkDdlExpr(chk.expr, scope, .{ .allow_column_refs = true, .what = "CHECK constraint" });
            try self.checkBooleanOperand(chk.expr.span, info, "CHECK");
            try state.checks.append(self.alloc, chk.expr.span.slice(self.source));
            const cname = if (constraint.name) |n| self.nameText(n) else try std.fmt.allocPrint(self.alloc, "{s}_check", .{state.table_key});
            try state.constraints.append(self.alloc, .{
                .name = cname,
                .key = try self.rawKey(cname),
                .kind = .check,
                .enforced = constraint.enforced != false,
            });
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
            var local: SmallVector(Column, 4) = .{};
            for (fkc.columns.constItems()) |col_name| {
                const ckey = try self.nameKey(col_name);
                for (state.columns.constItems()) |c| {
                    if (std.mem.eql(u8, c.key, ckey)) try local.append(self.alloc, c);
                }
            }
            const provisional: Table = .{
                .name = state.name,
                .key = state.table_key,
                .columns = state.columns.constItems(),
                .without_rowid = table.without_rowid,
                .strict = table.strict,
                .is_view = table.is_view,
                .temp = state.temp,
                .schema_key = state.schema_key,
                .uniques = state.uniques.constItems(),
            };
            try self.validateForeignKey(fkc.fk, local.constItems(), constraint.span, &provisional);
            try self.collectFkRefs(&state.fk_refs, fkc.fk, &provisional);
            const cname = if (constraint.name) |n| self.nameText(n) else try std.fmt.allocPrint(self.alloc, "{s}_{s}_fkey", .{ state.table_key, if (local.len > 0) local.constItems()[0].key else "" });
            var local_keys: SmallVector([]const u8, 4) = .{};
            for (local.constItems()) |c| try local_keys.append(self.alloc, c.key);
            try state.constraints.append(self.alloc, .{
                .name = cname,
                .key = try self.rawKey(cname),
                .kind = .foreign_key,
                .columns = try self.finish([]const u8, 4, &local_keys),
            });
        },
        .exclude => try self.noteUnchecked(constraint.span, "EXCLUDE constraint"),
        .index => |def| {
            for (def.columns.constItems()) |indexed| try self.checkIndexedColumn(indexed, scope);
            if (def.kind == .unique) {
                var set: SmallVector([]const u8, 4) = .{};
                for (def.columns.constItems()) |indexed| if (indexed.kind == .column) try set.append(self.alloc, try self.nameKey(indexed.kind.column));
                if (set.len > 0) try state.uniques.append(self.alloc, try self.finish([]const u8, 4, &set));
            }
        },
        .not_null => |col_name| {
            const ckey = try self.nameKey(col_name);
            var found = false;
            for (state.columns.items()) |*c| {
                if (std.mem.eql(u8, c.key, ckey)) {
                    c.nullable = false;
                    found = true;
                }
            }
            if (!found) {
                try self.fail(col_name.span, .unknown_column, self.nameText(col_name), "no such column: {s}", .{self.nameText(col_name)});
            } else {
                const cname = if (constraint.name) |n| self.nameText(n) else try std.fmt.allocPrint(self.alloc, "{s}_{s}_not_null", .{ state.table_key, ckey });
                try state.constraints.append(self.alloc, .{
                    .name = cname,
                    .key = try self.rawKey(cname),
                    .kind = .not_null,
                    .columns = try mem.finishSlice(self.alloc, []const u8, &.{ckey}),
                });
            }
        },
        .empty => {},
    }
}

/// DROP CONSTRAINT: modeled by name in PostgreSQL;
/// SQLite has no such action in the checker surface.
fn alterDropConstraint(self: anytype, table: *const Table, state: *AlterState, drop_c: @FieldType(ast.AlterTable.Action, "drop_constraint")) CheckError!void {
    _ = table;
    if (self.dialect.object_namespace != .postgres) {
        try self.noteUnchecked(drop_c.name.span, "DROP CONSTRAINT");
        return;
    }
    const ckey = try self.nameKey(drop_c.name);
    var index: ?usize = null;
    for (state.constraints.constItems(), 0..) |c, i| {
        if (std.mem.eql(u8, c.key, ckey)) index = i;
    }
    if (index == null) {
        if (!drop_c.if_exists) {
            try self.fail(drop_c.name.span, .constraint_violation, self.nameText(drop_c.name), "constraint does not exist: {s}", .{self.nameText(drop_c.name)});
        }
        return;
    }
    const dropped = state.constraints.constItems()[index.?];
    var kept: SmallVector(model.Constraint, 4) = .{};
    for (state.constraints.constItems(), 0..) |c, i| {
        if (i != index.?) try kept.append(self.alloc, c);
    }
    state.constraints = kept;
    switch (dropped.kind) {
        .primary_key => {
            for (state.columns.items()) |*c| {
                for (dropped.columns) |ck| {
                    if (std.mem.eql(u8, c.key, ck)) c.primary_key = false;
                }
            }
        },
        .unique => {
            var kept_uniques: SmallVector([]const []const u8, 2) = .{};
            for (state.uniques.constItems()) |set| {
                var same = set.len == dropped.columns.len;
                if (same) {
                    for (set) |ck| {
                        var found = false;
                        for (dropped.columns) |dk| {
                            if (std.mem.eql(u8, ck, dk)) found = true;
                        }
                        if (!found) same = false;
                    }
                }
                if (!same) try kept_uniques.append(self.alloc, set);
            }
            state.uniques = kept_uniques;
        },
        .check, .foreign_key, .not_null => {},
    }
}

/// Finish an altered table: unique sets and stored
/// expression texts follow drops and renames.
fn finishAlteredTable(self: anytype, table: *const Table, state: *AlterState) CheckError!Table {
    // Unique sets follow column drops and renames.
    var uniques: SmallVector([]const []const u8, 2) = .{};
    for (state.uniques.constItems()) |set| {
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
    for (state.checks.constItems()) |chk| {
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
        .fk_refs = try self.finish(model.Identity, 2, &state.fk_refs),
        .read_only = table.read_only,
        .constraints = try self.finish(model.Constraint, 4, &state.constraints),
        .partitioned = table.partitioned,
        .partition_strategy = table.partition_strategy,
        .partition_key_cols = table.partition_key_cols,
        .partition_parent_key = table.partition_parent_key,
        .partition_parent_schema_key = table.partition_parent_schema_key,
        .view_updatable = table.view_updatable,
        .schema_key = state.schema_key,
        .is_sequence = table.is_sequence,
        .view_function_keys = table.view_function_keys,
        .owner_key = state.owner_key,
        .is_materialized_view = table.is_materialized_view,
        .is_foreign = table.is_foreign,
        .foreign_server_key = table.foreign_server_key,
        .foreign_options = state.foreign_options,
        .access_method_key = state.access_method_key,
        .tablespace_key = state.tablespace_key,
    };
}
