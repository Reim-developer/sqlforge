//! Data definition validation and schema derivation from DDL
//! //! statements, shared by the checker and the deriver.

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

pub fn checkDdlExpr(self: anytype, expr: *const Expr, scope: *Scope, rules: DdlExprRules) CheckError!ExprInfo {
    const before = self.diags.len;
    const info = try self.checkExpr(expr, scope, .{ .allow_agg = false, .allow_window = false });
    if (info.has_subquery) {
        try self.fail(expr.span, .constraint_violation, "", "subquery not allowed in {s}", .{rules.what});
    }
    if (!rules.allow_column_refs) {
        // A column reference here is a constraint
        // violation; resolution failures against the
        // table scope would only add noise, so drop
        // unknown-column diagnostics from this expr
        // and report the violation once.
        var saw_ref = info.refs.len > 0;
        var kept: SmallVector(Diagnostic, 4) = .{};
        for (self.diags.constItems()[before..]) |d| {
            if (d.kind == .unknown_column) {
                saw_ref = true;
            } else {
                try kept.append(self.alloc, d);
            }
        }
        if (saw_ref) {
            self.diags.len = before;
            for (kept.constItems()) |d| try self.diags.append(self.alloc, d);
            try self.fail(expr.span, .constraint_violation, "", "column reference not allowed in {s}", .{rules.what});
        }
    }
    return info;
}

pub fn scopeFromColumns(self: anytype, table_name: []const u8, table_key: []const u8, columns: []const Column) CheckError!*Scope {
    var cols: SmallVector(ColInfo, 8) = .{};
    for (columns) |c| {
        try cols.append(self.alloc, .{
            .name = c.name,
            .key = c.key,
            .class = c.class,
            .nullable = c.nullable,
            .generated = c.generated,
            .primary_key = c.primary_key,
            .has_default = c.has_default,
        });
    }
    const scope = try self.newScope(null);
    try scope.bindings.append(self.alloc, self.makeBinding(table_key, table_name, try self.finish(ColInfo, 8, &cols), null));
    return scope;
}

pub fn validateForeignKey(self: anytype, fk: ast.ForeignKey, local_count: usize, span: Span, self_table: ?*const Table) CheckError!void {
    const parts = fk.table.parts.constItems();
    const key = try self.nameKey(parts[parts.len - 1]);
    var target: ?*const Table = self.findTable(key);
    if (target == null and self_table != null and std.mem.eql(u8, self_table.?.key, key)) {
        target = self_table;
    }
    const display = try self.qualifiedText(fk.table);
    if (target == null) {
        if (self.dialect.strict_types) {
            try self.fail(span, .unknown_table, display, "no such table: {s}", .{display});
        } else {
            try self.noteUnchecked(span, "foreign key target table");
        }
        return;
    }
    const t = target.?;
    if (fk.columns.len > 0) {
        if (fk.columns.len != local_count) {
            try self.fail(span, .arity_mismatch, display, "foreign key has {d} local columns but references {d}", .{ local_count, fk.columns.len });
        }
        for (fk.columns.constItems()) |col_name| {
            const ckey = try self.nameKey(col_name);
            if (t.column(ckey) == null) {
                try self.fail(col_name.span, .unknown_column, self.nameText(col_name), "no such column: {s}", .{self.nameText(col_name)});
            }
        }
    } else {
        var pk_count: usize = 0;
        for (t.columns) |c| {
            if (c.primary_key) pk_count += 1;
        }
        if (pk_count != local_count) {
            try self.fail(span, .arity_mismatch, display, "foreign key has {d} local columns but the target primary key has {d}", .{ local_count, pk_count });
        }
    }
}

