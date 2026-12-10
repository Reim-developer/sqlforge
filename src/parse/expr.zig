//! Expression parsing: Pratt operators, primaries, function
//! calls, special forms, and window definitions.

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

pub fn makeExpr(self: anytype, span: Span, kind: Expr.Kind) Error!*Expr {
    return try self.create(Expr, .{ .span = span, .kind = kind });
}

/// True when a quantified comparison starts at the
/// current operator: a comparison operator followed by
/// a quantifier word and an opening parenthesis.
pub fn startsQuantifiedComparison(self: anytype, op: ast.BinaryOp) bool {
    return op.isComparison() and self.peek(1).kind == .word and
        self.peek(2).kind == .lparen;
}

/// The quantifier named by a word, if any. ANY, SOME,
/// and ALL are not reserved keywords, so they are
/// matched by text against this table.
pub fn quantifierOf(word: []const u8) ?@FieldType(Expr.Quantified, "quantifier") {
    const table = [_]struct { []const u8, @FieldType(Expr.Quantified, "quantifier") }{
        .{ "any", .any },
        .{ "some", .some },
        .{ "all", .all },
    };
    for (table) |entry| {
        if (std.ascii.eqlIgnoreCase(word, entry[0])) return entry[1];
    }
    return null;
}

pub fn parseExpr(self: anytype) Error!*Expr {
    return try self.parseExprBp(0);
}

/// Core (SQLite) token-kind to binary-operator pairs.
/// PostgreSQL operators merge over this table from the
/// dialect descriptor's `extra_token_ops`.
const core_token_ops = [_]struct { lexer.Kind, ast.BinaryOp }{
    .{ .plus, .add },              .{ .minus, .sub },
    .{ .star, .mul },              .{ .slash, .div },
    .{ .percent, .mod },           .{ .concat, .concat },
    .{ .eq, .eq },                 .{ .ne, .ne },
    .{ .lt, .lt },                 .{ .le, .le },
    .{ .gt, .gt },                 .{ .ge, .ge },
    .{ .amp, .bit_and },           .{ .pipe, .bit_or },
    .{ .shift_left, .shift_left }, .{ .shift_right, .shift_right },
    .{ .arrow, .json_arrow },      .{ .arrow_text, .json_arrow_text },
};

pub fn tokenBinaryOp(self: anytype, tok: Token) ?ast.BinaryOp {
    const desc = @TypeOf(self.*).dialect_desc;
    if (tok.kind == .custom_op) {
        // User-defined operators are a PostgreSQL form.
        if (!desc.pg_ops) return null;
        return .{ .custom = self.dupe(tok.text) catch return null };
    }
    const table = comptime blk: {
        var t: [@typeInfo(lexer.Kind).@"enum".field_names.len]?ast.BinaryOp = @splat(null);
        for (core_token_ops) |pair| {
            t[@backingInt(pair[0])] = pair[1];
        }
        for (desc.extra_token_ops) |pair| {
            t[@backingInt(pair.kind)] = pair.op;
        }
        break :blk t;
    };
    return table[@backingInt(tok.kind)];
}

