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
const TypeClass = model.TypeClass;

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
                .declared = src.declared,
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
        .at_time_zone => return "timezone",
        .overlaps => return "overlaps",
        .json => |j| return switch (j.kind) {
            .constructor => "json",
            .serialize => "json_serialize",
            .scalar => "json_scalar",
            .object => "json_object",
            .array => "json_array",
            .object_agg => "json_objectagg",
            .array_agg => "json_arrayagg",
            .exists => "json_exists",
            .value => "json_value",
            .query => "json_query",
        },
        .xml => |x| return switch (x.kind) {
            .element => "xmlelement",
            .forest => "xmlforest",
            .pi => "xmlpi",
            .root => "xmlroot",
            .parse => "xmlparse",
            .serialize => "xmlserialize",
            .exists => "xmlexists",
        },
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
            } else if (b.qualified_only) {
                continue;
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
        } else if (b.qualified_only) {
            continue;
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
                if (aliased.expr.kind == .row_star) {
                    try state.addQualifiedStar(self, aliased.expr.kind.row_star, scope, aliased.expr.span);
                    continue;
                }
                if (aliased.expr.kind == .expand) {
                    const info = try self.checkExpr(aliased.expr.kind.expand, scope, ectx);
                    try state.addExpand(self, aliased, info);
                    continue;
                }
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

// -- PostgreSQL query extensions ----------------------

/// Validate an ORDER BY USING operator against the
/// ordered value's class. The built-in ordering
/// operators and the known non-ordering operators
/// are decided; a modeled user operator's btree
/// family membership is installation surface and
/// reports unchecked; an operator that exists
/// nowhere in the modeled catalog rejects.
pub fn validateOrderUsing(self: anytype, item: ast.OrderItem, info: ExprInfo) CheckError!void {
    if (!self.dialect.order_using_validation) return;
    const op = item.using_op orelse return;
    const text = op.text;
    const schema_key = if (op.schema) |schema| try self.nameKey(schema) else "";
    const catalog_schema = schema_key.len == 0 or
        std.mem.eql(u8, schema_key, "pg_catalog");
    const ordering = std.mem.eql(u8, text, "<") or std.mem.eql(u8, text, ">") or
        std.mem.eql(u8, text, "~<~") or std.mem.eql(u8, text, "~>~");
    if (ordering and catalog_schema) {
        if (info.class == .json) {
            try self.fail(item.span, .type_mismatch, text, "operator does not exist: json {s} json", .{text});
        }
        return;
    }
    // A modeled user operator: whether it belongs
    // to a btree operator family is catalog surface
    // beyond the modeled operator record.
    for (self.operators) |candidate| {
        if (!std.mem.eql(u8, candidate.text, text)) continue;
        if (schema_key.len > 0 and !std.mem.eql(u8, candidate.schema_key, schema_key) and
            !(candidate.schema_key.len == 0 and std.mem.eql(u8, schema_key, self.dialect.main_schema))) continue;
        try self.noteUnchecked(item.span, "ORDER BY USING operator family");
        return;
    }
    const known_non_ordering = [_][]const u8{
        "<=", ">=",  "=",  "<>",  "!=", "+",  "-",  "*",  "/",   "%",  "^",
        "<<", ">>",  "&",  "|",   "~",  "||", "@>", "<@", "?",   "?|", "?&",
        "->", "->>", "#>", "#>>", "@?", "@@", "~*", "!~", "!~*",
    };
    for (known_non_ordering) |known| {
        if (std.mem.eql(u8, text, known) and catalog_schema) {
            try self.fail(item.span, .constraint_violation, text, "operator {s} is not a valid ordering operator", .{text});
            return;
        }
    }
    try self.fail(item.span, .type_mismatch, text, "operator does not exist: {s} {s} {s}", .{ className(info.class), text, className(info.class) });
}

const LockLeaf = struct {
    key: []const u8,
    display: []const u8,
    kind: enum { relation, cte, function, subquery, values },
    table: ?*const Table = null,
};

fn collectLockLeaves(self: anytype, scope: *Scope, te: *const ast.TableExpr, leaves: *SmallVector(LockLeaf, 4)) CheckError!void {
    switch (te.kind) {
        .table => |ref| {
            const parts = ref.name.parts.constItems();
            const visible = if (ref.alias) |alias| alias.name else parts[parts.len - 1];
            var kind: LockLeaf = .{
                .key = try self.nameKey(visible),
                .display = self.nameText(visible),
                .kind = .relation,
            };
            if (parts.len == 1 and findCte(scope, try self.nameKey(parts[0])) != null) {
                kind.kind = .cte;
            } else if (parts.len == 1) {
                kind.table = self.findTable(try self.nameKey(parts[0]));
            } else if (parts.len == 2) {
                kind.table = self.findTableInSchema(try self.nameKey(parts[1]), try self.nameKey(parts[0]));
            }
            try leaves.append(self.alloc, kind);
        },
        .subquery => |s| {
            if (s.alias) |alias| try leaves.append(self.alloc, .{
                .key = try self.nameKey(alias.name),
                .display = self.nameText(alias.name),
                .kind = .subquery,
            });
        },
        .function => |fn_| {
            if (fn_.alias) |alias| try leaves.append(self.alloc, .{
                .key = try self.nameKey(alias.name),
                .display = self.nameText(alias.name),
                .kind = .function,
            });
        },
        .values => |v| {
            if (v.alias) |alias| try leaves.append(self.alloc, .{
                .key = try self.nameKey(alias.name),
                .display = self.nameText(alias.name),
                .kind = .values,
            });
        },
        .json_table => |jt| {
            if (jt.alias) |alias| try leaves.append(self.alloc, .{
                .key = try self.nameKey(alias.name),
                .display = self.nameText(alias.name),
                .kind = .function,
            });
        },
        .rows_from => |rf| {
            if (rf.alias) |alias| try leaves.append(self.alloc, .{
                .key = try self.nameKey(alias.name),
                .display = self.nameText(alias.name),
                .kind = .function,
            });
        },
        .xml_table => |xt| {
            if (xt.alias) |alias| try leaves.append(self.alloc, .{
                .key = try self.nameKey(alias.name),
                .display = self.nameText(alias.name),
                .kind = .function,
            });
        },
        .join => |j| {
            try collectLockLeaves(self, scope, j.left, leaves);
            try collectLockLeaves(self, scope, j.right, leaves);
        },
        .paren => |p| {
            if (p.alias) |alias| {
                try leaves.append(self.alloc, .{
                    .key = try self.nameKey(alias.name),
                    .display = self.nameText(alias.name),
                    .kind = .subquery,
                });
            } else {
                try collectLockLeaves(self, scope, p.inner, leaves);
            }
        },
    }
}

/// Validate locking clauses against the checked
/// query body: the aggregate, DISTINCT, GROUP BY,
/// HAVING, window, set-operation, and VALUES
/// exclusions, OF names against the FROM leaves,
/// and materialized-view targets.
pub fn validateLocking(self: anytype, query: *const Query, scope: *Scope, outcome: QueryOutcome, order_has_window: bool) CheckError!void {
    if (!self.dialect.locking_validation or query.locking.len == 0) return;
    var body = query.body;
    while (body.kind == .paren) body = body.kind.paren.body;
    const clause = query.locking[0];
    switch (body.kind) {
        .set_op => {
            try self.fail(clause.span, .constraint_violation, "", "locking clause is not allowed with UNION, INTERSECT, or EXCEPT", .{});
            return;
        },
        .values => {
            try self.fail(clause.span, .constraint_violation, "", "locking clause cannot be applied to VALUES", .{});
            return;
        },
        .paren => unreachable,
        .select => |*core| {
            if (core.distinct != .all)
                try self.fail(clause.span, .constraint_violation, "", "locking clause is not allowed with DISTINCT clause", .{});
            if (core.group_by.len > 0)
                try self.fail(clause.span, .constraint_violation, "", "locking clause is not allowed with GROUP BY clause", .{});
            if (core.having != null)
                try self.fail(clause.span, .constraint_violation, "", "locking clause is not allowed with HAVING clause", .{});
            if (outcome.has_agg)
                try self.fail(clause.span, .constraint_violation, "", "locking clause is not allowed with aggregate functions", .{});
            if (outcome.has_window or order_has_window)
                try self.fail(clause.span, .constraint_violation, "", "locking clause is not allowed with window functions", .{});
            var leaves: SmallVector(LockLeaf, 4) = .{};
            for (core.from.constItems()) |*te| {
                try collectLockLeaves(self, scope, te, &leaves);
            }
            // A materialized view cannot be locked,
            // named in OF or locked implicitly.
            for (query.locking) |lock| {
                if (lock.of.len == 0) {
                    for (leaves.constItems()) |leaf| {
                        if (leaf.table) |table| {
                            if (table.is_materialized_view)
                                try self.fail(lock.span, .constraint_violation, leaf.display, "cannot lock rows in materialized view: {s}", .{leaf.display});
                        }
                    }
                }
                for (lock.of.constItems()) |name| {
                    const key = try self.nameKey(name);
                    var found: ?LockLeaf = null;
                    for (leaves.constItems()) |leaf| {
                        if (std.mem.eql(u8, leaf.key, key)) found = leaf;
                    }
                    const leaf = found orelse {
                        try self.fail(name.span, .unknown_table, self.nameText(name), "relation in locking clause not found in FROM clause: {s}", .{self.nameText(name)});
                        continue;
                    };
                    switch (leaf.kind) {
                        .function => try self.fail(name.span, .constraint_violation, leaf.display, "locking clause cannot be applied to a function: {s}", .{leaf.display}),
                        .cte => try self.fail(name.span, .constraint_violation, leaf.display, "locking clause cannot be applied to a WITH query: {s}", .{leaf.display}),
                        .relation => {
                            if (leaf.table) |table| {
                                if (table.is_materialized_view)
                                    try self.fail(name.span, .constraint_violation, leaf.display, "cannot lock rows in materialized view: {s}", .{leaf.display});
                            }
                        },
                        .subquery, .values => {},
                    }
                    try self.recordResolution(name.span, .table, .resolved, leaf.display, "", 0);
                }
            }
        },
    }
}

/// The columns a SEARCH or CYCLE clause adds to a
/// recursive CTE result, in clause order, with
/// collision and column-validity diagnostics
/// against the CTE's own columns. The caller
/// decides recursiveness; this validates the
/// clause surface itself.
pub fn searchCycleCols(self: anytype, cte: ast.Cte, cols: []const ColInfo) CheckError![]const ColInfo {
    var added: SmallVector(ColInfo, 4) = .{};
    if (!self.dialect.recursive_search_cycle_validation) return self.finish(ColInfo, 4, &added);
    const checkColumns = struct {
        fn run(ctx: anytype, names: []const Name, base: []const ColInfo, what: []const u8) CheckError!void {
            for (names, 0..) |name, i| {
                const key = try ctx.nameKey(name);
                for (names[0..i]) |earlier| {
                    if (std.mem.eql(u8, try ctx.nameKey(earlier), key))
                        try ctx.fail(name.span, .duplicate_column, ctx.nameText(name), "{s} column specified more than once: {s}", .{ what, ctx.nameText(name) });
                }
                var found = false;
                for (base) |col| {
                    if (std.mem.eql(u8, col.key, key)) found = true;
                }
                if (!found)
                    try ctx.fail(name.span, .unknown_column, ctx.nameText(name), "{s} column not in WITH query column list: {s}", .{ what, ctx.nameText(name) });
            }
        }
    }.run;
    const checkAdded = struct {
        fn run(ctx: anytype, name: Name, base: []const ColInfo, prior: []const ColInfo) CheckError!void {
            const key = try ctx.nameKey(name);
            for (base) |col| {
                if (std.mem.eql(u8, col.key, key))
                    try ctx.fail(name.span, .ambiguous_column, ctx.nameText(name), "column reference is ambiguous: {s}", .{ctx.nameText(name)});
            }
            for (prior) |col| {
                if (std.mem.eql(u8, col.key, key))
                    try ctx.fail(name.span, .constraint_violation, ctx.nameText(name), "SEARCH or CYCLE added column names are the same: {s}", .{ctx.nameText(name)});
            }
        }
    }.run;
    if (cte.search) |search| {
        try checkColumns(self, search.columns.constItems(), cols, "search");
        try checkAdded(self, search.set_name, cols, added.constItems());
        try added.append(self.alloc, .{
            .name = self.nameText(search.set_name),
            .key = try self.nameKey(search.set_name),
            .class = .other,
            .nullable = false,
        });
    }
    if (cte.cycle) |cycle| {
        try checkColumns(self, cycle.columns.constItems(), cols, "cycle");
        try checkAdded(self, cycle.set_name, cols, added.constItems());
        var mark_class: TypeClass = .boolean;
        if (cycle.mark) |mark| {
            const mark_info = try self.checkExpr(mark, try self.newScope(null), .{ .allow_agg = false, .allow_window = false });
            const default_info = try self.checkExpr(cycle.default_mark.?, try self.newScope(null), .{ .allow_agg = false, .allow_window = false });
            mark_class = mark_info.class;
            const adaptable = struct {
                fn ok(info: ExprInfo) bool {
                    return info.class == .any or
                        (info.literal != null and info.literal.?.is_null);
                }
            }.ok;
            if (!adaptable(mark_info) and !adaptable(default_info) and
                mark_info.class != default_info.class and
                !(mark_info.class.isNumericFamily() and default_info.class.isNumericFamily()))
            {
                try self.fail(cycle.span, .type_mismatch, "", "CYCLE mark and default types do not match: {s} and {s}", .{ className(mark_info.class), className(default_info.class) });
            }
            if (adaptable(mark_info) and !adaptable(default_info)) mark_class = default_info.class;
            if (mark_class == .any) mark_class = .text;
        }
        try added.append(self.alloc, .{
            .name = self.nameText(cycle.set_name),
            .key = try self.nameKey(cycle.set_name),
            .class = mark_class,
            .nullable = false,
        });
        try checkAdded(self, cycle.using_name, cols, added.constItems());
        try added.append(self.alloc, .{
            .name = self.nameText(cycle.using_name),
            .key = try self.nameKey(cycle.using_name),
            .class = .other,
            .nullable = false,
        });
    }
    return self.finish(ColInfo, 4, &added);
}

/// True when a SEARCH or CYCLE clause stands on a
/// CTE whose body has the recursive shape
/// PostgreSQL requires: a WITH RECURSIVE query
/// whose body is a UNION [ALL] of a non-recursive
/// term and a recursive term referencing the CTE.
/// Emits the shape diagnostics and returns false
/// otherwise. A clause-free CTE returns true.
pub fn validateSearchCycleShape(self: anytype, cte: ast.Cte, recursive: bool) CheckError!bool {
    if (cte.search == null and cte.cycle == null) return true;
    if (!self.dialect.recursive_search_cycle_validation) return true;
    const span = if (cte.search) |s| s.span else cte.cycle.?.span;
    if (!recursive or cte.body != .query) {
        try self.fail(span, .constraint_violation, self.nameText(cte.name), "WITH query is not recursive: {s}", .{self.nameText(cte.name)});
        return false;
    }
    var body = cte.body.query.body;
    while (body.kind == .paren) body = body.kind.paren.body;
    if (body.kind != .set_op or
        (body.kind.set_op.op != .union_))
    {
        try self.fail(span, .constraint_violation, self.nameText(cte.name), "WITH query is not recursive: {s}", .{self.nameText(cte.name)});
        return false;
    }
    const set_op = body.kind.set_op;
    if (set_op.left.kind == .set_op) {
        try self.fail(span, .constraint_violation, self.nameText(cte.name), "with a SEARCH or CYCLE clause, the left side of the UNION must be a SELECT: {s}", .{self.nameText(cte.name)});
        return false;
    }
    const key = try self.nameKey(cte.name);
    if (!bodyReferencesCte(self, set_op.right, key)) {
        try self.fail(span, .constraint_violation, self.nameText(cte.name), "WITH query is not recursive: {s}", .{self.nameText(cte.name)});
        return false;
    }
    return true;
}

fn bodyReferencesCte(self: anytype, body: *const ast.QueryBody, key: []const u8) bool {
    switch (body.kind) {
        .select => |*core| {
            for (core.from.constItems()) |*te| {
                if (tableReferencesCte(self, te, key)) return true;
            }
            return false;
        },
        .values => return false,
        .set_op => |s| return bodyReferencesCte(self, s.left, key) or bodyReferencesCte(self, s.right, key),
        .paren => |q| return bodyReferencesCte(self, q.body, key),
    }
}

fn tableReferencesCte(self: anytype, te: *const ast.TableExpr, key: []const u8) bool {
    switch (te.kind) {
        .table => |ref| {
            const parts = ref.name.parts.constItems();
            if (parts.len != 1) return false;
            const ref_key = self.dialect.nameKeyAlloc(self.alloc, self.nameText(parts[0]), self.nameQuoted(parts[0])) catch return false;
            return std.mem.eql(u8, ref_key, key);
        },
        .join => |j| return tableReferencesCte(self, j.left, key) or tableReferencesCte(self, j.right, key),
        .paren => |p| return tableReferencesCte(self, p.inner, key),
        .subquery, .function, .values, .json_table, .rows_from, .xml_table => return false,
    }
}

/// Validate a TABLESAMPLE clause on a named table
/// primary. `target` is the resolved relation, or
/// null for a CTE target; `outer_scope` is the
/// scope argument and seed expressions resolve
/// against (outer references only: the sampled
/// relation and same-FROM predecessors are not
/// visible). Built-in methods and their arity are
/// decided; extension methods are installation
/// surface once their extension is modeled, and
/// unknown methods reject.
pub fn validateTableSample(self: anytype, sample: *const ast.TableSample, target: ?*const Table, is_cte: bool, outer_scope: *Scope) CheckError!void {
    if (!self.dialect.tablesample_validation) return;
    if (is_cte or (target != null and target.?.is_view and !target.?.is_materialized_view)) {
        try self.fail(sample.span, .constraint_violation, "", "TABLESAMPLE clause can only be applied to tables and materialized views", .{});
    }
    const parts = sample.method.parts.constItems();
    if (parts.len > 2) {
        try self.fail(sample.method.span, .unknown_schema, "", "cross-database references are not implemented", .{});
        return;
    }
    const method_key = try self.nameKey(parts[parts.len - 1]);
    const schema_key = if (parts.len == 2) try self.nameKey(parts[0]) else "";
    const builtin = std.mem.eql(u8, method_key, "bernoulli") or
        std.mem.eql(u8, method_key, "system");
    const catalog_schema = schema_key.len == 0 or
        std.mem.eql(u8, schema_key, "pg_catalog");
    var arity: ?usize = null;
    if (builtin and catalog_schema) {
        arity = 1;
    } else {
        // Extension-provided methods: known once
        // the providing extension is modeled. The
        // method set of an installed extension is
        // installation surface beyond that.
        const extension_methods = [_]struct { method: []const u8, extension: []const u8, args: usize }{
            .{ .method = "system_rows", .extension = "tsm_system_rows", .args = 1 },
            .{ .method = "system_time", .extension = "tsm_system_time", .args = 1 },
        };
        var provided = false;
        for (extension_methods) |entry| {
            if (!std.mem.eql(u8, method_key, entry.method)) continue;
            for (self.extensions) |extension| {
                if (std.mem.eql(u8, extension.key, entry.extension)) {
                    provided = true;
                    arity = entry.args;
                }
            }
        }
        if (!provided) {
            const display = try self.qualifiedText(sample.method);
            try self.fail(sample.method.span, .unknown_function, display, "tablesample method does not exist: {s}", .{display});
            return;
        }
        try self.noteUnchecked(sample.span, "extension TABLESAMPLE method");
    }
    if (arity) |expected| {
        if (sample.args.len != expected) {
            try self.fail(sample.span, .function_arity, method_key, "tablesample method {s} requires {d} argument, not {d}", .{ method_key, expected, sample.args.len });
        }
    }
    for (sample.args.constItems()) |arg| {
        const info = try self.checkExpr(arg, outer_scope, .{ .allow_agg = false, .allow_window = false });
        if (info.class != .real and info.class != .integer and info.class != .numeric and
            info.class != .any and !info.is_param and !context_mod.isNullLiteral(info) and
            !(info.literal != null and info.literal.?.is_string and
                context_mod.literalValidForClass(.real, info.literal.?.text, .any)))
        {
            try self.fail(arg.span, .type_mismatch, "", "TABLESAMPLE argument must be numeric, found {s}", .{className(info.class)});
        }
    }
    if (sample.repeatable) |seed| {
        const info = try self.checkExpr(seed, outer_scope, .{ .allow_agg = false, .allow_window = false });
        if (info.class != .real and info.class != .integer and info.class != .numeric and
            info.class != .any and !info.is_param and !context_mod.isNullLiteral(info) and
            !(info.literal != null and info.literal.?.is_string and
                context_mod.literalValidForClass(.real, info.literal.?.text, .any)))
        {
            try self.fail(seed.span, .type_mismatch, "", "TABLESAMPLE REPEATABLE seed must be numeric, found {s}", .{className(info.class)});
        }
    }
}