pub fn deriveCreateTable(self: anytype, ct: *const ast.CreateTable) CheckError!?Table {
    const parts = ct.name.parts.constItems();
    const display = self.nameText(parts[parts.len - 1]);
    const key = try self.nameKey(parts[parts.len - 1]);
    if (parts.len == 2) {
        const schema_key = try self.nameKey(parts[0]);
        if (!self.dialect.isKnownSchema(schema_key)) {
            try self.fail(ct.name.span, .unknown_schema, display, "no such schema: {s}", .{self.nameText(parts[0])});
            return null;
        }
    } else if (parts.len >= 3) {
        try self.noteUnchecked(ct.name.span, "three-part table name");
    }
    if (self.findTable(key) != null) {
        if (ct.if_not_exists) {
            try self.noteUnchecked(ct.span, "CREATE TABLE IF NOT EXISTS on an existing table");
            return null;
        }
        try self.fail(ct.name.span, .duplicate_table, display, "table already exists: {s}", .{display});
        return null;
    }
    if (ct.temp) {
        try self.noteUnchecked(ct.span, "temporary table");
    }
    if (ct.as_query) |query| {
        const outcome = try self.checkQuery(query, null);
        var columns: SmallVector(Column, 8) = .{};
        if (ct.as_columns.len > 0 and ct.as_columns.len != outcome.cols.len) {
            try self.fail(ct.span, .arity_mismatch, display, "column name list has {d} names for {d} columns", .{ ct.as_columns.len, outcome.cols.len });
        }
        for (outcome.cols, 0..) |rc, i| {
            var name = rc.name;
            var ckey = try self.rawKey(rc.name);
            if (i < ct.as_columns.len) {
                name = self.nameText(ct.as_columns.constItems()[i]);
                ckey = try self.nameKey(ct.as_columns.constItems()[i]);
            }
            try columns.append(self.alloc, .{
                .name = name,
                .key = ckey,
                .class = rc.class,
                .nullable = rc.nullable,
            });
        }
        return .{
            .name = display,
            .key = key,
            .columns = try self.finish(Column, 8, &columns),
            .without_rowid = ct.without_rowid,
            .strict = ct.strict,
        };
    }

    var columns: SmallVector(Column, 8) = .{};
    var pk_defined = false;
    // Pass 1: names, types, simple constraint flags.
    for (ct.columns.constItems()) |def| {
        const col = try self.columnFromDefPass1(def, ct.strict, &columns);
        if (col.primary_key) {
            if (pk_defined) {
                try self.fail(def.span, .constraint_violation, col.name, "table has more than one primary key", .{});
            }
            pk_defined = true;
        }
        try columns.append(self.alloc, col);
    }
    // Table constraints: primary keys first so pass 2
    // sees final PK flags.
    for (ct.constraints.constItems()) |constraint| {
        switch (constraint.kind) {
            .primary_key => |k| {
                if (pk_defined) {
                    try self.fail(constraint.span, .constraint_violation, display, "table has more than one primary key", .{});
                }
                pk_defined = true;
                for (k.columns.constItems()) |indexed| {
                    switch (indexed.kind) {
                        .column => |name| {
                            const ckey = try self.nameKey(name);
                            var found = false;
                            for (columns.items()) |*c| {
                                if (std.mem.eql(u8, c.key, ckey)) {
                                    c.primary_key = true;
                                    found = true;
                                }
                            }
                            if (!found) {
                                try self.fail(name.span, .unknown_column, self.nameText(name), "no such column: {s}", .{self.nameText(name)});
                            }
                        },
                        .expr => |e| {
                            try self.fail(e.span, .constraint_violation, display, "expression in primary key", .{});
                        },
                    }
                }
            },
            else => {},
        }
    }
    // PK nullability.
    const provisional: Table = .{
        .name = display,
        .key = key,
        .columns = columns.constItems(),
        .without_rowid = ct.without_rowid,
        .strict = ct.strict,
    };
    for (columns.items()) |*c| {
        if (!c.primary_key) continue;
        if (self.dialect.primary_key_implies_not_null or ct.strict or ct.without_rowid) {
            c.nullable = false;
        } else if (provisional.hasIntegerPrimaryKey() and c.class == .integer) {
            c.nullable = false;
        }
    }
    if (ct.without_rowid and !pk_defined) {
        try self.fail(ct.span, .constraint_violation, display, "PRIMARY KEY missing on WITHOUT ROWID table: {s}", .{display});
    }
    if (columns.len > 0) {
        var has_stored_column = false;
        for (columns.constItems()) |c| {
            if (!c.generated) has_stored_column = true;
        }
        if (!has_stored_column) {
            try self.fail(ct.span, .constraint_violation, display, "table must have at least one non-generated column: {s}", .{display});
        }
    }
    // Pass 2: expression-bearing constraints.
    const scope = try self.scopeFromColumns(display, key, columns.constItems());
    for (ct.columns.constItems(), 0..) |def, ci| {
        try self.validateColumnDefExprs(def, ci, columns.items(), scope, &provisional);
    }
    for (ct.constraints.constItems()) |constraint| {
        switch (constraint.kind) {
            .primary_key => {},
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
                    }
                }
                try self.validateForeignKey(fkc.fk, fkc.columns.len, constraint.span, &provisional);
            },
        }
    }
    return .{
        .name = display,
        .key = key,
        .columns = try self.finish(Column, 8, &columns),
        .without_rowid = ct.without_rowid,
        .strict = ct.strict,
    };
}

