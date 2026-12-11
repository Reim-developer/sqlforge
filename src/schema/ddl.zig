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
        var dropped: SmallVector(Span, 4) = .{};
        for (self.diags.constItems()[before..]) |d| {
            if (d.kind == .unknown_column) {
                saw_ref = true;
                try dropped.append(self.alloc, d.span);
            } else {
                try kept.append(self.alloc, d);
            }
        }
        if (saw_ref) {
            self.diags.len = before;
            for (kept.constItems()) |d| try self.diags.append(self.alloc, d);
            // Resolution records for dropped diagnostics
            // drop with them, so the log stays in
            // agreement with the reported diagnostics.
            if (self.resolution_log) |log| {
                var kept_res: SmallVector(@TypeOf(log.constItems()[0]), 8) = .{};
                for (log.constItems()) |r| {
                    var is_dropped = false;
                    for (dropped.constItems()) |ds| {
                        if (r.span.start == ds.start and r.span.len == ds.len) is_dropped = true;
                    }
                    if (!is_dropped) try kept_res.append(self.alloc, r);
                }
                log.len = 0;
                for (kept_res.constItems()) |r| try log.append(self.alloc, r);
            }
            try self.fail(expr.span, .constraint_violation, "", "column reference not allowed in {s}", .{rules.what});
        }
    }
    return info;
}

/// Reject non-deterministic function calls and
/// CURRENT_* literals in an expression SQLite requires
/// to be deterministic (generated columns, partial
/// index predicates). Determinism is a prepare-time
/// rejection in SQLite, unlike affinity typing.
pub fn checkDeterministic(self: anytype, expr: *const Expr, what: []const u8) CheckError!void {
    if (self.dialect.strict_types) return;
    const CtxT = @TypeOf(self.*);
    const Visitor = struct {
        ctx: *CtxT,
        what: []const u8,
        failed: bool = false,

        fn visit(v: *@This(), node: *const Expr) void {
            if (v.failed) return;
            switch (node.kind) {
                .literal => |lit| {
                    switch (lit) {
                        .current_date, .current_time, .current_timestamp => {
                            v.ctx.fail(node.span, .constraint_violation, "", "non-deterministic functions prohibited in {s}", .{v.what}) catch {};
                            v.failed = true;
                        },
                        else => {},
                    }
                },
                .function_call => |*call| {
                    const parts = call.name.parts.constItems();
                    const name = v.ctx.nameText(parts[parts.len - 1]);
                    var buf: [64]u8 = undefined;
                    const lower = std.ascii.lowerString(&buf, name);
                    const nondet = std.mem.eql(u8, lower, "random") or
                        std.mem.eql(u8, lower, "randomblob") or
                        std.mem.eql(u8, lower, "changes") or
                        std.mem.eql(u8, lower, "last_insert_rowid") or
                        std.mem.eql(u8, lower, "total_changes") or
                        std.mem.eql(u8, lower, "load_extension");
                    // Date/time functions are deterministic
                    // for this rule in SQLite (date('now')
                    // is accepted in generated columns);
                    // only the CURRENT_* literals and the
                    // functions above are prohibited.
                    if (nondet) {
                        v.ctx.fail(node.span, .constraint_violation, name, "non-deterministic functions prohibited in {s}", .{v.what}) catch {};
                        v.failed = true;
                    }
                },
                else => {},
            }
        }
    };
    var visitor = Visitor{ .ctx = self, .what = what };
    ast.walk.walkNodes(Expr, Expr, expr, &visitor, Visitor.visit);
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
            try self.recordResolution(fk.table.span, .table, .unresolved, "", "", 0);
        } else {
            try self.noteUnchecked(span, "foreign key target table");
            try self.recordResolution(fk.table.span, .table, .unchecked, "", "", 0);
        }
        return;
    }
    const t = target.?;
    try self.recordResolution(fk.table.span, .table, .resolved, t.name, "", 0);
    if (fk.columns.len > 0) {
        if (fk.columns.len != local_count) {
            try self.fail(span, .arity_mismatch, display, "foreign key has {d} local columns but references {d}", .{ local_count, fk.columns.len });
        }
        for (fk.columns.constItems()) |col_name| {
            const ckey = try self.nameKey(col_name);
            if (t.column(ckey)) |col| {
                try self.recordResolution(col_name.span, .column, .resolved, t.name, col.name, 0);
            } else if (self.dialect.strict_types) {
                try self.fail(col_name.span, .unknown_column, self.nameText(col_name), "no such column: {s}", .{self.nameText(col_name)});
                try self.recordResolution(col_name.span, .column, .unresolved, t.name, "", 0);
            } else {
                // SQLite defers foreign-key target
                // validation to DML execution (a missing
                // target column is a "foreign key
                // mismatch" at insert time, accepted at
                // CREATE), so the reference is unchecked.
                try self.noteUnchecked(col_name.span, "foreign key target column");
                try self.recordResolution(col_name.span, .column, .unchecked, t.name, "", 0);
            }
        }
    } else if (self.dialect.strict_types) {
        var pk_count: usize = 0;
        for (t.columns) |c| {
            if (c.primary_key) pk_count += 1;
        }
        if (pk_count != local_count) {
            try self.fail(span, .arity_mismatch, display, "foreign key has {d} local columns but the target primary key has {d}", .{ local_count, pk_count });
        }
    } else {
        // Without a target column list SQLite defers
        // the primary-key arity match to DML execution
        // as well.
        var pk_count: usize = 0;
        for (t.columns) |c| {
            if (c.primary_key) pk_count += 1;
        }
        if (pk_count != local_count) {
            try self.noteUnchecked(span, "foreign key primary-key arity");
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
            try self.recordResolution(parts[0].span, .schema, .unresolved, "", "", 0);
            return null;
        }
        try self.recordResolution(parts[0].span, .schema, .resolved, self.nameText(parts[0]), "", 0);
    } else if (parts.len >= 3) {
        try self.noteUnchecked(ct.name.span, "three-part table name");
        try self.recordResolution(parts[0].span, .schema, .unchecked, "", "", 0);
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
                                try self.recordResolution(name.span, .column, .unresolved, display, "", 0);
                            } else {
                                try self.recordResolution(name.span, .column, .resolved, display, self.nameText(name), 0);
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
            .primary_key, .empty => {},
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
                        try self.recordResolution(col_name.span, .column, .unresolved, display, "", 0);
                    } else {
                        try self.recordResolution(col_name.span, .column, .resolved, display, self.nameText(col_name), 0);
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
    } else if (strict_table) {
        try self.fail(def.name.span, .constraint_violation, display, "missing datatype: {s}", .{display});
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
            .unique, .empty => {},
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
                        try self.recordResolution(cname.span, .collation, .unresolved, "", "", 0);
                    } else {
                        try self.recordResolution(cname.span, .collation, .resolved, text, "", 0);
                    }
                } else {
                    try self.noteUnchecked(constraint.span, "collation name");
                    try self.recordResolution(cname.span, .collation, .unchecked, "", "", 0);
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
                // DEFAULT values are not type-checked
                // against the column: affinity (and, in
                // STRICT tables, datatype enforcement)
                // applies at execution, not at CREATE.
                _ = try self.checkDdlExpr(e, scope, .{ .allow_column_refs = false, .what = "DEFAULT" });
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
                    // Self-references and references to
                    // other generated columns are accepted
                    // at CREATE; loop detection is an
                    // execution-time failure in SQLite.
                    try self.checkDeterministic(e, "generated columns");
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
            try self.recordResolution(parts[0].span, .schema, .unresolved, "", "", 0);
            return null;
        }
        try self.recordResolution(parts[0].span, .schema, .resolved, self.nameText(parts[0]), "", 0);
    } else if (parts.len >= 3) {
        try self.noteUnchecked(vt.name.span, "three-part table name");
        try self.recordResolution(parts[0].span, .schema, .unchecked, "", "", 0);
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
        if (table.column(key)) |col| {
            try self.recordResolution(col_name.span, .column, .resolved, table.name, col.name, 0);
        } else {
            try self.fail(col_name.span, .unknown_column, self.nameText(col_name), "no such column: {s}", .{self.nameText(col_name)});
            try self.recordResolution(col_name.span, .column, .unresolved, table.name, "", 0);
        }
    }
    if (ci.where) |where| {
        const info = try self.checkDdlExpr(where, scope, .{ .allow_column_refs = true, .what = "index predicate" });
        try self.checkBooleanOperand(where.span, info, "index predicate");
        try self.checkDeterministic(where, "partial index WHERE clauses");
    }
}

