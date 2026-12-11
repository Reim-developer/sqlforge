//! Query validation: SELECT cores, table expressions, grouping,
//! //! CTEs, set operations, and result columns.

const std = @import("std");
const ast = @import("ast");
const span_mod = @import("span");
const mem = @import("mem");
const model = @import("model.zig");
const check = @import("check.zig");
const className = check.className;
const findBinding = check.findBinding;
const findCte = check.findCte;
const bindingCol = check.bindingCol;

const Span = span_mod.Span;
const SmallVector = mem.SmallVector;
const Table = model.Table;
const ResultColumn = model.ResultColumn;
const Expr = ast.Expr;
const Query = ast.Query;
const Name = ast.Name;

const joinClasses = check.joinClasses;
const parseOrdinal = check.parseOrdinal;
const ColInfo = check.ColInfo;
const Binding = check.Binding;
const Scope = check.Scope;
const Resolved = check.Resolved;
const ExprInfo = check.ExprInfo;
const AliasMode = check.AliasMode;
const ExprCtx = check.ExprCtx;
const AliasEntry = check.AliasEntry;
const GroupCtx = check.GroupCtx;
const QueryOutcome = check.QueryOutcome;
const CheckError = check.CheckError;

pub fn checkQuery(self: anytype, query: *const Query, outer: ?*Scope) CheckError!QueryOutcome {
    const scope = try self.newScope(outer);
    if (query.with) |with| {
        for (with.ctes.constItems()) |cte| {
            try self.registerCte(scope, cte, with.recursive);
        }
    }
    try checkCompoundLimit(self, query);
    const outcome = try self.checkQueryBody(query.body, scope);
    if (query.order_by.len > 0) {
        try self.checkOrderBy(query.order_by.constItems(), outcome);
    }
    if (query.limit) |limit| {
        const limit_scope = outcome.order_scope orelse scope;
        if (limit.count) |count| try self.checkLimitExpr(count, limit_scope, "LIMIT");
        if (limit.offset) |offset| try self.checkLimitExpr(offset, limit_scope, "OFFSET");
    }
    return outcome;
}

pub fn registerCte(self: anytype, scope: *Scope, cte: ast.Cte, recursive: bool) CheckError!void {
    const key = try self.nameKey(cte.name);
    // Data-modifying CTE bodies (PostgreSQL): validate the
    // DML statement and expose its RETURNING columns. The
    // data-modifying effect itself is outside the checker's
    // model and is reported unchecked.
    switch (cte.body) {
        .query => {},
        .insert => |ins| {
            try self.noteUnchecked(cte.span, "data-modifying CTE");
            const cols = try self.checkInsert(ins);
            return self.registerCteCols(scope, cte, key, cols);
        },
        .update => |upd| {
            try self.noteUnchecked(cte.span, "data-modifying CTE");
            const cols = try self.checkUpdate(upd);
            return self.registerCteCols(scope, cte, key, cols);
        },
        .delete => |del| {
            try self.noteUnchecked(cte.span, "data-modifying CTE");
            const cols = try self.checkDelete(del);
            return self.registerCteCols(scope, cte, key, cols);
        },
    }
    const cte_query = cte.body.query;
    if (recursive) {
        // Pre-register so the body can reference the
        // CTE itself; columns come from the explicit
        // list or the anchor branch.
        var cols: SmallVector(ColInfo, 8) = .{};
        if (cte.columns.len > 0) {
            for (cte.columns.constItems()) |col| {
                try cols.append(self.alloc, .{
                    .name = self.nameText(col),
                    .key = try self.nameKey(col),
                    .class = .any,
                    .nullable = true,
                });
            }
        } else {
            const anchor = try self.checkQueryBodyFirstBranch(cte_query.body, scope);
            for (anchor.cols) |rc| {
                try cols.append(self.alloc, .{
                    .name = rc.name,
                    .key = try self.rawKey(rc.name),
                    .class = rc.class,
                    .nullable = rc.nullable,
                });
            }
        }
        try scope.ctes.append(self.alloc, .{
            .key = key,
            .display = self.nameText(cte.name),
            .cols = try self.finish(ColInfo, 8, &cols),
        });
        const outcome = try self.checkQuery(cte_query, scope);
        if (outcome.cols.len != cols.len) {
            try self.fail(cte.span, .arity_mismatch, self.nameText(cte.name), "recursive CTE column count mismatch: {d} vs {d}", .{ cols.len, outcome.cols.len });
        }
        return;
    }
    const outcome = try self.checkQuery(cte_query, scope);
    return self.registerCteCols(scope, cte, key, outcome.cols);
}

