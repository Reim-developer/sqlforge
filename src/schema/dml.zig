//! Data manipulation validation: INSERT, UPDATE, DELETE, and
//! //! RETURNING clauses.

const std = @import("std");
const ast = @import("ast");
const span_mod = @import("span");
const mem = @import("mem");
const model = @import("model.zig");
const context_mod = @import("context.zig");
const tableSpan = context_mod.tableSpan;

const Span = span_mod.Span;
const SmallVector = mem.SmallVector;
const Table = model.Table;
const ResultColumn = model.ResultColumn;
const Expr = ast.Expr;
const QualifiedName = ast.QualifiedName;

const ColInfo = context_mod.ColInfo;
const Scope = context_mod.Scope;
const ExprCtx = context_mod.ExprCtx;
const CheckError = context_mod.CheckError;

pub fn cteScope(self: anytype, with: ?ast.With) CheckError!*Scope {
    const scope = try self.newScope(null);
    if (self.rule_table) |table| {
        const cols = try self.tableCols(table);
        try scope.bindings.append(self.alloc, self.makeBinding("old", "old", cols, table));
        try scope.bindings.append(self.alloc, self.makeBinding("new", "new", cols, table));
    }
    if (with) |w| {
        for (w.ctes.constItems()) |cte| {
            try self.registerCte(scope, cte, w.recursive);
        }
    }
    return scope;
}

