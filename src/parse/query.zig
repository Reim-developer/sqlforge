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
const Parser = parser_mod.Parser;
const Expr = ast.Expr;
const Statement = ast.Statement;
const Query = ast.Query;
const QueryBody = ast.QueryBody;
const Name = ast.Name;
const QualifiedName = ast.QualifiedName;

pub fn atQueryStart(self: *const Parser) bool {
    if (self.atKw(.select) or self.atKw(.with) or self.atKw(.values)) return true;
    if (self.at(.lparen)) {
        // Look past nested parens for a query keyword.
        var i: usize = 0;
        while (self.peek(i).kind == .lparen) i += 1;
        const t = self.peek(i);
        return lexer.isKeyword(t, .select) or lexer.isKeyword(t, .with) or lexer.isKeyword(t, .values);
    }
    return false;
}

pub fn parseOrderBy(self: *Parser) Error!SmallVector(ast.OrderItem, 2) {
    _ = try self.expectKw(.order, "ORDER");
    _ = try self.expectKw(.by, "BY");
    var items: SmallVector(ast.OrderItem, 2) = .{};
    while (true) {
        try items.append(self.arena, try self.parseOrderItem());
        if (!self.eat(.comma)) break;
    }
    return items;
}

pub fn parseOrderItem(self: *Parser) Error!ast.OrderItem {
    const e = try self.parseExpr();
    var item: ast.OrderItem = .{ .span = e.span, .expr = e };
    if (self.eatKw(.asc)) {
        item.order = .asc;
    } else if (self.eatKw(.desc)) {
        item.order = .desc;
    }
    if (self.eatKw(.nulls)) {
        if (self.eatKw(.first)) {
            item.nulls = .first;
        } else if (self.eatKw(.last)) {
            item.nulls = .last;
        } else {
            return self.fail(.unexpected_token, "FIRST or LAST");
        }
    }
    return item;
}

// -- type names -------------------------------------------------------

pub fn parseWith(self: *Parser) Error!ast.With {
    const start = try self.expectKw(.with, "WITH");
    const recursive = self.eatKw(.recursive);
    var ctes: SmallVector(ast.Cte, 2) = .{};
    while (true) {
        const name = try self.parseName();
        var columns: SmallVector(Name, 4) = .{};
        if (self.eat(.lparen)) {
            columns = try self.parseNameList(4);
            _ = try self.expect(.rparen, "')'");
        }
        _ = try self.expectKw(.as, "AS");
        var materialized: ?bool = null;
        if (self.eatKw(.materialized)) {
            materialized = true;
        } else if (self.eatKw(.not)) {
            _ = try self.expectKw(.materialized, "MATERIALIZED");
            materialized = false;
        }
        _ = try self.expect(.lparen, "'('");
        const q = try self.parseQuery();
        const close = try self.expect(.rparen, "')'");
        try ctes.append(self.arena, .{
            .span = name.span.join(close.span),
            .name = name,
            .columns = columns,
            .materialized = materialized,
            .query = q,
        });
        if (!self.eat(.comma)) break;
    }
    const owned = ctes;
    return .{
        .span = start.span.join(owned.constItems()[owned.len - 1].span),
        .recursive = recursive,
        .ctes = owned,
    };
}

pub fn parseNameList(self: *Parser, comptime N: usize) Error!SmallVector(Name, N) {
    var names: SmallVector(Name, N) = .{};
    while (true) {
        try names.append(self.arena, try self.parseNameLoose());
        if (!self.eat(.comma)) break;
    }
    return names;
}

pub fn parseQuery(self: *Parser) Error!*Query {
    try self.enter();
    defer self.leave();
    var with: ?ast.With = null;
    if (self.atKw(.with)) with = try self.parseWith();
    return try self.parseQueryWith(with);
}

pub fn parseQueryWith(self: *Parser, with: ?ast.With) Error!*Query {
    const body = try self.parseQueryBodySet(0);
    var q: Query = .{
        .span = body.span,
        .with = with,
        .body = body,
    };
    if (with) |w| q.span = w.span.join(body.span);
    if (self.atKw(.order)) {
        q.order_by = try self.parseOrderBy();
        q.span = q.span.join(q.order_by.constItems()[q.order_by.len - 1].span);
    }
    q.limit = try self.parseLimitClause();
    if (q.limit) |l| q.span = q.span.join(l.span);
    return try self.create(Query, q);
}

