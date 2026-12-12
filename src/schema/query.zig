//! Query validation: SELECT cores, table expressions, grouping,
//! //! CTEs, set operations, and result columns.

const std = @import("std");
const ast = @import("ast");
const span_mod = @import("span");
const mem = @import("mem");
const model = @import("model.zig");
const context_mod = @import("context.zig");
const className = context_mod.className;
const findBinding = context_mod.findBinding;
const findCte = context_mod.findCte;
const bindingCol = context_mod.bindingCol;

const Span = span_mod.Span;
const SmallVector = mem.SmallVector;
const Table = model.Table;
const ResultColumn = model.ResultColumn;
const Expr = ast.Expr;
const Query = ast.Query;
const Name = ast.Name;

const joinClasses = context_mod.joinClasses;
const parseOrdinal = context_mod.parseOrdinal;
const ColInfo = context_mod.ColInfo;
const Binding = context_mod.Binding;
const Scope = context_mod.Scope;
const Resolved = context_mod.Resolved;
const ExprInfo = context_mod.ExprInfo;
const AliasMode = context_mod.AliasMode;
const ExprCtx = context_mod.ExprCtx;
const AliasEntry = context_mod.AliasEntry;
const GroupCtx = context_mod.GroupCtx;
const QueryOutcome = context_mod.QueryOutcome;
const CheckError = context_mod.CheckError;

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
                .element_class = src.element_class,
            });
        }
    } else {
        for (try self.colInfosFrom(cols)) |ci| try col_infos.append(self.alloc, ci);
    }
    try scope.ctes.append(self.alloc, .{
        .key = key,
        .display = self.nameText(cte.name),
        .cols = try self.finish(ColInfo, 8, &col_infos),
    });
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
                .element_class = c.element_class,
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
    // (text to 0, reals truncated). PostgreSQL requires
    // a numeric-typed expression: integer, numeric, and
    // real values are accepted (and truncated), an
    // unknown string literal must be valid integer
    // input, and boolean or text values are rejected.
    if (self.dialect.limit_typing == .strict and !info.is_param and
        !context_mod.isNullLiteral(info))
    {
        const ok = switch (info.class) {
            .integer, .numeric, .real, .any => true,
            .text => if (info.literal) |lit|
                lit.is_string and context_mod.parsesAsIntegerLiteral(lit.text)
            else
                false,
            else => false,
        };
        if (!ok) {
            try self.fail(expr.span, .type_mismatch, "", "{s} must be an integer, found {s}", .{ what, className(info.class) });
        }
    }
}

pub fn resultColumnName(self: anytype, item: ast.SelectItem.AliasedExpr, info: ExprInfo) []const u8 {
    if (item.alias) |alias| return self.nameText(alias);
    if (info.col_ref) |r| return r.display;
    if (self.dialect.result_naming == .postgres) {
        return pgResultName(self, item.expr);
    }
    return item.expr.span.slice(self.source);
}

/// PostgreSQL result column naming for an unaliased
/// expression: function and special-form names, the
/// inner name through casts, collations, and subscripts,
/// and ?column? for everything else.
fn pgResultName(self: anytype, expr: *const ast.Expr) []const u8 {
    switch (expr.kind) {
        .column => |qn| return self.nameText(qn.parts.constItems()[qn.parts.len - 1]),
        .function_call => |call| {
            const parts = call.name.parts.constItems();
            return self.nameText(parts[parts.len - 1]);
        },
        .case_ => return "case",
        .array => return "array",
        .extract => return "extract",
        .substring => return "substring",
        .position => return "position",
        .overlay => return "overlay",
        .trim => |t| return switch (t.mode) {
            .both => "btrim",
            .leading => "ltrim",
            .trailing => "rtrim",
        },
        .cast => |c| {
            const inner = pgResultName(self, c.expr);
            if (!std.mem.eql(u8, inner, "?column?")) return inner;
            const names = c.type_name.names.constItems();
            return self.nameText(names[names.len - 1]);
        },
        .typed_literal => |t| {
            const names = t.type_name.names.constItems();
            return self.nameText(names[names.len - 1]);
        },
        .collate => |c| return pgResultName(self, c.expr),
        .subscript => |sub| return pgResultName(self, sub.base),
        .field => |f| return self.nameText(f.name),
        else => return "?column?",
    }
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
                .element_class = c.element_class,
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
) CheckError!context_mod.ItemsResult {
    var state: context_mod.ItemsState = .{};
    for (items) |item| {
        switch (item.kind) {
            .star => try state.addStar(self, scope, item.span),
            .qualified_star => |qn| try state.addQualifiedStar(self, qn, scope, item.span),
            .expr => |aliased| {
                const info = try self.checkExpr(aliased.expr, scope, ectx);
                try state.recordExpr(self, aliased, info);
            },
        }
    }
    return state.finish(self);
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