/// Register a CTE binding from checked result columns,
/// applying the explicit column-name list when present.
pub fn registerCteCols(self: anytype, scope: *Scope, cte: ast.Cte, key: []const u8, cols: []const ResultColumn) CheckError!void {
    var col_infos: SmallVector(ColInfo, 8) = .{};
    if (cte.columns.len > 0) {
        if (cte.columns.len != cols.len) {
            try self.fail(cte.span, .arity_mismatch, self.nameText(cte.name), "CTE column list has {d} names for {d} columns", .{ cte.columns.len, cols.len });
        }
        for (cte.columns.constItems(), 0..) |col, i| {
            const src = if (i < cols.len) cols[i] else ResultColumn{ .name = "?", .class = .any, .nullable = true };
            try col_infos.append(self.alloc, .{
                .name = self.nameText(col),
                .key = try self.nameKey(col),
                .class = src.class,
                .nullable = src.nullable,
            });
        }
    } else {
        for (cols) |rc| {
            try col_infos.append(self.alloc, .{
                .name = rc.name,
                .key = try self.rawKey(rc.name),
                .class = rc.class,
                .nullable = rc.nullable,
            });
        }
    }
    try scope.ctes.append(self.alloc, .{
        .key = key,
        .display = self.nameText(cte.name),
        .cols = try self.finish(ColInfo, 8, &col_infos),
    });
}

pub fn checkQueryBodyFirstBranch(self: anytype, body: *const ast.QueryBody, scope: *Scope) CheckError!QueryOutcome {
    var cur = body;
    while (cur.kind == .set_op) cur = cur.kind.set_op.left;
    switch (cur.kind) {
        .select => |*core| return self.checkSelectCore(core, scope),
        .values => |rows| return .{ .cols = try self.checkValues(rows, scope) },
        .set_op => unreachable,
        .paren => |inner| return self.checkQuery(inner, scope),
    }
}

/// SQLite's SQLITE_MAX_COMPOUND_SELECT bound: a
/// compound query holds at most 500 arms. Arms are
/// counted per query; a parenthesized arm is its
/// own query and counts separately when checked.
fn checkCompoundLimit(self: anytype, query: *const Query) CheckError!void {
    var set_ops: u32 = 0;
    var stack: SmallVector(*const ast.QueryBody, 8) = .{};
    defer stack.deinit(self.alloc);
    try stack.append(self.alloc, query.body);
    while (stack.len > 0) {
        const body = stack.constItems()[stack.len - 1];
        stack.len -= 1;
        if (body.kind == .set_op) {
            set_ops += 1;
            try stack.append(self.alloc, body.kind.set_op.left);
            try stack.append(self.alloc, body.kind.set_op.right);
        }
    }
    if (set_ops + 1 > 500) {
        try self.fail(query.span, .too_many_compound_terms, "", "too many terms in compound SELECT", .{});
    }
}

