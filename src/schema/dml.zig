//! Data manipulation validation: INSERT, UPDATE, DELETE, and
//! //! RETURNING clauses.

const std = @import("std");
const ast = @import("ast");
const span_mod = @import("span");
const mem = @import("mem");
const model = @import("model.zig");
const check = @import("check.zig");
const tableSpan = check.tableSpan;

const Span = span_mod.Span;
const SmallVector = mem.SmallVector;
const Table = model.Table;
const ResultColumn = model.ResultColumn;
const Expr = ast.Expr;
const QualifiedName = ast.QualifiedName;

const ColInfo = check.ColInfo;
const Scope = check.Scope;
const ExprCtx = check.ExprCtx;
const CheckError = check.CheckError;

pub fn cteScope(self: anytype, with: ?ast.With) CheckError!*Scope {
    const scope = try self.newScope(null);
    if (with) |w| {
        for (w.ctes.constItems()) |cte| {
            try self.registerCte(scope, cte, w.recursive);
        }
    }
    return scope;
}

pub fn checkReturning(self: anytype, returning: []const ast.SelectItem, scope: *Scope) CheckError![]const ResultColumn {
    if (returning.len == 0) return &.{};
    const items = try self.checkSelectItems(returning, scope, .{
        .allow_agg = false,
        .allow_window = false,
    });
    return items.cols;
}

pub const DmlEvent = enum { insert, update, delete };

pub fn dmlTarget(self: anytype, qn: QualifiedName, span: Span, event: DmlEvent) CheckError!?*const Table {
    const table = try self.resolveTable(qn) orelse return null;
    if (table.read_only) {
        try self.fail(span, .constraint_violation, table.name, "table {s} may not be modified", .{table.name});
        return null;
    }
    if (event == .insert or event == .update) {
        try self.checkGeneratedWriteLoops(table, span);
    }
    if (table.is_view) {
        // A view is writable for an event covered by
        // an INSTEAD OF trigger.
        for (self.triggers) |trg| {
            if (!trg.instead_of or !std.mem.eql(u8, trg.table_key, table.key)) continue;
            const covered = switch (event) {
                .insert => trg.on_insert,
                .update => trg.on_update,
                .delete => trg.on_delete,
            };
            if (covered) return table;
        }
        const display = try self.qualifiedText(qn);
        try self.fail(span, .constraint_violation, display, "cannot modify view: {s}", .{display});
        return null;
    }
    return table;
}

/// Columns for DML target resolution: the table's
/// columns plus a pseudo rowid column for rowid
/// tables without an INTEGER PRIMARY KEY, so rowid
/// is a valid INSERT/UPDATE target as in SQLite.
pub fn dmlCols(self: anytype, table: *const Table) CheckError![]const ColInfo {
    const cols = try self.tableCols(table);
    if (table.without_rowid or table.is_view or table.hasIntegerPrimaryKey()) return cols;
    var out: SmallVector(ColInfo, 8) = .{};
    for (cols) |c| try out.append(self.alloc, c);
    try out.append(self.alloc, .{
        .name = "rowid",
        .key = "rowid",
        .class = .integer,
        .nullable = false,
        .aux = true,
        .insert_excluded = true,
    });
    return self.finish(ColInfo, 8, &out);
}

/// Find a DML target column index by match key,
/// resolving rowid aliases to the INTEGER PRIMARY
/// KEY column or the pseudo rowid column.
pub fn findDmlTarget(cols: []const ColInfo, table: *const Table, key: []const u8) ?usize {
    for (cols, 0..) |c, ci| {
        if (std.mem.eql(u8, c.key, key)) return ci;
    }
    if (std.mem.eql(u8, key, "rowid") or std.mem.eql(u8, key, "_rowid_") or std.mem.eql(u8, key, "oid")) {
        if (table.without_rowid or table.is_view) return null;
        for (cols, 0..) |c, ci| {
            if (c.primary_key and c.class == .integer) return ci;
        }
        for (cols, 0..) |c, ci| {
            if (std.mem.eql(u8, c.key, "rowid")) return ci;
        }
    }
    return null;
}