pub fn parseExprBp(self: anytype, min_bp: u8) Error!*Expr {
    try self.enter();
    defer self.leave();
    var left = try self.parseUnary();
    while (true) {
        // Keyword infix forms.
        if (self.atKw(.or_)) {
            if (10 <= min_bp) break;
            _ = self.advance();
            const right = try self.parseExprBp(10);
            left = try self.makeExpr(left.span.join(right.span), .{ .binary = .{ .op = .or_, .left = left, .right = right } });
            continue;
        }
        if (self.atKw(.and_)) {
            if (20 <= min_bp) break;
            _ = self.advance();
            const right = try self.parseExprBp(20);
            left = try self.makeExpr(left.span.join(right.span), .{ .binary = .{ .op = .and_, .left = left, .right = right } });
            continue;
        }
        if (self.atKw(.is)) {
            if (30 <= min_bp) break;
            left = try self.parseIs(left);
            continue;
        }
        if (self.atKw(.isnull) or self.atKw(.notnull)) {
            if (30 <= min_bp) break;
            const negated = self.atKw(.notnull);
            const t = self.advance();
            left = try self.makeExpr(left.span.join(t.span), .{ .is_null = .{ .expr = left, .negated = negated } });
            continue;
        }
        // SQLite two-word postfix: expr NOT NULL means
        // IS NOT NULL. NOT before IN, LIKE, BETWEEN, and
        // the other infix forms is handled below.
        if (self.atKw(.not) and self.peekKw(1) == .null) {
            if (30 <= min_bp) break;
            _ = self.advance(); // NOT
            const t = self.advance(); // NULL
            left = try self.makeExpr(left.span.join(t.span), .{ .is_null = .{ .expr = left, .negated = true } });
            continue;
        }
        // COLLATE is a postfix operator; the primary
        // postfix chain handles it after primaries, and
        // this arm handles it after the IS, IN, BETWEEN,
        // and LIKE forms built in this loop.
        if (self.atKw(.collate)) {
            if (31 <= min_bp) break;
            _ = self.advance();
            const name = try self.parseCollateName();
            left = try self.makeExpr(left.span.join(name.span), .{ .collate = .{ .expr = left, .name = name } });
            continue;
        }
        // Cast operator after the IS, IN, BETWEEN, and
        // LIKE forms built in this loop, as in
        // "x IN (1, 2)::INT". The primary postfix chain
        // handles :: after primaries.
        if (self.at(.colon_colon) and @TypeOf(self.*).dialect_desc.pg_fragments) {
            if (31 <= min_bp) break;
            _ = self.advance();
            const ty = try self.parseTypeName(true, .cast_operator);
            left = try self.makeExpr(left.span.join(ty.span), .{ .cast = .{ .expr = left, .type_name = ty } });
            continue;
        }
        // [NOT] BETWEEN / IN / LIKE family.
        var negated = false;
        var kw_pos: usize = 0;
        if (self.atKw(.not)) {
            if (self.peekKw(1)) |pk| {
                switch (pk) {
                    .between, .in_, .like, .ilike, .glob, .regexp, .match, .similar => {
                        negated = true;
                        kw_pos = 1;
                    },
                    else => {},
                }
            }
        }
        const form_kw = if (negated) self.peekKw(kw_pos) else self.curKw();
        if (form_kw) |fk| {
            switch (fk) {
                .between => {
                    if (30 <= min_bp) break;
                    if (negated) _ = self.advance();
                    _ = self.advance(); // BETWEEN
                    // The low operand binds looser than the
                    // comparison forms (it may contain =, IN,
                    // IS, or a nested BETWEEN) and stops at
                    // the AND separator; the high operand
                    // stops at comparison forms, which then
                    // apply to the BETWEEN result. This is
                    // SQLite's precedence resolution.
                    const low = try self.parseExprBp(20);
                    _ = try self.expectKw(.and_, "AND");
                    const high = try self.parseExprBp(30);
                    left = try self.makeExpr(left.span.join(high.span), .{ .between = .{ .expr = left, .negated = negated, .low = low, .high = high } });
                    continue;
                },
                .in_ => {
                    if (30 <= min_bp) break;
                    if (negated) _ = self.advance();
                    _ = self.advance(); // IN
                    const source = try self.parseInSource();
                    left = try self.makeExpr(left.span, .{ .in_ = .{ .expr = left, .negated = negated, .source = source } });
                    continue;
                },
                .like, .ilike, .glob, .regexp, .match, .similar => {
                    // ILIKE and SIMILAR are PostgreSQL
                    // operators; GLOB, REGEXP, and MATCH
                    // are SQLite operators. In a dialect
                    // without the operator, the word ends
                    // the expression (alias position).
                    const desc = @TypeOf(self.*).dialect_desc;
                    const is_pg_op = fk == .ilike or fk == .similar;
                    const is_sqlite_op = fk == .glob or fk == .regexp or fk == .match;
                    if ((is_pg_op and !desc.pg_fragments) or
                        (is_sqlite_op and !desc.sqlite_fragments)) break;
                    if (30 <= min_bp) break;
                    // ILIKE and SIMILAR are PostgreSQL
                    // operators; SQLite reads them as
                    // identifiers. When no operand follows,
                    // the word is an alias in SQLite, so the
                    // expression ends here.
                    if (!negated and (fk == .ilike or fk == .similar)) {
                        const after = self.peek(1);
                        if (after.kind == .comma or after.kind == .rparen or
                            after.kind == .semicolon or after.kind == .eof or
                            lexer.isKeyword(after, .from))
                        {
                            break;
                        }
                    }
                    if (negated) _ = self.advance();
                    _ = self.advance();
                    if (fk == .similar) _ = try self.expectKw(.to, "TO");
                    const pattern = try self.parseExprBp(31);
                    var escape: ?*Expr = null;
                    if (self.eatKw(.escape)) escape = try self.parseExprBp(31);
                    const op: @FieldType(Expr.Like, "op") = switch (fk) {
                        .like => .like,
                        .ilike => .ilike,
                        .glob => .glob,
                        .regexp => .regexp,
                        .match => .match,
                        .similar => .similar,
                        else => unreachable,
                    };
                    left = try self.makeExpr(left.span.join(pattern.span), .{ .like = .{ .expr = left, .negated = negated, .op = op, .pattern = pattern, .escape = escape } });
                    continue;
                },
                else => {},
            }
        }
        // Operator tokens.
        const op = self.tokenBinaryOp(self.cur()) orelse break;
        const bp = self.bindingPower(op);
        if (bp <= min_bp) break;
        // Quantified comparison: op ANY|ALL|SOME ( ... ).
        // A PostgreSQL form.
        if (@TypeOf(self.*).dialect_desc.pg_fragments and self.startsQuantifiedComparison(op)) {
            if (quantifierOf(self.peek(1).text)) |q| {
                _ = self.advance(); // operator
                _ = self.advance(); // ANY/ALL/SOME
                _ = self.advance(); // (
                const right = if (self.atSubqueryStart()) blk: {
                    const query = try self.parseQuery();
                    break :blk try self.makeExpr(query.span, .{ .subquery = query });
                } else try self.parseExpr();
                const close = try self.expect(.rparen, "')'");
                left = try self.makeExpr(left.span.join(close.span), .{ .quantified = .{
                    .op = op,
                    .quantifier = q,
                    .left = left,
                    .right = right,
                } });
                continue;
            }
        }
        _ = self.advance();
        const right_assoc = op == .pow and @TypeOf(self.*).dialect_desc.pow_right_assoc;
        const right = if (right_assoc) try self.parseExprBp(bp - 1) else try self.parseExprBp(bp);
        left = try self.makeExpr(left.span.join(right.span), .{ .binary = .{ .op = op, .left = left, .right = right } });
    }
    return left;
}