/// SQLite bounds a FROM clause at 200 terms and a
/// join at 64 tables (the width of its table
/// bitmask). Terms are the leaf table expressions
/// of the FROM list, parenthesized joins flattened.
fn checkFromLimits(self: anytype, core: *const ast.SelectCore) CheckError!void {
    if (core.from.len == 0) return;
    var terms: u32 = 0;
    var stack: SmallVector(*const ast.TableExpr, 8) = .{};
    defer stack.deinit(self.alloc);
    for (core.from.constItems()) |*te| try stack.append(self.alloc, te);
    while (stack.len > 0) {
        const te = stack.constItems()[stack.len - 1];
        stack.len -= 1;
        switch (te.kind) {
            .join => |join| {
                try stack.append(self.alloc, join.left);
                try stack.append(self.alloc, join.right);
            },
            .paren => |p| try stack.append(self.alloc, p.inner),
            else => terms += 1,
        }
    }
    const span = core.from.constItems()[0].span;
    if (terms > 200) {
        try self.fail(span, .too_many_from_terms, "", "too many FROM clause terms, max: 200", .{});
    }
    if (terms > 64) {
        try self.fail(span, .too_many_from_terms, "", "at most 64 tables in a join", .{});
    }
}

/// ORDER BY and LIMIT on a compound arm are a
/// semantic error in SQLite: the clauses belong
/// after the set operation.
fn checkArmClauses(self: anytype, body: *const ast.QueryBody) CheckError!void {
    if (body.kind != .paren) return;
    const inner = body.kind.paren;
    if (inner.order_by.len > 0) {
        try self.fail(body.span, .misplaced_clause, "", "ORDER BY clause should come after the set operation not before", .{});
    }
    if (inner.limit != null) {
        try self.fail(body.span, .misplaced_clause, "", "LIMIT clause should come after the set operation not before", .{});
    }
}

pub fn checkQueryBody(self: anytype, body: *const ast.QueryBody, scope: *Scope) CheckError!QueryOutcome {
    switch (body.kind) {
        .select => |*core| return self.checkSelectCore(core, scope),
        .values => |rows| return .{ .cols = try self.checkValues(rows, scope) },
        .set_op => {
            // Set-operation chains build left-deep
            // trees of unbounded length; fold the spine
            // iteratively so a hostile chain cannot
            // overflow the stack. Diagnostic order
            // matches the recursive formulation: arm
            // clause checks run outermost-first, then
            // arms check and join innermost-first.
            var spine: SmallVector(*const ast.QueryBody, 8) = .{};
            defer spine.deinit(self.alloc);
            var cur = body;
            while (cur.kind == .set_op) {
                try spine.append(self.alloc, cur);
                cur = cur.kind.set_op.left;
            }
            const nodes = spine.constItems();
            for (nodes[0 .. nodes.len - 1]) |node| {
                try checkArmClauses(self, node.kind.set_op.right);
            }
            try checkArmClauses(self, cur);
            try checkArmClauses(self, nodes[nodes.len - 1].kind.set_op.right);
            var left = try self.checkQueryBody(cur, scope);
            // Compound deduplication and ordering use
            // the left arm's collations.
            for (left.cols) |rc| {
                try self.validateCollationUse(.{
                    .collation = rc.collation,
                    .collation_span = rc.collation_span,
                });
            }
            var i = nodes.len;
            while (i > 0) {
                i -= 1;
                const node = nodes[i];
                const set = &node.kind.set_op;
                const right = try self.checkQueryBody(set.right, scope);
                if (left.cols.len != right.cols.len) {
                    try self.fail(node.span, .arity_mismatch, "", "set operation column count mismatch: {d} vs {d}", .{ left.cols.len, right.cols.len });
                    continue;
                }
                var joined: SmallVector(ResultColumn, 8) = .{};
                for (left.cols, right.cols) |l, r| {
                    const class = joinClasses(self.dialect, l.class, r.class) orelse blk: {
                        try self.fail(node.span, .type_mismatch, "", "set operation column types are incompatible: {s} and {s}", .{ className(l.class), className(r.class) });
                        break :blk .any;
                    };
                    try joined.append(self.alloc, .{
                        .name = l.name,
                        .class = class,
                        .nullable = l.nullable or r.nullable,
                        .collation = l.collation,
                        .collation_span = l.collation_span,
                    });
                }
                left = .{ .cols = try self.finish(ResultColumn, 8, &joined) };
            }
            return left;
        },
        .paren => |inner| return self.checkQuery(inner, scope),
    }
}

