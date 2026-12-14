//! Query parsing: WITH clauses, SELECT cores, set operations,
//! table expressions, and ORDER BY.

const std = @import("std");
const ast = @import("ast");
const lexer = @import("lex");
const errors = @import("diag");
const interner_mod = @import("interner");
const mem = @import("mem");
const parser_mod = @import("parser.zig");
const SmallVector = mem.SmallVector;
const Span = ast.Span;
const Token = lexer.Token;
const Keyword = lexer.Keyword;
const Diagnostic = errors.Diagnostic;
const Error = parser_mod.Error;
const Expr = ast.Expr;
const Statement = ast.Statement;
const Query = ast.Query;
const QueryBody = ast.QueryBody;
const Name = ast.Name;
const QualifiedName = ast.QualifiedName;

/// True when the current position starts a subquery
/// expression. Unlike atQueryStart, a parenthesized
/// query counts only when the query continues past the
/// closing parenthesis (set operation, ORDER BY, or
/// LIMIT): in "((SELECT 1), 2)" the inner query is a
/// row element, not the start of a query operand.
pub fn atSubqueryStart(self: anytype) bool {
    if (!self.at(.lparen)) return self.atQueryStart();
    if (!self.atQueryStart()) return false;
    // Scan to the close paren matching the current one.
    var depth: usize = 0;
    var i: usize = 0;
    while (true) {
        const kind = self.peek(i).kind;
        if (kind == .eof) return false;
        if (kind == .lparen) depth += 1;
        if (kind == .rparen) {
            depth -= 1;
            if (depth == 0) break;
        }
        i += 1;
    }
    const next = self.peek(i + 1);
    return lexer.isKeyword(next, .union_) or
        lexer.isKeyword(next, .intersect) or
        lexer.isKeyword(next, .except) or
        lexer.isKeyword(next, .order) or
        lexer.isKeyword(next, .limit);
}

pub fn atQueryStart(self: anytype) bool {
    // The TABLE command is a PostgreSQL form.
    const table_ok = @TypeOf(self.*).dialect_desc.pg_fragments;
    if (self.atKw(.select) or self.atKw(.with) or self.atKw(.values) or (table_ok and self.atKw(.table))) return true;
    if (self.at(.lparen)) {
        // Look past nested parens for a query keyword.
        var i: usize = 0;
        while (self.peek(i).kind == .lparen) i += 1;
        const t = self.peek(i);
        return lexer.isKeyword(t, .select) or lexer.isKeyword(t, .with) or lexer.isKeyword(t, .values) or (table_ok and lexer.isKeyword(t, .table));
    }
    return false;
}

pub fn parseOrderBy(self: anytype) Error!SmallVector(ast.OrderItem, 2) {
    return try self.runEntry(.{ .order = .{} }, "res_order_list");
}

pub fn parseOrderItem(self: anytype) Error!ast.OrderItem {
    const e = try self.parseExpr();
    var item: ast.OrderItem = .{ .span = e.span, .expr = e };
    try self.parseOrderTail(&item);
    return item;
}

/// The ORDER BY item tail shared by every ordering
/// position (query, aggregate, window, UPDATE, and
/// DELETE ordering): an optional PostgreSQL
/// `USING operator`, or ASC/DESC, then optional
/// NULLS FIRST/LAST. USING excludes ASC/DESC and
/// precedes NULLS, as in PostgreSQL. Indexed
/// columns keep the plain sort/nulls tail: an
/// index element takes no USING operator.
pub fn parseOrderTail(self: anytype, item: *ast.OrderItem) Error!void {
    if (@TypeOf(self.*).dialect_desc.pg_fragments and self.atKw(.using)) {
        _ = self.advance(); // USING
        const op = if (self.atKw(.operator) and self.peek(1).kind == .lparen) blk: {
            _ = self.advance(); // OPERATOR
            _ = try self.expect(.lparen, "'('");
            const inner = try self.parseOperatorName();
            _ = try self.expect(.rparen, "')'");
            break :blk inner;
        } else blk: {
            const bare = try self.parseOperatorName();
            // A schema-qualified operator needs the
            // OPERATOR(...) wrapper in this position.
            if (bare.schema != null)
                return self.fail(.unexpected_token, "operator");
            break :blk bare;
        };
        item.using_op = try self.create(ast.OperatorName, op);
        item.span = item.span.join(op.span);
        if (self.atKw(.asc) or self.atKw(.desc))
            return self.fail(.unexpected_token, "NULLS, ',' or end of ordering");
        try self.parseOrderNulls(&item.order, &item.nulls);
        return;
    }
    try self.parseOrderNulls(&item.order, &item.nulls);
    if (@TypeOf(self.*).dialect_desc.pg_fragments and self.atKw(.using))
        return self.fail(.unexpected_token, "',' or end of ordering");
}

