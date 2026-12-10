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
    switch (body.kind) {
        .select => |*core| return self.checkSelectCore(core, scope),
        .values => |rows| return .{ .cols = try self.checkValues(rows, scope) },
        .set_op => |set| return self.checkQueryBodyFirstBranch(set.left, scope),
        .paren => |inner| return self.checkQuery(inner, scope),
    }
}

pub fn checkQueryBody(self: anytype, body: *const ast.QueryBody, scope: *Scope) CheckError!QueryOutcome {
    switch (body.kind) {
        .select => |*core| return self.checkSelectCore(core, scope),
        .values => |rows| return .{ .cols = try self.checkValues(rows, scope) },
        .set_op => |set| {
            const left = try self.checkQueryBody(set.left, scope);
            const right = try self.checkQueryBody(set.right, scope);
            if (left.cols.len != right.cols.len) {
                try self.fail(body.span, .arity_mismatch, "", "set operation column count mismatch: {d} vs {d}", .{ left.cols.len, right.cols.len });
                return .{ .cols = left.cols };
            }
            var joined: SmallVector(ResultColumn, 8) = .{};
            for (left.cols, right.cols) |l, r| {
                const class = joinClasses(self.dialect, l.class, r.class) orelse blk: {
                    try self.fail(body.span, .type_mismatch, "", "set operation column types are incompatible: {s} and {s}", .{ className(l.class), className(r.class) });
                    break :blk .any;
                };
                try joined.append(self.alloc, .{
                    .name = l.name,
                    .class = class,
                    .nullable = l.nullable or r.nullable,
                });
            }
            return .{ .cols = try self.finish(ResultColumn, 8, &joined) };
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
                }
                continue;
            }
        }
        const info = try self.checkExpr(term.expr, scope, ectx);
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
    if (info.class != .integer and info.class != .any and !info.is_param) {
        try self.fail(expr.span, .type_mismatch, "", "{s} must be an integer, found {s}", .{ what, className(info.class) });
    }
}

pub fn applyAliasCols(self: anytype, cols: []const ColInfo, alias: ast.TableAlias) CheckError![]const ColInfo {
    if (alias.columns.len == 0) return cols;
    if (alias.columns.len > cols.len) {
        try self.fail(alias.span, .arity_mismatch, self.nameText(alias.name), "alias column list has {d} names for {d} columns", .{ alias.columns.len, cols.len });
    }
    var out: SmallVector(ColInfo, 8) = .{};
    for (cols, 0..) |c, i| {
        var renamed = c;
        if (i < alias.columns.len) {
            const col_name = alias.columns.constItems()[i];
            renamed.name = self.nameText(col_name);
            renamed.key = try self.nameKey(col_name);
        }
        try out.append(self.alloc, renamed);
    }
    return self.finish(ColInfo, 8, &out);
}

pub fn bindingFromCols(self: anytype, cols: []const ColInfo, alias: ?ast.TableAlias, base_key: []const u8, base_display: []const u8, table: ?*const Table) CheckError!Binding {
    var finished = cols;
    var key = base_key;
    var display = base_display;
    if (alias) |a| {
        key = try self.nameKey(a.name);
        display = self.nameText(a.name);
        if (table != null and table.?.virtual and a.columns.len > 0) {
            // The module-defined columns are unmodeled, so
            // an alias column list names them directly
            // instead of renaming modeled columns.
            var named: SmallVector(ColInfo, 8) = .{};
            for (a.columns.constItems()) |col_name| {
                try named.append(self.alloc, .{
                    .name = self.nameText(col_name),
                    .key = try self.nameKey(col_name),
                    .class = .any,
                    .nullable = true,
                });
            }
            finished = try self.finish(ColInfo, 8, &named);
        } else {
            finished = try self.applyAliasCols(cols, a);
        }
    }
    return self.makeBinding(key, display, finished, table);
}