pub fn checkValues(self: anytype, rows: []const SmallVector(*Expr, 4), scope: *Scope) CheckError![]const ResultColumn {
    const ectx: ExprCtx = .{ .allow_agg = false, .allow_window = false };
    var result: SmallVector(ResultColumn, 8) = .{};
    var width: ?usize = null;
    for (rows) |row| {
        if (width) |w| {
            if (row.len != w) {
                const span = if (row.len > 0) row.constItems()[0].span else Span{ .start = 0, .len = 0 };
                try self.fail(span, .arity_mismatch, "", "VALUES row has {d} expressions, expected {d}", .{ row.len, w });
            }
        } else {
            width = row.len;
            for (0..row.len) |i| {
                const name = try std.fmt.allocPrint(self.alloc, "column{d}", .{i + 1});
                try result.append(self.alloc, .{ .name = name, .class = .any, .nullable = true });
            }
        }
        for (row.constItems(), 0..) |expr, i| {
            const info = try self.checkExpr(expr, scope, ectx);
            if (i < result.len) {
                var slot = &result.items()[i];
                slot.class = joinClasses(self.dialect, slot.class, info.class) orelse .any;
                slot.nullable = slot.nullable or info.nullable;
            }
        }
    }
    return self.finish(ResultColumn, 8, &result);
}

pub fn resultAliases(self: anytype, cols: []const ResultColumn) CheckError![]const AliasEntry {
    var out: SmallVector(AliasEntry, 8) = .{};
    for (cols, 0..) |c, i| {
        try out.append(self.alloc, .{
            .key = try self.rawKey(c.name),
            .index = i,
            .class = c.class,
            .nullable = c.nullable,
            .info = .{
                .class = c.class,
                .nullable = c.nullable,
                .collation = c.collation,
                .collation_span = c.collation_span,
            },
        });
    }
    return self.finish(AliasEntry, 8, &out);
}

pub fn checkOrderBy(self: anytype, terms: []const ast.OrderItem, outcome: QueryOutcome) CheckError!void {
    const saved_aliases = self.aliases;
    defer self.aliases = saved_aliases;
    self.aliases = try self.resultAliases(outcome.cols);
    const empty_scope = try self.newScope(null);
    const scope = outcome.order_scope orelse empty_scope;
    const ectx: ExprCtx = .{ .allow_agg = true, .allow_window = true, .alias_mode = .first };
    for (terms) |term| {
        if (term.expr.kind == .literal and term.expr.kind.literal == .number) {
            if (parseOrdinal(term.expr.kind.literal.number)) |ordinal| {
                if (ordinal < 1 or ordinal > outcome.cols.len) {
                    try self.fail(term.expr.span, .ordinal_out_of_range, term.expr.kind.literal.number, "ORDER BY position {d} is out of range (1..{d})", .{ ordinal, outcome.cols.len });
                } else {
                    const rc = outcome.cols[ordinal - 1];
                    try self.validateCollationUse(.{
                        .collation = rc.collation,
                        .collation_span = rc.collation_span,
                    });
                }
                continue;
            }
        }
        const info = try self.checkExpr(term.expr, scope, ectx);
        try self.validateCollationUse(info);
        if (outcome.group) |group| {
            try self.checkGrouped(term.expr, info, group, "ORDER BY");
        } else if (outcome.has_agg and self.dialect.strict_types) {
            for (info.refs.constItems()) |ref| {
                if (!ref.in_agg) {
                    try self.fail(term.expr.span, .ungrouped_column, ref.resolved.display, "column {s} must appear in GROUP BY or be used in an aggregate (ORDER BY)", .{ref.resolved.display});
                    break;
                }
            }
        }
    }
}

pub fn checkLimitExpr(self: anytype, expr: *const Expr, scope: *Scope, what: []const u8) CheckError!void {
    const info = try self.checkExpr(expr, scope, .{ .allow_agg = false, .allow_window = false });
    if (info.refs.len > 0) {
        try self.fail(expr.span, .type_mismatch, "", "{s} must not reference columns", .{what});
        return;
    }
    // SQLite coerces the LIMIT/OFFSET value at runtime
    // (text to 0, reals truncated); only strict dialects
    // require an integer-typed expression.
    if (self.dialect.strict_types and info.class != .integer and info.class != .any and !info.is_param) {
        try self.fail(expr.span, .type_mismatch, "", "{s} must be an integer, found {s}", .{ what, className(info.class) });
    }
}