/// Parse one or more PostgreSQL locking clauses:
/// `FOR UPDATE`, `FOR NO KEY UPDATE`, `FOR SHARE`,
/// or `FOR KEY SHARE`, each with an optional
/// `OF table [, ...]` list of unqualified relation
/// names and an optional NOWAIT or SKIP LOCKED.
pub fn parseLockingClauses(self: anytype) Error![]ast.LockingClause {
    var list: SmallVector(ast.LockingClause, 2) = .{};
    while (self.atKw(.for_) or
        (@TypeOf(self.*).dialect_desc.mysql_fragments and self.atKw(.lock)))
    {
        if (self.atKw(.lock)) {
            const start = self.advance(); // LOCK
            _ = try self.expectKw(.in_, "IN");
            _ = try self.expectKw(.share, "SHARE");
            const mode_tok = try self.expectKw(.mode, "MODE");
            try list.append(self.arena, .{
                .span = start.span.join(mode_tok.span),
                .strength = .share,
            });
            continue;
        }
        const start = self.advance(); // FOR
        var clause: ast.LockingClause = .{
            .span = start.span,
            .strength = undefined,
        };
        if (self.eatKw(.update)) {
            clause.strength = .update;
        } else if (self.eatKw(.share)) {
            clause.strength = .share;
        } else if (self.eatKw(.no)) {
            _ = try self.expectKw(.key, "KEY");
            _ = try self.expectKw(.update, "UPDATE");
            clause.strength = .no_key_update;
        } else if (self.eatKw(.key)) {
            _ = try self.expectKw(.share, "SHARE");
            clause.strength = .key_share;
        } else {
            return self.fail(.unexpected_token, "UPDATE, NO KEY UPDATE, SHARE, or KEY SHARE");
        }
        if (self.eatKw(.of)) {
            while (true) {
                const name = try self.parseColId();
                // OF names are unqualified relation
                // names; a qualified name rejects.
                if (self.at(.dot))
                    return self.fail(.unexpected_token, "unqualified relation name");
                try clause.of.append(self.arena, name);
                clause.span = start.span.join(name.span);
                if (!self.eat(.comma)) break;
            }
        }
        if (self.eatKw(.nowait)) {
            clause.wait = .nowait;
        } else if (self.eatKw(.skip)) {
            _ = try self.expectKw(.locked, "LOCKED");
            clause.wait = .skip_locked;
        }
        try list.append(self.arena, clause);
    }
    return try self.finishList(ast.LockingClause, 2, &list);
}

/// Parse a MySQL SELECT ... INTO clause. The INTO
/// keyword is current on entry.
pub fn parseMysqlSelectInto(self: anytype) Error!*ast.MysqlSelectInto {
    const start = try self.expectKw(.into, "INTO");
    if (self.eatKw(.outfile)) {
        const path_tok = try self.expect(.string, "outfile path");
        const path = try self.decodeStringConcat(path_tok);
        var out: ast.MysqlSelectInto.Outfile = .{ .path = path };
        if (self.eatKw(.character)) {
            _ = try self.expectKw(.set, "SET");
            out.charset = try self.parseNameLoose();
        }
        var options: SmallVector(ast.MysqlOption, 4) = .{};
        // FIELDS / COLUMNS options.
        if (self.eatKw(.fields) or self.eatWord("columns")) {
            if (self.eatKw(.terminated)) {
                _ = try self.expectKw(.by, "BY");
                const t = try self.expect(.string, "string");
                try options.append(self.arena, .{ .span = t.span, .name = try self.internName(t.span, "FIELDS TERMINATED BY"), .value = .{ .string = try self.decodeStringConcat(t) } });
            }
            const optionally = self.eatKw(.optionally);
            if (self.eatKw(.enclosed)) {
                _ = try self.expectKw(.by, "BY");
                const t = try self.expect(.string, "string");
                try options.append(self.arena, .{ .span = t.span, .name = try self.internName(t.span, if (optionally) "FIELDS OPTIONALLY ENCLOSED BY" else "FIELDS ENCLOSED BY"), .value = .{ .string = try self.decodeStringConcat(t) } });
            } else if (optionally) return self.fail(.unexpected_token, "ENCLOSED BY");
            if (self.eatKw(.escaped)) {
                _ = try self.expectKw(.by, "BY");
                const t = try self.expect(.string, "string");
                try options.append(self.arena, .{ .span = t.span, .name = try self.internName(t.span, "FIELDS ESCAPED BY"), .value = .{ .string = try self.decodeStringConcat(t) } });
            }
        }
        if (self.eatKw(.lines)) {
            if (self.eatWord("starting")) {
                _ = try self.expectKw(.by, "BY");
                const t = try self.expect(.string, "string");
                try options.append(self.arena, .{ .span = t.span, .name = try self.internName(t.span, "LINES STARTING BY"), .value = .{ .string = try self.decodeStringConcat(t) } });
            }
            if (self.eatKw(.terminated)) {
                _ = try self.expectKw(.by, "BY");
                const t = try self.expect(.string, "string");
                try options.append(self.arena, .{ .span = t.span, .name = try self.internName(t.span, "LINES TERMINATED BY"), .value = .{ .string = try self.decodeStringConcat(t) } });
            }
        }
        out.options = try self.finishList(ast.MysqlOption, 4, &options);
        return try self.create(ast.MysqlSelectInto, .{ .span = start.span, .kind = .{ .outfile = out } });
    }
    if (self.eatKw(.dumpfile)) {
        const t = try self.expect(.string, "dumpfile path");
        return try self.create(ast.MysqlSelectInto, .{ .span = start.span, .kind = .{ .dumpfile = try self.decodeStringConcat(t) } });
    }
    var vars: SmallVector(Name, 4) = .{};
    while (true) {
        const t = self.cur();
        if (t.kind != .at_param) return self.fail(.unexpected_token, "@variable, OUTFILE, or DUMPFILE");
        _ = self.advance();
        try vars.append(self.arena, try self.internName(t.span, t.text[1..]));
        if (!self.eat(.comma)) break;
    }
    return try self.create(ast.MysqlSelectInto, .{ .span = start.span, .kind = .{ .variables = try self.finishList(Name, 4, &vars) } });
}

