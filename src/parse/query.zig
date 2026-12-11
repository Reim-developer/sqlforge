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
    _ = try self.expectKw(.order, "ORDER");
    _ = try self.expectKw(.by, "BY");
    return try self.parseCommaList(ast.OrderItem, 2, @TypeOf(self.*).parseOrderItem);
}

pub fn parseOrderItem(self: anytype) Error!ast.OrderItem {
    const e = try self.parseExpr();
    var item: ast.OrderItem = .{ .span = e.span, .expr = e };
    try self.parseOrderNulls(&item.order, &item.nulls);
    return item;
}

// -- type names -------------------------------------------------------

pub fn parseWith(self: anytype) Error!ast.With {
    const start = try self.expectKw(.with, "WITH");
    const recursive = self.eatKw(.recursive);
    const owned = try self.parseCommaList(ast.Cte, 2, @TypeOf(self.*).parseCte);
    return .{
        .span = start.span.join(owned.constItems()[owned.len - 1].span),
        .recursive = recursive,
        .ctes = owned,
    };
}

pub fn parseCte(self: anytype) Error!ast.Cte {
    const name = try self.parseNameOrString();
    var columns: SmallVector(Name, 4) = .{};
    if (self.eat(.lparen)) {
        columns = try self.parseNameListOrString(4);
        _ = try self.expect(.rparen, "')'");
    }
    _ = try self.expectKw(.as, "AS");
    var materialized: ?bool = null;
    if (self.curKw()) |mat_kw| switch (mat_kw) {
        .materialized => {
            _ = self.advance();
            materialized = true;
        },
        .not => {
            _ = self.advance();
            _ = try self.expectKw(.materialized, "MATERIALIZED");
            materialized = false;
        },
        else => {},
    };
    _ = try self.expect(.lparen, "'('");
    // The CTE body kind is a dialect hook: PostgreSQL
    // admits data-modifying bodies.
    var ctx = self.hookCtx();
    const body = try @TypeOf(self.*).Hooks.parseCteBody(&ctx);
    const close = try self.expect(.rparen, "')'");
    return .{
        .span = name.span.join(close.span),
        .name = name,
        .columns = columns,
        .materialized = materialized,
        .body = body,
    };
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
    try self.enterQuery();
    defer self.leaveQuery();
    var with: ?ast.With = null;
    if (self.atKw(.with)) with = try self.parseWith();
    return try self.parseQueryWith(with);
}

pub fn parseQueryWith(self: anytype, with: ?ast.With) Error!*Query {
    const body = try self.parseQueryBodySet(0);
    var q: Query = .{
        .span = body.span,
        .with = with,
        .body = body,
    };
    if (with) |w| q.span = w.span.join(body.span);
    // SQLite attaches ORDER BY and LIMIT to a compound
    // only when its last arm is a SELECT core; a VALUES
    // tail takes neither. A parenthesized body takes
    // neither either.
    if (@TypeOf(self.*).dialect_desc.sqlite_fragments and bodyEndsInValues(body)) {
        return try self.create(Query, q);
    }
    if (@TypeOf(self.*).dialect_desc.sqlite_fragments and body.kind == .paren and
        (self.atKw(.order) or self.atKw(.limit) or self.atKw(.offset)))
    {
        return self.fail(.unexpected_token, "')'");
    }
    if (self.atKw(.order)) {
        q.order_by = try self.parseOrderBy();
        q.span = q.span.join(q.order_by.constItems()[q.order_by.len - 1].span);
    }
    q.limit = try self.parseLimitClause();
    if (q.limit) |l| q.span = q.span.join(l.span);
    return try self.create(Query, q);
}

fn bodyEndsInValues(body: *const QueryBody) bool {
    return switch (body.kind) {
        .values => true,
        .set_op => |so| bodyEndsInValues(so.right),
        .paren => |q| bodyEndsInValues(q.body),
        .select => false,
    };
}