pub fn resultColumnName(self: anytype, item: ast.SelectItem.AliasedExpr, info: ExprInfo) []const u8 {
    if (item.alias) |alias| return self.nameText(alias);
    if (info.col_ref) |r| return r.display;
    if (self.dialect.strict_types) {
        if (item.expr.kind == .function_call) {
            const parts = item.expr.kind.function_call.name.parts.constItems();
            return self.nameText(parts[parts.len - 1]);
        }
        return "?column?";
    }
    return item.expr.span.slice(self.source);
}

pub fn expandStar(
    self: anytype,
    result: *SmallVector(ResultColumn, 8),
    col_refs: *SmallVector(?Resolved, 8),
    col_info: *SmallVector(?usize, 8),
    scope: *Scope,
    only: ?*Binding,
    span: Span,
) CheckError!void {
    // Star expansion over two bindings with the same
    // name is ambiguous, as in SQLite.
    {
        const bindings = scope.bindings.items();
        for (bindings, 0..) |*b, i| {
            if (b.key.len == 0) continue;
            if (only) |o| {
                if (!std.mem.eql(u8, b.key, o.key)) continue;
            }
            for (bindings[i + 1 ..]) |*other| {
                if (std.mem.eql(u8, b.key, other.key)) {
                    try self.fail(other.name_span, .ambiguous_column, b.display, "ambiguous column name: {s}", .{b.display});
                    try self.recordResolution(other.name_span, .table, .ambiguous, "", "", 0);
                    return;
                }
            }
        }
    }
    var expanded_any = false;
    for (scope.bindings.items()) |*b| {
        if (only) |o| {
            if (b.id != o.id) continue;
        }
        if (b.unknown_columns) {
            try self.noteUnchecked(span, "star over a relation with unknown columns");
            continue;
        }
        for (b.cols, 0..) |c, ci| {
            if (c.hidden or c.aux) continue;
            expanded_any = true;
            try result.append(self.alloc, .{
                .name = c.name,
                .class = c.class,
                .nullable = c.nullable or b.nullable_side,
            });
            try col_refs.append(self.alloc, bindingCol(b, ci));
            try col_info.append(self.alloc, null);
        }
    }
    if (!expanded_any and only == null) {
        try self.noteUnchecked(span, "star with no expandable relation");
    }
}