/// Parse a recursive CTE SEARCH clause. The SEARCH
/// keyword is current on entry.
pub fn parseSearchClause(self: anytype) Error!*ast.SearchClause {
    const start = try self.expectKw(.search, "SEARCH");
    const depth = if (self.eatKw(.depth))
        true
    else if (self.eatKw(.breadth))
        false
    else
        return self.fail(.unexpected_token, "BREADTH or DEPTH");
    _ = try self.expectKw(.first, "FIRST");
    _ = try self.expectKw(.by, "BY");
    const columns = try self.parseCommaList(Name, 2, @TypeOf(self.*).parseColId);
    _ = try self.expectKw(.set, "SET");
    const set_name = try self.parseColId();
    return try self.create(ast.SearchClause, .{
        .span = start.span.join(set_name.span),
        .depth = depth,
        .columns = columns,
        .set_name = set_name,
    });
}

/// Parse one CYCLE mark value: a literal or typed
/// literal only, as in PostgreSQL. A sign, a
/// parenthesized value, or a cast rejects.
fn parseCycleMark(self: anytype) Error!*Expr {
    const t = self.cur();
    switch (t.kind) {
        .number => {
            _ = self.advance();
            return try self.makeExpr(t.span, .{ .literal = .{ .number = try self.dupe(t.text) } });
        },
        .string, .e_string, .u_string, .dollar_string => {
            _ = self.advance();
            const value = switch (t.kind) {
                .string => try self.decodeStringConcat(t),
                .e_string => try self.decodeEString(t),
                .u_string => try self.decodeUString(t),
                else => try self.decodeDollarString(t),
            };
            return try self.makeExpr(t.span, .{ .literal = .{ .string = value } });
        },
        .bit_string => {
            _ = self.advance();
            return try self.makeExpr(t.span, .{ .literal = .{ .bit_string = try self.dupe(t.text[2 .. t.text.len - 1]) } });
        },
        .word => {
            if (self.eatKw(.true_))
                return try self.makeExpr(t.span, .{ .literal = .true_ });
            if (self.eatKw(.false_))
                return try self.makeExpr(t.span, .{ .literal = .false_ });
            if (self.eatKw(.null))
                return try self.makeExpr(t.span, .{ .literal = .null });
            if (try self.tryParseTypedLiteral()) |e| return e;
            return self.fail(.expected_expression, "literal");
        },
        .quoted_ident => {
            // A typed literal whose type name prints
            // quoted, as in "INNER" '(1,1)'.
            if (try self.tryParseTypedLiteral()) |e| return e;
            return self.fail(.expected_expression, "literal");
        },
        else => return self.fail(.expected_expression, "literal"),
    }
}

