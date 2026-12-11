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
        try self.checkConflictTarget(target, table, cols, target_scope.bindings.constItems()[0].key);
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
    if (self.dialect.strict_types) return;
    var targets: SmallVector(TargetPart, 4) = .{};
    for (target.columns.constItems()) |indexed| {
        var collate: ?[]const u8 = if (indexed.collate) |c| self.nameText(c) else null;
        switch (indexed.kind) {
            .column => |name| {
                var part = try columnPart(self, table, try self.nameKey(name));
                part.collate = collate;
                try targets.append(self.alloc, part);
            },
            .expr => |e| {
                var inner = e;
                if (e.kind == .collate) {
                    collate = self.nameText(e.kind.collate.name);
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