pub fn parseIs(self: anytype, left: *Expr) Error!*Expr {
    _ = self.advance(); // IS
    const negated = self.eatKw(.not);
    if (self.eatKw(.null)) {
        return try self.makeExpr(left.span, .{ .is_null = .{ .expr = left, .negated = negated } });
    }
    if (self.atKw(.true_) or self.atKw(.false_) or self.atKw(.unknown)) {
        const kw = self.curKw().?;
        _ = self.advance();
        const value: @FieldType(Expr.IsTruth, "value") = switch (kw) {
            .true_ => .true_,
            .false_ => .false_,
            else => .unknown,
        };
        return try self.makeExpr(left.span, .{ .is_truth = .{ .expr = left, .negated = negated, .value = value } });
    }
    if (self.eatKw(.distinct)) {
        _ = try self.expectKw(.from, "FROM");
        const right = try self.parseExprBp(30);
        return try self.makeExpr(left.span.join(right.span), .{ .is_distinct_from = .{ .left = left, .right = right, .negated = negated } });
    }
    // IS [NOT] expr: null-safe equality.
    const right = try self.parseExprBp(30);
    return try self.makeExpr(left.span.join(right.span), .{ .is_distinct_from = .{ .left = left, .right = right, .negated = !negated } });
}

pub fn parseInSource(self: anytype) Error!Expr.InSource {
    if (self.eat(.lparen)) {
        if (self.atSubqueryStart()) {
            const q = try self.parseQuery();
            _ = try self.expect(.rparen, "')'");
            return .{ .query = q };
        }
        const res = try self.parseParenCommaList(*Expr, 4, @TypeOf(self.*).parseExpr, .rparen, "')'");
        return .{ .list = res.items };
    }
    // SQLite: IN table-name or IN table-function(args).
    if (!@TypeOf(self.*).dialect_desc.sqlite_fragments)
        return self.fail(.unexpected_token, "'('");
    const name = try self.parseQualifiedName();
    if (self.at(.lparen)) {
        const call = try self.parseFunctionCallRest(name);
        return .{ .table_function = call };
    }
    return .{ .table = name };
}

fn isUnaryOpChain(text: []const u8) bool {
    if (text.len < 2) return false;
    for (text) |c| {
        if (c != '~' and c != '+' and c != '-') return false;
    }
    return true;
}

pub fn parseUnary(self: anytype) Error!*Expr {
    try self.enter();
    defer self.leave();
    const t = self.cur();
    const prefix: ?ast.UnaryOp = switch (t.kind) {
        .minus => .neg,
        .plus => .pos,
        .tilde => .bit_not,
        .sqrt_op => .sqrt,
        .cbrt_op => .cbrt,
        .custom_op => if (std.mem.eql(u8, t.text, "@")) .abs else null,
        else => null,
    };
    if (prefix) |op| {
        _ = self.advance();
        // Unary minus/plus operand binding power is
        // dialect-resolved (PostgreSQL binds ^ tighter).
        const operand_bp: u8 = if (op == .neg or op == .pos)
            @TypeOf(self.*).dialect_desc.unary_minus_bp
        else
            85;
        const operand = try self.parseExprBp(operand_bp);
        return try self.makeExpr(t.span.join(operand.span), .{ .unary = .{ .op = op, .expr = operand } });
    }
    // The lexer merges operator runs, so SQLite chained
    // unary forms such as ~+x and -~x arrive as one
    // custom operator token. A token made only of unary
    // operator characters is a chain of unary operators.
    if (t.kind == .custom_op and isUnaryOpChain(t.text)) {
        _ = self.advance();
        var operand = try self.parseExprBp(85);
        var i = t.text.len;
        while (i > 0) {
            i -= 1;
            const op: ast.UnaryOp = switch (t.text[i]) {
                '~' => .bit_not,
                '+' => .pos,
                '-' => .neg,
                else => unreachable,
            };
            operand = try self.makeExpr(t.span.join(operand.span), .{ .unary = .{ .op = op, .expr = operand } });
        }
        return operand;
    }
    if (self.atKw(.not)) {
        _ = self.advance();
        const operand = try self.parseExprBp(25);
        return try self.makeExpr(t.span.join(operand.span), .{ .unary = .{ .op = .not_, .expr = operand } });
    }
    const primary = try self.parsePrimary();
    return try self.parsePostfix(primary);
}