/// Parse a recursive CTE CYCLE clause. The CYCLE
/// keyword is current on entry.
pub fn parseCycleClause(self: anytype) Error!*ast.CycleClause {
    const start = try self.expectKw(.cycle, "CYCLE");
    const columns = try self.parseCommaList(Name, 2, @TypeOf(self.*).parseColId);
    _ = try self.expectKw(.set, "SET");
    const set_name = try self.parseColId();
    var mark: ?*Expr = null;
    var default_mark: ?*Expr = null;
    if (self.eatKw(.to)) {
        mark = try parseCycleMark(self);
        _ = try self.expectKw(.default, "DEFAULT");
        default_mark = try parseCycleMark(self);
    }
    _ = try self.expectKw(.using, "USING");
    const using_name = try self.parseColId();
    return try self.create(ast.CycleClause, .{
        .span = start.span.join(using_name.span),
        .columns = columns,
        .set_name = set_name,
        .mark = mark,
        .default_mark = default_mark,
        .using_name = using_name,
    });
}

/// Parse a TABLESAMPLE clause. The TABLESAMPLE
/// keyword is current on entry.
pub fn parseTableSample(self: anytype) Error!*ast.TableSample {
    const start = try self.expectKw(.tablesample, "TABLESAMPLE");
    const method = try self.parseQualifiedName();
    _ = try self.expect(.lparen, "'('");
    const args = try self.parseCommaList(*Expr, 2, @TypeOf(self.*).parseExpr);
    const close = try self.expect(.rparen, "')'");
    var repeatable: ?*Expr = null;
    var span = start.span.join(close.span);
    if (self.eatKw(.repeatable)) {
        _ = try self.expect(.lparen, "'('");
        repeatable = try self.parseExpr();
        const seed_close = try self.expect(.rparen, "')'");
        span = start.span.join(seed_close.span);
    }
    return try self.create(ast.TableSample, .{
        .span = span,
        .method = method,
        .args = args,
        .repeatable = repeatable,
    });
}

pub fn parseWith(self: anytype) Error!ast.With {
    return try self.runEntry(.{ .with = .{} }, "res_with");
}

pub fn parseCte(self: anytype) Error!ast.Cte {
    return try self.runEntry(.{ .cte = .{} }, "res_cte");
}

pub fn parseNameList(self: anytype, comptime N: usize) Error!SmallVector(Name, N) {
    return try self.parseCommaList(Name, N, @TypeOf(self.*).parseName);
}

/// A comma-separated name list whose entries may be
/// string literals (SQLite nm positions).
pub fn parseNameListOrString(self: anytype, comptime N: usize) Error!SmallVector(Name, N) {
    return try self.parseCommaList(Name, N, @TypeOf(self.*).parseNameOrString);
}

pub fn parseQuery(self: anytype) Error!*Query {
    return try self.runEntry(.{ .query = .{} }, "res_query");
}

pub fn parseQueryWith(self: anytype, with: ?ast.With) Error!*Query {
    return try self.runEntry(.{ .query = .{ .stage = .body, .with = with } }, "res_query");
}

fn maxU(a: u32, b: u32) u32 {
    return if (a > b) a else b;
}

/// Expression heights of a query or body under
/// SQLite's accounting (see Query's field docs).
const QHeights = struct { q: u32 = 0, e: u32 = 0, s: u32 = 0 };

/// Compute a query's heights from its body, ORDER
/// BY, LIMIT, and CTE bodies, and enforce the
/// expression-depth limit on the accumulated and
/// side heights. LIMIT and OFFSET expressions
/// carry one extra height unit (SQLite casts them
/// to integers). CTE bodies do not raise the
/// query's `q` (SQLite checks them at base zero
/// relative to an enclosing subquery node only
/// through the node's own height), but their
/// effective heights join `e`.
pub fn finishQueryHeights(self: anytype, q: *Query) Error!void {
    const sqlite_heights = @TypeOf(self.*).dialect_desc.height_mode == .sqlite_accumulating;
    var h = QHeights{
        .q = q.body.qheight,
        .e = q.body.wheight,
        .s = q.body.side_height,
    };
    for (q.order_by.constItems()) |item| {
        h.q = maxU(h.q, item.expr.depth);
        h.e = maxU(h.e, item.expr.wheight);
    }
    if (q.limit) |limit| {
        // SQLite casts LIMIT and OFFSET expressions
        // to integers, adding one height unit; plain
        // accounting takes the expressions as written.
        const extra: u32 = if (sqlite_heights) 1 else 0;
        if (limit.count) |count| {
            h.q = maxU(h.q, count.depth + extra);
            h.e = maxU(h.e, maxU(count.depth + extra, count.wheight));
        }
        if (limit.offset) |offset| {
            h.q = maxU(h.q, offset.depth + extra);
            h.e = maxU(h.e, maxU(offset.depth + extra, offset.wheight));
        }
    }
    if (q.with) |with| {
        for (with.ctes.constItems()) |cte| {
            switch (cte.body) {
                .query => |inner| {
                    h.e = maxU(h.e, inner.wheight);
                    h.s = maxU(h.s, inner.side_height);
                },
                else => {},
            }
            if (cte.cycle) |cycle| {
                if (cycle.mark) |mark| h.e = maxU(h.e, mark.wheight);
                if (cycle.default_mark) |mark| h.e = maxU(h.e, mark.wheight);
            }
            switch (cte.body) {
                .query => {},
                // Data-modifying CTE bodies are a
                // PostgreSQL form; their expressions
                // are bounded individually at
                // construction.
                else => {},
            }
        }
    }
    q.qheight = h.q;
    q.wheight = h.e;
    q.side_height = h.s;
    if (h.e > @TypeOf(self.*).max_expr_depth or h.s > @TypeOf(self.*).max_expr_depth) {
        return self.failAt(q.span, .too_deep, "");
    }
}