pub fn columnFromDefPass1(self: anytype, def: ast.ColumnDef, strict_table: bool, existing: *SmallVector(Column, 8)) CheckError!Column {
    const display = self.nameText(def.name);
    const key = try self.nameKey(def.name);
    for (existing.constItems()) |c| {
        if (std.mem.eql(u8, c.key, key)) {
            try self.fail(def.name.span, .duplicate_column, display, "duplicate column name: {s}", .{display});
        }
    }
    var declared: []const u8 = "";
    var class: TypeClass = .any;
    if (def.type_name) |ty| {
        declared = try self.typeNameText(ty);
        class = try self.typeNameClass(ty);
        if (strict_table and !self.dialect.strict_types) {
            const ok = std.mem.eql(u8, declared, "int") or
                std.mem.eql(u8, declared, "integer") or
                std.mem.eql(u8, declared, "real") or
                std.mem.eql(u8, declared, "text") or
                std.mem.eql(u8, declared, "blob") or
                std.mem.eql(u8, declared, "any");
            if (!ok) {
                try self.fail(ty.span, .constraint_violation, declared, "unknown datatype for STRICT table: {s}", .{declared});
            }
        }
    } else if (self.dialect.strict_types) {
        try self.fail(def.name.span, .unknown_type, display, "column has no type: {s}", .{display});
    }
    var col: Column = .{
        .name = display,
        .key = key,
        .declared = declared,
        .class = class,
    };
    for (def.constraints.constItems()) |constraint| {
        switch (constraint.kind) {
            .primary_key => |pk| {
                col.primary_key = true;
                if (pk.autoincrement and class != .integer) {
                    try self.fail(constraint.span, .constraint_violation, display, "AUTOINCREMENT requires INTEGER PRIMARY KEY: {s}", .{display});
                }
            },
            .not_null => col.nullable = false,
            .null_ => col.nullable = true,
            .unique => {},
            .check => {},
            .default => col.has_default = true,
            .references => {},
            .collate => |cname| {
                if (!self.dialect.strict_types) {
                    const text = self.nameText(cname);
                    const known = std.ascii.eqlIgnoreCase(text, "binary") or
                        std.ascii.eqlIgnoreCase(text, "nocase") or
                        std.ascii.eqlIgnoreCase(text, "rtrim");
                    if (!known) {
                        try self.fail(constraint.span, .constraint_violation, text, "no such collation sequence: {s}", .{text});
                    }
                } else {
                    try self.noteUnchecked(constraint.span, "collation name");
                }
            },
            .generated => |g| {
                col.generated = true;
                switch (g) {
                    .identity_always, .identity_by_default => col.has_default = true,
                    .stored, .virtual => {},
                }
            },
            // Enforcement timing is not modeled.
            .deferrable => {},
        }
    }
    return col;
}

pub fn validateColumnDefExprs(self: anytype, def: ast.ColumnDef, col_index: usize, columns: []Column, scope: *Scope, self_table: *const Table) CheckError!void {
    for (def.constraints.constItems()) |constraint| {
        switch (constraint.kind) {
            .check => |e| {
                _ = try self.checkDdlExpr(e, scope, .{ .allow_column_refs = true, .what = "CHECK constraint" });
            },
            .default => |e| {
                const info = try self.checkDdlExpr(e, scope, .{ .allow_column_refs = false, .what = "DEFAULT" });
                const target: ColInfo = .{
                    .name = columns[col_index].name,
                    .key = columns[col_index].key,
                    .class = columns[col_index].class,
                    .nullable = true, // DEFAULT NULL on NOT NULL fails at insert, not create
                };
                try self.checkAssignable(e.span, &target, info, self_table.strict);
            },
            .references => |fk| {
                try self.validateForeignKey(fk, 1, constraint.span, self_table);
            },
            .generated => |g| {
                const gen_expr: ?*const Expr = switch (g) {
                    .stored => |e| e,
                    .virtual => |e| e,
                    .identity_always, .identity_by_default => null,
                };
                if (gen_expr) |e| {
                    const info = try self.checkDdlExpr(e, scope, .{ .allow_column_refs = true, .what = "generated column" });
                    for (info.refs.constItems()) |ref| {
                        if (ref.resolved.col_index == col_index) {
                            try self.fail(e.span, .constraint_violation, columns[col_index].name, "generated column references itself: {s}", .{columns[col_index].name});
                        } else if (self.dialect.strict_types and ref.resolved.col_index < columns.len and columns[ref.resolved.col_index].generated) {
                            try self.fail(e.span, .constraint_violation, columns[col_index].name, "generated column references another generated column: {s}", .{columns[col_index].name});
                        }
                    }
                    if (def.type_name == null) {
                        columns[col_index].class = info.class;
                    }
                }
            },
            else => {},
        }
    }
}