pub fn checkInsert(self: anytype, ins: *const ast.Insert) CheckError![]const ResultColumn {
    const ctes = try self.cteScope(ins.with);
    const table = try self.dmlTarget(ins.table, ins.span, .insert) orelse return &.{};
    const cols = try self.dmlCols(table);
    const strict_table = table.strict;

    if (table.virtual and table.columns.len == 0) {
        // The target columns are defined by the module
        // and are not modeled: column lists, arity, and
        // assignability are unchecked, while source
        // expressions and the query shape still validate.
        try self.noteUnchecked(ins.span, "INSERT into virtual table");
        for (ins.columns.constItems()) |col_name| {
            try self.recordResolution(col_name.span, .column, .unchecked, table.name, "", 0);
        }
        const ectx: ExprCtx = .{ .allow_agg = false, .allow_window = false };
        switch (ins.source) {
            .values => |rows| {
                for (rows) |row| {
                    for (row.constItems()) |expr| {
                        _ = try self.checkExpr(expr, ctes, ectx);
                    }
                }
            },
            .query => |q| {
                _ = try self.checkQuery(q, ctes);
            },
            .default_values => {},
        }
        const target_scope = try self.newScope(ctes);
        const alias_key = if (ins.alias) |a| try self.nameKey(a) else table.key;
        const alias_display = if (ins.alias) |a| self.nameText(a) else table.name;
        try target_scope.bindings.append(self.alloc, self.makeBinding(alias_key, alias_display, cols, table));
        for (ins.on_conflicts.constItems()) |oc| {
            try self.checkOnConflict(oc, target_scope, table, cols, strict_table);
        }
        return self.checkReturning(ins.returning.constItems(), target_scope);
    }

    // Target columns.
    var targets: SmallVector(usize, 8) = .{};
    if (ins.columns.len > 0) {
        for (ins.columns.constItems()) |col_name| {
            const key = try self.nameKey(col_name);
            const found = findDmlTarget(cols, table, key);
            if (found == null) {
                try self.fail(col_name.span, .unknown_column, self.nameText(col_name), "no such column: {s}", .{self.nameText(col_name)});
                try self.recordResolution(col_name.span, .column, .unresolved, table.name, "", 0);
                continue;
            }
            try self.recordResolution(col_name.span, .column, .resolved, table.name, cols[found.?].name, 0);
            // PostgreSQL rejects a column specified
            // more than once; SQLite accepts it (the
            // later value wins).
            if (self.dialect.strict_types) {
                for (targets.constItems()) |t| {
                    if (t == found.?) {
                        try self.fail(col_name.span, .duplicate_column, self.nameText(col_name), "duplicate column in INSERT list: {s}", .{self.nameText(col_name)});
                    }
                }
            }
            if (cols[found.?].generated) {
                try self.fail(col_name.span, .generated_column_write, cols[found.?].name, "cannot write generated column: {s}", .{cols[found.?].name});
            }
            try targets.append(self.alloc, found.?);
        }
    } else {
        for (cols, 0..) |c, ci| {
            if (!c.generated and !c.insert_excluded) try targets.append(self.alloc, ci);
        }
    }

    // Untargeted columns fill with their DEFAULT or
    // NULL; a NOT NULL column without a default fails
    // at execution, not at prepare time, so omission
    // is not a checker rejection.

    // Source.
    switch (ins.source) {
        .values => |rows| {
            const ectx: ExprCtx = .{ .allow_agg = false, .allow_window = false };
            for (rows) |row| {
                if (row.len != targets.len) {
                    try self.fail(ins.span, .arity_mismatch, "", "INSERT VALUES row has {d} expressions for {d} target columns", .{ row.len, targets.len });
                }
                const n = @min(row.len, targets.len);
                for (row.constItems()[0..n], targets.constItems()[0..n]) |expr, ti| {
                    try self.checkInsertValue(expr, &cols[ti], ctes, ectx, strict_table);
                }
                for (row.constItems()[n..]) |expr| {
                    _ = try self.checkExpr(expr, ctes, ectx);
                }
            }
        },
        .query => |q| {
            const outcome = try self.checkQuery(q, ctes);
            if (outcome.cols.len != targets.len) {
                try self.fail(ins.span, .arity_mismatch, "", "INSERT source returns {d} columns for {d} target columns", .{ outcome.cols.len, targets.len });
            }
            const n = @min(outcome.cols.len, targets.len);
            for (outcome.cols[0..n], targets.constItems()[0..n]) |src, ti| {
                try self.checkAssignable(ins.span, &cols[ti], .{
                    .class = src.class,
                    .nullable = src.nullable,
                }, strict_table);
            }
        },
        .default_values => {},
    }

    // Target scope for ON CONFLICT and RETURNING.
    const target_scope = try self.newScope(ctes);
    const alias_key = if (ins.alias) |a| try self.nameKey(a) else table.key;
    const alias_display = if (ins.alias) |a| self.nameText(a) else table.name;
    try target_scope.bindings.append(self.alloc, self.makeBinding(alias_key, alias_display, cols, table));

    for (ins.on_conflicts.constItems()) |oc| {
        try self.checkOnConflict(oc, target_scope, table, cols, strict_table);
    }
    return self.checkReturning(ins.returning.constItems(), target_scope);
}