/// Compute a body's heights from its kind. Child
/// queries and arms already carry theirs.
pub fn finishBodyHeights(self: anytype, body: *QueryBody) Error!void {
    const h: QHeights = switch (body.kind) {
        .select => |*core| try coreHeights(self, core),
        .values => |rows| blk: {
            var v = QHeights{};
            for (rows) |row| {
                for (row.constItems()) |e| {
                    v.q = maxU(v.q, e.depth);
                    v.e = maxU(v.e, e.wheight);
                }
            }
            break :blk v;
        },
        .set_op => |so| .{
            .q = maxU(so.left.qheight, so.right.qheight),
            .e = maxU(so.left.wheight, so.right.wheight),
            .s = maxU(so.left.side_height, so.right.side_height),
        },
        .paren => |inner| .{
            .q = inner.qheight,
            .e = inner.wheight,
            .s = inner.side_height,
        },
    };
    body.qheight = h.q;
    body.wheight = h.e;
    body.side_height = h.s;
}

fn coreHeights(self: anytype, core: *const ast.SelectCore) Error!QHeights {
    var h = QHeights{};
    for (core.items.constItems()) |item| {
        switch (item.kind) {
            .star => h.q = maxU(h.q, 1),
            .qualified_star => h.q = maxU(h.q, 2),
            .expr => |ae| {
                h.q = maxU(h.q, ae.expr.depth);
                h.e = maxU(h.e, ae.expr.wheight);
            },
        }
    }
    switch (core.distinct) {
        .distinct_on => |exprs| {
            for (exprs.constItems()) |e| {
                h.q = maxU(h.q, e.depth);
                h.e = maxU(h.e, e.wheight);
            }
        },
        else => {},
    }
    const sqlite_heights = @TypeOf(self.*).dialect_desc.height_mode == .sqlite_accumulating;
    if (core.where) |where| {
        h.q = maxU(h.q, where.depth);
        h.e = maxU(h.e, where.wheight);
        if (sqlite_heights) h.s = maxU(h.s, try spineSide(self, where, 1, 1));
    }
    for (core.group_by.constItems()) |item| {
        const g = try groupHeights(self, item);
        h.q = maxU(h.q, g.q);
        h.e = maxU(h.e, g.e);
    }
    if (core.having) |having| {
        h.q = maxU(h.q, having.depth);
        h.e = maxU(h.e, having.wheight);
        if (sqlite_heights) h.s = maxU(h.s, try spineSide(self, having, 1, 1));
    }
    // FROM heights come last: join ON contributions
    // depend on the query height computed above. A
    // FROM clause with two or more joins raises the
    // query height to at least 2 in SQLite's
    // accounting.
    var joins: u32 = 0;
    for (core.from.constItems()) |*te| joins += joinCount(te);
    if (sqlite_heights and joins >= 2) h.q = maxU(h.q, 2);
    for (core.from.constItems()) |*te| {
        const t = try tableHeights(self, te, h.q, joins);
        h.e = maxU(h.e, t.e);
        h.s = maxU(h.s, t.s);
    }
    return h;
}

/// Joins along the left spine of a table expression
/// (parenthesized joins form their own spine).
fn joinCount(te: *const ast.TableExpr) u32 {
    var n: u32 = 0;
    var cur = te;
    while (cur.kind == .join) {
        n += 1;
        cur = cur.kind.join.left;
    }
    return n;
}

fn groupHeights(self: anytype, item: ast.GroupItem) Error!QHeights {
    var h = QHeights{};
    var stack: SmallVector(ast.GroupItem, 4) = .{};
    defer stack.deinit(self.arena);
    try stack.append(self.arena, item);
    while (stack.len > 0) {
        const cur = stack.constItems()[stack.len - 1];
        stack.len -= 1;
        switch (cur) {
            .expr => |e| {
                h.q = maxU(h.q, e.depth);
                h.e = maxU(h.e, e.wheight);
            },
            .rollup, .cube => |exprs| {
                for (exprs.constItems()) |e| {
                    h.q = maxU(h.q, e.depth);
                    h.e = maxU(h.e, e.wheight);
                }
            },
            .grouping_sets => |sets| {
                for (sets) |sub| try stack.append(self.arena, sub);
            },
            .empty => {},
        }
    }
    return h;
}