pub fn deriveCreateView(self: anytype, cv: *const ast.CreateView) CheckError!?Table {
    const parts = cv.name.parts.constItems();
    const display = self.nameText(parts[parts.len - 1]);
    const key = try self.nameKey(parts[parts.len - 1]);
    if (self.findTable(key) != null) {
        if (cv.if_not_exists) {
            try self.noteUnchecked(cv.span, "CREATE VIEW IF NOT EXISTS on an existing relation");
            return null;
        }
        try self.fail(cv.name.span, .duplicate_table, display, "relation already exists: {s}", .{display});
        return null;
    }
    const outcome = try self.checkQuery(cv.query, null);
    if (cv.columns.len > 0 and cv.columns.len != outcome.cols.len) {
        try self.fail(cv.span, .arity_mismatch, display, "view column list has {d} names for {d} columns", .{ cv.columns.len, outcome.cols.len });
    }
    var columns: SmallVector(Column, 8) = .{};
    for (outcome.cols, 0..) |rc, i| {
        var name = rc.name;
        var ckey = try self.rawKey(rc.name);
        if (i < cv.columns.len) {
            name = self.nameText(cv.columns.constItems()[i]);
            ckey = try self.nameKey(cv.columns.constItems()[i]);
        }
        for (columns.constItems()) |c| {
            if (std.mem.eql(u8, c.key, ckey)) {
                try self.fail(cv.span, .duplicate_column, name, "duplicate column name: {s}", .{name});
            }
        }
        try columns.append(self.alloc, .{
            .name = name,
            .key = ckey,
            .class = rc.class,
            .nullable = rc.nullable,
        });
    }
    return .{
        .name = display,
        .key = key,
        .columns = try self.finish(Column, 8, &columns),
        .is_view = true,
    };
}

/// Derive the table shape of a CREATE VIRTUAL TABLE. The
/// columns are defined by the module and cannot be derived
/// from the statement in general, so the table registers
/// with no modeled columns and `virtual` set; column
/// references against it resolve as unchecked.
pub fn deriveCreateVirtualTable(self: anytype, vt: *const ast.CreateVirtualTable) CheckError!?Table {
    const parts = vt.name.parts.constItems();
    const display = self.nameText(parts[parts.len - 1]);
    const key = try self.nameKey(parts[parts.len - 1]);
    if (parts.len == 2) {
        const schema_key = try self.nameKey(parts[0]);
        if (!self.dialect.isKnownSchema(schema_key)) {
            try self.fail(vt.name.span, .unknown_schema, display, "no such schema: {s}", .{self.nameText(parts[0])});
            return null;
        }
    } else if (parts.len >= 3) {
        try self.noteUnchecked(vt.name.span, "three-part table name");
    }
    if (self.findTable(key) != null) {
        if (vt.if_not_exists) {
            try self.noteUnchecked(vt.span, "CREATE VIRTUAL TABLE IF NOT EXISTS on an existing relation");
            return null;
        }
        try self.fail(vt.name.span, .duplicate_table, display, "relation already exists: {s}", .{display});
        return null;
    }
    try self.noteUnchecked(vt.span, "virtual table columns are defined by the module");
    return .{
        .name = display,
        .key = key,
        .columns = &.{},
        .virtual = true,
        .module = self.nameText(vt.module),
    };
}