pub fn parseLimitClause(self: anytype) Error!?ast.Limit {
    var limit: ast.Limit = .{ .span = self.cur().span, .count = null, .offset = null };
    var seen = false;
    // LIMIT and OFFSET in either order, plus FETCH FIRST.
    while (true) {
        if (self.atKw(.limit)) {
            const start = self.advance();
            seen = true;
            // LIMIT ALL is a PostgreSQL form.
            if (@TypeOf(self.*).dialect_desc.pg_fragments and self.eatKw(.all)) {
                limit.count = null;
            } else {
                const first = try self.parseExpr();
                if (self.eat(.comma)) {
                    limit.offset = first;
                    limit.count = try self.parseExpr();
                } else {
                    limit.count = first;
                }
            }
            limit.span = start.span.join(self.peek(0).span);
            continue;
        }
        if (self.atKw(.offset)) {
            // A bare OFFSET with no LIMIT is a
            // PostgreSQL form; SQLite requires LIMIT.
            if (!seen and !@TypeOf(self.*).dialect_desc.pg_fragments) break;
            const start = self.advance();
            seen = true;
            limit.offset = try self.parseExpr();
            _ = self.eatKw(.row) or self.eatKw(.rows);
            limit.span = start.span.join(limit.offset.?.span);
            continue;
        }
        // FETCH FIRST is a dialect hook (PostgreSQL).
        {
            var ctx = self.hookCtx();
            if (try @TypeOf(self.*).Hooks.tryParseFetch(&ctx, &limit)) {
                seen = true;
                continue;
            }
        }
        break;
    }
    if (!seen) return null;
    return limit;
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
    var left = try self.parseQueryBodyPrimary();
    // SQLite parses ORDER BY and LIMIT on a compound
    // arm and rejects the combination semantically;
    // the clauses ride on a parenthesized arm and the
    // schema checker reports them. A genuinely
    // parenthesized arm is a syntax error.
    if (@TypeOf(self.*).dialect_desc.sqlite_fragments) {
        if (left.kind == .paren and self.setOpPrec() != null) {
            return self.fail(.unexpected_token, "SELECT");
        }
        if (left.kind != .paren and
            (self.atKw(.order) or self.atKw(.limit) or self.atKw(.offset)))
        {
            const save = self.pos;
            var arm: Query = .{ .span = left.span, .with = null, .body = left };
            if (self.atKw(.order)) {
                arm.order_by = try self.parseOrderBy();
            }
            arm.limit = try self.parseLimitClause();
            if (self.setOpPrec() != null) {
                const q = try self.create(Query, arm);
                left = try self.create(QueryBody, .{
                    .span = left.span,
                    .kind = .{ .paren = q },
                });
            } else {
                self.pos = save;
            }
        }
    }
    while (self.setOpPrec()) |so| {
        if (so.prec <= min_prec) break;
        _ = self.advance();
        var all = false;
        if (self.eatKw(.all)) {
            all = true;
        } else {
            _ = self.eatKw(.distinct);
        }
        const right = try self.parseQueryBodySet(so.prec);
        left = try self.create(QueryBody, .{
            .span = left.span.join(right.span),
            .kind = .{ .set_op = .{ .op = so.op, .all = all, .left = left, .right = right } },
        });
    }
    return left;
}

pub fn parseQueryBodyPrimary(self: anytype) Error!*QueryBody {
    if (self.at(.lparen)) {
        if (@TypeOf(self.*).dialect_desc.sqlite_fragments and !self.paren_query_ok) {
            return self.fail(.unexpected_token, "SELECT");
        }
        const open = self.advance();
        const q = try self.parseQuery();
        const close = try self.expect(.rparen, "')'");
        return try self.create(QueryBody, .{
            .span = open.span.join(close.span),
            .kind = .{ .paren = q },
        });
    }
    if (self.atKw(.values)) {
        const rows = try self.parseValuesRows();
        return try self.create(QueryBody, .{
            .span = self.cur().span,
            .kind = .{ .values = rows },
        });
    }
    // The TABLE command is a dialect hook (PostgreSQL).
    {
        var ctx = self.hookCtx();
        if (try @TypeOf(self.*).Hooks.tryParseTableCommand(&ctx)) |body| return body;
    }
    const core = try self.parseSelectCore();
    return try self.create(QueryBody, .{
        .span = core.span,
        .kind = .{ .select = core },
    });
}