pub fn isIntegerPk(table: *const Table, col: ColInfo) bool {
    return col.primary_key and col.class == .integer and table.hasIntegerPrimaryKey();
}

pub fn checkInsertValue(self: anytype, expr: *const Expr, target: *const ColInfo, scope: *Scope, ectx: ExprCtx, strict_table: bool) CheckError!void {
    if (expr.kind == .default) {
        // DEFAULT on a NOT NULL column without a default
        // fails at execution, not at prepare time.
        return;
    }
    const info = try self.checkExpr(expr, scope, ectx);
    try self.checkAssignable(expr.span, target, info, strict_table);
}

pub fn checkOnConflict(self: anytype, oc: ast.Insert.OnConflict, target_scope: *Scope, table: *const Table, cols: []const ColInfo, strict_table: bool) CheckError!void {
    if (oc.target) |target| {
        if (target.constraint_name != null) {
            try self.noteUnchecked(tableSpan(table), "ON CONFLICT constraint name");
        }
        for (target.columns.constItems()) |indexed| {
            try self.checkIndexedColumn(indexed, target_scope);
        }
        try self.checkConflictTarget(target, table, cols);
        if (target.where) |where| {
            const info = try self.checkExpr(where, target_scope, .{ .allow_agg = false, .allow_window = false });
            try self.checkBooleanOperand(where.span, info, "ON CONFLICT WHERE");
        }
    }
    switch (oc.action) {
        .nothing => {},
        .update => |update| {
            if (oc.target == null and self.dialect.strict_types) {
                try self.fail(tableSpan(table), .constraint_violation, table.name, "ON CONFLICT DO UPDATE requires a conflict target", .{});
            }
            const scope = try self.newScope(target_scope.parent);
            // Target binding plus the excluded binding.
            for (target_scope.bindings.constItems()) |b| {
                try scope.bindings.append(self.alloc, b);
            }
            const excluded_key = try self.rawKey("excluded");
            try scope.bindings.append(self.alloc, self.makeBinding(excluded_key, "excluded", cols, table));
            for (update.assignments.constItems()) |assignment| {
                try self.checkAssignment(assignment, scope, table, cols, strict_table);
            }
            if (update.where) |where| {
                const info = try self.checkExpr(where, scope, .{ .allow_agg = false, .allow_window = false });
                try self.checkBooleanOperand(where.span, info, "WHERE");
            }
        },
    }
}

/// SQLite requires an ON CONFLICT target to match a
/// PRIMARY KEY or UNIQUE constraint (a partial-index
/// target must also match the index predicate, which
/// is not modeled and stays unchecked).
pub fn checkConflictTarget(self: anytype, target: ast.Insert.Target, table: *const Table, cols: []const ColInfo) CheckError!void {
    if (self.dialect.strict_types) return;
    var keys: SmallVector([]const u8, 4) = .{};
    var parts: SmallVector([]const u8, 4) = .{};
    var has_expr = false;
    for (target.columns.constItems()) |indexed| {
        switch (indexed.kind) {
            .column => |name| {
                const k = try self.nameKey(name);
                try keys.append(self.alloc, k);
                try parts.append(self.alloc, k);
            },
            .expr => |e| {
                has_expr = true;
                const normalized = try self.normalizePredicateText(e.span.slice(self.source));
                try parts.append(self.alloc, try std.fmt.allocPrint(self.alloc, "\x01{s}", .{normalized}));
            },
        }
    }
    const setEql = struct {
        fn f(a: []const []const u8, b: []const []const u8) bool {
            if (a.len != b.len) return false;
            for (a) |x| {
                var found = false;
                for (b) |y| {
                    if (std.mem.eql(u8, x, y)) found = true;
                }
                if (!found) return false;
            }
            return true;
        }
    }.f;
    const inference: ?[]const u8 = if (target.where) |where|
        try self.normalizePredicateText(where.span.slice(self.source))
    else
        null;
    // Primary key and constraint unique sets match
    // regardless of an inference predicate.
    var pk: SmallVector([]const u8, 4) = .{};
    for (cols) |c| {
        if (c.primary_key) try pk.append(self.alloc, c.key);
    }
    if (!has_expr and pk.len > 0 and setEql(keys.constItems(), pk.constItems())) return;
    if (!table.without_rowid and !table.is_view and keys.len == 1) {
        const k = keys.constItems()[0];
        if (std.mem.eql(u8, k, "rowid") or std.mem.eql(u8, k, "_rowid_") or std.mem.eql(u8, k, "oid")) return;
    }
    if (!has_expr) {
        for (table.uniques) |set| {
            if (setEql(keys.constItems(), set)) return;
        }
    }
    // Unique indexes: a non-partial index matches any
    // inference predicate; a partial index matches
    // only an inference predicate equal to its own
    // (SQLite's implication prover accepts more, but
    // equality is the modeled subset).
    for (self.indexes) |idx| {
        if (!idx.unique or !std.mem.eql(u8, idx.table_key, table.key)) continue;
        var idx_parts: SmallVector([]const u8, 4) = .{};
        for (idx.columns, 0..) |ck, ci| {
            const et = if (ci < idx.expr_texts.len) idx.expr_texts[ci] else "";
            if (et.len > 0) {
                const normalized = try self.normalizePredicateText(et);
                try idx_parts.append(self.alloc, try std.fmt.allocPrint(self.alloc, "\x01{s}", .{normalized}));
            } else {
                try idx_parts.append(self.alloc, ck);
            }
        }
        if (!setEql(parts.constItems(), idx_parts.constItems())) continue;
        if (idx.where_text.len == 0) return;
        if (inference) |inf| {
            if (std.mem.eql(u8, inf, idx.where_text)) return;
        }
    }
    const span = if (target.columns.len > 0) target.columns.constItems()[0].span else tableSpan(table);
    try self.fail(span, .constraint_violation, table.name, "ON CONFLICT clause does not match any PRIMARY KEY or UNIQUE constraint", .{});
}