pub fn checkSelectItems(
    self: anytype,
    items: []const ast.SelectItem,
    scope: *Scope,
    ectx: ExprCtx,
) CheckError!struct {
    cols: []const ResultColumn,
    infos: []const ExprInfo,
    item_exprs: []const *const Expr,
    aliases: []const AliasEntry,
    /// Per result column: the info index of the item
    /// that produced it (null for star columns), and
    /// the plain column reference it denotes, when
    /// any. GROUP BY ordinals resolve through these.
    col_info: []const ?usize,
    col_refs: []const ?Resolved,
    has_agg: bool,
} {
    var result: SmallVector(ResultColumn, 8) = .{};
    var infos: SmallVector(ExprInfo, 8) = .{};
    var item_exprs: SmallVector(*const Expr, 8) = .{};
    var aliases: SmallVector(AliasEntry, 8) = .{};
    var col_info: SmallVector(?usize, 8) = .{};
    var col_refs: SmallVector(?Resolved, 8) = .{};
    var has_agg = false;
    for (items) |item| {
        switch (item.kind) {
            .star => {
                try self.expandStar(&result, &col_refs, &col_info, scope, null, item.span);
            },
            .qualified_star => |qn| {
                const parts = qn.parts.constItems();
                const binding = findBinding(scope, try self.nameKey(parts[parts.len - 1])) orelse {
                    const display = try self.qualifiedText(qn);
                    try self.fail(item.span, .unknown_table, display, "no such table: {s}", .{display});
                    try self.recordResolution(qn.span, .table, .unresolved, "", "", 0);
                    continue;
                };
                try self.recordResolution(qn.span, .table, .resolved, binding.display, "", binding.id);
                try self.expandStar(&result, &col_refs, &col_info, scope, binding, item.span);
            },
            .expr => |aliased| {
                const info = try self.checkExpr(aliased.expr, scope, ectx);
                if (info.has_agg) has_agg = true;
                const index = result.len;
                try result.append(self.alloc, .{
                    .name = self.resultColumnName(aliased, info),
                    .class = info.class,
                    .nullable = info.nullable,
                    .collation = info.collation,
                    .collation_span = info.collation_span,
                });
                try col_info.append(self.alloc, infos.len);
                try col_refs.append(self.alloc, info.col_ref);
                try infos.append(self.alloc, info);
                try item_exprs.append(self.alloc, aliased.expr);
                if (aliased.alias) |alias| {
                    try aliases.append(self.alloc, .{
                        .key = try self.nameKey(alias),
                        .index = index,
                        .class = info.class,
                        .nullable = info.nullable,
                        .info = info,
                    });
                }
            },
        }
    }
    return .{
        .cols = try self.finish(ResultColumn, 8, &result),
        .infos = try self.finish(ExprInfo, 8, &infos),
        .item_exprs = try self.finish(*const Expr, 8, &item_exprs),
        .aliases = try self.finish(AliasEntry, 8, &aliases),
        .col_info = try self.finish(?usize, 8, &col_info),
        .col_refs = try self.finish(?Resolved, 8, &col_refs),
        .has_agg = has_agg,
    };
}

