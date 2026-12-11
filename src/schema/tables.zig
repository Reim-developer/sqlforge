//! Table-expression binding: turning FROM items
//! into scope bindings, alias columns, and join
//! column merging.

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
                    try self.recordResolution(t.name.span, .cte, .resolved, cte.display, "", 0);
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
        .join => {
            // Join chains build left-deep trees of
            // unbounded length; walk the spine
            // iteratively so a hostile chain cannot
            // overflow the stack. The order of binding,
            // nullable marking, and constraint checks
            // matches the recursive formulation: the
            // leftmost operand binds first, then each
            // join from innermost to outermost binds its
            // right operand and applies its marking and
            // constraint over the bindings in scope.
            const left_start = scope.bindings.len;
            var spine: SmallVector(*const ast.TableExpr, 8) = .{};
            defer spine.deinit(self.alloc);
            var cur = table_expr;
            while (cur.kind == .join) {
                try spine.append(self.alloc, cur);
                cur = cur.kind.join.left;
            }
            try self.addTableExpr(scope, cur, query_scope);
            var i = spine.len;
            while (i > 0) {
                i -= 1;
                const j = &spine.constItems()[i].kind.join;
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
            }
        },
        .values => |v| {
            const cols = try self.checkValues(v.rows, scope);
            const col_infos = try self.colsFromResult(cols);
            try scope.bindings.append(self.alloc, try self.bindingFromCols(col_infos, v.alias, "", "", null));
        },
        .paren => |*p| {
            const start = scope.bindings.len;
            try self.addTableExpr(scope, p.inner, query_scope);
            if (p.alias) |alias| {
                // The alias renames the merged columns
                // of the parenthesized expression.
                var cols: SmallVector(ColInfo, 8) = .{};
                for (scope.bindings.items()[start..]) |b| {
                    for (b.cols) |c| try cols.append(self.alloc, c);
                }
                scope.bindings.len = start;
                const merged = try self.finish(ColInfo, 8, &cols);
                try scope.bindings.append(self.alloc, try self.bindingFromCols(merged, alias, "", "", null));
            }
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
        try self.recordResolution(col.span, .column, .unresolved, "", "", 0);
    } else {
        try self.recordResolution(col.span, .column, .resolved, "", self.nameText(col), 0);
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