pub fn parseValuesRows(self: anytype) Error![]SmallVector(*Expr, 4) {
    _ = try self.expectKw(.values, "VALUES");
    return try self.parseCommaListAlloc(SmallVector(*Expr, 4), @TypeOf(self.*).parseValuesRow);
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
    const start = try self.expectKw(.select, "SELECT");
    var core: ast.SelectCore = .{
        .span = start.span,
        .distinct = .all,
        .items = .{},
    };
    // DISTINCT forms are a dialect hook (PostgreSQL
    // adds DISTINCT ON).
    {
        var ctx = self.hookCtx();
        core.distinct = try @TypeOf(self.*).Hooks.parseDistinct(&ctx);
    }
    core.items = try self.parseSelectList();
    // Clause extension point after the select list
    // (PostgreSQL SELECT INTO).
    {
        var ctx = self.hookCtx();
        try @TypeOf(self.*).Hooks.afterSelectList(&ctx, &core);
    }
    if (core.into) |into| core.span = start.span.join(into.span);
    core.span = start.span.join(core.items.constItems()[core.items.len - 1].span);
    if (self.eatKw(.from)) {
        core.from = try self.parseTableExprList();
    }
    if (self.eatKw(.where)) {
        core.where = try self.parseExpr();
    }
    if (self.atKw(.group)) {
        _ = self.advance();
        _ = try self.expectKw(.by, "BY");
        core.group_by = try self.parseCommaList(ast.GroupItem, 2, @TypeOf(self.*).parseGroupItem);
    }
    if (self.eatKw(.having)) {
        core.having = try self.parseExpr();
    }
    if (self.eatKw(.window)) {
        core.windows = try self.parseCommaList(ast.WindowDef, 1, @TypeOf(self.*).parseWindowDef);
    }
    return core;
}

pub fn parseWindowDef(self: anytype) Error!ast.WindowDef {
    const name = try self.parseNameOrString();
    _ = try self.expectKw(.as, "AS");
    // A WINDOW definition is always parenthesized; the
    // bare-name form is an OVER reference.
    if (!self.at(.lparen)) return self.fail(.unexpected_token, "'('");
    const window = try self.parseWindow();
    return .{
        .span = name.span.join(window.span),
        .name = name,
        .window = window,
    };
}

pub fn parseGroupItem(self: anytype) Error!ast.GroupItem {
    // ROLLUP, CUBE, GROUPING SETS, and the empty
    // grouping set are a dialect hook (PostgreSQL).
    var ctx = self.hookCtx();
    if (try @TypeOf(self.*).Hooks.tryParseGroupItem(&ctx)) |item| return item;
    return .{ .expr = try self.parseExpr() };
}

pub fn parseSelectList(self: anytype) Error!SmallVector(ast.SelectItem, 4) {
    return try self.parseCommaList(ast.SelectItem, 4, @TypeOf(self.*).parseSelectItem);
}

