//! ALTER TABLE application: applying alter actions
//! to a modeled table.

const std = @import("std");
const ast = @import("ast");
const span_mod = @import("span");
const mem = @import("mem");
const model = @import("model.zig");
const check = @import("check.zig");
const tableSpan = check.tableSpan;
const DdlExprRules = check.DdlExprRules;

const Span = span_mod.Span;
const SmallVector = mem.SmallVector;
const TypeClass = model.TypeClass;
const Table = model.Table;
const Column = model.Column;
const Diagnostic = model.Diagnostic;
const ResultColumn = model.ResultColumn;
const Expr = ast.Expr;
const Statement = ast.Statement;

const ColInfo = check.ColInfo;
const Scope = check.Scope;
const ExprInfo = check.ExprInfo;
const CheckError = check.CheckError;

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
    var columns: SmallVector(Column, 8) = .{};
    for (table.columns) |c| try columns.append(self.alloc, c);
    var name = table.name;
    var table_key = table.key;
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
            .add_column => |add| {
                const ckey = try self.nameKey(add.column.name);
                var exists = false;
                for (columns.constItems()) |c| {
                    if (std.mem.eql(u8, c.key, ckey)) exists = true;
                }
                if (exists) {
                    if (!add.if_not_exists) {
                        try self.fail(add.column.name.span, .duplicate_column, self.nameText(add.column.name), "duplicate column name: {s}", .{self.nameText(add.column.name)});
                    }
                    continue;
                }
                const col = try self.columnFromDefPass1(add.column, table.strict, &columns);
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
                try columns.append(self.alloc, col);
                const scope = try self.scopeFromColumns(name, table_key, columns.constItems());
                const provisional: Table = .{
                    .name = name,
                    .key = table_key,
                    .columns = columns.constItems(),
                    .without_rowid = table.without_rowid,
                    .strict = table.strict,
                    .is_view = table.is_view,
                };
                try self.validateColumnDefExprs(add.column, columns.len - 1, columns.items(), scope, &provisional);
            },
            .drop_column => |drop_col| {
                const ckey = try self.nameKey(drop_col.name);
                var index: ?usize = null;
                for (columns.constItems(), 0..) |c, i| {
                    if (std.mem.eql(u8, c.key, ckey)) index = i;
                }
                if (index == null) {
                    if (!drop_col.if_exists) {
                        try self.fail(drop_col.name.span, .unknown_column, self.nameText(drop_col.name), "no such column: {s}", .{self.nameText(drop_col.name)});
                        try self.recordResolution(drop_col.name.span, .column, .unresolved, name, "", 0);
                    } else {
                        try self.recordResolution(drop_col.name.span, .column, .unchecked, name, "", 0);
                    }
                    continue;
                }
                try self.recordResolution(drop_col.name.span, .column, .resolved, name, columns.constItems()[index.?].name, 0);
                if (columns.constItems()[index.?].primary_key) {
                    try self.fail(drop_col.name.span, .constraint_violation, self.nameText(drop_col.name), "cannot drop a PRIMARY KEY column: {s}", .{self.nameText(drop_col.name)});
                    continue;
                }
                if (columns.len == 1) {
                    try self.fail(drop_col.name.span, .constraint_violation, self.nameText(drop_col.name), "cannot drop the only column of a table: {s}", .{self.nameText(drop_col.name)});
                    continue;
                }
                var kept: SmallVector(Column, 8) = .{};
                for (columns.constItems(), 0..) |c, i| {
                    if (i != index.?) try kept.append(self.alloc, c);
                }
                columns = kept;
            },
            .rename_to => |new_name| {
                const new_key = try self.nameKey(new_name);
                if (self.findTable(new_key) != null and !std.mem.eql(u8, new_key, table_key)) {
                    try self.fail(new_name.span, .duplicate_table, self.nameText(new_name), "table already exists: {s}", .{self.nameText(new_name)});
                } else {
                    name = self.nameText(new_name);
                    table_key = new_key;
                }
            },
            .rename_column => |rename| {
                const from_key = try self.nameKey(rename.from);
                const to_key = try self.nameKey(rename.to);
                var index: ?usize = null;
                for (columns.constItems(), 0..) |c, i| {
                    if (std.mem.eql(u8, c.key, from_key)) index = i;
                    if (std.mem.eql(u8, c.key, to_key) and !std.mem.eql(u8, c.key, from_key)) {
                        try self.fail(rename.to.span, .duplicate_column, self.nameText(rename.to), "duplicate column name: {s}", .{self.nameText(rename.to)});
                    }
                }
                if (index == null) {
                    try self.fail(rename.from.span, .unknown_column, self.nameText(rename.from), "no such column: {s}", .{self.nameText(rename.from)});
                    try self.recordResolution(rename.from.span, .column, .unresolved, name, "", 0);
                } else {
                    try self.recordResolution(rename.from.span, .column, .resolved, name, columns.constItems()[index.?].name, 0);
                    columns.items()[index.?].name = self.nameText(rename.to);
                    columns.items()[index.?].key = to_key;
                }
            },
            .alter_column => |alter_col| {
                const ckey = try self.nameKey(alter_col.name);
                var index: ?usize = null;
                for (columns.constItems(), 0..) |c, i| {
                    if (std.mem.eql(u8, c.key, ckey)) index = i;
                }
                if (index == null) {
                    try self.fail(alter_col.name.span, .unknown_column, self.nameText(alter_col.name), "no such column: {s}", .{self.nameText(alter_col.name)});
                    try self.recordResolution(alter_col.name.span, .column, .unresolved, name, "", 0);
                    continue;
                }
                try self.recordResolution(alter_col.name.span, .column, .resolved, name, columns.constItems()[index.?].name, 0);
                switch (alter_col.action) {
                    .set_type => |set_type| {
                        columns.items()[index.?].declared = try self.typeNameText(set_type.type_name);
                        columns.items()[index.?].class = try self.typeNameClass(set_type.type_name);
                        if (set_type.using) |using| {
                            const scope = try self.scopeFromColumns(name, table_key, columns.constItems());
                            _ = try self.checkDdlExpr(using, scope, .{ .allow_column_refs = true, .what = "USING" });
                        }
                    },
                    .set_default => |e| {
                        const scope = try self.scopeFromColumns(name, table_key, columns.constItems());
                        _ = try self.checkDdlExpr(e, scope, .{ .allow_column_refs = false, .what = "DEFAULT" });
                        columns.items()[index.?].has_default = true;
                    },
                    .drop_default => columns.items()[index.?].has_default = false,
                    .set_not_null => columns.items()[index.?].nullable = false,
                    .drop_not_null => columns.items()[index.?].nullable = true,
                }
            },
            .add_constraint => |constraint| {
                const scope = try self.scopeFromColumns(name, table_key, columns.constItems());
                switch (constraint.kind) {
                    .primary_key => |k| {
                        var pk_exists = false;
                        for (columns.constItems()) |c| {
                            if (c.primary_key) pk_exists = true;
                        }
                        if (pk_exists) {
                            try self.fail(constraint.span, .constraint_violation, name, "table has more than one primary key", .{});
                        }
                        for (k.columns.constItems()) |indexed| {
                            switch (indexed.kind) {
                                .column => |col_name| {
                                    const ckey = try self.nameKey(col_name);
                                    var found = false;
                                    for (columns.items()) |*c| {
                                        if (std.mem.eql(u8, c.key, ckey)) {
                                            c.primary_key = true;
                                            if (self.dialect.primary_key_implies_not_null) c.nullable = false;
                                            found = true;
                                        }
                                    }
                                    if (!found) {
                                        try self.fail(col_name.span, .unknown_column, self.nameText(col_name), "no such column: {s}", .{self.nameText(col_name)});
                                        try self.recordResolution(col_name.span, .column, .unresolved, name, "", 0);
                                    } else {
                                        try self.recordResolution(col_name.span, .column, .resolved, name, self.nameText(col_name), 0);
                                    }
                                },
                                .expr => |e| {
                                    try self.fail(e.span, .constraint_violation, name, "expression in primary key", .{});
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
                            for (columns.constItems()) |c| {
                                if (std.mem.eql(u8, c.key, ckey)) found = true;
                            }
                            if (!found) {
                                try self.fail(col_name.span, .unknown_column, self.nameText(col_name), "no such column: {s}", .{self.nameText(col_name)});
                                try self.recordResolution(col_name.span, .column, .unresolved, name, "", 0);
                            } else {
                                try self.recordResolution(col_name.span, .column, .resolved, name, self.nameText(col_name), 0);
                            }
                        }
                        const provisional: Table = .{
                            .name = name,
                            .key = table_key,
                            .columns = columns.constItems(),
                            .without_rowid = table.without_rowid,
                            .strict = table.strict,
                            .is_view = table.is_view,
                        };
                        try self.validateForeignKey(fkc.fk, fkc.columns.len, constraint.span, &provisional);
                    },
                    .empty => {},
                }
            },
            .drop_constraint => {
                try self.noteUnchecked(alter.span, "DROP CONSTRAINT (constraint names are not modeled)");
            },
        }
    }
    return .{
        .name = name,
        .key = table_key,
        .columns = try self.finish(Column, 8, &columns),
        .without_rowid = table.without_rowid,
        .strict = table.strict,
        .is_view = table.is_view,
        .virtual = table.virtual,
        .module = table.module,
    };
}
