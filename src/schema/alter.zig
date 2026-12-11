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
            if (et.len > 0 and textReferencesColumn(et, dropped.key)) references = true;
        }
        if (idx.where_text.len > 0 and textReferencesColumn(idx.where_text, dropped.key)) references = true;
        if (references) {
            try self.fail(span, .constraint_violation, dropped.name, "error in index {s} after drop column: no such column: {s}", .{ idx.name, dropped.name });
            return true;
        }
    }
    for (columns, 0..) |c, i| {
        if (i == drop_index) continue;
        if (c.generated_expr.len > 0 and textReferencesColumn(c.generated_expr, dropped.key)) {
            try self.fail(span, .constraint_violation, dropped.name, "error in table {s} after drop column: no such column: {s}", .{ table.name, dropped.name });
            return true;
        }
    }
    for (table.checks) |chk| {
        if (textReferencesColumn(chk, dropped.key)) {
            try self.fail(span, .constraint_violation, dropped.name, "error in table {s} after drop column: no such column: {s}", .{ table.name, dropped.name });
            return true;
        }
    }
    const identity = try std.fmt.allocPrint(self.alloc, "{s}.{s}", .{ table.key, dropped.key });
    for (self.tables) |*t| {
        for (t.view_refs) |ref| {
            if (std.mem.eql(u8, ref, identity)) {
                try self.fail(span, .constraint_violation, dropped.name, "error in view {s} after drop column: no such column: {s}", .{ t.name, dropped.name });
                return true;
            }
        }
        for (t.fk_refs) |ref| {
            if (std.mem.eql(u8, ref, identity)) {
                try self.fail(span, .constraint_violation, dropped.name, "error in table {s} after drop column: foreign key mismatch", .{t.name});
                return true;
            }
        }
    }
    return false;
}

/// Whether SQL text references a column key as an
/// identifier token (string literals are skipped).
fn textReferencesColumn(text: []const u8, key: []const u8) bool {
    var i: usize = 0;
    while (i < text.len) {
        const c = text[i];
        if (c == '\'') {
            i += 1;
            while (i < text.len) {
                if (text[i] == '\'') {
                    if (i + 1 < text.len and text[i + 1] == '\'') {
                        i += 2;
                        continue;
                    }
                    i += 1;
                    break;
                }
                i += 1;
            }
            continue;
        }
        if (std.ascii.isAlphabetic(c) or c == '_' or c >= 0x80) {
            const start = i;
            while (i < text.len and (std.ascii.isAlphanumeric(text[i]) or text[i] == '_' or text[i] == '$' or text[i] >= 0x80)) i += 1;
            var buf: [256]u8 = undefined;
            const token = text[start..i];
            if (token.len <= buf.len) {
                const lower = std.ascii.lowerString(&buf, token);
                if (std.mem.eql(u8, lower, key)) return true;
            }
            continue;
        }
        i += 1;
    }
    return false;
}

/// Replace identifier tokens equal to `from_key`
/// (case-insensitive) with `to_name`, skipping
/// string literals.
fn renameInText(alloc: std.mem.Allocator, text: []const u8, from_key: []const u8, to_name: []const u8) CheckError![]const u8 {
    var out: SmallVector(u8, 32) = .{};
    var i: usize = 0;
    while (i < text.len) {
        const c = text[i];
        if (c == '\'') {
            const start = i;
            i += 1;
            while (i < text.len) {
                if (text[i] == '\'') {
                    if (i + 1 < text.len and text[i + 1] == '\'') {
                        i += 2;
                        continue;
                    }
                    i += 1;
                    break;
                }
                i += 1;
            }
            for (text[start..i]) |ch| try out.append(alloc, ch);
            continue;
        }
        if (std.ascii.isAlphabetic(c) or c == '_' or c >= 0x80) {
            const start = i;
            while (i < text.len and (std.ascii.isAlphanumeric(text[i]) or text[i] == '_' or text[i] == '$' or text[i] >= 0x80)) i += 1;
            const token = text[start..i];
            var buf: [256]u8 = undefined;
            const matches = token.len <= buf.len and std.mem.eql(u8, std.ascii.lowerString(&buf, token), from_key);
            const replacement = if (matches) to_name else token;
            for (replacement) |ch| try out.append(alloc, ch);
            continue;
        }
        try out.append(alloc, c);
        i += 1;
    }
    return mem.finishSlice(alloc, u8, out.constItems());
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
    var columns: SmallVector(Column, 8) = .{};
    for (table.columns) |c| try columns.append(self.alloc, c);
    const Rename = struct { from: []const u8, to: []const u8, to_name: []const u8 };
    var renames: SmallVector(Rename, 2) = .{};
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
                // SQLITE_MAX_COLUMN (2000) caps ADD COLUMN.
                if (!self.dialect.strict_types and columns.len >= 2000) {
                    try self.fail(add.column.name.span, .constraint_violation, table.name, "too many columns on {s}", .{table.name});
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
                if (try self.dropColumnBlocked(table, columns.constItems(), index.?, drop_col.name.span)) {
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
                    try renames.append(self.alloc, .{ .from = from_key, .to = to_key, .to_name = self.nameText(rename.to) });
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
    // Unique sets follow column drops and renames.
    var uniques: SmallVector([]const []const u8, 2) = .{};
    for (table.uniques) |set| {
        var kept_set: SmallVector([]const u8, 4) = .{};
        var dropped_member = false;
        for (set) |ck| {
            var mapped = ck;
            for (renames.constItems()) |r| {
                if (std.mem.eql(u8, mapped, r.from)) mapped = r.to;
            }
            var still_present = false;
            for (columns.constItems()) |c| {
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
        for (renames.constItems()) |r| {
            text = try renameInText(self.alloc, text, r.from, r.to_name);
        }
        try checks.append(self.alloc, text);
    }
    for (columns.items()) |*c| {
        if (c.generated_expr.len == 0) continue;
        var text = c.generated_expr;
        for (renames.constItems()) |r| {
            text = try renameInText(self.alloc, text, r.from, r.to_name);
        }
        c.generated_expr = text;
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