pub fn colsFromResult(self: anytype, cols: []const ResultColumn) CheckError![]const ColInfo {
    var col_infos: SmallVector(ColInfo, 8) = .{};
    for (cols) |rc| {
        try col_infos.append(self.alloc, .{
            .name = rc.name,
            .key = try self.rawKey(rc.name),
            .class = rc.class,
            .nullable = rc.nullable,
        });
    }
    return self.finish(ColInfo, 8, &col_infos);
}

pub fn addTableExpr(self: anytype, scope: *Scope, table_expr: *const ast.TableExpr, query_scope: *Scope) CheckError!void {
    switch (table_expr.kind) {
        .table => |t| {
            if (t.indexed_by != null or t.not_indexed) {
                try self.noteUnchecked(table_expr.span, "INDEXED BY");
            }
            const parts = t.name.parts.constItems();
            // A CTE with this name shadows the schema
            // table.
            if (parts.len == 1) {
                const key = try self.nameKey(parts[0]);
                if (findCte(scope, key)) |cte| {
                    try scope.bindings.append(self.alloc, try self.bindingFromCols(cte.cols, t.alias, cte.key, cte.display, null));
                    return;
                }
            }
            const table = try self.resolveTable(t.name) orelse return;
            const cols = try self.tableCols(table);
            const display = self.nameText(parts[parts.len - 1]);
            try scope.bindings.append(self.alloc, try self.bindingFromCols(cols, t.alias, table.key, display, table));
        },
        .subquery => |s| {
            const outer = if (table_expr.lateral) scope else query_scope;
            const outcome = try self.checkQuery(s.query, outer);
            if (s.alias == null and self.dialect.strict_types) {
                try self.fail(table_expr.span, .missing_alias, "", "subquery in FROM must have an alias", .{});
            }
            const cols = try self.colsFromResult(outcome.cols);
            try scope.bindings.append(self.alloc, try self.bindingFromCols(cols, s.alias, "", "", null));
        },
        .function => |f| {
            _ = try self.checkFunctionCall(table_expr.span, &f.call, scope, .{ .allow_agg = false, .allow_window = false });
            var binding = self.makeBinding("", "", &.{}, null);
            binding.unknown_columns = true;
            if (f.alias) |a| {
                binding.key = try self.nameKey(a.name);
                binding.display = self.nameText(a.name);
                if (a.columns.len > 0) {
                    var cols: SmallVector(ColInfo, 8) = .{};
                    for (a.columns.constItems()) |col| {
                        try cols.append(self.alloc, .{
                            .name = self.nameText(col),
                            .key = try self.nameKey(col),
                            .class = .any,
                            .nullable = true,
                        });
                    }
                    binding.cols = try self.finish(ColInfo, 8, &cols);
                    binding.unknown_columns = false;
                }
            }
            if (binding.unknown_columns) {
                try self.noteUnchecked(table_expr.span, "table function columns");
            }
            try scope.bindings.append(self.alloc, binding);
        },
        .join => |j| {
            const left_start = scope.bindings.len;
            try self.addTableExpr(scope, j.left, query_scope);
            const right_start = scope.bindings.len;
            try self.addTableExpr(scope, j.right, query_scope);
            const right_end = scope.bindings.len;
            switch (j.kind) {
                .left => for (scope.bindings.items()[right_start..right_end]) |*b| {
                    b.nullable_side = true;
                },
                .right => for (scope.bindings.items()[left_start..right_start]) |*b| {
                    b.nullable_side = true;
                },
                .full => for (scope.bindings.items()[left_start..right_end]) |*b| {
                    b.nullable_side = true;
                },
                .inner, .cross => {},
            }
            if (j.natural) {
                try self.mergeNaturalColumns(scope, left_start, right_start, right_end);
            }
            if (j.constraint) |constraint| {
                switch (constraint) {
                    .on => |on_expr| {
                        const info = try self.checkExpr(on_expr, scope, .{ .allow_agg = false, .allow_window = false });
                        try self.checkBooleanOperand(on_expr.span, info, "ON");
                    },
                    .using => |cols| {
                        for (cols.constItems()) |col| {
                            try self.mergeUsingColumn(scope, col, left_start, right_start, right_end);
                        }
                    },
                }
            }
        },
        .values => |v| {
            const cols = try self.checkValues(v.rows, scope);
            const col_infos = try self.colsFromResult(cols);
            try scope.bindings.append(self.alloc, try self.bindingFromCols(col_infos, v.alias, "", "", null));
        },
        .paren => |inner| {
            try self.addTableExpr(scope, inner, query_scope);
        },
    }
}