pub fn checkCreateIndex(self: anytype, ci: *const ast.CreateIndex) CheckError!void {
    const table = try self.resolveTable(ci.table) orelse return;
    if (table.is_view) {
        try self.fail(ci.span, .constraint_violation, table.name, "cannot create index on view: {s}", .{table.name});
        return;
    }
    if (table.virtual) {
        try self.fail(ci.span, .constraint_violation, table.name, "virtual tables may not be indexed: {s}", .{table.name});
        return;
    }
    if (ci.method != null) {
        try self.noteUnchecked(ci.span, "index method");
    }
    try self.noteUnchecked(ci.span, "index name uniqueness");
    const scope = try self.tableScope(table, table.key, table.name);
    for (ci.columns.constItems()) |indexed| {
        try self.checkIndexedColumn(indexed, scope);
    }
    for (ci.include.constItems()) |col_name| {
        const key = try self.nameKey(col_name);
        if (table.column(key) == null) {
            try self.fail(col_name.span, .unknown_column, self.nameText(col_name), "no such column: {s}", .{self.nameText(col_name)});
        }
    }
    if (ci.where) |where| {
        const info = try self.checkDdlExpr(where, scope, .{ .allow_column_refs = true, .what = "index predicate" });
        try self.checkBooleanOperand(where.span, info, "index predicate");
    }
}

pub fn checkCreateTrigger(self: anytype, ct: *const ast.CreateTrigger) CheckError!void {
    const table = try self.resolveTable(ct.table) orelse return;
    if (table.virtual) {
        try self.fail(ct.span, .constraint_violation, table.name, "cannot create triggers on virtual tables: {s}", .{table.name});
        return;
    }
    for (ct.events.constItems()) |event| {
        switch (event) {
            .update => |cols| {
                for (cols.constItems()) |col_name| {
                    const key = try self.nameKey(col_name);
                    if (table.column(key) == null) {
                        try self.fail(col_name.span, .unknown_column, self.nameText(col_name), "no such column: {s}", .{self.nameText(col_name)});
                    }
                }
            },
            else => {},
        }
    }
    if (ct.when) |when| {
        const scope = try self.newScope(null);
        const cols = try self.tableCols(table);
        try scope.bindings.append(self.alloc, self.makeBinding(try self.rawKey("old"), "old", cols, table));
        try scope.bindings.append(self.alloc, self.makeBinding(try self.rawKey("new"), "new", cols, table));
        const info = try self.checkDdlExpr(when, scope, .{ .allow_column_refs = true, .what = "trigger WHEN" });
        try self.checkBooleanOperand(when.span, info, "WHEN");
    }
    switch (ct.body) {
        .statements => try self.noteUnchecked(ct.span, "trigger body"),
        .execute => try self.noteUnchecked(ct.span, "trigger procedure"),
    }
    try self.noteUnchecked(ct.span, "trigger name uniqueness");
}

pub fn checkDrop(self: anytype, drop: *const ast.Drop) CheckError!void {
    switch (drop.kind) {
        .table, .view => {
            for (drop.names.constItems()) |qn| {
                const parts = qn.parts.constItems();
                const key = try self.nameKey(parts[parts.len - 1]);
                const display = try self.qualifiedText(qn);
                const table = self.findTable(key) orelse {
                    if (!drop.if_exists) {
                        try self.fail(qn.span, .unknown_table, display, "no such table: {s}", .{display});
                    }
                    continue;
                };
                if (drop.kind == .table and table.is_view) {
                    try self.fail(qn.span, .constraint_violation, display, "cannot DROP TABLE a view (use DROP VIEW): {s}", .{display});
                }
                if (drop.kind == .view and !table.is_view) {
                    try self.fail(qn.span, .constraint_violation, display, "cannot DROP VIEW a table (use DROP TABLE): {s}", .{display});
                }
            }
            if (drop.behavior == .cascade) {
                try self.noteUnchecked(drop.span, "CASCADE dependent objects");
            }
        },
        .index, .trigger => {
            try self.noteUnchecked(drop.span, "DROP INDEX/TRIGGER (indexes and triggers are not modeled)");
        },
    }
}

pub fn applyAlter(self: anytype, alter: *const ast.AlterTable) CheckError!?Table {
    const parts = alter.name.parts.constItems();
    const key = try self.nameKey(parts[parts.len - 1]);
    const table = self.findTable(key) orelse {
        if (!alter.if_exists) {
            const display = try self.qualifiedText(alter.name);
            try self.fail(alter.name.span, .unknown_table, display, "no such table: {s}", .{display});
        }
        return null;
    };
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
                    }
                    continue;
                }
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
                } else {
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
                    continue;
                }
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