pub fn parsePostfix(self: anytype, base_in: *Expr) Error!*Expr {
    var base = base_in;
    while (true) {
        // Array subscripts are a PostgreSQL form.
        if (self.at(.lbracket) and @TypeOf(self.*).dialect_desc.pg_fragments) {
            _ = self.advance();
            var index: ?*Expr = null;
            var slice: ?Expr.Slice = null;
            if (self.eat(.colon)) {
                var upper: ?*Expr = null;
                if (!self.at(.rbracket)) upper = try self.parseExpr();
                slice = .{ .lower = null, .upper = upper };
            } else {
                const first = try self.parseExpr();
                if (self.eat(.colon)) {
                    var upper: ?*Expr = null;
                    if (!self.at(.rbracket)) upper = try self.parseExpr();
                    slice = .{ .lower = first, .upper = upper };
                } else {
                    index = first;
                }
            }
            const close = try self.expect(.rbracket, "']'");
            base = try self.makeExpr(base.span.join(close.span), .{ .subscript = .{ .base = base, .index = index, .slice = slice } });
            continue;
        }
        if (self.at(.dot)) {
            // Field access on a non-name primary, e.g. (row).field.
            // Plain names are consumed by qualified-name parsing;
            // a parenthesized name re-enters here, so extend it.
            _ = self.advance();
            const name = try self.parseName();
            if (base.kind == .column) {
                var parts = base.kind.column.parts;
                try parts.append(self.arena, name);
                const owned = parts;
                base = try self.makeExpr(base.span.join(name.span), .{ .column = .{
                    .span = base.span.join(name.span),
                    .parts = owned,
                } });
            } else {
                base = try self.makeExpr(base.span.join(name.span), .{ .field = .{ .base = base, .name = name } });
            }
            continue;
        }
        if (self.at(.colon_colon) and @TypeOf(self.*).dialect_desc.pg_fragments) {
            _ = self.advance();
            const ty = try self.parseTypeName(true, .cast_operator);
            base = try self.makeExpr(base.span.join(ty.span), .{ .cast = .{ .expr = base, .type_name = ty } });
            continue;
        }
        if (self.atKw(.collate)) {
            _ = self.advance();
            const name = try self.parseCollateName();
            base = try self.makeExpr(base.span.join(name.span), .{ .collate = .{ .expr = base, .name = name } });
            continue;
        }
        break;
    }
    return base;
}

pub fn parsePrimary(self: anytype) Error!*Expr {
    try self.enter();
    defer self.leave();
    const t = self.cur();
    switch (t.kind) {
        .number => {
            _ = self.advance();
            return try self.makeExpr(t.span, .{ .literal = .{ .number = try self.dupe(t.text) } });
        },
        .string => {
            _ = self.advance();
            return try self.makeExpr(t.span, .{ .literal = .{ .string = try self.decodeString(t) } });
        },
        .e_string => {
            if (!@TypeOf(self.*).dialect_desc.e_strings)
                return self.fail(.expected_expression, "");
            _ = self.advance();
            return try self.makeExpr(t.span, .{ .literal = .{ .string = try self.decodeEString(t) } });
        },
        .dollar_string => {
            if (!@TypeOf(self.*).dialect_desc.dollar_quoting)
                return self.fail(.expected_expression, "");
            _ = self.advance();
            return try self.makeExpr(t.span, .{ .literal = .{ .string = try self.decodeDollarString(t) } });
        },
        .blob => {
            _ = self.advance();
            return try self.makeExpr(t.span, .{ .literal = .{ .blob = try self.decodeBlob(t) } });
        },
        .bit_string => {
            _ = self.advance();
            return try self.makeExpr(t.span, .{ .literal = .{ .bit_string = try self.dupe(t.text[2 .. t.text.len - 1]) } });
        },
        .question => {
            if (!@TypeOf(self.*).dialect_desc.question_params)
                return self.fail(.expected_expression, "");
            _ = self.advance();
            // ?NNN: a number token directly adjacent to the ?.
            const n = self.cur();
            if (n.kind == .number and n.span.start == t.span.end() and
                std.mem.indexOfAny(u8, n.text, ".eE") == null)
            {
                _ = self.advance();
                const index = std.fmt.parseInt(u32, n.text, 10) catch
                    return self.failAt(n.span, .invalid_parameter, "");
                return try self.makeExpr(t.span.join(n.span), .{ .parameter = .{ .indexed = index } });
            }
            return try self.makeExpr(t.span, .{ .parameter = .anonymous });
        },
        .dollar_param => {
            const desc = @TypeOf(self.*).dialect_desc;
            _ = self.advance();
            // $1 positional (PostgreSQL) or $name (SQLite).
            if (t.text.len > 1 and std.ascii.isDigit(t.text[1])) {
                if (!desc.dollar_params) return self.fail(.expected_expression, "");
                const index = std.fmt.parseInt(u32, t.text[1..], 10) catch
                    return self.failAt(t.span, .invalid_parameter, "");
                return try self.makeExpr(t.span, .{ .parameter = .{ .dollar = index } });
            }
            if (!desc.named_params) return self.fail(.expected_expression, "");
            return try self.makeExpr(t.span, .{ .parameter = .{ .named = .{
                .sigil = '$',
                .name = try self.interner.intern(t.text[1..]),
            } } });
        },
        .colon_param, .at_param => {
            if (!@TypeOf(self.*).dialect_desc.named_params)
                return self.fail(.expected_expression, "");
            _ = self.advance();
            return try self.makeExpr(t.span, .{ .parameter = .{ .named = .{
                .sigil = t.text[0],
                .name = try self.interner.intern(t.text[1..]),
            } } });
        },
        .lparen => {
            _ = self.advance();
            if (self.atSubqueryStart()) {
                const q = try self.parseQuery();
                const close = try self.expect(.rparen, "')'");
                return try self.makeExpr(t.span.join(close.span), .{ .subquery = q });
            }
            const first = try self.parseExpr();
            if (self.eat(.comma)) {
                var items: SmallVector(*Expr, 4) = .{};
                try items.append(self.arena, first);
                try self.parseCommaListRest(*Expr, 4, @TypeOf(self.*).parseExpr, &items);
                const close = try self.expect(.rparen, "')'");
                return try self.makeExpr(t.span.join(close.span), .{ .row = items });
            }
            _ = try self.expect(.rparen, "')'");
            return first;
        },
        .lbracket => {
            // Bracket-quoted names are a SQLite form.
            if (!@TypeOf(self.*).dialect_desc.sqlite_fragments)
                return self.fail(.expected_expression, "");
            const name = try self.parseBracketName();
            return try self.parseNameRest(name);
        },
        .quoted_ident, .backtick_ident => {
            const name = try self.parseName();
            return try self.parseNameRest(name);
        },
        .word => return try self.parseWordPrimary(),
        else => return self.fail(.expected_expression, ""),
    }
}