/// Heights of a FROM table expression. Join ON
/// expressions accumulate extra units along the
/// join spine in SQLite's accounting: an ON at
/// spine depth `k` (1 at the outermost join) of a
/// `j`-join tree contributes its effective height
/// plus `k - 1`, plus one more except at the
/// innermost join. The outermost join instead
/// contributes one when the FROM list holds two
/// or more joins in total (across all its trees)
/// and one when the query height is 1.
/// Table-function arguments are checked at base
/// zero with two extra units, recorded on the
/// side height.
fn tableHeights(self: anytype, te: *const ast.TableExpr, q: u32, total_joins: u32) Error!QHeights {
    var h = QHeights{};
    const j = joinCount(te);
    var cur = te;
    var k: u32 = 1;
    while (true) {
        switch (cur.kind) {
            .join => |join| {
                if (join.constraint) |constraint| {
                    if (constraint == .on) {
                        const on = constraint.on;
                        if (@TypeOf(self.*).dialect_desc.height_mode == .sqlite_accumulating) {
                            var extra = k - 1;
                            if (k == 1) {
                                if (total_joins >= 2) extra += 1;
                                if (q == 1) extra += 1;
                            } else if (k < j) {
                                extra += 1;
                            }
                            h.e = maxU(h.e, on.wheight + extra);
                            h.s = maxU(h.s, try spineSide(self, on, 2, 1));
                        } else {
                            h.e = maxU(h.e, on.wheight);
                        }
                    }
                }
                const right = try tableHeights(self, join.right, q, total_joins);
                h.e = maxU(h.e, right.e);
                h.s = maxU(h.s, right.s);
                cur = join.left;
                k += 1;
            },
            .table => |ref| {
                if (ref.tablesample) |sample| {
                    for (sample.args.constItems()) |arg|
                        h.e = maxU(h.e, arg.wheight);
                    if (sample.repeatable) |seed|
                        h.e = maxU(h.e, seed.wheight);
                }
                break;
            },
            .subquery => |sub| {
                h.e = maxU(h.e, sub.query.wheight);
                h.s = maxU(h.s, sub.query.side_height);
                break;
            },
            .function => |f| {
                const arg_w = @TypeOf(self.*).callArgW(&f.call);
                h.e = maxU(h.e, arg_w);
                // SQLite checks table-function arguments
                // at base zero with two extra units.
                if (@TypeOf(self.*).dialect_desc.height_mode == .sqlite_accumulating)
                    h.s = maxU(h.s, arg_w + 2);
                break;
            },
            .values => |v| {
                for (v.rows) |row| {
                    for (row.constItems()) |e| h.e = maxU(h.e, e.wheight);
                }
                break;
            },
            .paren => |p| {
                const inner = try tableHeights(self, p.inner, q, total_joins);
                h.e = maxU(h.e, inner.e);
                h.s = maxU(h.s, inner.s);
                break;
            },
            .rows_from => |rf| {
                for (rf.calls) |*call| {
                    const arg_w = @TypeOf(self.*).callArgW(call);
                    h.e = maxU(h.e, arg_w);
                }
                break;
            },
            .xml_table => |xt| {
                for (xt.namespaces) |ns| {
                    if (ns.uri) |uri| h.e = maxU(h.e, uri.wheight);
                }
                h.e = maxU(h.e, xt.row.wheight);
                h.e = maxU(h.e, xt.passing.expr.wheight);
                for (xt.columns) |column| {
                    if (column.path) |path| h.e = maxU(h.e, path.wheight);
                    if (column.default) |default| h.e = maxU(h.e, default.wheight);
                }
                break;
            },
            .json_table => |jt| {
                h.e = maxU(h.e, jt.context.wheight);
                h.e = maxU(h.e, jt.path.wheight);
                for (jt.passing) |passing|
                    h.e = maxU(h.e, passing.value.wheight);
                var work: SmallVector([]const ast.JsonTable.Column, 4) = .{};
                defer work.deinit(self.arena);
                try work.append(self.arena, jt.columns);
                while (work.len > 0) {
                    const columns = work.constItems()[work.len - 1];
                    work.len -= 1;
                    for (columns) |column| {
                        switch (column) {
                            .nested => |nested| {
                                h.e = maxU(h.e, nested.path.wheight);
                                try work.append(self.arena, nested.columns);
                            },
                            .regular => |r| {
                                if (r.path) |path|
                                    h.e = maxU(h.e, path.wheight);
                                for ([_]?ast.JsonExpr.Behavior{ r.on_empty, r.on_error }) |b| {
                                    if (b != null and b.? == .default)
                                        h.e = maxU(h.e, b.?.default.wheight);
                                }
                            },
                            .exists => |e| {
                                if (e.path) |path|
                                    h.e = maxU(h.e, path.wheight);
                            },
                            .ordinality => {},
                        }
                    }
                }
                break;
            },
        }
    }
    return h;
}

