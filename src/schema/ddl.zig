//! Data definition validation and schema derivation from DDL
//! //! statements, shared by the checker and the deriver.

const std = @import("std");
const ast = @import("ast");
const span_mod = @import("span");
const mem = @import("mem");
const model = @import("model.zig");
const check = @import("check.zig");
const builtins_mod = @import("builtins.zig");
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
            self.rewriteResolutionLog(dropped.constItems());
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

        pub const Error = CheckError;

        pub fn visit(
            comptime T: type,
            comptime P: type,
            comptime U: type,
            v: *@This(),
            node: *const T,
            parent: ?*const P,
            comptime field: ?[]const u8,
            comptime variant: ?[]const u8,
        ) Error!ast.walk.WalkAction {
            _ = U;
            _ = parent;
            _ = field;
            _ = variant;
            if (T != Expr) return .descend;
            switch (node.kind) {
                .literal => |lit| {
                    switch (lit) {
                        .current_date, .current_time, .current_timestamp => {
                            try v.ctx.fail(node.span, .constraint_violation, "", "non-deterministic functions prohibited in {s}", .{v.what});
                        },
                        else => {},
                    }
                },
                .function_call => |*call| {
                    const parts = call.name.parts.constItems();
                    const name = v.ctx.nameText(parts[parts.len - 1]);
                    // Determinism comes from the builtin
                    // table (builtins.zig): one source,
                    // consulted for every call. Unknown
                    // functions are rejected elsewhere
                    // as unknown, never guessed here.
                    const nondet = if (builtins_mod.lookupBuiltinFolded(name, v.ctx.dialect)) |b| !b.deterministic else false;
                    // Date/time functions are deterministic
                    // for this rule in SQLite (date('now')
                    // is accepted in generated columns);
                    // only the CURRENT_* literals and
                    // nondeterministic builtins are
                    // prohibited.
                    if (nondet) {
                        try v.ctx.fail(node.span, .constraint_violation, name, "non-deterministic functions prohibited in {s}", .{v.what});
                    }
                },
                else => {},
            }
            return .descend;
        }
    };
    var visitor = Visitor{ .ctx = self, .what = what };
    try ast.walk.walkCtx(expr, &visitor);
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
    if (ct.temp and parts.len == 2) {
        try self.fail(ct.name.span, .constraint_violation, display, "temporary table name must be unqualified", .{});
        return null;
    }
    const temp_ns = ct.temp or (parts.len == 2 and std.mem.eql(u8, try self.nameKey(parts[0]), "temp"));
    if (self.findTableIn(key, temp_ns) != null) {
        if (ct.if_not_exists) {
            try self.noteUnchecked(ct.span, "CREATE TABLE IF NOT EXISTS on an existing table");
            return null;
        }
        try self.fail(ct.name.span, .duplicate_table, display, "table already exists: {s}", .{display});
        return null;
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
                for (columns.constItems()) |c| {
                    if (std.mem.eql(u8, c.key, ckey)) {
                        try self.fail(ct.span, .duplicate_column, name, "duplicate column name: {s}", .{name});
                    }
                }
            } else {
                // SQLite renames duplicate result
                // columns of a CTAS with :1, :2, ...
                // suffixes.
                var suffix: usize = 1;
                while (true) {
                    var dup = false;
                    for (columns.constItems()) |c| {
                        if (std.mem.eql(u8, c.key, ckey)) dup = true;
                    }
                    if (!dup) break;
                    name = try std.fmt.allocPrint(self.alloc, "{s}:{d}", .{ rc.name, suffix });
                    ckey = try self.rawKey(name);
                    suffix += 1;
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
            .without_rowid = ct.without_rowid,
            .strict = ct.strict,
            .temp = temp_ns,
        };
    }

    // SQLITE_MAX_COLUMN (2000): a table holds at most
    // 2000 columns, generated columns included.
    if (!self.dialect.strict_types and ct.columns.len > 2000) {
        try self.fail(ct.name.span, .constraint_violation, display, "too many columns on {s}", .{display});
        return null;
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
    // Unique sets for UPSERT conflict-target
    // validation: column UNIQUE constraints first.
    var uniques: SmallVector([]const []const u8, 2) = .{};
    for (ct.columns.constItems()) |def| {
        for (def.constraints.constItems()) |constraint| {
            if (constraint.kind == .unique) {
                const set = try self.alloc.dupe([]const u8, &.{try self.nameKey(def.name)});
                try uniques.append(self.alloc, set);
            }
        }
    }
    // Dependency records for ALTER DROP COLUMN:
    // CHECK texts and foreign-key target references.
    var checks: SmallVector([]const u8, 2) = .{};
    var fk_refs: SmallVector([]const u8, 2) = .{};
    for (ct.columns.constItems()) |def| {
        for (def.constraints.constItems()) |constraint| {
            switch (constraint.kind) {
                .check => |e| try checks.append(self.alloc, e.span.slice(self.source)),
                .references => |fk| try self.collectFkRefs(&fk_refs, fk, &provisional),
                else => {},
            }
        }
    }
    for (ct.constraints.constItems()) |constraint| {
        switch (constraint.kind) {
            .check => |chk| try checks.append(self.alloc, chk.expr.span.slice(self.source)),
            .foreign_key => |fkc| try self.collectFkRefs(&fk_refs, fkc.fk, &provisional),
            else => {},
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
                var set: SmallVector([]const u8, 4) = .{};
                var all_columns = true;
                for (k.columns.constItems()) |indexed| {
                    if (indexed.kind == .expr) {
                        try self.fail(indexed.span, .constraint_violation, display, "expressions prohibited in PRIMARY KEY and UNIQUE constraints", .{});
                    }
                    try self.checkIndexedColumn(indexed, scope);
                    switch (indexed.kind) {
                        .column => |name| try set.append(self.alloc, try self.nameKey(name)),
                        .expr => all_columns = false,
                    }
                }
                if (all_columns and set.len > 0) {
                    try uniques.append(self.alloc, try self.finish([]const u8, 4, &set));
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
    // Generated columns must not form a reference
    // loop (SQLite rejects the CREATE).
    try self.checkGeneratedLoops(columns.constItems(), ct.span);
    return .{
        .name = display,
        .key = key,
        .columns = try self.finish(Column, 8, &columns),
        .without_rowid = ct.without_rowid,
        .strict = ct.strict,
        .uniques = try self.finish([]const []const u8, 2, &uniques),
        .temp = temp_ns,
        .checks = try self.finish([]const u8, 2, &checks),
        .fk_refs = try self.finish([]const u8, 2, &fk_refs),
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
                col.collation = self.nameText(cname);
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
                    .stored => |e| {
                        col.generated_expr = e.span.slice(self.source);
                        col.generated_stored = true;
                    },
                    .virtual => |e| col.generated_expr = e.span.slice(self.source),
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

/// Record "tablekey.colkey" identities for a foreign
/// key's target columns (explicit, or the target's
/// primary key when omitted).
pub fn collectFkRefs(self: anytype, out: *SmallVector([]const u8, 2), fk: ast.ForeignKey, self_table: *const Table) CheckError!void {
    const parts = fk.table.parts.constItems();
    const tkey = try self.nameKey(parts[parts.len - 1]);
    const target = if (std.mem.eql(u8, tkey, self_table.key)) self_table else self.findTable(tkey);
    if (fk.columns.len > 0) {
        for (fk.columns.constItems()) |col_name| {
            const ckey = try self.nameKey(col_name);
            try out.append(self.alloc, try std.fmt.allocPrint(self.alloc, "{s}.{s}", .{ tkey, ckey }));
        }
    } else if (target) |t| {
        for (t.columns) |c| {
            if (c.primary_key) {
                try out.append(self.alloc, try std.fmt.allocPrint(self.alloc, "{s}.{s}", .{ tkey, c.key }));
            }
        }
    }
}

/// Fail when generated columns reference each other
/// in a cycle. Edges come from identifier tokens in
/// the generated expressions (function names and
/// string literals excluded).
pub fn checkGeneratedLoops(self: anytype, columns: []const Column, span: Span) CheckError!void {
    // CREATE rejects loops made only of VIRTUAL
    // generated columns; loops through a STORED
    // column defer to INSERT/UPDATE prepare.
    if (try generatedLoopName(self.alloc, columns, true)) |name| {
        try self.fail(span, .constraint_violation, name, "generated column loop on \"{s}\"", .{name});
    }
}

/// INSERT/UPDATE prepare rejects any generated
/// column loop in the target table.
pub fn checkGeneratedWriteLoops(self: anytype, table: *const Table, span: Span) CheckError!void {
    if (try generatedLoopName(self.alloc, table.columns, false)) |name| {
        try self.fail(span, .constraint_violation, name, "generated column loop on \"{s}\"", .{name});
    }
}

fn generatedLoopName(alloc: std.mem.Allocator, columns: []const Column, virtual_only: bool) CheckError!?[]const u8 {
    // state: 0 unvisited, 1 in stack, 2 done.
    var state: SmallVector(u8, 8) = .{};
    for (columns) |_| try state.append(alloc, 0);
    for (columns, 0..) |c, i| {
        if (!c.generated or state.constItems()[i] != 0) continue;
        if (virtual_only and c.generated_stored) continue;
        if (try generatedCycle(alloc, columns, state.items(), i, virtual_only)) {
            return c.name;
        }
    }
    return null;
}

fn generatedCycle(alloc: std.mem.Allocator, columns: []const Column, state: []u8, index: usize, virtual_only: bool) CheckError!bool {
    state[index] = 1;
    const expr_text = columns[index].generated_expr;
    var edges: SmallVector([]const u8, 4) = .{};
    try collectIdentifierKeys(alloc, expr_text, &edges);
    for (edges.constItems()) |key| {
        for (columns, 0..) |other, j| {
            if (!other.generated or !std.mem.eql(u8, other.key, key)) continue;
            if (virtual_only and other.generated_stored) continue;
            if (state[j] == 1) return true;
            if (state[j] == 0 and try generatedCycle(alloc, columns, state, j, virtual_only)) return true;
        }
    }
    state[index] = 2;
    return false;
}

/// Collect lowercased identifier keys from SQL text,
/// skipping string literals and function names
/// (identifiers followed by an open parenthesis).
fn collectIdentifierKeys(alloc: std.mem.Allocator, text: []const u8, out: *SmallVector([]const u8, 4)) CheckError!void {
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
        if (c == '"' or c == '`' or c == '[') {
            const close: u8 = if (c == '[') ']' else c;
            const start = i + 1;
            i += 1;
            while (i < text.len and text[i] != close) i += 1;
            const token = text[start..i];
            if (i < text.len) i += 1;
            var buf: [256]u8 = undefined;
            if (token.len <= buf.len) {
                try out.append(alloc, try alloc.dupe(u8, std.ascii.lowerString(&buf, token)));
            }
            continue;
        }
        if (std.ascii.isAlphabetic(c) or c == '_' or c >= 0x80) {
            const start = i;
            while (i < text.len and (std.ascii.isAlphanumeric(text[i]) or text[i] == '_' or text[i] == '$' or text[i] >= 0x80)) i += 1;
            var j = i;
            while (j < text.len and (text[j] == ' ' or text[j] == '\t')) j += 1;
            if (j < text.len and text[j] == '(') continue;
            var buf: [256]u8 = undefined;
            const token = text[start..i];
            if (token.len <= buf.len) {
                try out.append(alloc, try alloc.dupe(u8, std.ascii.lowerString(&buf, token)));
            }
            continue;
        }
        i += 1;
    }
}

pub fn deriveCreateView(self: anytype, cv: *const ast.CreateView) CheckError!?Table {
    const parts = cv.name.parts.constItems();
    const display = self.nameText(parts[parts.len - 1]);
    const key = try self.nameKey(parts[parts.len - 1]);
    if (parts.len == 2) {
        const schema_key = try self.nameKey(parts[0]);
        if (!self.dialect.isKnownSchema(schema_key)) {
            try self.fail(cv.name.span, .unknown_schema, display, "no such schema: {s}", .{self.nameText(parts[0])});
            try self.recordResolution(parts[0].span, .schema, .unresolved, "", "", 0);
            return null;
        }
        try self.recordResolution(parts[0].span, .schema, .resolved, self.nameText(parts[0]), "", 0);
    } else if (parts.len >= 3) {
        try self.noteUnchecked(cv.name.span, "three-part table name");
        try self.recordResolution(parts[0].span, .schema, .unchecked, "", "", 0);
    }
    if (cv.temp and parts.len == 2) {
        try self.fail(cv.name.span, .constraint_violation, display, "temporary table name must be unqualified", .{});
        return null;
    }
    const temp_ns = cv.temp or (parts.len == 2 and std.mem.eql(u8, try self.nameKey(parts[0]), "temp"));
    if (self.findTableIn(key, temp_ns) != null) {
        if (cv.if_not_exists) {
            try self.noteUnchecked(cv.span, "CREATE VIEW IF NOT EXISTS on an existing relation");
            return null;
        }
        try self.fail(cv.name.span, .duplicate_table, display, "relation already exists: {s}", .{display});
        return null;
    }
    // SQLite defers view-body validation to use: the
    // CREATE succeeds even when the body does not
    // resolve, and the error surfaces when the view is
    // queried. The body is still checked here to learn
    // its columns, but its diagnostics are suppressed
    // and remembered as `view_error`. Strict dialects
    // validate view bodies at CREATE and keep the
    // diagnostics.
    const defer_body = !self.dialect.strict_types;
    const diags_before = self.diags.len;
    const log_before = if (self.resolution_log) |log| log.len else 0;
    var refs: SmallVector([]const u8, 8) = .{};
    const saved_collector = self.ref_collector;
    self.ref_collector = &refs;
    const outcome = try self.checkQuery(cv.query, null);
    self.ref_collector = saved_collector;
    var view_error = false;
    var view_error_diag: ?Diagnostic = null;
    if (defer_body and self.diags.len > diags_before) {
        view_error = true;
        // Keep the root diagnostic: a use of the view
        // reports the actual body error.
        view_error_diag = self.diags.constItems()[diags_before];
        self.diags.len = diags_before;
        if (self.resolution_log) |log| {
            for (log.items()[log_before..]) |*entry| {
                if (entry.state == .unresolved or entry.state == .ambiguous) {
                    entry.state = .unchecked;
                }
            }
        }
    }
    if (self.dialect.strict_types and cv.columns.len > 0 and cv.columns.len != outcome.cols.len) {
        try self.fail(cv.span, .arity_mismatch, display, "view column list has {d} names for {d} columns", .{ cv.columns.len, outcome.cols.len });
    }
    var columns: SmallVector(Column, 8) = .{};
    const col_count = if (cv.columns.len > 0) cv.columns.len else outcome.cols.len;
    var i: usize = 0;
    while (i < col_count) : (i += 1) {
        var name: []const u8 = undefined;
        var ckey: []const u8 = undefined;
        var class: TypeClass = .any;
        var nullable = true;
        if (i < outcome.cols.len) {
            class = outcome.cols[i].class;
            nullable = outcome.cols[i].nullable;
        }
        if (i < cv.columns.len) {
            name = self.nameText(cv.columns.constItems()[i]);
            ckey = try self.nameKey(cv.columns.constItems()[i]);
        } else {
            name = outcome.cols[i].name;
            ckey = try self.rawKey(name);
        }
        if (self.dialect.strict_types) {
            for (columns.constItems()) |c| {
                if (std.mem.eql(u8, c.key, ckey)) {
                    try self.fail(cv.span, .duplicate_column, name, "duplicate column name: {s}", .{name});
                }
            }
        } else {
            // SQLite renames duplicate view columns
            // with :1, :2, ... suffixes.
            var suffix: usize = 1;
            const base_name = name;
            while (true) {
                var dup = false;
                for (columns.constItems()) |c| {
                    if (std.mem.eql(u8, c.key, ckey)) dup = true;
                }
                if (!dup) break;
                name = try std.fmt.allocPrint(self.alloc, "{s}:{d}", .{ base_name, suffix });
                ckey = try self.rawKey(name);
                suffix += 1;
            }
        }
        try columns.append(self.alloc, .{
            .name = name,
            .key = ckey,
            .class = class,
            .nullable = nullable,
        });
    }
    return .{
        .name = display,
        .key = key,
        .columns = try self.finish(Column, 8, &columns),
        .is_view = true,
        .unknown_columns = col_count == 0,
        .view_error = view_error,
        .view_error_diag = view_error_diag,
        .temp = temp_ns,
        .view_refs = try self.finish([]const u8, 8, &refs),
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
    const temp_ns = parts.len == 2 and std.mem.eql(u8, try self.nameKey(parts[0]), "temp");
    if (self.findTableIn(key, temp_ns) != null) {
        if (vt.if_not_exists) {
            try self.noteUnchecked(vt.span, "CREATE VIRTUAL TABLE IF NOT EXISTS on an existing relation");
            return null;
        }
        try self.fail(vt.name.span, .duplicate_table, display, "relation already exists: {s}", .{display});
        return null;
    }
    const module_name = self.nameText(vt.module);
    // The module namespace is closed, like the
    // function namespace: an unknown module is a
    // prepare-time rejection ("no such module"), not
    // an unchecked construct.
    if (!isKnownModule(module_name)) {
        try self.fail(vt.module.span, .constraint_violation, module_name, "no such module: {s}", .{module_name});
        return null;
    }
    const columns = try self.virtualTableColumns(vt, display);
    if (columns.len == 0) {
        try self.noteUnchecked(vt.span, "virtual table columns are defined by the module");
    }
    return .{
        .name = display,
        .key = key,
        .columns = columns,
        .virtual = true,
        .module = module_name,
        .temp = parts.len == 2 and std.mem.eql(u8, try self.nameKey(parts[0]), "temp"),
        .read_only = std.ascii.eqlIgnoreCase(module_name, "dbstat"),
    };
}

/// The virtual-table modules of a default SQLite
/// build. The namespace is closed: anything else is
/// "no such module" at prepare time.
fn isKnownModule(module_name: []const u8) bool {
    const known = [_][]const u8{ "fts3", "fts4", "fts5", "fts5vocab", "rtree", "rtree_i32", "dbstat" };
    for (known) |k| {
        if (std.ascii.eqlIgnoreCase(module_name, k)) return true;
    }
    return false;
}

/// Trim whitespace and one layer of SQL quoting from
/// a raw module-argument value.
fn trimModuleValue(value: []const u8) []const u8 {
    var v = std.mem.trim(u8, value, " \t\r\n");
    if (v.len >= 2 and ((v[0] == '\'' and v[v.len - 1] == '\'') or (v[0] == '"' and v[v.len - 1] == '"'))) {
        v = v[1 .. v.len - 1];
    }
    return v;
}

/// Validate an FTS5 tokenize= value: a tokenizer name
/// (porter may wrap unicode61/ascii) plus tokenizer
/// options. Returns the offending word on failure.
fn fts5TokenizerError(value: []const u8) ?[]const u8 {
    var words: SmallVector([]const u8, 8) = .{};
    var it = std.mem.tokenizeAny(u8, value, " \t");
    while (it.next()) |w| words.append(std.heap.page_allocator, w) catch return value;
    defer words.deinit(std.heap.page_allocator);
    if (words.len == 0) return value;
    var i: usize = 0;
    const first = words.constItems()[0];
    if (std.ascii.eqlIgnoreCase(first, "porter")) {
        i = 1;
        if (words.len == 1) return null;
    }
    if (i >= words.len) return value;
    const tok = words.constItems()[i];
    const base_ok = std.ascii.eqlIgnoreCase(tok, "unicode61") or
        std.ascii.eqlIgnoreCase(tok, "ascii") or
        std.ascii.eqlIgnoreCase(tok, "trigram");
    if (!base_ok) return tok;
    if (std.ascii.eqlIgnoreCase(tok, "unicode61")) {
        var j = i + 1;
        while (j < words.len) : (j += 2) {
            const opt = words.constItems()[j];
            const ok = std.ascii.eqlIgnoreCase(opt, "remove_diacritics") or
                std.ascii.eqlIgnoreCase(opt, "categories") or
                std.ascii.eqlIgnoreCase(opt, "tokenchars") or
                std.ascii.eqlIgnoreCase(opt, "separators");
            if (!ok) return opt;
            if (j + 1 >= words.len) return opt;
        }
    }
    return null;
}

/// Derive the modeled columns of a virtual table from
/// its module arguments, validating the arguments
/// against the module's documented grammar: FTS
/// duplicate columns and unknown options, RTREE
/// arity and auxiliary-column placement, the dbstat
/// schema argument, and the fts5vocab argument pair.
/// Every rejection mirrors the SQLite constructor's
/// prepare-time verdict.
pub fn virtualTableColumns(self: anytype, vt: *const ast.CreateVirtualTable, table_display: []const u8) CheckError![]const Column {
    const module_name = self.nameText(vt.module);
    const is_fts5 = std.ascii.eqlIgnoreCase(module_name, "fts5");
    const is_rtree = std.ascii.eqlIgnoreCase(module_name, "rtree");
    const is_rtree_i32 = std.ascii.eqlIgnoreCase(module_name, "rtree_i32");
    const is_dbstat = std.ascii.eqlIgnoreCase(module_name, "dbstat");
    const is_vocab = std.ascii.eqlIgnoreCase(module_name, "fts5vocab");
    var columns: SmallVector(Column, 8) = .{};
    if (is_dbstat) {
        if (vt.args.len > 0) {
            const schema_name = trimModuleValue(vt.args.constItems()[0].text);
            const schema_key = try self.rawKey(schema_name);
            if (!self.dialect.isKnownSchema(schema_key)) {
                try self.fail(vt.span, .constraint_violation, schema_name, "no such database: {s}", .{schema_name});
                return &.{};
            }
        }
        const dbstat_cols = [_]struct { name: []const u8, class: TypeClass, hidden: bool }{
            .{ .name = "name", .class = .text, .hidden = false },
            .{ .name = "path", .class = .text, .hidden = false },
            .{ .name = "pageno", .class = .integer, .hidden = false },
            .{ .name = "pagetype", .class = .text, .hidden = false },
            .{ .name = "ncell", .class = .integer, .hidden = false },
            .{ .name = "payload", .class = .integer, .hidden = false },
            .{ .name = "unused", .class = .integer, .hidden = false },
            .{ .name = "mx_payload", .class = .integer, .hidden = false },
            .{ .name = "pgoffset", .class = .integer, .hidden = false },
            .{ .name = "pgsize", .class = .integer, .hidden = false },
            .{ .name = "schema", .class = .text, .hidden = true },
        };
        for (dbstat_cols) |c| {
            try columns.append(self.alloc, .{
                .name = c.name,
                .key = try self.rawKey(c.name),
                .class = c.class,
                .hidden = c.hidden,
            });
        }
        return self.finish(Column, 8, &columns);
    }
    if (is_vocab) {
        if (vt.args.len != 2) {
            try self.fail(vt.span, .constraint_violation, module_name, "wrong number of vtable arguments", .{});
            return &.{};
        }
        const vocab_type = trimModuleValue(vt.args.constItems()[1].text);
        const vocab_cols: []const struct { name: []const u8, class: TypeClass } = if (std.ascii.eqlIgnoreCase(vocab_type, "row"))
            &.{ .{ .name = "term", .class = .text }, .{ .name = "doc", .class = .integer }, .{ .name = "cnt", .class = .integer } }
        else if (std.ascii.eqlIgnoreCase(vocab_type, "instance"))
            &.{ .{ .name = "term", .class = .text }, .{ .name = "doc", .class = .integer }, .{ .name = "col", .class = .text }, .{ .name = "offset", .class = .integer } }
        else {
            try self.fail(vt.span, .constraint_violation, vocab_type, "fts5vocab: unknown table type: '{s}'", .{vocab_type});
            return &.{};
        };
        for (vocab_cols) |c| {
            try columns.append(self.alloc, .{
                .name = c.name,
                .key = try self.rawKey(c.name),
                .class = c.class,
            });
        }
        return self.finish(Column, 8, &columns);
    }
    if (is_rtree or is_rtree_i32) {
        var non_aux: usize = 0;
        var saw_aux = false;
        for (vt.args.constItems()) |arg| {
            const parsed = parseModuleArg(arg.text) orelse continue;
            var col_name = parsed.name;
            const aux = col_name.len > 0 and col_name[0] == '+';
            if (aux) {
                col_name = col_name[1..];
                saw_aux = true;
            } else {
                if (saw_aux) {
                    try self.fail(vt.span, .constraint_violation, col_name, "auxiliary rtree columns must be last", .{});
                    return &.{};
                }
                non_aux += 1;
            }
            if (col_name.len == 0) continue;
            const key = try self.rawKey(col_name);
            for (columns.constItems()) |c| {
                if (std.mem.eql(u8, c.key, key)) {
                    try self.fail(vt.span, .duplicate_column, col_name, "duplicate column name: {s}", .{col_name});
                    return &.{};
                }
            }
            const class: TypeClass = if (aux)
                .any
            else if (is_rtree_i32 or non_aux == 1)
                .integer
            else
                .real;
            try columns.append(self.alloc, .{
                .name = col_name,
                .key = key,
                .class = class,
            });
        }
        if (non_aux < 3) {
            try self.fail(vt.span, .constraint_violation, module_name, "too few columns for an rtree table", .{});
            return &.{};
        }
        if (non_aux > 11 or non_aux % 2 == 0) {
            try self.fail(vt.span, .constraint_violation, module_name, "wrong number of columns for an rtree table", .{});
            return &.{};
        }
        return self.finish(Column, 8, &columns);
    }
    // FTS5 and FTS3/4: column arguments and options.
    var notindexed: SmallVector([]const u8, 4) = .{};
    for (vt.args.constItems()) |arg| {
        const parsed = parseModuleArg(arg.text) orelse continue;
        if (parsed.is_option) {
            const value = trimModuleValue(parsed.value);
            if (is_fts5) {
                if (std.ascii.eqlIgnoreCase(parsed.name, "tokenize")) {
                    if (fts5TokenizerError(value)) |bad| {
                        try self.fail(vt.span, .constraint_violation, bad, "no such tokenizer: {s}", .{bad});
                        return &.{};
                    }
                } else if (std.ascii.eqlIgnoreCase(parsed.name, "prefix")) {
                    var it = std.mem.tokenizeAny(u8, value, " \t");
                    var any = false;
                    var bad = false;
                    while (it.next()) |w| {
                        any = true;
                        _ = std.fmt.parseInt(u32, w, 10) catch {
                            bad = true;
                        };
                    }
                    if (!any or bad) {
                        try self.fail(vt.span, .constraint_violation, value, "malformed prefix=... directive", .{});
                        return &.{};
                    }
                } else if (std.ascii.eqlIgnoreCase(parsed.name, "detail")) {
                    const ok = std.ascii.eqlIgnoreCase(value, "full") or std.ascii.eqlIgnoreCase(value, "column") or std.ascii.eqlIgnoreCase(value, "none");
                    if (!ok) {
                        try self.fail(vt.span, .constraint_violation, value, "malformed detail=... directive", .{});
                        return &.{};
                    }
                } else if (std.ascii.eqlIgnoreCase(parsed.name, "columnsize")) {
                    if (!std.mem.eql(u8, value, "0") and !std.mem.eql(u8, value, "1")) {
                        try self.fail(vt.span, .constraint_violation, value, "malformed columnsize=... directive", .{});
                        return &.{};
                    }
                } else if (std.ascii.eqlIgnoreCase(parsed.name, "content") or std.ascii.eqlIgnoreCase(parsed.name, "content_rowid")) {
                    // Any value is accepted at prepare time.
                } else {
                    try self.fail(vt.span, .constraint_violation, parsed.name, "unrecognized option: \"{s}\"", .{parsed.name});
                    return &.{};
                }
            } else {
                const known_options = [_][]const u8{ "tokenize", "prefix", "content", "matchinfo", "order", "compress", "uncompress", "notindexed", "languageid" };
                var known = false;
                for (known_options) |k| {
                    if (std.ascii.eqlIgnoreCase(parsed.name, k)) known = true;
                }
                if (!known) {
                    try self.fail(vt.span, .constraint_violation, parsed.name, "unrecognized parameter: {s}", .{parsed.name});
                    return &.{};
                }
                if (std.ascii.eqlIgnoreCase(parsed.name, "tokenize")) {
                    var it = std.mem.tokenizeAny(u8, value, " \t");
                    const first = it.next() orelse "";
                    const ok = std.ascii.eqlIgnoreCase(first, "simple") or std.ascii.eqlIgnoreCase(first, "porter") or std.ascii.eqlIgnoreCase(first, "icu");
                    if (!ok) {
                        try self.fail(vt.span, .constraint_violation, first, "unknown tokenizer: {s}", .{first});
                        return &.{};
                    }
                }
                if (std.ascii.eqlIgnoreCase(parsed.name, "notindexed")) {
                    try notindexed.append(self.alloc, value);
                }
            }
            continue;
        }
        const col_name = parsed.name;
        if (col_name.len == 0) continue;
        const key = try self.rawKey(col_name);
        if (is_fts5 and std.mem.eql(u8, key, "rank")) {
            try self.fail(vt.span, .constraint_violation, col_name, "reserved fts5 column name: rank", .{});
            return &.{};
        }
        if (is_fts5 and std.mem.eql(u8, key, try self.rawKey(table_display))) {
            try self.fail(vt.span, .constraint_violation, col_name, "duplicate column name: {s}", .{col_name});
            return &.{};
        }
        for (columns.constItems()) |c| {
            if (std.mem.eql(u8, c.key, key)) {
                try self.fail(vt.span, .duplicate_column, col_name, "duplicate column name: {s}", .{col_name});
                return &.{};
            }
        }
        try columns.append(self.alloc, .{
            .name = col_name,
            .key = key,
            .class = .text,
        });
    }
    if (columns.len == 0) {
        try self.fail(vt.span, .constraint_violation, module_name, "vtable constructor failed: {s}", .{table_display});
        return &.{};
    }
    for (notindexed.constItems()) |col_name| {
        const key = try self.rawKey(col_name);
        var found = false;
        for (columns.constItems()) |c| {
            if (std.mem.eql(u8, c.key, key)) found = true;
        }
        if (!found) {
            try self.fail(vt.span, .constraint_violation, col_name, "no such column: {s}", .{col_name});
            return &.{};
        }
    }
    // The table-name column and the rank/docid
    // columns are hidden: selectable by name,
    // absent from star expansion.
    try columns.append(self.alloc, .{
        .name = table_display,
        .key = try self.rawKey(table_display),
        .class = .any,
        .hidden = true,
    });
    if (is_fts5) {
        try columns.append(self.alloc, .{
            .name = "rank",
            .key = try self.rawKey("rank"),
            .class = .real,
            .hidden = true,
        });
    } else {
        try columns.append(self.alloc, .{
            .name = "docid",
            .key = try self.rawKey("docid"),
            .class = .integer,
            .hidden = true,
        });
    }
    return self.finish(Column, 8, &columns);
}

const ModuleArg = struct {
    name: []const u8,
    is_option: bool,
    value: []const u8 = "",
};

/// Split one raw module argument into its leading
/// identifier and, for `name=value` options, the
/// value. Returns null for arguments without a
/// leading identifier.
fn parseModuleArg(text: []const u8) ?ModuleArg {
    var i: usize = 0;
    while (i < text.len and (text[i] == ' ' or text[i] == '\t' or text[i] == '\r' or text[i] == '\n')) i += 1;
    if (i >= text.len) return null;
    var name: []const u8 = undefined;
    if (text[i] == '"' or text[i] == '`') {
        const quote = text[i];
        const start = i + 1;
        var j = start;
        while (j < text.len and text[j] != quote) j += 1;
        if (j >= text.len) return null;
        name = text[start..j];
        i = j + 1;
    } else if (text[i] == '[') {
        const start = i + 1;
        var j = start;
        while (j < text.len and text[j] != ']') j += 1;
        if (j >= text.len) return null;
        name = text[start..j];
        i = j + 1;
    } else {
        const start = i;
        if (text[i] == '+') i += 1;
        while (i < text.len and (std.ascii.isAlphanumeric(text[i]) or text[i] == '_' or text[i] == '$' or text[i] >= 0x80)) i += 1;
        if (i == start) return null;
        name = text[start..i];
    }
    var j = i;
    while (j < text.len and (text[j] == ' ' or text[j] == '\t')) j += 1;
    if (j < text.len and text[j] == '=') {
        return .{ .name = name, .is_option = true, .value = text[j + 1 ..] };
    }
    return .{ .name = name, .is_option = false };
}

pub fn checkCreateIndex(self: anytype, ci: *const ast.CreateIndex) CheckError!?model.Index {
    // Index names share the schema namespace with
    // tables, views, and triggers in SQLite.
    var index_name: []const u8 = "";
    var index_key: []const u8 = "";
    if (ci.name) |qn| {
        const parts = qn.parts.constItems();
        index_name = self.nameText(parts[parts.len - 1]);
        index_key = try self.nameKey(parts[parts.len - 1]);
        const collides = self.findIndex(index_key) != null or
            self.findTable(index_key) != null or
            self.findTrigger(index_key) != null;
        if (collides) {
            if (ci.if_not_exists) {
                try self.noteUnchecked(ci.span, "CREATE INDEX IF NOT EXISTS on an existing name");
                try self.recordResolution(qn.span, .index, .resolved, index_name, "", 0);
                return null;
            }
            if (self.findTable(index_key) != null) {
                try self.fail(qn.span, .duplicate_table, index_name, "there is already a table named {s}", .{index_name});
            } else if (self.findIndex(index_key) != null) {
                try self.fail(qn.span, .constraint_violation, index_name, "index {s} already exists", .{index_name});
            } else {
                try self.fail(qn.span, .constraint_violation, index_name, "there is already a trigger named {s}", .{index_name});
            }
            try self.recordResolution(qn.span, .index, .unresolved, "", "", 0);
            return null;
        }
        try self.recordResolution(qn.span, .index, .resolved, index_name, "", 0);
    }
    const table = try self.resolveTable(ci.table) orelse return null;
    if (table.is_view) {
        try self.fail(ci.span, .constraint_violation, table.name, "cannot create index on view: {s}", .{table.name});
        return null;
    }
    if (table.virtual) {
        try self.fail(ci.span, .constraint_violation, table.name, "virtual tables may not be indexed: {s}", .{table.name});
        return null;
    }
    if (ci.method != null) {
        try self.noteUnchecked(ci.span, "index method");
    }
    const scope = try self.tableScope(table, table.key, table.name);
    var index_columns: SmallVector([]const u8, 4) = .{};
    var expr_texts: SmallVector([]const u8, 4) = .{};
    var expr_keys: SmallVector([]const u8, 4) = .{};
    var collates: SmallVector([]const u8, 4) = .{};
    var all_columns = true;
    for (ci.columns.constItems()) |indexed| {
        try self.checkIndexedColumn(indexed, scope);
        try collates.append(self.alloc, if (indexed.collate) |c| self.nameText(c) else "");
        switch (indexed.kind) {
            .column => |name| {
                try index_columns.append(self.alloc, try self.nameKey(name));
                try expr_texts.append(self.alloc, "");
                try expr_keys.append(self.alloc, "");
            },
            .expr => |e| {
                all_columns = false;
                try index_columns.append(self.alloc, "");
                try expr_texts.append(self.alloc, e.span.slice(self.source));
                if (e.kind == .collate) {
                    collates.items()[collates.len - 1] = self.nameText(e.kind.collate.name);
                } else {
                    collates.items()[collates.len - 1] = try self.effectiveExprCollation(e, table);
                }
                const inner = if (e.kind == .collate) e.kind.collate.expr else e;
                const key = try self.encodePredicate(inner, table, table.key);
                try expr_keys.append(self.alloc, key orelse "");
            },
        }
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
    const where_key: ?[]const u8 = if (ci.where) |where|
        try self.encodePredicate(where, table, table.key)
    else
        null;
    return .{
        .name = index_name,
        .key = index_key,
        .table_key = table.key,
        .unique = ci.unique,
        .columns = try self.finish([]const u8, 4, &index_columns),
        .expr_texts = try self.finish([]const u8, 4, &expr_texts),
        .expr_keys = try self.finish([]const u8, 4, &expr_keys),
        .collates = try self.finish([]const u8, 4, &collates),
        .where_text = if (ci.where) |where| try self.normalizePredicateText(where.span.slice(self.source)) else "",
        .where_key = where_key orelse "",
        .where_unknown = ci.where != null and where_key == null,
    };
}

/// The effective collation of an index expression:
/// the first explicit COLLATE in left-to-right
/// order, a bare column's declared collation, or
/// BINARY. CAST resets collation to BINARY.
/// through, as sqlite3ExprCollSeq does.
pub fn effectiveExprCollation(self: anytype, expr: *const Expr, table: *const Table) CheckError![]const u8 {
    var stack: SmallVector(*const Expr, 16) = .{};
    try stack.append(self.alloc, expr);
    while (stack.len > 0) {
        const e = stack.items()[stack.len - 1];
        stack.len -= 1;
        switch (e.kind) {
            .collate => |c| return self.nameText(c.name),
            .column => |qn| {
                const key = try self.nameKey(qn.last());
                if (table.column(key)) |col| {
                    if (col.collation.len > 0) return col.collation;
                }
                return "binary";
            },
            // CAST resets collation: sqlite3ExprCollSeq
            // gives a CAST result no collation sequence,
            // so the effective collation is BINARY.
            .cast => return "binary",
            .binary => |b| {
                try stack.append(self.alloc, b.right);
                try stack.append(self.alloc, b.left);
            },
            .unary => |u| try stack.append(self.alloc, u.expr),
            .is_null => |n| try stack.append(self.alloc, n.expr),
            .is_truth => |t| try stack.append(self.alloc, t.expr),
            .is_distinct_from => |d| {
                try stack.append(self.alloc, d.right);
                try stack.append(self.alloc, d.left);
            },
            .between => |b| {
                try stack.append(self.alloc, b.high);
                try stack.append(self.alloc, b.low);
                try stack.append(self.alloc, b.expr);
            },
            .in_ => |in_| try stack.append(self.alloc, in_.expr),
            .like => |l| {
                try stack.append(self.alloc, l.pattern);
                try stack.append(self.alloc, l.expr);
            },
            .case_ => |c| {
                if (c.else_) |else_| try stack.append(self.alloc, else_);
                var i = c.whens.len;
                while (i > 0) {
                    i -= 1;
                    const when = c.whens.constItems()[i];
                    try stack.append(self.alloc, when.result);
                    try stack.append(self.alloc, when.condition);
                }
                if (c.operand) |operand| try stack.append(self.alloc, operand);
            },
            .function_call => |*call| {
                var i = call.args.len;
                while (i > 0) {
                    i -= 1;
                    switch (call.args.constItems()[i]) {
                        .expr => |arg| try stack.append(self.alloc, arg),
                        .named => |named| try stack.append(self.alloc, named.value),
                    }
                }
            },
            else => return "binary",
        }
    }
    return "binary";
}

/// Normalize a predicate's source text for UPSERT
/// partial-index matching: whitespace is removed and
/// ASCII case is folded outside string literals.
pub fn normalizePredicateText(self: anytype, text: []const u8) CheckError![]const u8 {
    const alloc = self.alloc;
    var out: SmallVector(u8, 32) = .{};
    var in_string = false;
    var i: usize = 0;
    while (i < text.len) : (i += 1) {
        const c = text[i];
        if (in_string) {
            try out.append(alloc, c);
            if (c == '\'') {
                if (i + 1 < text.len and text[i + 1] == '\'') {
                    try out.append(alloc, text[i + 1]);
                    i += 1;
                } else {
                    in_string = false;
                }
            }
            continue;
        }
        if (c == '\'') {
            in_string = true;
            try out.append(alloc, c);
            continue;
        }
        if (c == ' ' or c == '\t' or c == '\r' or c == '\n') continue;
        try out.append(alloc, std.ascii.toLower(c));
    }
    return mem.finishSlice(alloc, u8, out.constItems());
}

pub fn checkCreateTrigger(self: anytype, ct: *const ast.CreateTrigger) CheckError!void {
    if (ct.temp and ct.name.parts.len == 2) {
        try self.fail(ct.name.span, .constraint_violation, "", "temporary table name must be unqualified", .{});
        return;
    }
    {
        const parts = ct.name.parts.constItems();
        const tname = self.nameText(parts[parts.len - 1]);
        const tkey = try self.nameKey(parts[parts.len - 1]);
        const collides = self.findTrigger(tkey) != null or
            self.findTable(tkey) != null or
            self.findIndex(tkey) != null;
        if (collides) {
            if (ct.if_not_exists) {
                try self.noteUnchecked(ct.span, "CREATE TRIGGER IF NOT EXISTS on an existing name");
                try self.recordResolution(ct.name.span, .trigger, .resolved, tname, "", 0);
                return;
            }
            if (self.findTrigger(tkey) != null) {
                try self.fail(ct.name.span, .constraint_violation, tname, "trigger {s} already exists", .{tname});
            } else if (self.findTable(tkey) != null) {
                try self.fail(ct.name.span, .duplicate_table, tname, "there is already a table named {s}", .{tname});
            } else {
                try self.fail(ct.name.span, .constraint_violation, tname, "there is already an index named {s}", .{tname});
            }
            try self.recordResolution(ct.name.span, .trigger, .unresolved, "", "", 0);
            return;
        }
        try self.recordResolution(ct.name.span, .trigger, .resolved, tname, "", 0);
    }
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
}

pub fn checkDrop(self: anytype, drop: *const ast.Drop) CheckError!void {
    switch (drop.kind) {
        .table, .view => {
            for (drop.names.constItems()) |qn| {
                const parts = qn.parts.constItems();
                const key = try self.nameKey(parts[parts.len - 1]);
                const display = try self.qualifiedText(qn);
                const found = if (parts.len == 2)
                    self.findTableIn(key, std.mem.eql(u8, try self.nameKey(parts[0]), "temp"))
                else
                    self.findTable(key);
                const table = found orelse {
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
        .index => {
            for (drop.names.constItems()) |qn| {
                const parts = qn.parts.constItems();
                const key = try self.nameKey(parts[parts.len - 1]);
                const display = try self.qualifiedText(qn);
                if (self.findIndex(key)) |idx| {
                    try self.recordResolution(qn.span, .index, .resolved, idx.name, "", 0);
                } else if (!drop.if_exists) {
                    try self.fail(qn.span, .unknown_index, display, "no such index: {s}", .{display});
                    try self.recordResolution(qn.span, .index, .unresolved, "", "", 0);
                } else {
                    try self.recordResolution(qn.span, .index, .unchecked, "", "", 0);
                }
            }
        },
        .trigger => {
            for (drop.names.constItems()) |qn| {
                const parts = qn.parts.constItems();
                const key = try self.nameKey(parts[parts.len - 1]);
                const display = try self.qualifiedText(qn);
                if (self.findTrigger(key)) |trg| {
                    try self.recordResolution(qn.span, .trigger, .resolved, trg.name, "", 0);
                } else if (!drop.if_exists) {
                    try self.fail(qn.span, .unknown_trigger, display, "no such trigger: {s}", .{display});
                    try self.recordResolution(qn.span, .trigger, .unresolved, "", "", 0);
                } else {
                    try self.recordResolution(qn.span, .trigger, .unchecked, "", "", 0);
                }
            }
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
            _ = try self.checkCreateIndex(ci);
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
                const parts = qn.parts.constItems();
                const key = try self.nameKey(parts[parts.len - 1]);
                if (self.findTable(key) == null and self.findIndex(key) != null) {
                    try self.recordResolution(qn.span, .index, .resolved, self.nameText(parts[parts.len - 1]), "", 0);
                } else {
                    _ = try self.resolveTable(qn);
                }
            }
            return &.{};
        },
        .reindex => |r| {
            self.statement_kind = .other;
            if (r.name) |qn| {
                const parts = qn.parts.constItems();
                const key = try self.nameKey(parts[parts.len - 1]);
                const display = try self.qualifiedText(qn);
                if (self.findIndex(key)) |idx| {
                    try self.recordResolution(qn.span, .index, .resolved, idx.name, "", 0);
                } else if (self.findTable(key)) |table| {
                    try self.recordResolution(qn.span, .table, .resolved, table.name, "", 0);
                } else if (std.mem.eql(u8, key, "binary") or std.mem.eql(u8, key, "nocase") or std.mem.eql(u8, key, "rtrim")) {
                    try self.recordResolution(qn.span, .collation, .resolved, display, "", 0);
                } else {
                    try self.fail(qn.span, .unknown_index, display, "no such index: {s}", .{display});
                    try self.recordResolution(qn.span, .index, .unresolved, "", "", 0);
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
            const info = try self.checkExpr(e, scope, .{ .allow_agg = false, .allow_window = false });
            try self.validateCollationUse(info);
            // Index expressions must be deterministic
            // and subquery-free (SQLite rejects both at
            // prepare time).
            if (info.has_subquery) {
                try self.fail(e.span, .constraint_violation, "", "subqueries prohibited in index expressions", .{});
            }
            try self.checkDeterministic(e, "index expressions");
        },
    }
    if (indexed.collate) |cname| {
        const text = self.nameText(cname);
        if (!self.dialect.strict_types) {
            const known = std.ascii.eqlIgnoreCase(text, "binary") or
                std.ascii.eqlIgnoreCase(text, "nocase") or
                std.ascii.eqlIgnoreCase(text, "rtrim");
            if (!known) {
                try self.fail(cname.span, .constraint_violation, text, "no such collation sequence: {s}", .{text});
                try self.recordResolution(cname.span, .collation, .unresolved, "", "", 0);
            } else {
                try self.recordResolution(cname.span, .collation, .resolved, text, "", 0);
            }
        } else {
            try self.noteUnchecked(cname.span, "collation name");
            try self.recordResolution(cname.span, .collation, .unchecked, "", "", 0);
        }
    }
    if (indexed.opclass != null) {
        try self.noteUnchecked(indexed.span, "operator class");
    }
}