/// Continue after a leading name: qualified column, function
/// call, or plain column.
pub fn parseNameRest(self: anytype, first: Name) Error!*Expr {
    var parts: SmallVector(Name, 2) = .{};
    try parts.append(self.arena, first);
    while (self.at(.dot) and self.peek(1).kind != .star) {
        _ = self.advance();
        try parts.append(self.arena, try self.parseName());
    }
    const owned = parts;
    const qn: QualifiedName = .{
        .span = owned.constItems()[0].span.join(owned.constItems()[owned.len - 1].span),
        .parts = owned,
    };
    if (self.at(.lparen)) {
        const call = try self.parseFunctionCallRest(qn);
        return try self.makeExpr(call.span, .{ .function_call = call });
    }
    return try self.makeExpr(qn.span, .{ .column = qn });
}

pub fn parseWordPrimary(self: anytype) Error!*Expr {
    const t = self.cur();
    const kw = self.curKw();
    if (kw) |k| {
        switch (k) {
            .true_ => {
                // SQLite reads TRUE(a) and CURRENT_USER(a)
                // as function calls; the literal form
                // applies only without a following '('.
                if (self.peek(1).kind != .lparen) {
                    _ = self.advance();
                    return try self.makeExpr(t.span, .{ .literal = .true_ });
                }
            },
            .false_ => {
                // SQLite reads TRUE(a) and CURRENT_USER(a)
                // as function calls; the literal form
                // applies only without a following '('.
                if (self.peek(1).kind != .lparen) {
                    _ = self.advance();
                    return try self.makeExpr(t.span, .{ .literal = .false_ });
                }
            },
            .null => {
                _ = self.advance();
                return try self.makeExpr(t.span, .{ .literal = .null });
            },
            .current_date => {
                _ = self.advance();
                return try self.makeExpr(t.span, .{ .literal = .current_date });
            },
            .current_user => {
                // SQLite reads TRUE(a) and CURRENT_USER(a)
                // as function calls; the literal form
                // applies only without a following '('.
                if (self.peek(1).kind != .lparen) {
                    _ = self.advance();
                    return try self.makeExpr(t.span, .{ .literal = .current_user });
                }
            },
            .session_user => {
                // SQLite reads TRUE(a) and CURRENT_USER(a)
                // as function calls; the literal form
                // applies only without a following '('.
                if (self.peek(1).kind != .lparen) {
                    _ = self.advance();
                    return try self.makeExpr(t.span, .{ .literal = .session_user });
                }
            },
            .current_time, .current_timestamp => {
                _ = self.advance();
                var precision: ?u32 = null;
                var span = t.span;
                if (self.eat(.lparen)) {
                    const n = try self.expect(.number, "precision");
                    precision = std.fmt.parseInt(u32, n.text, 10) catch
                        return self.failAt(n.span, .invalid_number, "");
                    const close = try self.expect(.rparen, "')'");
                    span = t.span.join(close.span);
                }
                const lit: ast.Literal = if (k == .current_time)
                    .{ .current_time = precision }
                else
                    .{ .current_timestamp = precision };
                return try self.makeExpr(span, .{ .literal = lit });
            },
            // RAISE is a SQLite trigger-body form.
            .raise => if (@TypeOf(self.*).dialect_desc.sqlite_fragments) return try self.parseRaise(),
            .case => return try self.parseCase(),
            .cast => return try self.parseCast(),
            .exists => {
                _ = self.advance();
                _ = try self.expect(.lparen, "'('");
                const q = try self.parseQuery();
                const close = try self.expect(.rparen, "')'");
                return try self.makeExpr(t.span.join(close.span), .{ .exists = q });
            },
            .default => {
                if (self.allow_default) {
                    _ = self.advance();
                    return try self.makeExpr(t.span, .default);
                }
                return self.fail(.expected_expression, "");
            },
            .extract => {
                // Special form syntax is PostgreSQL;
                // without it the word is a function name.
                if (@TypeOf(self.*).dialect_desc.pg_fragments and self.peek(1).kind == .lparen) return try self.parseExtract();
            },
            .substring => {
                // Special form syntax is PostgreSQL;
                // without it the word is a function name.
                if (@TypeOf(self.*).dialect_desc.pg_fragments and self.peek(1).kind == .lparen) return try self.parseSubstring();
            },
            .trim => {
                // Special form syntax is PostgreSQL;
                // without it the word is a function name.
                if (@TypeOf(self.*).dialect_desc.pg_fragments and self.peek(1).kind == .lparen) return try self.parseTrim();
            },
            .position => {
                // Special form syntax is PostgreSQL;
                // without it the word is a function name.
                if (@TypeOf(self.*).dialect_desc.pg_fragments and self.peek(1).kind == .lparen) return try self.parsePosition();
            },
            .overlay => {
                // Special form syntax is PostgreSQL;
                // without it the word is a function name.
                if (@TypeOf(self.*).dialect_desc.pg_fragments and self.peek(1).kind == .lparen) return try self.parseOverlay();
            },
            else => {},
        }
    }
    // ARRAY[...] and ARRAY(subquery). A PostgreSQL form.
    if (@TypeOf(self.*).dialect_desc.pg_fragments and self.atWord("array")) {
        if (self.peek(1).kind == .lbracket) {
            _ = self.advance();
            _ = self.advance();
            const res = try self.parseParenCommaList(*Expr, 4, @TypeOf(self.*).parseExpr, .rbracket, "']'");
            return try self.makeExpr(t.span.join(res.close.span), .{ .array = .{ .elements = res.items } });
        }
        if (self.peek(1).kind == .lparen) {
            _ = self.advance();
            _ = self.advance();
            const q = try self.parseQuery();
            const close = try self.expect(.rparen, "')'");
            return try self.makeExpr(t.span.join(close.span), .{ .array = .{ .query = q } });
        }
    }
    // Typed literal: type-name string, e.g. DATE '2020-01-01'.
    // A PostgreSQL form; SQLite reads the pair as a
    // column with a string alias.
    if (@TypeOf(self.*).dialect_desc.pg_fragments) {
        if (try self.tryParseTypedLiteral()) |e| return e;
    }
    // Function call: qualified name followed by '('.
    if (self.looksLikeFunctionCall()) {
        const qn = try self.parseQualifiedName();
        const call = try self.parseFunctionCallRest(qn);
        return try self.makeExpr(call.span, .{ .function_call = call });
    }
    // Column reference.
    const qn = try self.parseQualifiedName();
    return try self.makeExpr(qn.span, .{ .column = qn });
}