/// The largest side height from row comparisons and
/// BETWEEN bounds on the AND/OR spine of `e`:
/// SQLite checks row elements at base zero, plus a
/// position bonus (WHERE and HAVING one unit, join
/// ON two). BETWEEN bounds ride the same spine:
/// WHERE analysis splits a BETWEEN into two
/// comparison terms, adding one unit to each bound
/// in WHERE, HAVING, and ON positions.
fn spineSide(self: anytype, e: *const Expr, rowcmp_bonus: u32, between_bonus: u32) Error!u32 {
    var best: u32 = 0;
    var stack: SmallVector(*const Expr, 8) = .{};
    defer stack.deinit(self.arena);
    try stack.append(self.arena, e);
    while (stack.len > 0) {
        const cur = stack.constItems()[stack.len - 1];
        stack.len -= 1;
        switch (cur.kind) {
            .binary => |b| {
                if (b.op == .and_ or b.op == .or_) {
                    try stack.append(self.arena, b.left);
                    try stack.append(self.arena, b.right);
                } else if (b.op.isComparison() and (b.left.kind == .row or b.right.kind == .row)) {
                    best = maxU(best, rowElemW(b.left) + rowcmp_bonus);
                    best = maxU(best, rowElemW(b.right) + rowcmp_bonus);
                }
            },
            .is_distinct_from => |n| {
                if (n.left.kind == .row or n.right.kind == .row) {
                    best = maxU(best, rowElemW(n.left) + rowcmp_bonus);
                    best = maxU(best, rowElemW(n.right) + rowcmp_bonus);
                }
            },
            .in_ => |n| {
                if (n.expr.kind == .row) {
                    best = maxU(best, rowElemW(n.expr) + rowcmp_bonus);
                    best = maxU(best, inSourceSide(self, n.source) + rowcmp_bonus);
                }
            },
            .between => |b| {
                if (between_bonus > 0) {
                    best = maxU(best, b.low.wheight + between_bonus);
                    best = maxU(best, b.high.wheight + between_bonus);
                }
            },
            else => {},
        }
    }
    return best;
}

fn rowElemW(e: *const Expr) u32 {
    if (e.kind != .row) return e.wheight;
    var best: u32 = 0;
    for (e.kind.row.constItems()) |item| best = maxU(best, item.wheight);
    return best;
}

fn inSourceSide(self: anytype, source: Expr.InSource) u32 {
    return switch (source) {
        .list => |items| blk: {
            var best: u32 = 0;
            for (items.constItems()) |item| best = maxU(best, rowElemW(item));
            break :blk best;
        },
        .query => |q| maxU(q.wheight, q.side_height),
        .table => 1,
        .table_function => |call| @TypeOf(self.*).callArgW(call) + 2,
    };
}

pub fn bodyEndsInValues(self: anytype, body: *const QueryBody) bool {
    _ = self;
    var cur = body;
    while (true) {
        switch (cur.kind) {
            .values => return true,
            .set_op => |so| cur = so.right,
            .paren => |q| cur = q.body,
            .select => return false,
        }
    }
}

pub fn parseLimitClause(self: anytype) Error!?ast.Limit {
    return try self.runEntryOptional(.{ .limit = .{} }, "res_limit");
}

pub fn setOpPrec(self: anytype) ?struct { op: @FieldType(QueryBody.SetOp, "op"), prec: u8 } {
    const kw = self.curKw() orelse return null;
    return switch (kw) {
        .union_ => .{ .op = .union_, .prec = 1 },
        .except => .{ .op = .except, .prec = 1 },
        .intersect => .{ .op = .intersect, .prec = 2 },
        else => null,
    };
}

pub fn parseQueryBodySet(self: anytype, min_prec: u8) Error!*QueryBody {
    return try self.runEntry(.{ .body_set = .{ .min_prec = min_prec } }, "res_body");
}

pub fn parseQueryBodyPrimary(self: anytype) Error!*QueryBody {
    return try self.runEntry(.{ .body_primary = .{} }, "res_body");
}

pub fn parseValuesRows(self: anytype) Error![]SmallVector(*Expr, 4) {
    return try self.runEntry(.{ .values_rows = .{} }, "res_values_rows");
}