pub fn mergeUsingColumn(self: anytype, scope: *Scope, col: Name, left_start: usize, right_start: usize, right_end: usize) CheckError!void {
    const key = try self.nameKey(col);
    var found_left = false;
    for (scope.bindings.items()[left_start..right_start]) |*b| {
        for (b.cols) |c| {
            if (!c.hidden and std.mem.eql(u8, c.key, key)) found_left = true;
        }
    }
    var found_right = false;
    for (scope.bindings.items()[right_start..right_end]) |*b| {
        var new_cols: SmallVector(ColInfo, 8) = .{};
        for (b.cols) |c| {
            var cc = c;
            if (std.mem.eql(u8, c.key, key)) {
                found_right = true;
                cc.hidden = true;
            }
            try new_cols.append(self.alloc, cc);
        }
        b.cols = try self.finish(ColInfo, 8, &new_cols);
    }
    if (!found_left or !found_right) {
        try self.fail(col.span, .unknown_column, self.nameText(col), "USING column not present on both sides: {s}", .{self.nameText(col)});
    }
}

pub fn mergeNaturalColumns(self: anytype, scope: *Scope, left_start: usize, right_start: usize, right_end: usize) CheckError!void {
    var left_keys: SmallVector([]const u8, 8) = .{};
    for (scope.bindings.items()[left_start..right_start]) |*b| {
        for (b.cols) |c| {
            if (!c.hidden) try left_keys.append(self.alloc, c.key);
        }
    }
    for (scope.bindings.items()[right_start..right_end]) |*b| {
        var new_cols: SmallVector(ColInfo, 8) = .{};
        for (b.cols) |c| {
            var cc = c;
            for (left_keys.constItems()) |k| {
                if (std.mem.eql(u8, k, c.key)) cc.hidden = true;
            }
            try new_cols.append(self.alloc, cc);
        }
        b.cols = try self.finish(ColInfo, 8, &new_cols);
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
            if (c.hidden) continue;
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
                    continue;
                };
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
    const scope = try self.newScope(query_scope);
    for (core.from.constItems()) |*table_expr| {
        try self.addTableExpr(scope, table_expr, query_scope);
    }

    const plain: ExprCtx = .{ .allow_agg = false, .allow_window = false };
    const with_agg: ExprCtx = .{ .allow_agg = true, .allow_window = true };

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
        .distinct_on => |exprs| {
            for (exprs.constItems()) |e| {
                _ = try self.checkExpr(e, scope, plain);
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

    // Named window definitions. Their expressions are
    // evaluated after grouping, so their references take
    // part in grouping validation like select items do.
    const WindowInfo = struct { span: Span, info: ExprInfo };
    var window_infos: SmallVector(WindowInfo, 2) = .{};
    var windows_have_agg = false;
    for (core.windows.constItems()) |w| {
        const wi = try self.checkWindowSpec(w.window, scope);
        if (wi.has_agg) windows_have_agg = true;
        try window_infos.append(self.alloc, .{ .span = w.window.span, .info = wi });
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
    const info = try self.checkExpr(expr, scope, .{
        .allow_agg = false,
        .allow_window = false,
        .alias_mode = mode,
    });
    for (info.refs.constItems()) |ref| {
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