pub fn checkCreateTrigger(self: anytype, ct: *const ast.CreateTrigger) CheckError!void {
    const table = try self.resolveTable(ct.table) orelse return;
    if (table.virtual) {
        try self.fail(ct.span, .constraint_violation, table.name, "cannot create triggers on virtual tables: {s}", .{table.name});
        return;
    }
    if (table.is_view and ct.timing != .instead_of) {
        const timing_name: []const u8 = switch (ct.timing) {
            .before => "BEFORE",
            .after => "AFTER",
            .instead_of => "INSTEAD OF",
        };
        try self.fail(ct.span, .constraint_violation, table.name, "cannot create {s} trigger on view: {s}", .{ timing_name, table.name });
        return;
    }
    if (!table.is_view and ct.timing == .instead_of) {
        try self.fail(ct.span, .constraint_violation, table.name, "cannot create INSTEAD OF trigger on table: {s}", .{table.name});
        return;
    }
    // SQLite defers UPDATE OF column validation and
    // WHEN expression resolution to trigger execution:
    // both are accepted at CREATE even when they name
    // columns that do not exist. They are reported
    // unchecked, never rejected.
    for (ct.events.constItems()) |event| {
        switch (event) {
            .update => |cols| {
                for (cols.constItems()) |col_name| {
                    const key = try self.nameKey(col_name);
                    if (table.column(key)) |col| {
                        try self.recordResolution(col_name.span, .column, .resolved, table.name, col.name, 0);
                    } else {
                        try self.noteUnchecked(col_name.span, "trigger UPDATE OF column");
                        try self.recordResolution(col_name.span, .column, .unchecked, table.name, "", 0);
                    }
                }
            },
            else => {},
        }
    }
    if (ct.when != null) {
        try self.noteUnchecked(ct.span, "trigger WHEN");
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
                        try self.recordResolution(qn.span, .table, .unresolved, "", "", 0);
                    } else {
                        try self.recordResolution(qn.span, .table, .unchecked, "", "", 0);
                    }
                    continue;
                };
                try self.recordResolution(qn.span, .table, .resolved, table.name, "", 0);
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
                .found => |r| try self.recordResolution(name.span, .column, .resolved, r.binding_display, r.display, r.binding_id),
                .ambiguous => {
                    try self.fail(name.span, .ambiguous_column, self.nameText(name), "ambiguous column name: {s}", .{self.nameText(name)});
                    try self.recordResolution(name.span, .column, .ambiguous, "", "", 0);
                },
                .unknown_binding, .not_found => {
                    try self.fail(name.span, .unknown_column, self.nameText(name), "no such column: {s}", .{self.nameText(name)});
                    try self.recordResolution(name.span, .column, .unresolved, "", "", 0);
                },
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