pub fn parseValuesRow(self: anytype) Error!SmallVector(*Expr, 4) {
    _ = try self.expect(.lparen, "'('");
    const saved = self.allow_default;
    // DEFAULT in a VALUES row is a PostgreSQL form;
    // SQLite accepts DEFAULT only in UPDATE SET.
    self.allow_default = @TypeOf(self.*).dialect_desc.pg_fragments;
    const row = try self.parseCommaList(*Expr, 4, @TypeOf(self.*).parseExpr);
    self.allow_default = saved;
    _ = try self.expect(.rparen, "')'");
    return row;
}

pub fn parseSelectCore(self: anytype) Error!ast.SelectCore {
    return try self.runEntry(.{ .select_core = .{} }, "res_core");
}

pub fn parseWindowDef(self: anytype) Error!ast.WindowDef {
    return try self.runEntry(.{ .window_def = .{} }, "res_window_def");
}

pub fn parseGroupItem(self: anytype) Error!ast.GroupItem {
    return try self.runEntry(.{ .group_item = .{} }, "res_group_item");
}

pub fn parseSelectList(self: anytype) Error!SmallVector(ast.SelectItem, 4) {
    var items: SmallVector(ast.SelectItem, 4) = .{};
    while (true) {
        try items.append(self.arena, try self.parseSelectItem());
        if (!self.eat(.comma)) break;
    }
    return items;
}

pub fn parseSelectItem(self: anytype) Error!ast.SelectItem {
    return try self.runEntry(.{ .select_item = .{} }, "res_select_item");
}

pub fn parseOptionalAlias(self: anytype) Error!?Name {
    if (self.eatKw(.as)) {
        // String-literal aliases are a SQLite form.
        if (self.at(.string) and (@TypeOf(self.*).dialect_desc.sqlite_fragments or
            @TypeOf(self.*).dialect_desc.mysql_fragments))
        {
            const t = self.advance();
            return try self.internName(t.span, try self.decodeStringConcat(t));
        }
        // A PostgreSQL column label after AS may be
        // any keyword, including reserved words
        // (SELECT 1 AS with).
        if (@TypeOf(self.*).dialect_desc.pg_fragments) return try self.parseNameLoose();
        return try self.parseName();
    }
    if (self.at(.string) and (@TypeOf(self.*).dialect_desc.sqlite_fragments or
        @TypeOf(self.*).dialect_desc.mysql_fragments))
    {
        const t = self.advance();
        return try self.internName(t.span, try self.decodeStringConcat(t));
    }
    // A FORMAT JSON pair is a JSON clause, never
    // a bare alias: PostgreSQL reserves the pair
    // in alias position (SELECT 1 FORMAT JSON is
    // a syntax error, and the pair closes a
    // JSON_ARRAY query element).
    if (@TypeOf(self.*).dialect_desc.pg_fragments and
        self.atWord("format") and self.peekWordIs(1, "json")) return null;
    if (!self.atLooseNameStart()) return null;
    const kw = self.curKw();
    if (kw) |k| {
        // Keywords that continue an expression or start a
        // clause can never be a bare alias (the
        // descriptor's alias-stop table), plus the
        // position-sensitive cases below.
        if (@import("dialect").keywordIn(@TypeOf(self.*).dialect_desc.alias_stop, k)) return null;
        switch (k) {
            .window => {
                // WINDOW name AS (...) starts the window
                // clause; a bare WINDOW is an alias.
                if ((self.peekNameStart(1) or self.peek(1).kind == .string) and self.peekKw(2) == .as and
                    self.peek(3).kind == .lparen) return null;
            },
            .order, .group => {
                if (self.peekKw(1) == .by) return null;
            },
            .limit, .offset => {
                const after = self.peek(1);
                if (after.kind != .comma and !lexer.isKeyword(after, .from)) return null;
            },
            else => {},
        }
    }
    // A PostgreSQL bare column alias is a column
    // label, as after AS; the alias-stop table
    // above keeps clause and operator keywords
    // from being taken as the alias.
    if (@TypeOf(self.*).dialect_desc.pg_fragments) {
        return try self.parseNameLoose();
    }
    return try self.parseName();
}

pub fn parseWindow(self: anytype) Error!ast.Window {
    return try self.runEntry(.{ .window = .{} }, "res_window");
}

/// Position of a frame bound in frame order, from
/// earliest to latest.
pub fn frameBoundRank(bound: ast.Window.Bound) u8 {
    return switch (bound) {
        .unbounded_preceding => 0,
        .preceding => 1,
        .current_row => 2,
        .following => 3,
        .unbounded_following => 4,
    };
}