pub fn checkSelectCore(self: anytype, core: *const ast.SelectCore, query_scope: *Scope) CheckError!QueryOutcome {
    // SELECT INTO creates a table; the creation effect is
    // outside the checker's model. The select itself is
    // validated normally below.
    if (core.into != null) try self.noteUnchecked(core.span, "SELECT INTO");
    try checkFromLimits(self, core);
    const scope = try self.newScope(query_scope);
    for (core.from.constItems()) |*table_expr| {
        try self.addTableExpr(scope, table_expr, query_scope);
    }

    const plain: ExprCtx = .{ .allow_agg = false, .allow_window = false };
    const with_agg: ExprCtx = .{ .allow_agg = true, .allow_window = true };

    // Named window definitions register before the
    // select items so OVER references resolve. Their
    // expressions are evaluated after grouping, so
    // their references take part in grouping
    // validation like select items do.
    const saved_window_defs = self.window_defs;
    defer self.window_defs = saved_window_defs;
    const WindowInfo = struct { span: Span, info: ExprInfo };
    var window_infos: SmallVector(WindowInfo, 2) = .{};
    var windows_have_agg = false;
    {
        var defs: SmallVector(check.WindowDefEntry, 2) = .{};
        for (saved_window_defs) |entry| try defs.append(self.alloc, entry);
        for (core.windows.constItems()) |w| {
            self.window_defs = defs.constItems();
            const wi = try self.checkWindowSpec(w.window, scope);
            if (wi.has_agg) windows_have_agg = true;
            try window_infos.append(self.alloc, .{ .span = w.window.span, .info = wi });
            try defs.append(self.alloc, .{
                .key = try self.nameKey(w.name),
                .name = self.nameText(w.name),
                .info = wi,
                .has_partition = w.window.partition_by.len > 0,
                .has_order = w.window.order_by.len > 0,
                .has_frame = w.window.frame != null,
            });
        }
        self.window_defs = try self.finish(check.WindowDefEntry, 2, &defs);
    }

    const items = try self.checkSelectItems(core.items.constItems(), scope, with_agg);

    if (core.where) |where| {
        // SQLite resolves output aliases in WHERE as
        // a fallback when no input column matches.
        const saved_aliases = self.aliases;
        defer self.aliases = saved_aliases;
        self.aliases = items.aliases;
        const mode: AliasMode = if (self.dialect.aliases_in_where) .fallback else .none;
        const diags_before = self.diags.len;
        const info = try self.checkExpr(where, scope, .{
            .allow_agg = false,
            .allow_window = false,
            .alias_mode = mode,
        });
        // An alias can carry an aggregate or window
        // function into WHERE; direct uses already
        // failed inside checkFunctionCall.
        if (info.has_agg or info.has_window) {
            var already_reported = false;
            for (self.diags.constItems()[diags_before..]) |d| {
                if (d.kind == .aggregate_misuse) already_reported = true;
            }
            if (!already_reported) {
                try self.checkNoAggWindow(where.span, info, "WHERE");
            }
        }
        try self.checkBooleanOperand(where.span, info, "WHERE");
    }
    switch (core.distinct) {
        .distinct => {
            // DISTINCT compares result values, so
            // explicit collations on select items are
            // used here.
            for (items.infos) |info| {
                try self.validateCollationUse(info);
            }
        },
        .distinct_on => |exprs| {
            for (exprs.constItems()) |e| {
                const info = try self.checkExpr(e, scope, plain);
                try self.validateCollationUse(info);
            }
            try self.noteUnchecked(core.span, "DISTINCT ON ordering rule");
        },
        else => {},
    }

    // GROUP BY.
    var group: GroupCtx = .{};
    const has_group_by = core.group_by.len > 0;
    if (has_group_by) {
        const saved_aliases = self.aliases;
        defer self.aliases = saved_aliases;
        self.aliases = items.aliases;
        for (core.group_by.constItems()) |group_item| {
            try self.addGroupItem(&group, group_item, scope, items);
        }
        try self.computePkGrouped(&group, scope);
    }

    // HAVING.
    var having_info: ?ExprInfo = null;
    if (core.having) |having| {
        const saved_aliases = self.aliases;
        defer self.aliases = saved_aliases;
        self.aliases = items.aliases;
        const mode: AliasMode = if (self.dialect.aliases_in_having) .fallback else .none;
        const info = try self.checkExpr(having, scope, .{
            .allow_agg = true,
            .allow_window = false,
            .alias_mode = mode,
        });
        try self.checkBooleanOperand(having.span, info, "HAVING");
        having_info = info;
    }

    // SQLite rejects HAVING on a query that is not an
    // aggregate query: no GROUP BY and no aggregate in
    // the select list. Aggregates inside HAVING itself
    // do not make the query aggregate.
    if (core.having) |having| {
        if (!has_group_by and !items.has_agg) {
            try self.fail(having.span, .constraint_violation, "", "HAVING clause on a non-aggregate query", .{});
        }
    }

    // Grouping validation.
    if (has_group_by) {
        for (items.infos, items.item_exprs) |info, expr| {
            try self.checkGrouped(expr, info, &group, "select list");
        }
        if (core.having) |having| {
            if (having_info) |info| {
                try self.checkGrouped(having, info, &group, "HAVING");
            }
        }
        for (window_infos.constItems()) |wi| {
            try self.checkGroupedRefs(wi.span, wi.info, &group, "window specification");
        }
    } else if ((items.has_agg or windows_have_agg) and self.dialect.strict_types) {
        for (items.infos, items.item_exprs) |info, expr| {
            for (info.refs.constItems()) |ref| {
                if (!ref.in_agg) {
                    try self.fail(expr.span, .ungrouped_column, ref.resolved.display, "column {s} must appear in GROUP BY or be used in an aggregate (select list)", .{ref.resolved.display});
                    break;
                }
            }
        }
        for (window_infos.constItems()) |wi| {
            for (wi.info.refs.constItems()) |ref| {
                if (!ref.in_agg) {
                    try self.fail(wi.span, .ungrouped_column, ref.resolved.display, "column {s} must appear in GROUP BY or be used in an aggregate (window specification)", .{ref.resolved.display});
                    break;
                }
            }
        }
    }

    const group_ptr: ?*const GroupCtx = if (has_group_by)
        try self.create(GroupCtx, group)
    else
        null;
    return .{
        .cols = items.cols,
        .order_scope = scope,
        .group = group_ptr,
        .has_agg = items.has_agg or windows_have_agg,
    };
}