pub fn parseSelectItem(self: anytype) Error!ast.SelectItem {
    if (self.at(.star)) {
        const t = self.advance();
        return .{ .span = t.span, .kind = .star };
    }
    // Parenthesized qualified star: (name).* is a
    // PostgreSQL form; SQLite rejects it.
    if (@TypeOf(self.*).dialect_desc.pg_fragments and self.at(.lparen) and self.peek(1).kind == .word) {
        var i: usize = 1;
        var ok = true;
        while (true) {
            const t = self.peek(i);
            switch (t.kind) {
                .word, .quoted_ident, .backtick_ident => {},
                else => {
                    ok = false;
                    break;
                },
            }
            i += 1;
            if (self.peek(i).kind == .dot) {
                i += 1;
                continue;
            }
            break;
        }
        if (ok and self.peek(i).kind == .rparen and
            self.peek(i + 1).kind == .dot and self.peek(i + 2).kind == .star)
        {
            _ = self.advance(); // (
            const qn = try self.parseQualifiedName();
            _ = try self.expect(.rparen, "')'");
            _ = try self.expect(.dot, "'.'");
            const star = try self.expect(.star, "'*'");
            return .{ .span = qn.span.join(star.span), .kind = .{ .qualified_star = qn } };
        }
    }
    // Qualified star: name (. name)* . *
    if (self.atLooseNameStart() or self.at(.string)) {
        var i: usize = 0;
        var is_star = false;
        scan: while (true) {
            const t = self.peek(i);
            switch (t.kind) {
                .word, .quoted_ident, .backtick_ident, .bracket_ident, .string => {},
                else => break :scan,
            }
            i += 1;
            if (self.peek(i).kind == .dot) {
                if (self.peek(i + 1).kind == .star) {
                    is_star = true;
                    break :scan;
                }
                i += 1;
                continue :scan;
            }
            break :scan;
        }
        if (is_star) {
            const qn = if (self.at(.string))
                try self.parseQualifiedNameOrString()
            else
                try self.parseQualifiedName();
            _ = try self.expect(.dot, "'.'");
            const star = try self.expect(.star, "'*'");
            return .{ .span = qn.span.join(star.span), .kind = .{ .qualified_star = qn } };
        }
    }
    const e = try self.parseExpr();
    const alias = try self.parseOptionalAlias();
    const span = if (alias) |a| e.span.join(a.span) else e.span;
    return .{ .span = span, .kind = .{ .expr = .{ .expr = e, .alias = alias } } };
}