/// Parse SQLite's RAISE form. RAISE is not an ordinary
/// function name or column reference in SQLite: it takes
/// ABORT, ROLLBACK, or FAIL with a string message, or
/// IGNORE alone, and a bare RAISE is a syntax error. The
/// result is stored as a function call so printing and
/// equality share the ordinary call machinery.
pub fn parseRaise(self: anytype) Error!*Expr {
    const start = self.advance(); // RAISE
    if (!self.at(.lparen)) return self.fail(.expected_expression, "");
    _ = self.advance();
    const kw = self.curKw() orelse return self.fail(.unexpected_token, "ABORT, ROLLBACK, FAIL, or IGNORE");
    switch (kw) {
        .abort, .rollback, .fail, .ignore => {},
        else => return self.fail(.unexpected_token, "ABORT, ROLLBACK, FAIL, or IGNORE"),
    }
    const action = self.advance();
    var args: SmallVector(ast.FunctionCall.Arg, 4) = .{};
    const action_name: QualifiedName = .{
        .span = action.span,
        .parts = blk: {
            var p: SmallVector(Name, 2) = .{};
            try p.append(self.arena, try self.internName(action.span, action.text));
            break :blk p;
        },
    };
    try args.append(self.arena, .{ .expr = try self.makeExpr(action.span, .{ .column = action_name }) });
    if (kw != .ignore) {
        _ = try self.expect(.comma, "','");
        const t = self.cur();
        if (t.kind != .string) return self.fail(.unexpected_token, "string literal");
        _ = self.advance();
        try args.append(self.arena, .{ .expr = try self.makeExpr(t.span, .{ .literal = .{ .string = try self.decodeString(t) } }) });
    }
    const close = try self.expect(.rparen, "')'");
    const name: QualifiedName = .{
        .span = start.span,
        .parts = blk: {
            var p: SmallVector(Name, 2) = .{};
            try p.append(self.arena, try self.internName(start.span, start.text));
            break :blk p;
        },
    };
    return try self.makeExpr(start.span.join(close.span), .{ .function_call = .{
        .span = start.span.join(close.span),
        .name = name,
        .args = args,
    } });
}

pub fn looksLikeFunctionCall(self: anytype) bool {
    var i: usize = 0;
    // name (. name)* (
    while (true) {
        const t = self.peek(i);
        switch (t.kind) {
            .word, .quoted_ident, .backtick_ident => {},
            else => return false,
        }
        i += 1;
        if (self.peek(i).kind == .dot) {
            i += 1;
            continue;
        }
        break;
    }
    return self.peek(i).kind == .lparen;
}

