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