pub fn tableResultColumns(self: anytype, table: Table) CheckError![]const ResultColumn {
    var out: SmallVector(ResultColumn, 8) = .{};
    for (table.columns) |c| {
        try out.append(self.alloc, .{ .name = c.name, .class = c.class, .nullable = c.nullable });
    }
    return self.finish(ResultColumn, 8, &out);
}

pub fn checkStatementKind(self: anytype, stmt: *const Statement) CheckError![]const ResultColumn {
    switch (stmt.kind) {
        .query => |q| {
            self.statement_kind = .query;
            const outcome = try self.checkQuery(q, null);
            return outcome.cols;
        },
        .insert => |*ins| {
            self.statement_kind = .insert;
            return self.checkInsert(ins);
        },
        .update => |*upd| {
            self.statement_kind = .update;
            return self.checkUpdate(upd);
        },
        .delete => |*del| {
            self.statement_kind = .delete;
            return self.checkDelete(del);
        },
        .create_table => |*ct| {
            self.statement_kind = .ddl;
            if (try self.deriveCreateTable(ct)) |table| {
                return self.tableResultColumns(table);
            }
            return &.{};
        },
        .create_view => |*cv| {
            self.statement_kind = .ddl;
            if (try self.deriveCreateView(cv)) |table| {
                return self.tableResultColumns(table);
            }
            return &.{};
        },
        .create_virtual_table => |*vt| {
            self.statement_kind = .ddl;
            _ = try self.deriveCreateVirtualTable(vt);
            return &.{};
        },
        .create_index => |*ci| {
            self.statement_kind = .ddl;
            try self.checkCreateIndex(ci);
            return &.{};
        },
        .create_trigger => |*ct| {
            self.statement_kind = .ddl;
            try self.checkCreateTrigger(ct);
            return &.{};
        },
        .drop => |*drop| {
            self.statement_kind = .ddl;
            try self.checkDrop(drop);
            return &.{};
        },
        .alter_table => |*alter| {
            self.statement_kind = .ddl;
            _ = try self.applyAlter(alter);
            return &.{};
        },
        .explain => |*explain| {
            return self.checkStatementKind(explain.statement);
        },
        .pragma => {
            self.statement_kind = .other;
            try self.noteUnchecked(stmt.span, "PRAGMA");
            return &.{};
        },
        .analyze => |a| {
            self.statement_kind = .other;
            if (a.name) |qn| {
                _ = try self.resolveTable(qn);
            }
            return &.{};
        },
        .reindex => |r| {
            self.statement_kind = .other;
            if (r.name) |qn| {
                const parts = qn.parts.constItems();
                const key = try self.nameKey(parts[parts.len - 1]);
                if (self.findTable(key) == null) {
                    try self.noteUnchecked(stmt.span, "REINDEX target (indexes are not modeled)");
                }
            }
            return &.{};
        },
        .attach => |a| {
            self.statement_kind = .other;
            const scope = try self.newScope(null);
            _ = try self.checkExpr(a.expr, scope, .{ .allow_agg = false, .allow_window = false });
            if (a.key) |key_expr| {
                _ = try self.checkExpr(key_expr, scope, .{ .allow_agg = false, .allow_window = false });
            }
            return &.{};
        },
        .vacuum => |v| {
            self.statement_kind = .other;
            if (v.into) |into| {
                const scope = try self.newScope(null);
                _ = try self.checkExpr(into, scope, .{ .allow_agg = false, .allow_window = false });
            }
            return &.{};
        },
        .begin, .commit, .rollback, .savepoint, .release, .detach => {
            self.statement_kind = .other;
            return &.{};
        },
    }
}

pub fn checkIndexedColumn(self: anytype, indexed: ast.IndexedColumn, scope: *Scope) CheckError!void {
    switch (indexed.kind) {
        .column => |name| {
            const key = try self.nameKey(name);
            switch (try self.lookupUnqualified(scope, key)) {
                .found => {},
                .ambiguous => try self.fail(name.span, .ambiguous_column, self.nameText(name), "ambiguous column name: {s}", .{self.nameText(name)}),
                else => try self.fail(name.span, .unknown_column, self.nameText(name), "no such column: {s}", .{self.nameText(name)}),
            }
        },
        .expr => |e| {
            _ = try self.checkExpr(e, scope, .{ .allow_agg = false, .allow_window = false });
        },
    }
    if (indexed.opclass != null) {
        try self.noteUnchecked(indexed.span, "operator class");
    }
}