pub fn tryParseTypedLiteral(self: anytype) Error!?*Expr {
    // Speculative: parse a type name; succeed only when a string
    // literal follows. Restore the position otherwise.
    const save = self.pos;
    const save_diag = self.diag;
    // The if-return shape (rather than a switch on err)
    // keeps this speculation usable at comptime: Zig
    // rejects stores to comptime variables that are
    // control-dependent on an error switch.
    const ty = self.parseTypeName(false, .typed_literal) catch |err| {
        if (err == error.OutOfMemory) return err;
        self.pos = save;
        self.diag = save_diag;
        return null;
    };
    if (ty.names.len == 0) {
        self.pos = save;
        return null;
    }
    const t = self.cur();
    if (t.kind != .string and t.kind != .e_string and t.kind != .dollar_string) {
        self.pos = save;
        return null;
    }
    _ = self.advance();
    const value = switch (t.kind) {
        .string => try self.decodeString(t),
        .e_string => try self.decodeEString(t),
        else => try self.decodeDollarString(t),
    };
    return try self.makeExpr(ty.span.join(t.span), .{ .typed_literal = .{ .type_name = ty, .value = value } });
}

pub fn parseCase(self: anytype) Error!*Expr {
    const start = self.advance(); // CASE
    var operand: ?*Expr = null;
    if (!self.atKw(.when)) operand = try self.parseExpr();
    var whens: SmallVector(Expr.When, 4) = .{};
    while (self.eatKw(.when)) {
        const cond = try self.parseExpr();
        _ = try self.expectKw(.then, "THEN");
        const result = try self.parseExpr();
        try whens.append(self.arena, .{ .condition = cond, .result = result });
    }
    if (whens.len == 0) return self.fail(.unexpected_token, "WHEN");
    var else_: ?*Expr = null;
    if (self.eatKw(.else_)) else_ = try self.parseExpr();
    const end_tok = try self.expectKw(.end, "END");
    return try self.makeExpr(start.span.join(end_tok.span), .{ .case_ = .{
        .operand = operand,
        .whens = whens,
        .else_ = else_,
    } });
}

pub fn parseCast(self: anytype) Error!*Expr {
    const start = self.advance(); // CAST
    _ = try self.expect(.lparen, "'('");
    const expr = try self.parseExpr();
    _ = try self.expectKw(.as, "AS");
    // SQLite permits an empty type name in CAST; PostgreSQL
    // requires one. Accept empty to match SQLite.
    const ty = try self.parseTypeName(false, .type_name);
    const close = try self.expect(.rparen, "')'");
    return try self.makeExpr(start.span.join(close.span), .{ .cast = .{ .expr = expr, .type_name = ty } });
}

pub fn parseExtract(self: anytype) Error!*Expr {
    const start = self.advance(); // EXTRACT
    _ = try self.expect(.lparen, "'('");
    const field = blk: {
        if (self.at(.string)) {
            const t = self.advance();
            break :blk try self.internName(t.span, try self.decodeString(t));
        }
        break :blk try self.parseName();
    };
    _ = try self.expectKw(.from, "FROM");
    const source = try self.parseExpr();
    const close = try self.expect(.rparen, "')'");
    return try self.makeExpr(start.span.join(close.span), .{ .extract = .{ .field = field, .source = source } });
}

pub fn parseSubstring(self: anytype) Error!*Expr {
    const start = self.advance(); // SUBSTRING
    _ = try self.expect(.lparen, "'('");
    const string = try self.parseExpr();
    if (self.eatKw(.from)) {
        const from = try self.parseExpr();
        var for_: ?*Expr = null;
        if (self.eatKw(.for_)) for_ = try self.parseExpr();
        const close = try self.expect(.rparen, "')'");
        return try self.makeExpr(start.span.join(close.span), .{ .substring = .{ .string = string, .from = from, .for_ = for_ } });
    }
    if (self.eatKw(.for_)) {
        const for_ = try self.parseExpr();
        const close = try self.expect(.rparen, "')'");
        return try self.makeExpr(start.span.join(close.span), .{ .substring = .{ .string = string, .from = null, .for_ = for_ } });
    }
    // Comma form: an ordinary function call.
    var args: SmallVector(ast.FunctionCall.Arg, 4) = .{};
    try args.append(self.arena, .{ .expr = string });
    if (self.eat(.comma)) {
        try self.parseCommaListRest(ast.FunctionCall.Arg, 4, @TypeOf(self.*).parseExprAsArg, &args);
    }
    const close = try self.expect(.rparen, "')'");
    const name: QualifiedName = .{
        .span = start.span,
        .parts = blk: {
            var p: SmallVector(Name, 2) = .{};
            try p.append(self.arena, try self.internName(start.span, "substring"));
            break :blk p;
        },
    };
    var call: ast.FunctionCall = .{
        .span = start.span.join(close.span),
        .name = name,
        .args = args,
    };
    try self.parseCallSuffixes(&call);
    return try self.makeExpr(call.span, .{ .function_call = call });
}