pub fn addGroupItem(self: anytype, group: *GroupCtx, item: ast.GroupItem, scope: *Scope, items: anytype) CheckError!void {
    switch (item) {
        .expr => |e| try self.addGroupExpr(group, e, scope, items),
        .rollup => |exprs| {
            for (exprs.constItems()) |e| try self.addGroupExpr(group, e, scope, items);
        },
        .cube => |exprs| {
            for (exprs.constItems()) |e| try self.addGroupExpr(group, e, scope, items);
        },
        .grouping_sets => |sets| {
            for (sets) |set| try self.addGroupItem(group, set, scope, items);
        },
        .empty => {},
    }
}

pub fn addGroupExpr(self: anytype, group: *GroupCtx, expr: *const Expr, scope: *Scope, items: anytype) CheckError!void {
    // Ordinals (dialect-gated).
    if (expr.kind == .literal and expr.kind.literal == .number and self.dialect.group_by_ordinals) {
        if (parseOrdinal(expr.kind.literal.number)) |ordinal| {
            if (ordinal < 1 or ordinal > items.cols.len) {
                try self.fail(expr.span, .ordinal_out_of_range, expr.kind.literal.number, "GROUP BY position {d} is out of range (1..{d})", .{ ordinal, items.cols.len });
                return;
            }
            // The ordinal groups by the referenced
            // select item: its refs and structural key.
            const col_index = ordinal - 1;
            try self.validateCollationUse(.{
                .collation = items.cols[col_index].collation,
                .collation_span = items.cols[col_index].collation_span,
            });
            if (items.col_info[col_index]) |info_index| {
                for (items.infos[info_index].refs.constItems()) |ref| {
                    try group.cols.append(self.alloc, ref);
                }
                try group.expr_keys.append(self.alloc, try self.exprKey(items.item_exprs[info_index]));
            } else if (items.col_refs[col_index]) |ref| {
                try group.cols.append(self.alloc, .{ .resolved = ref, .in_agg = false });
            }
            return;
        }
    }
    const mode: AliasMode = if (self.dialect.group_by_prefers_input) .fallback else .first;
    const group_info = try self.checkExpr(expr, scope, .{
        .allow_agg = false,
        .allow_window = false,
        .alias_mode = mode,
    });
    try self.validateCollationUse(group_info);
    for (group_info.refs.constItems()) |ref| {
        try group.cols.append(self.alloc, ref);
    }
    try group.expr_keys.append(self.alloc, try self.exprKey(expr));
    // When the term resolved through an alias, the
    // aliased item's structural key also counts.
    if (expr.kind == .column and expr.kind.column.parts.len == 1) {
        const key = try self.nameKey(expr.kind.column.parts.constItems()[0]);
        if (self.findAlias(key)) |entry| {
            if (items.col_info[entry.index]) |info_index| {
                try group.expr_keys.append(self.alloc, try self.exprKey(items.item_exprs[info_index]));
            }
        }
    }
}

pub fn computePkGrouped(self: anytype, group: *GroupCtx, scope: *Scope) CheckError!void {
    var cur: ?*Scope = scope;
    while (cur) |s| : (cur = s.parent) {
        for (s.bindings.items()) |*b| {
            var pk_total: usize = 0;
            var pk_grouped_count: usize = 0;
            for (b.cols, 0..) |c, ci| {
                if (!c.primary_key) continue;
                pk_total += 1;
                for (group.cols.constItems()) |g| {
                    if (g.resolved.binding_id == b.id and g.resolved.col_index == ci) {
                        pk_grouped_count += 1;
                    }
                }
            }
            if (pk_total > 0 and pk_grouped_count == pk_total) {
                try group.pk_grouped.append(self.alloc, b.id);
            }
        }
    }
}