/// Parse an optional [AS] alias for a select item. A string
/// literal is accepted as an alias (SQLite).
pub fn parseOptionalAlias(self: anytype) Error!?Name {
    if (self.eatKw(.as)) {
        // String-literal aliases are a SQLite form.
        if (self.at(.string) and @TypeOf(self.*).dialect_desc.sqlite_fragments) {
            const t = self.advance();
            return try self.internName(t.span, try self.decodeString(t));
        }
        return try self.parseName();
    }
    if (self.at(.string) and @TypeOf(self.*).dialect_desc.sqlite_fragments) {
        const t = self.advance();
        return try self.internName(t.span, try self.decodeString(t));
    }
    if (!self.atLooseNameStart()) return null;
    const kw = self.curKw();
    if (kw) |k| {
        switch (k) {
            // Keywords that continue an expression or start a
            // clause can never be a bare alias.
            .from,
            .where,
            .having,

            .union_,
            .intersect,
            .except,

            .returning,
            .values,
            .join,
            .inner,
            .left,
            .right,
            .full,
            .cross,
            .natural,
            .on,
            .using,
            .into,
            .set,
            .distinct,
            .all,
            .when,
            .then,
            .else_,

            .or_,
            .and_,
            .not,
            .is,
            .isnull,
            .notnull,
            .between,
            .in_,
            .like,

            .glob,
            .regexp,
            .match,

            .escape,
            .collate,
            .exists,
            .case,
            => return null,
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
    return try self.parseName();
}

pub fn parseWindow(self: anytype) Error!ast.Window {
    if (!self.at(.lparen)) {
        const name = try self.parseNameOrString();
        return .{ .span = name.span, .name = name };
    }
    const open = self.advance();
    var window: ast.Window = .{ .span = open.span, .name = null };
    if ((self.atLooseNameStart() or self.at(.string)) and !self.atKw(.partition) and !self.atKw(.order) and
        !self.atKw(.range) and !self.atKw(.rows) and !self.atKw(.groups))
    {
        window.name = try self.parseNameOrString();
    }
    if (self.eatKw(.partition)) {
        _ = try self.expectKw(.by, "BY");
        window.partition_by = try self.parseCommaList(*Expr, 2, @TypeOf(self.*).parseExpr);
    }
    if (self.atKw(.order)) {
        window.order_by = try self.parseOrderBy();
    }
    if (self.atKw(.range) or self.atKw(.rows) or self.atKw(.groups)) {
        window.frame = try self.parseFrame();
    }
    const close = try self.expect(.rparen, "')'");
    window.span = open.span.join(close.span);
    return window;
}

pub fn parseFrame(self: anytype) Error!ast.Window.Frame {
    const unit_tok = self.advance();
    const unit: @FieldType(ast.Window.Frame, "unit") = switch (lexer.classifyKeyword(unit_tok.text).?) {
        .range => .range,
        .rows => .rows,
        else => .groups,
    };
    var frame: ast.Window.Frame = .{ .unit = unit, .start = undefined, .end = null, .exclude = null };
    if (self.eatKw(.between)) {
        frame.start = try self.parseFrameBound(true);
        _ = try self.expectKw(.and_, "AND");
        frame.end = try self.parseFrameBound(false);
    } else {
        frame.start = try self.parseFrameBound(true);
    }
    // The start bound must not follow the end bound in
    // frame order; a single-bound frame ends at CURRENT
    // ROW. SQLite rejects out-of-order bounds.
    const start_rank = frameBoundRank(frame.start);
    const end_rank = if (frame.end) |end| frameBoundRank(end) else frameBoundRank(.current_row);
    if (start_rank > end_rank) {
        return self.fail(.unexpected_token, if (frame.end != null) "frame end bound" else "frame start bound");
    }
    if (self.eatKw(.exclude)) {
        switch (self.curKw() orelse return self.fail(.unexpected_token, "CURRENT ROW, GROUP, TIES, or NO OTHERS")) {
            .current => {
                _ = self.advance();
                _ = try self.expectKw(.row, "ROW");
                frame.exclude = .current_row;
            },
            .group => {
                _ = self.advance();
                frame.exclude = .group;
            },
            .ties => {
                _ = self.advance();
                frame.exclude = .ties;
            },
            .no => {
                _ = self.advance();
                _ = try self.expectKw(.others, "OTHERS");
                frame.exclude = .no_others;
            },
            else => return self.fail(.unexpected_token, "CURRENT ROW, GROUP, TIES, or NO OTHERS"),
        }
    }
    return frame;
}

/// Position of a frame bound in frame order, from
/// earliest to latest.
fn frameBoundRank(bound: ast.Window.Bound) u8 {
    return switch (bound) {
        .unbounded_preceding => 0,
        .preceding => 1,
        .current_row => 2,
        .following => 3,
        .unbounded_following => 4,
    };
}

pub fn parseFrameBound(self: anytype, is_start: bool) Error!ast.Window.Bound {
    if (self.curKw()) |bound_kw| switch (bound_kw) {
        .unbounded => {
            _ = self.advance();
            switch (self.curKw() orelse return self.fail(.unexpected_token, "PRECEDING or FOLLOWING")) {
                .preceding => {
                    _ = self.advance();
                    if (!is_start) return self.fail(.unexpected_token, "frame end bound");
                    return .unbounded_preceding;
                },
                .following => {
                    _ = self.advance();
                    if (is_start) return self.fail(.unexpected_token, "frame start bound");
                    return .unbounded_following;
                },
                else => return self.fail(.unexpected_token, "PRECEDING or FOLLOWING"),
            }
        },
        .current => {
            _ = self.advance();
            _ = try self.expectKw(.row, "ROW");
            return .current_row;
        },
        else => {},
    };
    const e = try self.parseExpr();
    switch (self.curKw() orelse return self.fail(.unexpected_token, "PRECEDING or FOLLOWING")) {
        .preceding => {
            _ = self.advance();
            return .{ .preceding = e };
        },
        .following => {
            _ = self.advance();
            return .{ .following = e };
        },
        else => return self.fail(.unexpected_token, "PRECEDING or FOLLOWING"),
    }
}