pub fn parseTrim(self: anytype) Error!*Expr {
    const start = self.advance(); // TRIM
    _ = try self.expect(.lparen, "'('");
    var mode: @FieldType(Expr.Trim, "mode") = .both;
    var has_mode = false;
    if (self.atKw(.both) or self.atKw(.leading) or self.atKw(.trailing)) {
        const kw = self.curKw().?;
        _ = self.advance();
        mode = switch (kw) {
            .leading => .leading,
            .trailing => .trailing,
            else => .both,
        };
        has_mode = true;
    }
    var chars: ?*Expr = null;
    var source: *Expr = undefined;
    if (has_mode and self.eatKw(.from)) {
        source = try self.parseExpr();
    } else {
        const first = try self.parseExpr();
        if (self.eatKw(.from)) {
            chars = first;
            source = try self.parseExpr();
        } else {
            source = first;
        }
    }
    const close = try self.expect(.rparen, "')'");
    return try self.makeExpr(start.span.join(close.span), .{ .trim = .{ .mode = mode, .chars = chars, .source = source } });
}

pub fn parsePosition(self: anytype) Error!*Expr {
    const start = self.advance(); // POSITION
    _ = try self.expect(.lparen, "'('");
    // The first operand stops at IN (binding power 30).
    const sub = try self.parseExprBp(31);
    _ = try self.expectKw(.in_, "IN");
    const string = try self.parseExpr();
    const close = try self.expect(.rparen, "')'");
    return try self.makeExpr(start.span.join(close.span), .{ .position = .{ .substring = sub, .string = string } });
}

pub fn parseOverlay(self: anytype) Error!*Expr {
    const start = self.advance(); // OVERLAY
    _ = try self.expect(.lparen, "'('");
    const string = try self.parseExpr();
    _ = try self.expectKw(.placing, "PLACING");
    const placing = try self.parseExpr();
    _ = try self.expectKw(.from, "FROM");
    const from = try self.parseExpr();
    var for_: ?*Expr = null;
    if (self.eatKw(.for_)) for_ = try self.parseExpr();
    const close = try self.expect(.rparen, "')'");
    return try self.makeExpr(start.span.join(close.span), .{ .overlay = .{ .string = string, .placing = placing, .from = from, .for_ = for_ } });
}

pub fn parseFunctionCallRest(self: anytype, name: QualifiedName) Error!ast.FunctionCall {
    _ = try self.expect(.lparen, "'('");
    var call: ast.FunctionCall = .{
        .span = name.span,
        .name = name,
        .args = .{},
    };
    if (self.eat(.star)) {
        call.star = true;
    } else if (!self.at(.rparen)) {
        if (self.eatKw(.distinct)) {
            call.distinct = true;
        } else {
            _ = self.eatKw(.all);
        }
        // SQLite parses DISTINCT with an empty argument
        // list (arity is a semantic check, not syntax).
        if (!self.at(.rparen)) {
            call.args = try self.parseCommaList(ast.FunctionCall.Arg, 4, @TypeOf(self.*).parseFunctionArg);
        }
        if (self.atKw(.order)) {
            call.order_by = try self.parseOrderBy();
        }
    }
    const close = try self.expect(.rparen, "')'");
    call.span = name.span.join(close.span);
    try self.parseCallSuffixes(&call);
    return call;
}

pub fn parseExprAsArg(self: anytype) Error!ast.FunctionCall.Arg {
    return .{ .expr = try self.parseExpr() };
}

pub fn parseFunctionArg(self: anytype) Error!ast.FunctionCall.Arg {
    // Named notation: name := expr or name => expr.
    // A PostgreSQL form.
    if (@TypeOf(self.*).dialect_desc.pg_fragments and self.atLooseNameStart() and
        (self.peek(1).kind == .colon_eq or self.peek(1).kind == .fat_arrow))
    {
        const name = try self.parseName();
        const op = self.advance();
        const value = try self.parseExpr();
        return .{ .named = .{ .name = name, .value = value, .fat_arrow = op.kind == .fat_arrow } };
    }
    return .{ .expr = try self.parseExpr() };
}

pub fn parseCallSuffixes(self: anytype, call: *ast.FunctionCall) Error!void {
    // Suffix keywords start a suffix only in their construct
    // form; otherwise they are fallback identifiers (an
    // alias such as "sum(a) filter" in SQLite).
    if (@TypeOf(self.*).dialect_desc.pg_fragments and self.atKw(.within) and self.peekKw(1) == .group) {
        _ = self.advance();
        _ = try self.expectKw(.group, "GROUP");
        _ = try self.expect(.lparen, "'('");
        call.within_group = try self.parseOrderBy();
        const close = try self.expect(.rparen, "')'");
        call.span = call.span.join(close.span);
    }
    if (self.atKw(.filter) and self.peek(1).kind == .lparen) {
        _ = self.advance();
        _ = try self.expect(.lparen, "'('");
        _ = try self.expectKw(.where, "WHERE");
        call.filter = try self.parseExpr();
        const close = try self.expect(.rparen, "')'");
        call.span = call.span.join(close.span);
    }
    if (self.atKw(.over) and (self.peek(1).kind == .lparen or self.peekNameStart(1) or self.peek(1).kind == .string)) {
        _ = self.advance();
        call.over = try self.parseWindow();
        call.span = call.span.join(call.over.?.span);
    }
}