pub fn checkAssignment(self: anytype, assignment: ast.Assignment, scope: *Scope, table: *const Table, cols: []const ColInfo, strict_table: bool) CheckError!void {
    if (table.virtual and table.columns.len == 0) {
        // Assignment targets are module-defined columns:
        // unchecked, while the assigned expressions still
        // validate against the scope.
        try self.noteUnchecked(assignment.span, "assignment to virtual table column");
        for (assignment.columns.constItems()) |col_name| {
            try self.recordResolution(col_name.span, .column, .unchecked, table.name, "", 0);
        }
        switch (assignment.value) {
            .default => {},
            .expr => |expr| {
                _ = try self.checkExpr(expr, scope, .{ .allow_agg = false, .allow_window = false });
            },
            .query => |q| {
                _ = try self.checkQuery(q, scope);
            },
        }
        return;
    }
    var targets: SmallVector(usize, 4) = .{};
    for (assignment.columns.constItems()) |col_name| {
        const key = try self.nameKey(col_name);
        const found = findDmlTarget(cols, table, key);
        if (found == null) {
            try self.fail(col_name.span, .unknown_column, self.nameText(col_name), "no such column: {s}", .{self.nameText(col_name)});
            try self.recordResolution(col_name.span, .column, .unresolved, table.name, "", 0);
            continue;
        }
        try self.recordResolution(col_name.span, .column, .resolved, table.name, cols[found.?].name, 0);
        if (cols[found.?].generated) {
            try self.fail(col_name.span, .generated_column_write, cols[found.?].name, "cannot write generated column: {s}", .{cols[found.?].name});
        }
        try targets.append(self.alloc, found.?);
    }
    switch (assignment.value) {
        .default => {
            // DEFAULT on a NOT NULL column without a
            // default fails at execution, not at
            // prepare time.
        },
        .expr => |expr| {
            if (targets.len > 1) {
                if (expr.kind == .subquery) {
                    const outcome = try self.checkQuery(expr.kind.subquery, scope);
                    if (outcome.cols.len != targets.len) {
                        try self.fail(assignment.span, .arity_mismatch, "", "assignment subquery returns {d} columns for {d} target columns", .{ outcome.cols.len, targets.len });
                    }
                    const n = @min(outcome.cols.len, targets.len);
                    for (outcome.cols[0..n], targets.constItems()[0..n]) |src, ti| {
                        try self.checkAssignable(assignment.span, &cols[ti], .{
                            .class = src.class,
                            .nullable = src.nullable,
                        }, strict_table);
                    }
                } else if (expr.kind == .row) {
                    const elems = expr.kind.row.constItems();
                    if (elems.len != targets.len) {
                        try self.fail(assignment.span, .arity_mismatch, "", "assignment row has {d} expressions for {d} columns", .{ elems.len, targets.len });
                    }
                    const n = @min(elems.len, targets.len);
                    for (elems[0..n], targets.constItems()[0..n]) |e, ti| {
                        const info = try self.checkExpr(e, scope, .{ .allow_agg = false, .allow_window = false });
                        try self.checkAssignable(e.span, &cols[ti], info, strict_table);
                    }
                } else {
                    _ = try self.checkExpr(expr, scope, .{ .allow_agg = false, .allow_window = false });
                    try self.fail(assignment.span, .arity_mismatch, "", "multi-column assignment requires a row value", .{});
                }
            } else if (targets.len == 1) {
                const info = try self.checkExpr(expr, scope, .{ .allow_agg = false, .allow_window = false });
                try self.checkAssignable(expr.span, &cols[targets.constItems()[0]], info, strict_table);
            } else {
                _ = try self.checkExpr(expr, scope, .{ .allow_agg = false, .allow_window = false });
            }
        },
        .query => |q| {
            const outcome = try self.checkQuery(q, scope);
            if (outcome.cols.len != targets.len) {
                try self.fail(assignment.span, .arity_mismatch, "", "assignment subquery returns {d} columns for {d} target columns", .{ outcome.cols.len, targets.len });
            }
            const n = @min(outcome.cols.len, targets.len);
            for (outcome.cols[0..n], targets.constItems()[0..n]) |src, ti| {
                try self.checkAssignable(assignment.span, &cols[ti], .{
                    .class = src.class,
                    .nullable = src.nullable,
                }, strict_table);
            }
        },
    }
}