/// Check a RETURNING clause against `scope`,
/// which carries the target binding and any
/// FROM, USING, or source bindings. In
/// PostgreSQL mode the old and new row images
/// of the target bind as qualified-only
/// relations: under the WITH aliases where
/// written, under the default names old and
/// new otherwise, unless a scope binding
/// already carries that name (the existing
/// binding wins, as in PostgreSQL). An
/// explicit alias colliding with a scope
/// binding, a repeated OLD or NEW entry, and
/// two aliases of one name reject, as in
/// PostgreSQL. `merge` admits MERGE_ACTION()
/// in the items.
pub fn checkReturning(
    self: anytype,
    returning: ast.Returning,
    scope: *Scope,
    table: *const Table,
    cols: []const ColInfo,
    merge: bool,
) CheckError![]const ResultColumn {
    if (returning.items.len == 0) return &.{};
    if (self.dialect.mode == .postgres) {
        var old_name: ?ast.Name = null;
        var new_name: ?ast.Name = null;
        for (returning.aliases.constItems()) |alias| {
            const slot = if (alias.old) &old_name else &new_name;
            if (slot.* != null) {
                const word: []const u8 = if (alias.old) "OLD" else "NEW";
                try self.fail(alias.span, .constraint_violation, word, "{s} cannot be specified multiple times", .{word});
                continue;
            }
            slot.* = alias.name;
            const key = try self.nameKey(alias.name);
            for (scope.bindings.constItems()) |b| {
                if (std.mem.eql(u8, b.key, key)) {
                    try self.fail(alias.name.span, .duplicate_table, self.nameText(alias.name), "table name specified more than once: {s}", .{self.nameText(alias.name)});
                }
            }
            for (returning.aliases.constItems()) |earlier| {
                if (earlier.name.span.start >= alias.name.span.start) continue;
                if (std.mem.eql(u8, try self.nameKey(earlier.name), key)) {
                    try self.fail(alias.name.span, .duplicate_table, self.nameText(alias.name), "table name specified more than once: {s}", .{self.nameText(alias.name)});
                }
            }
        }
        // The row images carry the target columns
        // with every column nullable: the old
        // image of an INSERT and the new image
        // of a DELETE are null rows.
        var image_cols: SmallVector(ColInfo, 8) = .{};
        for (cols) |c| {
            var copy = c;
            copy.nullable = true;
            try image_cols.append(self.alloc, copy);
        }
        const image = try self.finish(ColInfo, 8, &image_cols);
        for ([_]struct { name: ?ast.Name, word: []const u8 }{
            .{ .name = old_name, .word = "old" },
            .{ .name = new_name, .word = "new" },
        }) |side| {
            const key = if (side.name) |name|
                try self.nameKey(name)
            else
                try self.rawKey(side.word);
            const display = if (side.name) |name|
                self.nameText(name)
            else
                side.word;
            var shadowed = false;
            for (scope.bindings.constItems()) |b| {
                if (std.mem.eql(u8, b.key, key)) shadowed = true;
            }
            if (shadowed and side.name == null) continue;
            var binding = self.makeBinding(key, display, image, table);
            binding.qualified_only = true;
            if (side.name) |name| binding.name_span = name.span;
            try scope.bindings.append(self.alloc, binding);
        }
    }
    const saved_merge = self.merge_returning;
    self.merge_returning = merge;
    defer self.merge_returning = saved_merge;
    const items = try self.checkSelectItems(returning.items.constItems(), scope, .{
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
    if (table.is_materialized_view) {
        try self.fail(span, .constraint_violation, table.name, "cannot change materialized view: {s}", .{table.name});
        return null;
    }
    if (event == .insert or event == .update) {
        try self.checkGeneratedWriteLoops(table, span);
    }
    if (table.is_view) {
        if (self.dialect.view_updatable_dml and table.view_updatable) return table;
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
    if (table.is_view and !(self.dialect.view_updatable_dml and table.view_updatable)) {
        // Writable only through an INSTEAD OF trigger
        // (dmlTarget gates that): every view column is
        // a valid target for the trigger.
        var out: SmallVector(ColInfo, 8) = .{};
        for (cols) |c| {
            var copy = c;
            copy.updatable = true;
            try out.append(self.alloc, copy);
        }
        return self.finish(ColInfo, 8, &out);
    }
    if (!self.dialect.rowid_columns or table.without_rowid or table.is_view or table.hasIntegerPrimaryKey()) return cols;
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
pub fn findDmlTarget(self: anytype, cols: []const ColInfo, table: *const Table, key: []const u8) ?usize {
    for (cols, 0..) |c, ci| {
        if (std.mem.eql(u8, c.key, key)) return ci;
    }
    if (self.dialect.rowid_columns and
        (std.mem.eql(u8, key, "rowid") or std.mem.eql(u8, key, "_rowid_") or std.mem.eql(u8, key, "oid")))
    {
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

/// Resolve a DML target column list (INSERT columns or
/// assignment columns) to column indexes, recording
/// each resolution and rejecting unknown and generated
/// columns. `duplicate_message`, when set, rejects a
/// column named more than once (strict INSERT lists).
pub fn resolveTargets(
    self: anytype,
    names: []const ast.Name,
    table: *const Table,
    cols: []const ColInfo,
    duplicate_message: ?[]const u8,
) CheckError![]const usize {
    var targets: SmallVector(usize, 8) = .{};
    for (names) |col_name| {
        const key = try self.nameKey(col_name);
        const found = findDmlTarget(self, cols, table, key);
        if (found == null) {
            try self.failRes(col_name.span, col_name.span, .unknown_column, self.nameText(col_name), .column, .unresolved, table.name, "", "no such column: {s}", .{self.nameText(col_name)});
            continue;
        }
        try self.recordResolution(col_name.span, .column, .resolved, table.name, cols[found.?].name, 0);
        if (duplicate_message) |msg| {
            for (targets.constItems()) |t| {
                if (t == found.?) {
                    try self.fail(col_name.span, .duplicate_column, self.nameText(col_name), "{s}: {s}", .{ msg, self.nameText(col_name) });
                }
            }
        }
        if (!cols[found.?].updatable) {
            try self.fail(col_name.span, .generated_column_write, cols[found.?].name, "cannot insert into column: {s}", .{cols[found.?].name});
        }
        try targets.append(self.alloc, found.?);
    }
    return self.finish(usize, 8, &targets);
}

/// Resolve an INSERT target list: root columns
/// resolve as in resolveTargets; indirection path
/// steps are installation properties of the column
/// type and stay unchecked with an inventory
/// entry, while subscript expressions check in
/// `scope`. A plain target duplicates any earlier
/// target of the same column; a path target
/// duplicates only an earlier plain target, as in
/// PostgreSQL.
pub fn resolveInsertTargets(
    self: anytype,
    targets: []const ast.InsertTarget,
    table: *const Table,
    cols: []const ColInfo,
    duplicate_message: ?[]const u8,
    scope: *Scope,
) CheckError![]const usize {
    var resolved: SmallVector(usize, 8) = .{};
    for (targets, 0..) |target, i| {
        const key = try self.nameKey(target.name);
        const found = findDmlTarget(self, cols, table, key);
        if (found == null) {
            try self.failRes(target.name.span, target.name.span, .unknown_column, self.nameText(target.name), .column, .unresolved, table.name, "", "no such column: {s}", .{self.nameText(target.name)});
            continue;
        }
        try self.recordResolution(target.name.span, .column, .resolved, table.name, cols[found.?].name, 0);
        if (duplicate_message) |msg| {
            for (targets[0..i]) |earlier| {
                const earlier_key = try self.nameKey(earlier.name);
                if (!std.mem.eql(u8, earlier_key, key)) continue;
                if (target.path.len == 0 or earlier.path.len == 0) {
                    try self.fail(target.name.span, .duplicate_column, self.nameText(target.name), "{s}: {s}", .{ msg, self.nameText(target.name) });
                }
            }
        }
        if (!cols[found.?].updatable) {
            try self.fail(target.name.span, .generated_column_write, cols[found.?].name, "cannot insert into column: {s}", .{cols[found.?].name});
        }
        if (target.path.len > 0) {
            if (target.path[target.path.len - 1] == .star) {
                try self.fail(target.span, .constraint_violation, self.nameText(target.name), "row expansion via \"*\" is not supported here", .{});
            }
            try self.noteUnchecked(target.span, "INSERT target indirection");
            for (target.path) |step| {
                if (step == .subscript) {
                    if (step.subscript.lower) |lower| {
                        _ = try self.checkExpr(lower, scope, .{ .allow_agg = false, .allow_window = false });
                    }
                    if (step.subscript.upper) |upper| {
                        _ = try self.checkExpr(upper, scope, .{ .allow_agg = false, .allow_window = false });
                    }
                }
            }
        }
        try resolved.append(self.alloc, found.?);
    }
    return self.finish(usize, 8, &resolved);
}

/// The shared UPDATE/DELETE tail: WHERE boolean check,
/// ORDER BY expressions, LIMIT/OFFSET, and RETURNING.
pub fn checkDmlTail(
    self: anytype,
    scope: *Scope,
    where: ?*const Expr,
    order_by: []const ast.OrderItem,
    limit: ?ast.Limit,
    returning: ast.Returning,
    table: *const Table,
    cols: []const ColInfo,
) CheckError![]const ResultColumn {
    if (where) |w| {
        const info = try self.checkExpr(w, scope, .{ .allow_agg = false, .allow_window = false, .allow_set_returning = false });
        try self.checkBooleanOperand(w.span, info, "WHERE");
    }
    for (order_by) |term| {
        _ = try self.checkExpr(term.expr, scope, .{ .allow_agg = false, .allow_window = false });
    }
    if (limit) |lim| {
        if (lim.count) |count| try self.checkLimitExpr(count, scope, "LIMIT");
        if (lim.offset) |offset| try self.checkLimitExpr(offset, scope, "OFFSET");
    }
    return self.checkReturning(returning, scope, table, cols, false);
}

pub fn checkInsert(self: anytype, ins: *const ast.Insert) CheckError![]const ResultColumn {
    const saved_merge_returning = self.merge_returning;
    self.merge_returning = false;
    defer self.merge_returning = saved_merge_returning;
    const saved_overriding = self.overriding_system;
    self.overriding_system = ins.overriding_system orelse false;
    defer self.overriding_system = saved_overriding;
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
        for (ins.columns.constItems()) |target| {
            try self.recordResolution(target.name.span, .column, .unchecked, table.name, "", 0);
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
            .set => |set| {
                for (set.assignments.constItems()) |assignment| {
                    if (assignment.value == .expr) _ = try self.checkExpr(assignment.value.expr, ctes, ectx);
                }
            },
        }
        const target_scope = try self.newScope(ctes);
        const alias_key = if (ins.alias) |a| try self.nameKey(a) else table.key;
        const alias_display = if (ins.alias) |a| self.nameText(a) else table.name;
        try target_scope.bindings.append(self.alloc, self.makeBinding(alias_key, alias_display, cols, table));
        for (ins.on_conflicts.constItems()) |oc| {
            try self.checkOnConflict(oc, target_scope, table, cols, strict_table);
        }
        return self.checkReturning(ins.returning, target_scope, table, cols, false);
    }

    // Target columns.
    var targets: SmallVector(usize, 8) = .{};
    if (ins.columns.len > 0) {
        // PostgreSQL rejects a column specified
        // more than once; SQLite accepts it (the
        // later value wins).
        const dup_msg: ?[]const u8 = if (self.dialect.duplicate_dml_targets_reject) "duplicate column in INSERT list" else null;
        for (try self.resolveInsertTargets(ins.columns.constItems(), table, cols, dup_msg, ctes)) |t| {
            try targets.append(self.alloc, t);
        }
    } else if (self.dialect.insert_targets == .positional) {
        // PostgreSQL targets columns positionally;
        // a short row leaves the rest at defaults,
        // and a generated column in the supplied
        // prefix rejects unless the value is DEFAULT.
        for (cols, 0..) |c, ci| {
            if (!c.insert_excluded and !c.aux) try targets.append(self.alloc, ci);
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
                const positional = self.dialect.insert_targets == .positional and ins.columns.len == 0;
                if (row.len != targets.len and !(positional and row.len < targets.len)) {
                    try self.fail(ins.span, .arity_mismatch, "", "INSERT VALUES row has {d} expressions for {d} target columns", .{ row.len, targets.len });
                }
                const n = @min(row.len, targets.len);
                for (row.constItems()[0..n], targets.constItems()[0..n], 0..) |expr, ti, i| {
                    // An indirection target takes the
                    // element or field type, which the
                    // root column does not decide.
                    if (i < ins.columns.len and ins.columns.constItems()[i].path.len > 0) {
                        _ = try self.checkExpr(expr, ctes, ectx);
                    } else {
                        try self.checkInsertValue(expr, &cols[ti], ctes, ectx, strict_table);
                    }
                }
                for (row.constItems()[n..]) |expr| {
                    _ = try self.checkExpr(expr, ctes, ectx);
                }
            }
        },
        .query => |q| {
            const outcome = try self.checkQuery(q, ctes);
            const positional = self.dialect.insert_targets == .positional and ins.columns.len == 0;
            if (outcome.cols.len != targets.len and !(positional and outcome.cols.len < targets.len)) {
                try self.fail(ins.span, .arity_mismatch, "", "INSERT source returns {d} columns for {d} target columns", .{ outcome.cols.len, targets.len });
            }
            const n = @min(outcome.cols.len, targets.len);
            for (outcome.cols[0..n], targets.constItems()[0..n], 0..) |src, ti, i| {
                try checkGeneratedWrite(self, ins.span, &cols[ti], false);
                if (i < ins.columns.len and ins.columns.constItems()[i].path.len > 0) continue;
                try self.checkAssignable(ins.span, &cols[ti], .{
                    .class = src.class,
                    .nullable = src.nullable,
                    .element_class = src.element_class,
                    .literal = if (src.string_literal) |lit| .{ .class = .text, .text = lit, .is_string = true } else null,
                }, strict_table);
            }
        },
        .default_values => {},
        .set => |set| {
            // SET assignments name their target
            // columns; validate each like an UPDATE
            // assignment against the target scope.
            const set_scope = try self.newScope(ctes);
            const set_alias_key = if (ins.alias) |a| try self.nameKey(a) else table.key;
            const set_alias_display = if (ins.alias) |a| self.nameText(a) else table.name;
            try set_scope.bindings.append(self.alloc, self.makeBinding(set_alias_key, set_alias_display, cols, table));
            for (set.assignments.constItems()) |assignment| {
                try self.checkAssignment(assignment, set_scope, table, cols, strict_table);
            }
        },
    }

    // Target scope for ON CONFLICT and RETURNING.
    const target_scope = try self.newScope(ctes);
    const alias_key = if (ins.alias) |a| try self.nameKey(a) else table.key;
    const alias_display = if (ins.alias) |a| self.nameText(a) else table.name;
    try target_scope.bindings.append(self.alloc, self.makeBinding(alias_key, alias_display, cols, table));

    for (ins.on_conflicts.constItems()) |oc| {
        try self.checkOnConflict(oc, target_scope, table, cols, strict_table);
    }
    if (ins.on_duplicate) |od| {
        const dup_scope = try self.newScope(target_scope.parent);
        for (target_scope.bindings.constItems()) |b| try dup_scope.bindings.append(self.alloc, b);
        if (ins.values_alias) |alias| {
            try dup_scope.bindings.append(self.alloc, self.makeBinding(try self.nameKey(alias), self.nameText(alias), cols, table));
        }
        for (od.assignments.constItems()) |assignment| {
            try self.checkAssignment(assignment, dup_scope, table, cols, strict_table);
        }
    }
    return self.checkReturning(ins.returning, target_scope, table, cols, false);
}

pub fn isIntegerPk(table: *const Table, col: ColInfo) bool {
    return col.primary_key and col.class == .integer and table.hasIntegerPrimaryKey();
}

/// Generated and identity-always columns accept
/// only DEFAULT writes; identity-by-default columns
/// accept explicit values.
fn checkGeneratedWrite(self: anytype, span: Span, target: *const ColInfo, is_default: bool) CheckError!void {
    if (!target.updatable) {
        try self.fail(span, .generated_column_write, target.name, "cannot insert into column: {s}", .{target.name});
        return;
    }
    if (is_default) return;
    switch (target.generated_kind) {
        .identity_always => {
            if (!self.overriding_system) {
                try self.fail(span, .generated_column_write, target.name, "cannot write generated column: {s}", .{target.name});
            }
        },
        .stored, .virtual => {
            try self.fail(span, .generated_column_write, target.name, "cannot write generated column: {s}", .{target.name});
        },
        .none, .identity_by_default => {
            if (target.generated and target.generated_kind == .none) {
                try self.fail(span, .generated_column_write, target.name, "cannot write generated column: {s}", .{target.name});
            }
        },
    }
}

pub fn checkInsertValue(self: anytype, expr: *const Expr, target: *const ColInfo, scope: *Scope, ectx: ExprCtx, strict_table: bool) CheckError!void {
    if (expr.kind == .default) {
        if (!target.updatable) {
            try self.fail(expr.span, .generated_column_write, target.name, "cannot insert into column: {s}", .{target.name});
        }
        return;
    }
    try checkGeneratedWrite(self, expr.span, target, false);
    const info = try self.checkExpr(expr, scope, ectx);
    try self.checkAssignable(expr.span, target, info, strict_table);
}

pub fn checkOnConflict(self: anytype, oc: ast.Insert.OnConflict, target_scope: *Scope, table: *const Table, cols: []const ColInfo, strict_table: bool) CheckError!void {
    if (oc.target) |target| {
        if (target.constraint_name != null and self.dialect.upsert_target_mode != .pg_inference) {
            try self.noteUnchecked(tableSpan(table), "ON CONFLICT constraint name");
        }
        for (target.columns.constItems()) |indexed| {
            try self.checkIndexedColumn(indexed, target_scope);
        }
        const do_update = oc.action == .update;
        if (self.dialect.upsert_target_mode == .pg_inference) {
            try checkConflictTargetPg(self, target, table, cols, target_scope.bindings.constItems()[0].key, do_update);
        } else {
            try self.checkConflictTarget(target, table, cols, target_scope.bindings.constItems()[0].key);
        }
        if (target.where) |where| {
            const info = try self.checkExpr(where, target_scope, .{ .allow_agg = false, .allow_window = false });
            try self.checkBooleanOperand(where.span, info, "ON CONFLICT WHERE");
        }
    }
    switch (oc.action) {
        .nothing => {},
        .update => |update| {
            if (oc.target == null and self.dialect.upsert_do_update_requires_target) {
                try self.fail(tableSpan(table), .constraint_violation, table.name, "ON CONFLICT DO UPDATE requires a conflict target", .{});
            }
            const scope = try self.newScope(target_scope.parent);
            // Target binding plus the excluded binding.
            for (target_scope.bindings.constItems()) |b| {
                try scope.bindings.append(self.alloc, b);
            }
            const excluded_key = try self.rawKey("excluded");
            try scope.bindings.append(self.alloc, self.makeBinding(excluded_key, "excluded", cols, table));
            try self.checkAssignmentDuplicates(update.assignments.constItems(), cols);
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

/// One side of a conflict-target comparison: a
/// structural key (a column segment or an encoded
/// expression), the explicit collation written on
/// the target side, and the effective collation
/// on the index side.
const TargetPart = struct {
    key: []const u8,
    collate: ?[]const u8 = null,
    effective: []const u8 = "binary",
    rowid: bool = false,
    unknown: bool = false,
};

fn isRowidKey(key: []const u8) bool {
    return std.mem.eql(u8, key, "rowid") or std.mem.eql(u8, key, "_rowid_") or std.mem.eql(u8, key, "oid");
}

fn partMatches(tp: TargetPart, ip: TargetPart) bool {
    if (!std.mem.eql(u8, tp.key, ip.key)) return false;
    if (tp.rowid and tp.collate != null) return false;
    const collate = tp.collate orelse return true;
    return std.ascii.eqlIgnoreCase(collate, ip.effective);
}

const PartsMatch = enum { match, no, unknown };

/// Kuhn's algorithm for bipartite matching between
/// index parts (left) and target parts (right): each
/// left part searches for an augmenting path through
/// `partMatches` edges. Polynomial where naive
/// backtracking is exponential (duplicate index
/// columns with mixed collations make the naive
/// search explore every permutation). The augmenting
/// search is iterative, so stack use is constant in
/// the part count.
fn partsMatchKuhn(self: anytype, targets: []const TargetPart, indexes: []const TargetPart) CheckError!bool {
    const alloc = self.alloc;
    const n = indexes.len;
    // match_r[i]: target matched to index part i.
    // match_l[t]: index part matched to target t.
    const match_r = try alloc.alloc(i64, n);
    const match_l = try alloc.alloc(i64, n);
    @memset(match_r, -1);
    @memset(match_l, -1);
    const seen = try alloc.alloc(bool, n);
    // parent_i[t]: the index part that discovered
    // target t in the current augmenting search.
    const parent_i = try alloc.alloc(i64, n);
    const Frame = struct { i: usize, next_t: usize };
    var stack: SmallVector(Frame, 8) = .{};
    defer stack.deinit(alloc);
    for (0..n) |root| {
        @memset(seen, false);
        @memset(parent_i, -1);
        stack.len = 0;
        try stack.append(alloc, .{ .i = root, .next_t = 0 });
        var augmented = false;
        while (stack.len > 0 and !augmented) {
            const frame = &stack.items()[stack.len - 1];
            const i = frame.i;
            var descended = false;
            while (frame.next_t < n) {
                const t = frame.next_t;
                frame.next_t += 1;
                if (seen[t]) continue;
                if (!partMatches(targets[t], indexes[i])) continue;
                seen[t] = true;
                parent_i[t] = @intCast(i);
                if (match_l[t] == -1) {
                    // Augment along parent pointers.
                    var cur_t: i64 = @intCast(t);
                    while (cur_t != -1) {
                        const cur_i: usize = @intCast(parent_i[@intCast(cur_t)]);
                        const next_t = match_r[cur_i];
                        match_r[cur_i] = cur_t;
                        match_l[@intCast(cur_t)] = @intCast(cur_i);
                        cur_t = next_t;
                    }
                    augmented = true;
                    break;
                }
                try stack.append(alloc, .{ .i = @intCast(match_l[t]), .next_t = 0 });
                descended = true;
                break;
            }
            if (!descended and !augmented) stack.len -= 1;
        }
        if (!augmented) return false;
    }
    return true;
}

fn partsMatch(self: anytype, targets: []const TargetPart, indexes: []const TargetPart) CheckError!PartsMatch {
    if (targets.len != indexes.len) return .no;
    for (targets) |tp| {
        if (tp.unknown) return .unknown;
    }
    for (indexes) |ip| {
        if (ip.unknown) return .unknown;
    }
    return if (try partsMatchKuhn(self, targets, indexes)) .match else .no;
}

fn columnPart(self: anytype, table: *const Table, key: []const u8) CheckError!TargetPart {
    const predkey = @import("predkey.zig");
    if (table.column(key)) |col| {
        const ipk = col.primary_key and col.class == .integer and table.hasIntegerPrimaryKey();
        return .{
            .key = if (ipk) "ROWID" else try predkey.columnSegment(self.alloc, table.key, col.key),
            .effective = if (col.collation.len > 0) col.collation else "binary",
            .rowid = ipk,
        };
    }
    if (isRowidKey(key) and !table.without_rowid and !table.is_view) {
        return .{ .key = "ROWID", .rowid = true };
    }
    return .{ .key = try std.fmt.allocPrint(self.alloc, "U{d}:{s}", .{ key.len, key }) };
}

/// SQLite requires an ON CONFLICT target to match a
/// PRIMARY KEY or UNIQUE constraint. Matching
/// mirrors sqlite3UpsertAnalyzeTarget: target
/// columns match index columns structurally (an
/// explicit target collation must equal the index
/// column's effective collation), and a partial
/// index additionally requires the inference
/// predicate to be structurally identical to the
/// index predicate under sqlite3ExprCompare - no
/// implication reasoning is performed. Comparisons
/// the structural encoder cannot decide defer to
/// unchecked rather than guessing a verdict.
pub fn checkConflictTarget(self: anytype, target: ast.Insert.Target, table: *const Table, cols: []const ColInfo, alias_key: []const u8) CheckError!void {
    var targets: SmallVector(TargetPart, 4) = .{};
    for (target.columns.constItems()) |indexed| {
        var collate: ?[]const u8 = if (indexed.collate) |c| self.nameText(c.name) else null;
        switch (indexed.kind) {
            .column => |name| {
                var part = try columnPart(self, table, try self.nameKey(name));
                part.collate = collate;
                try targets.append(self.alloc, part);
            },
            .expr => |e| {
                var inner = e;
                if (e.kind == .collate) {
                    collate = self.nameText(e.kind.collate.name.name);
                    inner = e.kind.collate.expr;
                }
                const key = try self.encodePredicate(inner, table, alias_key);
                try targets.append(self.alloc, .{
                    .key = key orelse "",
                    .collate = collate,
                    .unknown = key == null,
                });
            },
        }
    }
    const target_parts = targets.constItems();
    // Primary key.
    var pk: SmallVector(TargetPart, 4) = .{};
    for (cols) |c| {
        if (c.primary_key) try pk.append(self.alloc, try columnPart(self, table, c.key));
    }
    if (pk.len > 0 and try partsMatch(self, target_parts, pk.constItems()) == .match) return;
    // Rowid target.
    if (target_parts.len == 1 and target_parts[0].rowid and target_parts[0].collate == null and
        !table.without_rowid and !table.is_view) return;
    // Unique constraints.
    for (table.uniques) |set| {
        var parts: SmallVector(TargetPart, 4) = .{};
        for (set) |k| try parts.append(self.alloc, try columnPart(self, table, k));
        if (try partsMatch(self, target_parts, parts.constItems()) == .match) return;
    }
    // Unique indexes.
    const inference_key: ?[]const u8 = if (target.where) |where|
        try self.encodePredicate(where, table, alias_key)
    else
        null;
    var defer_match = false;
    for (self.indexes) |idx| {
        if (!idx.unique or !std.mem.eql(u8, idx.table_key, table.key)) continue;
        var parts: SmallVector(TargetPart, 4) = .{};
        for (idx.columns, 0..) |ck, ci| {
            const explicit = if (ci < idx.collates.len) idx.collates[ci] else "";
            const is_expr = ci < idx.expr_texts.len and idx.expr_texts[ci].len > 0;
            if (is_expr) {
                const key = if (ci < idx.expr_keys.len) idx.expr_keys[ci] else "";
                try parts.append(self.alloc, .{
                    .key = key,
                    .effective = if (explicit.len > 0) explicit else "binary",
                    .unknown = key.len == 0,
                });
            } else {
                var part = try columnPart(self, table, ck);
                if (explicit.len > 0) part.effective = explicit;
                try parts.append(self.alloc, part);
            }
        }
        switch (try partsMatch(self, target_parts, parts.constItems())) {
            .no => continue,
            .unknown => {
                defer_match = true;
                continue;
            },
            .match => {},
        }
        if (idx.where_text.len == 0 and !idx.where_unknown) return;
        if (target.where == null) continue;
        if (idx.where_unknown or inference_key == null) {
            defer_match = true;
            continue;
        }
        if (std.mem.eql(u8, inference_key.?, idx.where_key)) return;
    }
    // Point at the target name itself, not at an
    // attached COLLATE clause: the failure is about
    // the target matching no constraint, not about
    // the collation name.
    const span = if (target.columns.len > 0) switch (target.columns.constItems()[0].kind) {
        .column => |name| name.span,
        .expr => |e| if (e.kind == .collate) e.kind.collate.expr.span else e.span,
    } else tableSpan(table);
    if (defer_match) {
        const defer_span = if (target.where) |where| where.span else span;
        try self.noteUnchecked(defer_span, "partial-index inference predicate");
        return;
    }
    try self.fail(span, .constraint_violation, table.name, "ON CONFLICT clause does not match any PRIMARY KEY or UNIQUE constraint", .{});
}

/// PostgreSQL ON CONFLICT inference: DO NOTHING
/// needs no matching index; DO UPDATE requires a
/// unique index or constraint whose parts match the
/// inference specification as a set (columns or
/// structural expressions, explicit collation and
/// operator class included) and whose predicate is
/// implied by the inference predicate. A named
/// constraint must exist on the table and, for
/// DO UPDATE, carry an index.
fn checkConflictTargetPg(self: anytype, target: ast.Insert.Target, table: *const Table, cols: []const ColInfo, alias_key: []const u8, do_update: bool) CheckError!void {
    _ = cols;
    if (target.constraint_name) |cname| {
        const ckey = try self.nameKey(cname);
        var found: ?model.Constraint = null;
        for (table.constraints) |c| {
            if (std.mem.eql(u8, c.key, ckey)) found = c;
        }
        if (found == null) {
            try self.fail(cname.span, .constraint_violation, self.nameText(cname), "constraint does not exist for table {s}: {s}", .{ table.name, self.nameText(cname) });
            return;
        }
        if (do_update and found.?.kind != .primary_key and found.?.kind != .unique) {
            try self.fail(cname.span, .constraint_violation, self.nameText(cname), "constraint in ON CONFLICT clause has no associated index: {s}", .{self.nameText(cname)});
        }
        return;
    }
    if (!do_update) return;
    // Inference parts.
    const PgPart = struct {
        key: []const u8,
        collate: ?[]const u8 = null,
        opclass: []const u8 = "",
        unknown: bool = false,
    };
    var targets: SmallVector(PgPart, 4) = .{};
    for (target.columns.constItems()) |indexed| {
        var collate: ?[]const u8 = if (indexed.collate) |c| try self.nameKey(c.name) else null;
        const opclass: []const u8 = if (indexed.opclass) |oc| blk: {
            const parts = oc.parts.constItems();
            break :blk try std.ascii.allocLowerString(self.alloc, self.nameText(parts[parts.len - 1]));
        } else "";
        switch (indexed.kind) {
            .column => |name| {
                const ckey = try self.nameKey(name);
                const part = try columnPart(self, table, ckey);
                try targets.append(self.alloc, .{ .key = part.key, .collate = collate, .opclass = opclass });
            },
            .expr => |e| {
                var inner = e;
                if (e.kind == .collate) {
                    collate = try self.nameKey(e.kind.collate.name.name);
                    inner = e.kind.collate.expr;
                }
                const key = try self.encodePredicate(inner, table, alias_key);
                try targets.append(self.alloc, .{
                    .key = key orelse "",
                    .collate = collate,
                    .opclass = opclass,
                    .unknown = key == null,
                });
            },
        }
    }
    const inference_bounds: @TypeOf(self.*).PredicateBounds = if (target.where) |where|
        try self.extractPredicateBounds(where, table)
    else
        .{ .bounds = &.{}, .complete = false };
    const inference_key: ?[]const u8 = if (target.where) |where|
        try self.encodePredicate(where, table, alias_key)
    else
        null;
    var defer_match = false;
    // Candidate part sets: primary key, unique
    // constraints, unique indexes.
    const Candidate = struct {
        parts: []const PgPart,
        predicate: ?model.Index = null,
    };
    var candidates: SmallVector(Candidate, 4) = .{};
    {
        var pk: SmallVector(PgPart, 4) = .{};
        for (table.columns) |c| {
            if (c.primary_key) {
                const part = try columnPart(self, table, c.key);
                try pk.append(self.alloc, .{ .key = part.key });
            }
        }
        if (pk.len > 0) try candidates.append(self.alloc, .{ .parts = try self.finish(PgPart, 4, &pk) });
    }
    for (table.uniques) |set| {
        var parts: SmallVector(PgPart, 4) = .{};
        for (set) |k| {
            const part = try columnPart(self, table, k);
            try parts.append(self.alloc, .{ .key = part.key });
        }
        try candidates.append(self.alloc, .{ .parts = try self.finish(PgPart, 4, &parts) });
    }
    for (self.indexes) |idx| {
        if (!idx.unique or !std.mem.eql(u8, idx.table_key, table.key)) continue;
        var parts: SmallVector(PgPart, 4) = .{};
        for (idx.columns, 0..) |ck, ci| {
            const is_expr = ci < idx.expr_texts.len and idx.expr_texts[ci].len > 0;
            const explicit_collate = if (ci < idx.collates.len) idx.collates[ci] else "";
            const opclass = if (ci < idx.opclasses.len) idx.opclasses[ci] else "";
            if (is_expr) {
                const key = if (ci < idx.expr_keys.len) idx.expr_keys[ci] else "";
                try parts.append(self.alloc, .{
                    .key = key,
                    .collate = if (explicit_collate.len > 0) explicit_collate else null,
                    .opclass = opclass,
                    .unknown = key.len == 0,
                });
            } else {
                const part = try columnPart(self, table, ck);
                try parts.append(self.alloc, .{
                    .key = part.key,
                    .collate = if (explicit_collate.len > 0) explicit_collate else null,
                    .opclass = opclass,
                });
            }
        }
        try candidates.append(self.alloc, .{ .parts = try self.finish(PgPart, 4, &parts), .predicate = idx });
    }
    for (candidates.constItems()) |cand| {
        if (cand.parts.len != targets.len) continue;
        // Set match with collation/opclass equality
        // where the inference specifies them. An
        // explicit inference collation must equal
        // the index effective collation; the default
        // collation is not "C", so a candidate with
        // no explicit collation does not match an
        // explicit one.
        var used: [64]bool = @splat(false);
        var matched = true;
        var unknown = false;
        for (targets.constItems()) |tp| {
            if (tp.unknown) unknown = true;
            var found = false;
            for (cand.parts, 0..) |cp, ci| {
                if (ci >= used.len or used[ci]) continue;
                if (cp.unknown) unknown = true;
                if (!std.mem.eql(u8, tp.key, cp.key)) continue;
                if (tp.collate) |tc| {
                    if (cp.collate == null or !std.mem.eql(u8, tc, cp.collate.?)) continue;
                }
                if (tp.opclass.len > 0 and !std.mem.eql(u8, tp.opclass, cp.opclass)) continue;
                used[ci] = true;
                found = true;
                break;
            }
            if (!found) {
                matched = false;
                break;
            }
        }
        if (!matched) {
            if (unknown) defer_match = true;
            continue;
        }
        // Predicate implication.
        if (cand.predicate) |idx| {
            if (idx.where_text.len == 0 and !idx.where_unknown) return;
            if (target.where == null) continue;
            if (inference_key != null and std.mem.eql(u8, inference_key.?, idx.where_key)) return;
            if (idx.predicate_bounds_complete and inference_bounds.bounds.len > 0) {
                if (predicateImplies(inference_bounds.bounds, idx.predicate_bounds)) return;
                if (inference_bounds.complete) continue;
                defer_match = true;
                continue;
            }
            defer_match = true;
            continue;
        }
        return;
    }
    const span = if (target.columns.len > 0) switch (target.columns.constItems()[0].kind) {
        .column => |name| name.span,
        .expr => |e| e.span,
    } else tableSpan(table);
    if (defer_match) {
        try self.noteUnchecked(span, "partial-index inference predicate");
        return;
    }
    try self.fail(span, .constraint_violation, table.name, "there is no unique or exclusion constraint matching the ON CONFLICT specification", .{});
}

/// Does the inference predicate (a conjunction of
/// simple bounds) imply every bound of the index
/// predicate?
fn predicateImplies(inference: []const model.PredicateBound, index_bounds: []const model.PredicateBound) bool {
    for (index_bounds) |ib| {
        var implied = false;
        for (inference) |fb| {
            if (!std.mem.eql(u8, fb.column_key, ib.column_key)) continue;
            if (boundImplies(fb, ib)) implied = true;
        }
        if (!implied) return false;
    }
    return true;
}

fn boundImplies(fb: model.PredicateBound, ib: model.PredicateBound) bool {
    if (ib.op == .is_not_null) {
        return fb.op == .is_not_null or fb.op == .eq or fb.op == .gt or
            fb.op == .ge or fb.op == .lt or fb.op == .le;
    }
    if (fb.op == .is_not_null) return false;
    const fv = std.fmt.parseFloat(f64, fb.value) catch return std.mem.eql(u8, fb.value, ib.value) and fb.op == ib.op;
    const iv = std.fmt.parseFloat(f64, ib.value) catch return false;
    return switch (ib.op) {
        .gt => (fb.op == .gt and fv >= iv) or (fb.op == .ge and fv > iv) or (fb.op == .eq and fv > iv),
        .ge => (fb.op == .ge and fv >= iv) or (fb.op == .gt and fv >= iv) or (fb.op == .eq and fv >= iv),
        .lt => (fb.op == .lt and fv <= iv) or (fb.op == .le and fv < iv) or (fb.op == .eq and fv < iv),
        .le => (fb.op == .le and fv <= iv) or (fb.op == .lt and fv <= iv) or (fb.op == .eq and fv <= iv),
        .eq => fb.op == .eq and fv == iv,
        .is_not_null => false,
    };
}

/// Resolve SET assignment targets to column
/// indexes. A plain target duplicates an
/// earlier target of the same column in the
/// same list; an indirection target (field
/// or subscript path) duplicates only an
/// earlier plain target, as in PostgreSQL.
/// The indirection steps are installation
/// properties of the column type and stay
/// unchecked with an inventory entry, while
/// subscript expressions check in `scope`. A
/// trailing star step rejects, as in
/// PostgreSQL. An unknown root column
/// rejects: a qualified target such as
/// SET t.b reads as column t with a field
/// path, so it rejects unless a column t
/// exists, exactly as PostgreSQL decides it.
pub fn resolveAssignmentTargets(
    self: anytype,
    targets: []const ast.InsertTarget,
    table: *const Table,
    cols: []const ColInfo,
    scope: *Scope,
) CheckError![]const usize {
    var resolved: SmallVector(usize, 8) = .{};
    for (targets, 0..) |target, i| {
        const key = try self.nameKey(target.name);
        const found = findDmlTarget(self, cols, table, key);
        if (found == null) {
            try self.failRes(target.name.span, target.name.span, .unknown_column, self.nameText(target.name), .column, .unresolved, table.name, "", "no such column: {s}", .{self.nameText(target.name)});
            continue;
        }
        try self.recordResolution(target.name.span, .column, .resolved, table.name, cols[found.?].name, 0);
        if (self.dialect.duplicate_dml_targets_reject) {
            for (targets[0..i]) |earlier| {
                const earlier_key = try self.nameKey(earlier.name);
                if (!std.mem.eql(u8, earlier_key, key)) continue;
                if (target.path.len == 0 or earlier.path.len == 0) {
                    try self.fail(target.name.span, .duplicate_column, cols[found.?].name, "multiple assignments to column: {s}", .{cols[found.?].name});
                }
            }
        }
        if (target.path.len > 0) {
            if (target.path[target.path.len - 1] == .star) {
                try self.fail(target.span, .constraint_violation, self.nameText(target.name), "row expansion via \"*\" is not supported here", .{});
            }
            try self.noteUnchecked(target.span, "assignment target indirection");
            for (target.path) |step| {
                if (step == .subscript) {
                    if (step.subscript.lower) |lower| {
                        _ = try self.checkExpr(lower, scope, .{ .allow_agg = false, .allow_window = false });
                    }
                    if (step.subscript.upper) |upper| {
                        _ = try self.checkExpr(upper, scope, .{ .allow_agg = false, .allow_window = false });
                    }
                }
            }
        }
        try resolved.append(self.alloc, found.?);
    }
    return self.finish(usize, 8, &resolved);
}

/// Reject a column assigned more than once
/// across a SET list, under the plain and
/// indirection rule of resolveAssignmentTargets.
/// PostgreSQL only; SQLite admits repeats.
pub fn checkAssignmentDuplicates(
    self: anytype,
    assignments: []const ast.Assignment,
    cols: []const ColInfo,
) CheckError!void {
    if (!self.dialect.duplicate_dml_targets_reject) return;
    var seen: SmallVector(struct { index: usize, plain: bool }, 8) = .{};
    for (assignments) |assignment| {
        for (assignment.columns.constItems()) |target| {
            const key = try self.nameKey(target.name);
            for (cols, 0..) |c, ci| {
                if (!std.mem.eql(u8, c.key, key)) continue;
                const plain = target.path.len == 0;
                for (seen.constItems()) |earlier| {
                    if (earlier.index == ci and (plain or earlier.plain)) {
                        try self.fail(target.name.span, .duplicate_column, c.name, "multiple assignments to column: {s}", .{c.name});
                    }
                }
                try seen.append(self.alloc, .{ .index = ci, .plain = plain });
            }
        }
    }
}

pub fn checkAssignment(self: anytype, assignment: ast.Assignment, scope: *Scope, table: *const Table, cols: []const ColInfo, strict_table: bool) CheckError!void {
    if (table.virtual and table.columns.len == 0) {
        // Assignment targets are module-defined columns:
        // unchecked, while the assigned expressions still
        // validate against the scope.
        try self.noteUnchecked(assignment.span, "assignment to virtual table column");
        for (assignment.columns.constItems()) |target| {
            try self.recordResolution(target.name.span, .column, .unchecked, table.name, "", 0);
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
    for (try self.resolveAssignmentTargets(assignment.columns.constItems(), table, cols, scope)) |t| {
        try targets.append(self.alloc, t);
    }
    const row_value = assignment.value == .expr and assignment.value.expr.kind == .row;
    if (assignment.value != .default and !row_value) {
        for (targets.constItems(), 0..) |ti, i| {
            if (i < assignment.columns.len and assignment.columns.constItems()[i].path.len > 0) continue;
            try checkGeneratedWrite(self, assignment.span, &cols[ti], false);
        }
    }
    switch (assignment.value) {
        .default => {
            for (targets.constItems(), 0..) |ti, i| {
                if (i < assignment.columns.len and assignment.columns.constItems()[i].path.len > 0) {
                    try self.fail(assignment.span, .constraint_violation, cols[ti].name, "cannot set a subfield to DEFAULT", .{});
                    continue;
                }
                if (!cols[ti].updatable) {
                    try self.fail(assignment.span, .generated_column_write, cols[ti].name, "cannot update column: {s}", .{cols[ti].name});
                }
            }
        },
        .expr => |expr| {
            if (targets.len > 1) {
                if (expr.kind == .subquery) {
                    const outcome = try self.checkQuery(expr.kind.subquery, scope);
                    if (outcome.cols.len != targets.len) {
                        try self.fail(assignment.span, .arity_mismatch, "", "assignment subquery returns {d} columns for {d} target columns", .{ outcome.cols.len, targets.len });
                    }
                    const n = @min(outcome.cols.len, targets.len);
                    for (outcome.cols[0..n], targets.constItems()[0..n], 0..) |src, ti, i| {
                        if (i < assignment.columns.len and assignment.columns.constItems()[i].path.len > 0) continue;
                        try self.checkAssignable(assignment.span, &cols[ti], .{
                            .class = src.class,
                            .nullable = src.nullable,
                            .element_class = src.element_class,
                            .literal = if (src.string_literal) |lit| .{ .class = .text, .text = lit, .is_string = true } else null,
                        }, strict_table);
                    }
                } else if (expr.kind == .row) {
                    const elems = expr.kind.row.constItems();
                    if (elems.len != targets.len) {
                        try self.fail(assignment.span, .arity_mismatch, "", "assignment row has {d} expressions for {d} columns", .{ elems.len, targets.len });
                    }
                    const n = @min(elems.len, targets.len);
                    for (elems[0..n], targets.constItems()[0..n], 0..) |e, ti, i| {
                        const indirection = i < assignment.columns.len and assignment.columns.constItems()[i].path.len > 0;
                        if (e.kind == .default) {
                            if (indirection) {
                                try self.fail(e.span, .constraint_violation, cols[ti].name, "cannot set a subfield to DEFAULT", .{});
                            } else if (!cols[ti].updatable) {
                                try self.fail(e.span, .generated_column_write, cols[ti].name, "cannot update column: {s}", .{cols[ti].name});
                            }
                            continue;
                        }
                        if (!indirection) try checkGeneratedWrite(self, e.span, &cols[ti], false);
                        const info = try self.checkExpr(e, scope, .{ .allow_agg = false, .allow_window = false });
                        if (!indirection) try self.checkAssignable(e.span, &cols[ti], info, strict_table);
                    }
                } else {
                    _ = try self.checkExpr(expr, scope, .{ .allow_agg = false, .allow_window = false });
                    try self.fail(assignment.span, .arity_mismatch, "", "multi-column assignment requires a row value", .{});
                }
            } else if (targets.len == 1) {
                const info = try self.checkExpr(expr, scope, .{ .allow_agg = false, .allow_window = false });
                if (assignment.columns.len == 0 or assignment.columns.constItems()[0].path.len == 0) {
                    try self.checkAssignable(expr.span, &cols[targets.constItems()[0]], info, strict_table);
                }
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
            for (outcome.cols[0..n], targets.constItems()[0..n], 0..) |src, ti, i| {
                if (i < assignment.columns.len and assignment.columns.constItems()[i].path.len > 0) continue;
                try self.checkAssignable(assignment.span, &cols[ti], .{
                    .class = src.class,
                    .nullable = src.nullable,
                    .element_class = src.element_class,
                    .literal = if (src.string_literal) |lit| .{ .class = .text, .text = lit, .is_string = true } else null,
                }, strict_table);
            }
        },
    }
}

fn checkDuplicateBindings(self: anytype, scope: *Scope, span: Span) CheckError!void {
    if (!self.dialect.duplicate_from_binding_reject) return;
    for (scope.bindings.constItems(), 0..) |b, i| {
        if (b.key.len == 0) continue;
        for (scope.bindings.constItems()[0..i]) |other| {
            if (std.mem.eql(u8, other.key, b.key)) {
                try self.fail(span, .duplicate_table, b.display, "table name specified more than once: {s}", .{b.display});
                return;
            }
        }
    }
}

pub fn checkUpdate(self: anytype, upd: *const ast.Update) CheckError![]const ResultColumn {
    const saved_merge_returning = self.merge_returning;
    self.merge_returning = false;
    defer self.merge_returning = saved_merge_returning;
    const ctes = try self.cteScope(upd.with);
    const table = try self.dmlTarget(upd.table.name, upd.span, .update) orelse return &.{};
    const cols = try self.dmlCols(table);
    const scope = try self.newScope(ctes);
    try scope.bindings.append(self.alloc, try self.bindingFromCols(cols, upd.table.alias, table.key, table.name, table));
    for (upd.from.constItems()) |*table_expr| {
        try self.addTableExpr(scope, table_expr, ctes);
    }
    for (upd.extra_tables.constItems()) |*table_expr| {
        try self.addTableExpr(scope, table_expr, ctes);
    }
    if (upd.table_expr) |expr| {
        // The leftmost table is already bound as
        // the target; bind the join remainder.
        if (expr.kind == .join) try self.addTableExpr(scope, expr.kind.join.right, ctes);
    }
    try checkDuplicateBindings(self, scope, upd.span);
    if (upd.current_of) |cursor| {
        _ = try self.checkCursorExists(cursor);
    }
    try self.checkAssignmentDuplicates(upd.assignments.constItems(), cols);
    for (upd.assignments.constItems()) |assignment| {
        try self.checkAssignment(assignment, scope, table, cols, table.strict);
    }
    return self.checkDmlTail(scope, upd.where, upd.order_by.constItems(), upd.limit, upd.returning, table, cols);
}

pub fn checkDelete(self: anytype, del: *const ast.Delete) CheckError![]const ResultColumn {
    const saved_merge_returning = self.merge_returning;
    self.merge_returning = false;
    defer self.merge_returning = saved_merge_returning;
    const ctes = try self.cteScope(del.with);
    const table = try self.dmlTarget(del.table.name, del.span, .delete) orelse return &.{};
    const cols = try self.dmlCols(table);
    const scope = try self.newScope(ctes);
    try scope.bindings.append(self.alloc, try self.bindingFromCols(cols, del.table.alias, table.key, table.name, table));
    for (del.using.constItems()) |*table_expr| {
        try self.addTableExpr(scope, table_expr, ctes);
    }
    for (del.extra_tables.constItems()) |*table_expr| {
        try self.addTableExpr(scope, table_expr, ctes);
    }
    if (del.table_expr) |expr| {
        if (expr.kind == .join) try self.addTableExpr(scope, expr.kind.join.right, ctes);
    }
    try checkDuplicateBindings(self, scope, del.span);
    if (del.current_of) |cursor| {
        _ = try self.checkCursorExists(cursor);
    }
    return self.checkDmlTail(scope, del.where, del.order_by.constItems(), del.limit, del.returning, table, cols);
}

/// Check MERGE (PostgreSQL): the target and
/// source bindings share one scope for the join
/// condition, WHEN conditions, UPDATE
/// assignments, and INSERT values. A view target
/// is writable only through INSTEAD OF triggers
/// covering every action event, or as an
/// auto-updatable view.
pub fn checkMerge(self: anytype, merge: *const ast.Merge) CheckError![]const ResultColumn {
    const saved_merge_returning = self.merge_returning;
    self.merge_returning = false;
    defer self.merge_returning = saved_merge_returning;
    const ctes = try self.cteScope(merge.with);
    const table = try self.resolveTable(merge.target.name) orelse return &.{};
    if (table.is_materialized_view) {
        const display = try self.qualifiedText(merge.target.name);
        try self.fail(merge.span, .constraint_violation, display, "cannot change materialized view: {s}", .{display});
        return &.{};
    }
    if (table.is_sequence) {
        const display = try self.qualifiedText(merge.target.name);
        try self.fail(merge.span, .constraint_violation, display, "cannot change sequence: {s}", .{display});
        return &.{};
    }
    if (table.is_view and !(self.dialect.view_updatable_dml and table.view_updatable)) {
        var covered = true;
        for (merge.actions.constItems()) |action| {
            const event: ?DmlEvent = switch (action.action) {
                .update => .update,
                .delete => .delete,
                .insert => .insert,
                .do_nothing => null,
            };
            const ev = event orelse continue;
            var found = false;
            for (self.triggers) |trg| {
                if (!trg.instead_of or !std.mem.eql(u8, trg.table_key, table.key)) continue;
                found = switch (ev) {
                    .insert => trg.on_insert,
                    .update => trg.on_update,
                    .delete => trg.on_delete,
                };
                if (found) break;
            }
            if (!found) covered = false;
        }
        if (!covered) {
            const display = try self.qualifiedText(merge.target.name);
            try self.fail(merge.span, .constraint_violation, display, "cannot modify view: {s}", .{display});
            return &.{};
        }
    }
    try self.checkGeneratedWriteLoops(table, merge.span);
    const cols = try self.dmlCols(table);
    const scope = try self.newScope(ctes);
    // The source binding precedes the target:
    // a RETURNING star expands source columns
    // before target columns, as in PostgreSQL.
    try self.addTableExpr(scope, &merge.source, ctes);
    try scope.bindings.append(self.alloc, try self.bindingFromCols(cols, merge.target.alias, table.key, table.name, table));
    try checkDuplicateBindings(self, scope, merge.span);

    const on_info = try self.checkExpr(merge.on, scope, .{ .allow_agg = false, .allow_window = false, .allow_set_returning = false });
    try self.checkBooleanOperand(merge.on.span, on_info, "ON");

    for (merge.actions.constItems()) |action| {
        if (action.condition) |condition| {
            const info = try self.checkExpr(condition, scope, .{ .allow_agg = false, .allow_window = false, .allow_set_returning = false });
            try self.checkBooleanOperand(condition.span, info, "WHEN condition");
        }
        switch (action.action) {
            .do_nothing, .delete => {},
            .update => |assignments| {
                try self.checkAssignmentDuplicates(assignments.constItems(), cols);
                for (assignments.constItems()) |assignment| {
                    try self.checkAssignment(assignment, scope, table, cols, table.strict);
                }
            },
            .insert => |insert| {
                try checkMergeInsert(self, merge, &insert, scope, table, cols);
            },
        }
    }
    return self.checkReturning(merge.returning, scope, table, cols, true);
}

/// Check one MERGE INSERT action against the
/// target columns, mirroring the INSERT column
/// list, arity, generated-column, and
/// assignability verdicts.
fn checkMergeInsert(
    self: anytype,
    merge: *const ast.Merge,
    insert: *const ast.Merge.InsertAction,
    scope: *Scope,
    table: *const Table,
    cols: []const ColInfo,
) CheckError!void {
    var targets: SmallVector(usize, 8) = .{};
    if (insert.columns.len > 0) {
        for (try self.resolveInsertTargets(insert.columns.constItems(), table, cols, "duplicate column in INSERT list", scope)) |t| {
            try targets.append(self.alloc, t);
        }
    } else {
        for (cols, 0..) |c, ci| {
            if (!c.insert_excluded and !c.aux) try targets.append(self.alloc, ci);
        }
    }
    if (!insert.default_values and insert.values.len != targets.len and insert.values.len > targets.len) {
        try self.fail(merge.span, .arity_mismatch, "", "INSERT VALUES row has {d} expressions for {d} target columns", .{ insert.values.len, targets.len });
    }
    const saved = self.overriding_system;
    self.overriding_system = insert.overriding_system orelse false;
    defer self.overriding_system = saved;
    const n = @min(insert.values.len, targets.len);
    for (insert.values.constItems()[0..n], targets.constItems()[0..n], 0..) |expr, ti, i| {
        if (i < insert.columns.len and insert.columns.constItems()[i].path.len > 0) {
            _ = try self.checkExpr(expr, scope, .{ .allow_agg = false, .allow_window = false });
        } else {
            try self.checkInsertValue(expr, &cols[ti], scope, .{ .allow_agg = false, .allow_window = false }, table.strict);
        }
    }
    for (insert.values.constItems()[n..]) |expr| {
        _ = try self.checkExpr(expr, scope, .{ .allow_agg = false, .allow_window = false });
    }
}