pub fn parseLimitClause(self: *Parser) Error!?ast.Limit {
    var limit: ast.Limit = .{ .span = self.cur().span, .count = null, .offset = null };
    var seen = false;
    // LIMIT and OFFSET in either order, plus FETCH FIRST.
    while (true) {
        if (self.atKw(.limit)) {
            const start = self.advance();
            seen = true;
            if (self.eatKw(.all)) {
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
            const start = self.advance();
            seen = true;
            limit.offset = try self.parseExpr();
            _ = self.eatKw(.row) or self.eatKw(.rows);
            limit.span = start.span.join(limit.offset.?.span);
            continue;
        }
        if (self.atKw(.fetch)) {
            const start = self.advance();
            seen = true;
            if (!self.eatKw(.first) and !self.eatKw(.next))
                return self.fail(.unexpected_token, "FIRST or NEXT");
            if (self.atKw(.row) or self.atKw(.rows)) {
                limit.count = try self.makeExpr(self.cur().span, .{ .literal = .{ .number = "1" } });
            } else {
                limit.count = try self.parseExpr();
            }
            if (!self.eatKw(.row) and !self.eatKw(.rows))
                return self.fail(.unexpected_token, "ROW or ROWS");
            _ = try self.expectKw(.only, "ONLY");
            limit.span = start.span.join(limit.count.?.span);
            continue;
        }
        break;
    }
    if (!seen) return null;
    return limit;
}

pub fn setOpPrec(self: *const Parser) ?struct { op: @FieldType(QueryBody.SetOp, "op"), prec: u8 } {
    const kw = self.curKw() orelse return null;
    return switch (kw) {
        .union_ => .{ .op = .union_, .prec = 1 },
        .except => .{ .op = .except, .prec = 1 },
        .intersect => .{ .op = .intersect, .prec = 2 },
        else => null,
    };
}

pub fn parseQueryBodySet(self: *Parser, min_prec: u8) Error!*QueryBody {
    var left = try self.parseQueryBodyPrimary();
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

pub fn parseQueryBodyPrimary(self: *Parser) Error!*QueryBody {
    if (self.at(.lparen)) {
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
    const core = try self.parseSelectCore();
    return try self.create(QueryBody, .{
        .span = core.span,
        .kind = .{ .select = core },
    });
}

pub fn parseValuesRows(self: *Parser) Error![]SmallVector(*Expr, 4) {
    _ = try self.expectKw(.values, "VALUES");
    var rows: std.ArrayList(SmallVector(*Expr, 4)) = .empty;
    while (true) {
        _ = try self.expect(.lparen, "'('");
        var row: SmallVector(*Expr, 4) = .{};
        const saved = self.allow_default;
        self.allow_default = true;
        while (true) {
            try row.append(self.arena, try self.parseExpr());
            if (!self.eat(.comma)) break;
        }
        self.allow_default = saved;
        _ = try self.expect(.rparen, "')'");
        try rows.append(self.arena, row);
        if (!self.eat(.comma)) break;
    }
    return try self.finishList(SmallVector(*Expr, 4), &rows);
}

pub fn parseSelectCore(self: *Parser) Error!ast.SelectCore {
    const start = try self.expectKw(.select, "SELECT");
    var core: ast.SelectCore = .{
        .span = start.span,
        .distinct = .all,
        .items = .{},
    };
    if (self.eatKw(.distinct)) {
        if (self.eatKw(.on)) {
            _ = try self.expect(.lparen, "'('");
            var exprs: SmallVector(*Expr, 2) = .{};
            while (true) {
                try exprs.append(self.arena, try self.parseExpr());
                if (!self.eat(.comma)) break;
            }
            _ = try self.expect(.rparen, "')'");
            core.distinct = .{ .distinct_on = exprs };
        } else {
            core.distinct = .distinct;
        }
    } else {
        _ = self.eatKw(.all);
    }
    core.items = try self.parseSelectList();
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
        var items: SmallVector(ast.GroupItem, 2) = .{};
        while (true) {
            try items.append(self.arena, try self.parseGroupItem());
            if (!self.eat(.comma)) break;
        }
        core.group_by = items;
    }
    if (self.eatKw(.having)) {
        core.having = try self.parseExpr();
    }
    if (self.eatKw(.window)) {
        var defs: SmallVector(ast.WindowDef, 1) = .{};
        while (true) {
            const name = try self.parseName();
            _ = try self.expectKw(.as, "AS");
            const window = try self.parseWindow();
            try defs.append(self.arena, .{
                .span = name.span.join(window.span),
                .name = name,
                .window = window,
            });
            if (!self.eat(.comma)) break;
        }
        core.windows = defs;
    }
    return core;
}

pub fn parseGroupItem(self: *Parser) Error!ast.GroupItem {
    if (self.eatKw(.rollup)) {
        _ = try self.expect(.lparen, "'('");
        var exprs: SmallVector(*Expr, 4) = .{};
        if (!self.at(.rparen)) {
            while (true) {
                try exprs.append(self.arena, try self.parseExpr());
                if (!self.eat(.comma)) break;
            }
        }
        _ = try self.expect(.rparen, "')'");
        return .{ .rollup = exprs };
    }
    if (self.eatKw(.cube)) {
        _ = try self.expect(.lparen, "'('");
        var exprs: SmallVector(*Expr, 4) = .{};
        if (!self.at(.rparen)) {
            while (true) {
                try exprs.append(self.arena, try self.parseExpr());
                if (!self.eat(.comma)) break;
            }
        }
        _ = try self.expect(.rparen, "')'");
        return .{ .cube = exprs };
    }
    if (self.atKw(.grouping)) {
        _ = self.advance();
        _ = try self.expectKw(.sets, "SETS");
        _ = try self.expect(.lparen, "'('");
        var items: std.ArrayList(ast.GroupItem) = .empty;
        while (true) {
            try items.append(self.arena, try self.parseGroupItem());
            if (!self.eat(.comma)) break;
        }
        _ = try self.expect(.rparen, "')'");
        return .{ .grouping_sets = try self.finishList(ast.GroupItem, &items) };
    }
    if (self.at(.lparen) and self.peek(1).kind == .rparen) {
        _ = self.advance();
        _ = self.advance();
        return .empty;
    }
    return .{ .expr = try self.parseExpr() };
}

pub fn parseSelectList(self: *Parser) Error!SmallVector(ast.SelectItem, 4) {
    var items: SmallVector(ast.SelectItem, 4) = .{};
    while (true) {
        try items.append(self.arena, try self.parseSelectItem());
        if (!self.eat(.comma)) break;
    }
    return items;
}

pub fn parseSelectItem(self: *Parser) Error!ast.SelectItem {
    if (self.at(.star)) {
        const t = self.advance();
        return .{ .span = t.span, .kind = .star };
    }
    // Parenthesized qualified star: (name).*
    if (self.at(.lparen) and self.peek(1).kind == .word) {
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
            const qn = try self.parseQualifiedNameLoose();
            _ = try self.expect(.rparen, "')'");
            _ = try self.expect(.dot, "'.'");
            const star = try self.expect(.star, "'*'");
            return .{ .span = qn.span.join(star.span), .kind = .{ .qualified_star = qn } };
        }
    }
    // Qualified star: name (. name)* . *
    if (self.atLooseNameStart()) {
        var i: usize = 0;
        var is_star = false;
        scan: while (true) {
            const t = self.peek(i);
            switch (t.kind) {
                .word, .quoted_ident, .backtick_ident => {},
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
            const qn = try self.parseQualifiedNameLoose();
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
pub fn parseOptionalAlias(self: *Parser) Error!?Name {
    if (self.eatKw(.as)) {
        if (self.at(.string)) {
            const t = self.advance();
            return try self.internName(t.span, try self.decodeString(t));
        }
        return try self.parseNameLoose();
    }
    if (self.at(.string)) {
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
            .window,
            .union_,
            .intersect,
            .except,
            .fetch,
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
            .end,
            .over,
            .filter,
            .within,
            .for_,
            .or_,
            .and_,
            .not,
            .is,
            .isnull,
            .notnull,
            .between,
            .in_,
            .like,
            .ilike,
            .glob,
            .regexp,
            .match,
            .similar,
            .escape,
            .collate,
            .exists,
            .case,
            .cast,
            => return null,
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
    return try self.parseNameLoose();
}

pub fn parseTableExprList(self: *Parser) Error!SmallVector(ast.TableExpr, 2) {
    var tables: SmallVector(ast.TableExpr, 2) = .{};
    while (true) {
        try tables.append(self.arena, try self.parseTableExpr());
        if (!self.eat(.comma)) break;
    }
    return tables;
}

pub fn parseTableExpr(self: *Parser) Error!ast.TableExpr {
    try self.enter();
    defer self.leave();
    var left = try self.parseTablePrimary();
    while (true) {
        const natural = self.eatKw(.natural);
        var kind: ?ast.TableExpr.JoinKind = null;
        if (self.eatKw(.cross)) {
            kind = .cross;
        } else if (self.eatKw(.inner)) {
            kind = .inner;
        } else if (self.eatKw(.left)) {
            _ = self.eatKw(.outer);
            kind = .left;
        } else if (self.eatKw(.right)) {
            _ = self.eatKw(.outer);
            kind = .right;
        } else if (self.eatKw(.full)) {
            _ = self.eatKw(.outer);
            kind = .full;
        } else if (self.atKw(.join)) {
            kind = .inner;
        }
        if (kind == null) {
            if (natural) return self.fail(.unexpected_token, "JOIN");
            break;
        }
        _ = try self.expectKw(.join, "JOIN");
        const right = try self.parseTablePrimary();
        var constraint: ?ast.TableExpr.Constraint = null;
        if (!natural and kind.? != .cross) {
            if (self.eatKw(.on)) {
                constraint = .{ .on = try self.parseExpr() };
            } else if (self.eatKw(.using)) {
                _ = try self.expect(.lparen, "'('");
                const cols = try self.parseNameList(2);
                _ = try self.expect(.rparen, "')'");
                constraint = .{ .using = cols };
            }
        }
        const left_ptr = try self.create(ast.TableExpr, left);
        const right_ptr = try self.create(ast.TableExpr, right);
        left = .{
            .span = left.span.join(right.span),
            .kind = .{ .join = .{
                .left = left_ptr,
                .kind = kind.?,
                .natural = natural,
                .right = right_ptr,
                .constraint = constraint,
            } },
        };
    }
    return left;
}

pub fn parseTablePrimary(self: *Parser) Error!ast.TableExpr {
    var lateral = false;
    if (self.cur().kind == .word and std.ascii.eqlIgnoreCase(self.cur().text, "lateral")) {
        _ = self.advance();
        lateral = true;
    }
    if (self.at(.lparen)) {
        const open = self.advance();
        if (self.atQueryStart()) {
            const q = try self.parseQuery();
            const close = try self.expect(.rparen, "')'");
            const alias = try self.parseOptionalTableAlias();
            return .{
                .span = open.span.join(close.span),
                .lateral = lateral,
                .kind = .{ .subquery = .{ .query = q, .alias = alias } },
            };
        }
        const inner = try self.parseTableExpr();
        const close = try self.expect(.rparen, "')'");
        const inner_ptr = try self.create(ast.TableExpr, inner);
        return .{
            .span = open.span.join(close.span),
            .lateral = lateral,
            .kind = .{ .paren = inner_ptr },
        };
    }
    if (self.atKw(.values)) {
        const rows = try self.parseValuesRows();
        const alias = try self.parseOptionalTableAlias();
        return .{
            .span = self.cur().span,
            .lateral = lateral,
            .kind = .{ .values = .{ .rows = rows, .alias = alias } },
        };
    }
    const name = try self.parseQualifiedName();
    if (self.at(.lparen)) {
        const call = try self.parseFunctionCallRest(name);
        var with_ordinality = false;
        if (self.eatKw(.with)) {
            _ = try self.expectKw(.ordinality, "ORDINALITY");
            with_ordinality = true;
        }
        const alias = try self.parseOptionalTableAlias();
        return .{
            .span = call.span,
            .lateral = lateral,
            .kind = .{ .function = .{ .call = call, .alias = alias, .with_ordinality = with_ordinality } },
        };
    }
    const alias = try self.parseOptionalTableAlias();
    var ref: ast.TableExpr.TableRef = .{ .name = name, .alias = alias };
    if (self.eatKw(.indexed)) {
        _ = try self.expectKw(.by, "BY");
        ref.indexed_by = try self.parseName();
    } else if (self.eatKw(.not)) {
        _ = try self.expectKw(.indexed, "INDEXED");
        ref.not_indexed = true;
    }
    return .{
        .span = name.span,
        .lateral = lateral,
        .kind = .{ .table = ref },
    };
}

pub fn parseOptionalTableAlias(self: *Parser) Error!?ast.TableAlias {
    var name: Name = undefined;
    if (self.eatKw(.as)) {
        name = try self.parseNameLoose();
    } else {
        if (!self.atLooseNameStart()) return null;
        if (self.curKw()) |k| {
            switch (k) {
                .where,
                .group,
                .order,
                .having,
                .limit,
                .offset,
                .union_,
                .intersect,
                .except,
                .join,
                .inner,
                .left,
                .right,
                .full,
                .cross,
                .natural,
                .on,
                .using,
                .window,
                .fetch,
                .returning,
                .values,
                .indexed,
                .not,
                .with,
                .set,
                .from,
                => return null,
                else => {},
            }
        }
        name = try self.parseNameLoose();
    }
    var alias: ast.TableAlias = .{ .span = name.span, .name = name };
    if (self.eat(.lparen)) {
        alias.columns = try self.parseNameList(4);
        const close = try self.expect(.rparen, "')'");
        alias.span = name.span.join(close.span);
    }
    return alias;
}

// -- DML ---------------------------------------------------------------

pub fn parseWindow(self: *Parser) Error!ast.Window {
    if (!self.at(.lparen)) {
        const name = try self.parseName();
        return .{ .span = name.span, .name = name };
    }
    const open = self.advance();
    var window: ast.Window = .{ .span = open.span, .name = null };
    if (self.atLooseNameStart() and !self.atKw(.partition) and !self.atKw(.order) and
        !self.atKw(.range) and !self.atKw(.rows) and !self.atKw(.groups))
    {
        window.name = try self.parseNameLoose();
    }
    if (self.eatKw(.partition)) {
        _ = try self.expectKw(.by, "BY");
        var parts: SmallVector(*Expr, 2) = .{};
        while (true) {
            try parts.append(self.arena, try self.parseExpr());
            if (!self.eat(.comma)) break;
        }
        window.partition_by = parts;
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

pub fn parseFrame(self: *Parser) Error!ast.Window.Frame {
    const unit_tok = self.advance();
    const unit: @FieldType(ast.Window.Frame, "unit") = switch (lexer.classifyKeyword(unit_tok.text).?) {
        .range => .range,
        .rows => .rows,
        else => .groups,
    };
    var frame: ast.Window.Frame = .{ .unit = unit, .start = undefined, .end = null, .exclude = null };
    if (self.eatKw(.between)) {
        frame.start = try self.parseFrameBound();
        _ = try self.expectKw(.and_, "AND");
        frame.end = try self.parseFrameBound();
    } else {
        frame.start = try self.parseFrameBound();
    }
    if (self.eatKw(.exclude)) {
        if (self.eatKw(.current)) {
            _ = try self.expectKw(.row, "ROW");
            frame.exclude = .current_row;
        } else if (self.eatKw(.group)) {
            frame.exclude = .group;
        } else if (self.eatKw(.ties)) {
            frame.exclude = .ties;
        } else if (self.eatKw(.no)) {
            _ = try self.expectKw(.others, "OTHERS");
            frame.exclude = .no_others;
        } else {
            return self.fail(.unexpected_token, "CURRENT ROW, GROUP, TIES, or NO OTHERS");
        }
    }
    return frame;
}

pub fn parseFrameBound(self: *Parser) Error!ast.Window.Bound {
    if (self.eatKw(.unbounded)) {
        if (self.eatKw(.preceding)) return .unbounded_preceding;
        if (self.eatKw(.following)) return .unbounded_following;
        return self.fail(.unexpected_token, "PRECEDING or FOLLOWING");
    }
    if (self.eatKw(.current)) {
        _ = try self.expectKw(.row, "ROW");
        return .current_row;
    }
    const e = try self.parseExpr();
    if (self.eatKw(.preceding)) return .{ .preceding = e };
    if (self.eatKw(.following)) return .{ .following = e };
    return self.fail(.unexpected_token, "PRECEDING or FOLLOWING");
}