pub fn checkUpdate(self: anytype, upd: *const ast.Update) CheckError![]const ResultColumn {
    const ctes = try self.cteScope(upd.with);
    const table = try self.dmlTarget(upd.table.name, upd.span, .update) orelse return &.{};
    const cols = try self.dmlCols(table);
    const scope = try self.newScope(ctes);
    try scope.bindings.append(self.alloc, try self.bindingFromCols(cols, upd.table.alias, table.key, table.name, table));
    for (upd.from.constItems()) |*table_expr| {
        try self.addTableExpr(scope, table_expr, ctes);
    }
    var assigned: SmallVector(usize, 4) = .{};
    for (upd.assignments.constItems()) |assignment| {
        if (self.dialect.strict_types) {
            for (assignment.columns.constItems()) |col_name| {
                const key = try self.nameKey(col_name);
                for (cols, 0..) |c, ci| {
                    if (!std.mem.eql(u8, c.key, key)) continue;
                    for (assigned.constItems()) |a| {
                        if (a == ci) {
                            try self.fail(col_name.span, .duplicate_column, c.name, "multiple assignments to column: {s}", .{c.name});
                        }
                    }
                    try assigned.append(self.alloc, ci);
                }
            }
        }
        try self.checkAssignment(assignment, scope, table, cols, table.strict);
    }
    if (upd.where) |where| {
        const info = try self.checkExpr(where, scope, .{ .allow_agg = false, .allow_window = false });
        try self.checkBooleanOperand(where.span, info, "WHERE");
    }
    for (upd.order_by.constItems()) |term| {
        _ = try self.checkExpr(term.expr, scope, .{ .allow_agg = false, .allow_window = false });
    }
    if (upd.limit) |limit| {
        if (limit.count) |count| try self.checkLimitExpr(count, scope, "LIMIT");
        if (limit.offset) |offset| try self.checkLimitExpr(offset, scope, "OFFSET");
    }
    return self.checkReturning(upd.returning.constItems(), scope);
}

pub fn checkDelete(self: anytype, del: *const ast.Delete) CheckError![]const ResultColumn {
    const ctes = try self.cteScope(del.with);
    const table = try self.dmlTarget(del.table.name, del.span, .delete) orelse return &.{};
    const cols = try self.dmlCols(table);
    const scope = try self.newScope(ctes);
    try scope.bindings.append(self.alloc, try self.bindingFromCols(cols, del.table.alias, table.key, table.name, table));
    for (del.using.constItems()) |*table_expr| {
        try self.addTableExpr(scope, table_expr, ctes);
    }
    if (del.where) |where| {
        const info = try self.checkExpr(where, scope, .{ .allow_agg = false, .allow_window = false });
        try self.checkBooleanOperand(where.span, info, "WHERE");
    }
    for (del.order_by.constItems()) |term| {
        _ = try self.checkExpr(term.expr, scope, .{ .allow_agg = false, .allow_window = false });
    }
    if (del.limit) |limit| {
        if (limit.count) |count| try self.checkLimitExpr(count, scope, "LIMIT");
        if (limit.offset) |offset| try self.checkLimitExpr(offset, scope, "OFFSET");
    }
    return self.checkReturning(del.returning.constItems(), scope);
}
