//! Recursive-descent SQL parser with Pratt expression parsing.
//!
//! The parser is total: hostile input yields a positioned
//! diagnostic, never a panic or an unbounded loop. Recursion depth
//! is capped; exceeding the cap is a clean error.

const std = @import("std");
const ast = @import("ast");
const lexer = @import("lex");
const errors = @import("diag");
const interner_mod = @import("interner");
const mem = @import("mem");
const SmallVector = mem.SmallVector;
const Span = ast.Span;
const Token = lexer.Token;
const Keyword = lexer.Keyword;
const Diagnostic = errors.Diagnostic;

pub const Error = error{ ParseError, OutOfMemory };

/// Maximum nesting depth for expressions and statements.
pub const max_depth: u32 = 256;

const Expr = ast.Expr;
const Statement = ast.Statement;
const Query = ast.Query;
const QueryBody = ast.QueryBody;
const Name = ast.Name;
const QualifiedName = ast.QualifiedName;

pub const Parser = struct {
    source: []const u8,
    tokens: []const Token,
    lex_diag: ?Diagnostic,
    arena: std.mem.Allocator,
    interner: *interner_mod.Interner,
    pos: usize = 0,
    depth: u32 = 0,
    diag: ?Diagnostic = null,
    allow_default: bool = false,

    pub fn init(
        arena: std.mem.Allocator,
        interner: *interner_mod.Interner,
        source: []const u8,
        lexed: lexer.Result,
    ) Parser {
        return .{
            .source = source,
            .tokens = lexed.tokens,
            .lex_diag = lexed.diag,
            .arena = arena,
            .interner = interner,
        };
    }

    /// Build a Name by interning its decoded text.
    fn internName(self: *Parser, span: Span, text: []const u8) Error!Name {
        return .{ .span = span, .id = try self.interner.intern(text) };
    }

    // -- token helpers -------------------------------------------------

    fn cur(self: *const Parser) Token {
        return self.tokens[self.pos];
    }

    fn peek(self: *const Parser, n: usize) Token {
        const i = @min(self.pos + n, self.tokens.len - 1);
        return self.tokens[i];
    }

    fn advance(self: *Parser) Token {
        const t = self.cur();
        if (self.pos + 1 < self.tokens.len) self.pos += 1;
        return t;
    }

    fn at(self: *const Parser, kind: lexer.Kind) bool {
        return self.cur().kind == kind;
    }

    fn atEof(self: *const Parser) bool {
        return self.cur().kind == .eof;
    }

    fn eat(self: *Parser, kind: lexer.Kind) bool {
        if (self.at(kind)) {
            _ = self.advance();
            return true;
        }
        return false;
    }

    fn curKw(self: *const Parser) ?Keyword {
        return lexer.classifyKeyword(self.cur().text);
    }

    fn peekKw(self: *const Parser, n: usize) ?Keyword {
        const t = self.peek(n);
        if (t.kind != .word) return null;
        return lexer.classifyKeyword(t.text);
    }

    fn atKw(self: *const Parser, kw: Keyword) bool {
        return lexer.isKeyword(self.cur(), kw);
    }

    fn eatKw(self: *Parser, kw: Keyword) bool {
        if (self.atKw(kw)) {
            _ = self.advance();
            return true;
        }
        return false;
    }

    // -- errors --------------------------------------------------------

    fn fail(self: *Parser, kind: errors.Kind, expected: []const u8) Error {
        if (self.diag == null) {
            const t = self.cur();
            if (t.kind == .invalid and self.lex_diag != null) {
                self.diag = self.lex_diag;
            } else {
                self.diag = .{
                    .span = t.span,
                    .kind = if (t.kind == .eof and kind == .unexpected_token) .unexpected_eof else kind,
                    .expected = expected,
                    .found = t.describe(),
                };
            }
        }
        return error.ParseError;
    }

    fn failAt(self: *Parser, span: Span, kind: errors.Kind, expected: []const u8) Error {
        if (self.diag == null) {
            self.diag = .{ .span = span, .kind = kind, .expected = expected, .found = "" };
        }
        return error.ParseError;
    }

    fn expect(self: *Parser, kind: lexer.Kind, expected: []const u8) Error!Token {
        if (self.at(kind)) return self.advance();
        return self.fail(.unexpected_token, expected);
    }

    fn expectKw(self: *Parser, kw: Keyword, expected: []const u8) Error!Token {
        if (self.atKw(kw)) return self.advance();
        return self.fail(.unexpected_token, expected);
    }

    fn enter(self: *Parser) Error!void {
        self.depth += 1;
        if (self.depth > max_depth) return self.fail(.too_deep, "");
    }

    fn leave(self: *Parser) void {
        self.depth -= 1;
    }

    // -- allocation helpers ---------------------------------------------

    fn create(self: *Parser, comptime T: type, value: T) Error!*T {
        const ptr = try self.arena.create(T);
        ptr.* = value;
        return ptr;
    }

    fn dupe(self: *Parser, text: []const u8) Error![]const u8 {
        return try self.arena.dupe(u8, text);
    }

    fn finishList(self: *Parser, comptime T: type, lst: *std.ArrayList(T)) Error![]T {
        return try lst.toOwnedSlice(self.arena);
    }

    // -- names ----------------------------------------------------------

    /// Keywords that can never be a bare identifier in strict
    /// positions (expression primaries, first name components).
    fn isHardReserved(kw: Keyword) bool {
        return switch (kw) {
            .select,
            .from,
            .where,
            .having,
            .and_,
            .or_,
            .not,
            .as,
            .on,
            .using,
            .join,
            .inner,
            .left,
            .right,
            .full,
            .cross,
            .natural,
            .case,
            .when,
            .then,
            .else_,
            .end,
            .between,
            .in_,
            .is,
            .like,
            .ilike,
            .glob,
            .regexp,
            .match,
            .similar,
            .exists,
            .distinct,
            .all,
            .union_,
            .intersect,
            .except,
            .with,
            .recursive,
            .values,
            .into,
            .returning,
            .fetch,
            .window,
            .over,
            .partition,
            .filter,
            .collate,
            .escape,
            .asc,
            .desc,
            .nulls,
            .first,
            .last,
            .next,
            .only,
            .preceding,
            .following,
            .unbounded,
            .exclude,
            .ties,
            .others,
            .groups,
            .range,
            .rows,
            .within,
            .materialized,
            .isnull,
            .notnull,
            .true_,
            .false_,
            .null,
            .unknown,
            .current_date,
            .current_time,
            .current_timestamp,
            .current_user,
            .session_user,
            .cast,
            .insert,
            .update,
            .delete,
            .create,
            .drop,
            .alter,
            .begin,
            .commit,
            .rollback,
            .savepoint,
            .release,
            .explain,
            .pragma,
            .vacuum,
            .analyze,
            .reindex,
            .attach,
            .detach,
            .replace,
            .do,
            .nothing,
            .conflict,
            => true,
            else => false,
        };
    }

    fn unescapeQuoted(self: *Parser, tok: Token, quote: u8) Error![]const u8 {
        const raw = tok.text[1 .. tok.text.len - 1];
        if (std.mem.indexOfScalar(u8, raw, quote) == null) return try self.dupe(raw);
        var out: std.ArrayList(u8) = .empty;
        var i: usize = 0;
        while (i < raw.len) {
            if (raw[i] == quote and i + 1 < raw.len and raw[i + 1] == quote) {
                try out.append(self.arena, quote);
                i += 2;
            } else {
                try out.append(self.arena, raw[i]);
                i += 1;
            }
        }
        return try out.toOwnedSlice(self.arena);
    }

    fn parseBracketName(self: *Parser) Error!Name {
        const open = self.cur();
        std.debug.assert(open.kind == .lbracket);
        const close = std.mem.indexOfScalarPos(u8, self.source, open.span.end(), ']') orelse {
            return self.failAt(open.span, .unterminated_quoted_ident, "");
        };
        const span: Span = .{ .start = open.span.start, .len = @intCast(close + 1 - open.span.start) };
        // Skip every token that starts inside the brackets.
        while (self.cur().span.start <= close and !self.atEof()) {
            _ = self.advance();
        }
        return try self.internName(span, self.source[open.span.end()..close]);
    }

    fn atNameStart(self: *const Parser) bool {
        return switch (self.cur().kind) {
            .quoted_ident, .backtick_ident, .lbracket => true,
            .word => {
                const kw = self.curKw() orelse return true;
                return !isHardReserved(kw);
            },
            else => false,
        };
    }

    /// Parse an identifier in a strict position.
    fn parseName(self: *Parser) Error!Name {
        const t = self.cur();
        switch (t.kind) {
            .word => {
                if (self.curKw()) |kw| {
                    if (isHardReserved(kw)) return self.fail(.expected_identifier, "");
                }
                _ = self.advance();
                return try self.internName(t.span, t.text);
            },
            .quoted_ident => {
                _ = self.advance();
                return try self.internName(t.span, try self.unescapeQuoted(t, '"'));
            },
            .backtick_ident => {
                _ = self.advance();
                return try self.internName(t.span, try self.unescapeQuoted(t, '`'));
            },
            .lbracket => return try self.parseBracketName(),
            else => return self.fail(.expected_identifier, ""),
        }
    }

    /// Parse an identifier in a loose position (after a dot, alias,
    /// function name): any word is accepted.
    fn parseNameLoose(self: *Parser) Error!Name {
        const t = self.cur();
        switch (t.kind) {
            .word => {
                _ = self.advance();
                return try self.internName(t.span, t.text);
            },
            .quoted_ident => {
                _ = self.advance();
                return try self.internName(t.span, try self.unescapeQuoted(t, '"'));
            },
            .backtick_ident => {
                _ = self.advance();
                return try self.internName(t.span, try self.unescapeQuoted(t, '`'));
            },
            .lbracket => return try self.parseBracketName(),
            else => return self.fail(.expected_identifier, ""),
        }
    }

    fn atLooseNameStart(self: *const Parser) bool {
        return switch (self.cur().kind) {
            .word, .quoted_ident, .backtick_ident, .lbracket => true,
            else => false,
        };
    }

    /// Parse a dotted name. The first component is strict, later
    /// components are loose.
    fn parseQualifiedName(self: *Parser) Error!QualifiedName {
        const first = try self.parseName();
        var parts: SmallVector(Name, 2) = .{};
        try parts.append(self.arena, first);
        while (self.at(.dot)) {
            // Do not consume a dot that introduces a star; callers
            // that allow qualified stars handle that themselves.
            if (self.peek(1).kind == .star) break;
            _ = self.advance();
            try parts.append(self.arena, try self.parseNameLoose());
        }
        const owned = parts;
        return .{
            .span = owned.constItems()[0].span.join(owned.constItems()[owned.len - 1].span),
            .parts = owned,
        };
    }

    /// Parse a dotted name with all components loose (function names).
    fn parseQualifiedNameLoose(self: *Parser) Error!QualifiedName {
        const first = try self.parseNameLoose();
        var parts: SmallVector(Name, 2) = .{};
        try parts.append(self.arena, first);
        while (self.at(.dot) and self.peek(1).kind != .star) {
            _ = self.advance();
            try parts.append(self.arena, try self.parseNameLoose());
        }
        const owned = parts;
        return .{
            .span = owned.constItems()[0].span.join(owned.constItems()[owned.len - 1].span),
            .parts = owned,
        };
    }

    // -- literal decoding -------------------------------------------------

    fn decodeString(self: *Parser, tok: Token) Error![]const u8 {
        const raw = tok.text[1 .. tok.text.len - 1];
        if (std.mem.indexOfScalar(u8, raw, '\'') == null) return try self.dupe(raw);
        var out: std.ArrayList(u8) = .empty;
        var i: usize = 0;
        while (i < raw.len) {
            if (raw[i] == '\'' and i + 1 < raw.len and raw[i + 1] == '\'') {
                try out.append(self.arena, '\'');
                i += 2;
            } else {
                try out.append(self.arena, raw[i]);
                i += 1;
            }
        }
        return try out.toOwnedSlice(self.arena);
    }

    fn decodeEString(self: *Parser, tok: Token) Error![]const u8 {
        const raw = tok.text[2 .. tok.text.len - 1];
        var out: std.ArrayList(u8) = .empty;
        var i: usize = 0;
        while (i < raw.len) {
            const c = raw[i];
            if (c == '\'' and i + 1 < raw.len and raw[i + 1] == '\'') {
                try out.append(self.arena, '\'');
                i += 2;
                continue;
            }
            if (c != '\\') {
                try out.append(self.arena, c);
                i += 1;
                continue;
            }
            i += 1;
            if (i >= raw.len) break;
            const e = raw[i];
            i += 1;
            switch (e) {
                'n' => try out.append(self.arena, '\n'),
                't' => try out.append(self.arena, '\t'),
                'r' => try out.append(self.arena, '\r'),
                'b' => try out.append(self.arena, 0x08),
                'f' => try out.append(self.arena, 0x0c),
                '\\' => try out.append(self.arena, '\\'),
                '\'' => try out.append(self.arena, '\''),
                '"' => try out.append(self.arena, '"'),
                'x' => {
                    var value: u32 = 0;
                    var digits: usize = 0;
                    while (digits < 2 and i < raw.len and std.ascii.isHex(raw[i])) {
                        value = value * 16 + (std.fmt.charToDigit(raw[i], 16) catch unreachable);
                        i += 1;
                        digits += 1;
                    }
                    if (digits == 0) return self.failAt(tok.span, .invalid_escape, "");
                    try out.append(self.arena, @intCast(value));
                },
                'u', 'U' => {
                    const want: usize = if (e == 'u') 4 else 8;
                    var value: u32 = 0;
                    var digits: usize = 0;
                    while (digits < want and i < raw.len and std.ascii.isHex(raw[i])) {
                        value = value * 16 + (std.fmt.charToDigit(raw[i], 16) catch unreachable);
                        i += 1;
                        digits += 1;
                    }
                    if (digits != want) return self.failAt(tok.span, .invalid_escape, "");
                    if (value > 0x10FFFF or (value >= 0xD800 and value <= 0xDFFF))
                        return self.failAt(tok.span, .invalid_escape, "");
                    var buf: [4]u8 = undefined;
                    const n = std.unicode.utf8Encode(@intCast(value), &buf) catch
                        return self.failAt(tok.span, .invalid_escape, "");
                    try out.appendSlice(self.arena, buf[0..n]);
                },
                '0'...'7' => {
                    var value: u32 = e - '0';
                    var digits: usize = 1;
                    while (digits < 3 and i < raw.len and raw[i] >= '0' and raw[i] <= '7') {
                        value = value * 8 + (raw[i] - '0');
                        i += 1;
                        digits += 1;
                    }
                    if (value > 255) return self.failAt(tok.span, .invalid_escape, "");
                    try out.append(self.arena, @intCast(value));
                },
                else => try out.append(self.arena, e),
            }
        }
        return try out.toOwnedSlice(self.arena);
    }

    fn decodeDollarString(self: *Parser, tok: Token) Error![]const u8 {
        const text = tok.text;
        // Opening delimiter: $tag$ up to and including the second $.
        var i: usize = 1;
        while (text[i] != '$') i += 1;
        const open_len = i + 1;
        return try self.dupe(text[open_len .. text.len - open_len]);
    }

    fn decodeBlob(self: *Parser, tok: Token) Error![]const u8 {
        const raw = tok.text[2 .. tok.text.len - 1];
        const out = try self.arena.alloc(u8, raw.len / 2);
        var i: usize = 0;
        while (i < out.len) : (i += 1) {
            out[i] = std.fmt.parseInt(u8, raw[i * 2 .. i * 2 + 2], 16) catch
                return self.failAt(tok.span, .invalid_blob, "");
        }
        return out;
    }

    // -- expressions -----------------------------------------------------

    fn makeExpr(self: *Parser, span: Span, kind: Expr.Kind) Error!*Expr {
        return try self.create(Expr, .{ .span = span, .kind = kind });
    }

    fn parseExpr(self: *Parser) Error!*Expr {
        return try self.parseExprBp(0);
    }

    /// Token kind to binary operator, indexed by token kind.
    /// Custom operators carry their text and are handled apart.
    const token_binary_ops = blk: {
        var table: [@typeInfo(lexer.Kind).@"enum".field_names.len]?ast.BinaryOp = @splat(null);
        const pairs = .{
            .{ .plus, .add },                       .{ .minus, .sub },
            .{ .star, .mul },                       .{ .slash, .div },
            .{ .percent, .mod },                    .{ .concat, .concat },
            .{ .eq, .eq },                          .{ .ne, .ne },
            .{ .lt, .lt },                          .{ .le, .le },
            .{ .gt, .gt },                          .{ .ge, .ge },
            .{ .amp, .bit_and },                    .{ .pipe, .bit_or },
            .{ .shift_left, .shift_left },          .{ .shift_right, .shift_right },
            .{ .caret, .pow },                      .{ .arrow, .json_arrow },
            .{ .arrow_text, .json_arrow_text },     .{ .hash_arrow, .json_path },
            .{ .hash_arrow_text, .json_path_text }, .{ .at_gt, .contains },
            .{ .lt_at, .contained_by },             .{ .question, .key_exists },
            .{ .question_pipe, .key_exists_any },   .{ .question_amp, .key_exists_all },
            .{ .tilde, .regex_match },              .{ .tilde_star, .regex_imatch },
            .{ .bang_tilde, .regex_not_match },     .{ .bang_tilde_star, .regex_not_imatch },
            .{ .caret_at, .starts_with },           .{ .at_at, .at_at },
        };
        for (pairs) |pair| {
            table[@backingInt(@field(lexer.Kind, @tagName(pair[0])))] = @field(ast.BinaryOp, @tagName(pair[1]));
        }
        break :blk table;
    };

    fn tokenBinaryOp(self: *Parser, tok: Token) ?ast.BinaryOp {
        if (tok.kind == .custom_op) {
            return .{ .custom = self.dupe(tok.text) catch return null };
        }
        return token_binary_ops[@backingInt(tok.kind)];
    }

    fn parseExprBp(self: *Parser, min_bp: u8) Error!*Expr {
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
                        const low = try self.parseExprBp(31);
                        _ = try self.expectKw(.and_, "AND");
                        const high = try self.parseExprBp(31);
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
                        if (30 <= min_bp) break;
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
            const bp = op.bindingPower();
            if (bp <= min_bp) break;
            // Quantified comparison: op ANY|ALL|SOME ( ... ).
            if (op.isComparison() and self.peek(1).kind == .word and
                self.peek(2).kind == .lparen)
            {
                const word = self.peek(1).text;
                const quantifier: ?@FieldType(Expr.Quantified, "quantifier") =
                    if (std.ascii.eqlIgnoreCase(word, "any"))
                        .any
                    else if (std.ascii.eqlIgnoreCase(word, "some"))
                        .some
                    else if (std.ascii.eqlIgnoreCase(word, "all"))
                        .all
                    else
                        null;
                if (quantifier) |q| {
                    _ = self.advance(); // operator
                    _ = self.advance(); // ANY/ALL/SOME
                    _ = self.advance(); // (
                    const right = if (self.atQueryStart()) blk: {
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
            const right = if (op == .pow) try self.parseExprBp(bp - 1) else try self.parseExprBp(bp);
            left = try self.makeExpr(left.span.join(right.span), .{ .binary = .{ .op = op, .left = left, .right = right } });
        }
        return left;
    }

    fn parseIs(self: *Parser, left: *Expr) Error!*Expr {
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

    fn parseInSource(self: *Parser) Error!Expr.InSource {
        if (self.eat(.lparen)) {
            if (self.atQueryStart()) {
                const q = try self.parseQuery();
                _ = try self.expect(.rparen, "')'");
                return .{ .query = q };
            }
            var items: SmallVector(*Expr, 4) = .{};
            if (!self.at(.rparen)) {
                while (true) {
                    try items.append(self.arena, try self.parseExpr());
                    if (!self.eat(.comma)) break;
                }
            }
            _ = try self.expect(.rparen, "')'");
            return .{ .list = items };
        }
        // SQLite: IN table-name or IN table-function(args).
        const name = try self.parseQualifiedName();
        if (self.at(.lparen)) {
            const call = try self.parseFunctionCallRest(name);
            return .{ .table_function = call };
        }
        return .{ .table = name };
    }

    fn atQueryStart(self: *const Parser) bool {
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

    fn parseUnary(self: *Parser) Error!*Expr {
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
            const operand = try self.parseExprBp(85);
            return try self.makeExpr(t.span.join(operand.span), .{ .unary = .{ .op = op, .expr = operand } });
        }
        if (self.atKw(.not)) {
            _ = self.advance();
            const operand = try self.parseExprBp(25);
            return try self.makeExpr(t.span.join(operand.span), .{ .unary = .{ .op = .not_, .expr = operand } });
        }
        const primary = try self.parsePrimary();
        return try self.parsePostfix(primary);
    }

    fn parsePostfix(self: *Parser, base_in: *Expr) Error!*Expr {
        var base = base_in;
        while (true) {
            if (self.at(.lbracket)) {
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
                const name = try self.parseNameLoose();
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
            if (self.at(.colon_colon)) {
                _ = self.advance();
                const ty = try self.parseTypeName(true);
                base = try self.makeExpr(base.span.join(ty.span), .{ .cast = .{ .expr = base, .type_name = ty } });
                continue;
            }
            if (self.atKw(.collate)) {
                _ = self.advance();
                const name = try self.parseNameLoose();
                base = try self.makeExpr(base.span.join(name.span), .{ .collate = .{ .expr = base, .name = name } });
                continue;
            }
            break;
        }
        return base;
    }

    fn parsePrimary(self: *Parser) Error!*Expr {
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
                _ = self.advance();
                return try self.makeExpr(t.span, .{ .literal = .{ .string = try self.decodeEString(t) } });
            },
            .dollar_string => {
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
                _ = self.advance();
                // $1 positional (PostgreSQL) or $name (SQLite).
                if (t.text.len > 1 and std.ascii.isDigit(t.text[1])) {
                    const index = std.fmt.parseInt(u32, t.text[1..], 10) catch
                        return self.failAt(t.span, .invalid_parameter, "");
                    return try self.makeExpr(t.span, .{ .parameter = .{ .dollar = index } });
                }
                return try self.makeExpr(t.span, .{ .parameter = .{ .named = .{
                    .sigil = '$',
                    .name = try self.interner.intern(t.text[1..]),
                } } });
            },
            .colon_param, .at_param => {
                _ = self.advance();
                return try self.makeExpr(t.span, .{ .parameter = .{ .named = .{
                    .sigil = t.text[0],
                    .name = try self.interner.intern(t.text[1..]),
                } } });
            },
            .lparen => {
                _ = self.advance();
                if (self.atQueryStart()) {
                    const q = try self.parseQuery();
                    const close = try self.expect(.rparen, "')'");
                    return try self.makeExpr(t.span.join(close.span), .{ .subquery = q });
                }
                const first = try self.parseExpr();
                if (self.eat(.comma)) {
                    var items: SmallVector(*Expr, 4) = .{};
                    try items.append(self.arena, first);
                    while (true) {
                        try items.append(self.arena, try self.parseExpr());
                        if (!self.eat(.comma)) break;
                    }
                    const close = try self.expect(.rparen, "')'");
                    return try self.makeExpr(t.span.join(close.span), .{ .row = items });
                }
                _ = try self.expect(.rparen, "')'");
                return first;
            },
            .lbracket => {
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
    fn parseNameRest(self: *Parser, first: Name) Error!*Expr {
        var parts: SmallVector(Name, 2) = .{};
        try parts.append(self.arena, first);
        while (self.at(.dot) and self.peek(1).kind != .star) {
            _ = self.advance();
            try parts.append(self.arena, try self.parseNameLoose());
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

    fn parseWordPrimary(self: *Parser) Error!*Expr {
        const t = self.cur();
        const kw = self.curKw();
        if (kw) |k| {
            switch (k) {
                .true_ => {
                    _ = self.advance();
                    return try self.makeExpr(t.span, .{ .literal = .true_ });
                },
                .false_ => {
                    _ = self.advance();
                    return try self.makeExpr(t.span, .{ .literal = .false_ });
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
                    _ = self.advance();
                    return try self.makeExpr(t.span, .{ .literal = .current_user });
                },
                .session_user => {
                    _ = self.advance();
                    return try self.makeExpr(t.span, .{ .literal = .session_user });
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
                    if (self.peek(1).kind == .lparen) return try self.parseExtract();
                },
                .substring => {
                    if (self.peek(1).kind == .lparen) return try self.parseSubstring();
                },
                .trim => {
                    if (self.peek(1).kind == .lparen) return try self.parseTrim();
                },
                .position => {
                    if (self.peek(1).kind == .lparen) return try self.parsePosition();
                },
                .overlay => {
                    if (self.peek(1).kind == .lparen) return try self.parseOverlay();
                },
                else => {},
            }
        }
        // ARRAY[...] and ARRAY(subquery).
        if (std.ascii.eqlIgnoreCase(t.text, "array")) {
            if (self.peek(1).kind == .lbracket) {
                _ = self.advance();
                _ = self.advance();
                var elems: SmallVector(*Expr, 4) = .{};
                if (!self.at(.rbracket)) {
                    while (true) {
                        try elems.append(self.arena, try self.parseExpr());
                        if (!self.eat(.comma)) break;
                    }
                }
                const close = try self.expect(.rbracket, "']'");
                return try self.makeExpr(t.span.join(close.span), .{ .array = .{ .elements = elems } });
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
        if (try self.tryParseTypedLiteral()) |e| return e;
        // Function call: loose qualified name followed by '('.
        if (self.looksLikeFunctionCall()) {
            const qn = try self.parseQualifiedNameLoose();
            const call = try self.parseFunctionCallRest(qn);
            return try self.makeExpr(call.span, .{ .function_call = call });
        }
        // Column reference.
        const qn = try self.parseQualifiedName();
        return try self.makeExpr(qn.span, .{ .column = qn });
    }

    fn looksLikeFunctionCall(self: *const Parser) bool {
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

    fn tryParseTypedLiteral(self: *Parser) Error!?*Expr {
        // Speculative: parse a type name; succeed only when a string
        // literal follows. Restore the position otherwise.
        const save = self.pos;
        const save_diag = self.diag;
        const ty = self.parseTypeName(false) catch |err| switch (err) {
            error.OutOfMemory => return err,
            error.ParseError => {
                self.pos = save;
                self.diag = save_diag;
                return null;
            },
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

    fn parseCase(self: *Parser) Error!*Expr {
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

    fn parseCast(self: *Parser) Error!*Expr {
        const start = self.advance(); // CAST
        _ = try self.expect(.lparen, "'('");
        const expr = try self.parseExpr();
        _ = try self.expectKw(.as, "AS");
        // SQLite permits an empty type name in CAST; PostgreSQL
        // requires one. Accept empty to match SQLite.
        const ty = try self.parseTypeName(false);
        const close = try self.expect(.rparen, "')'");
        return try self.makeExpr(start.span.join(close.span), .{ .cast = .{ .expr = expr, .type_name = ty } });
    }

    fn parseExtract(self: *Parser) Error!*Expr {
        const start = self.advance(); // EXTRACT
        _ = try self.expect(.lparen, "'('");
        const field = blk: {
            if (self.at(.string)) {
                const t = self.advance();
                break :blk try self.internName(t.span, try self.decodeString(t));
            }
            break :blk try self.parseNameLoose();
        };
        _ = try self.expectKw(.from, "FROM");
        const source = try self.parseExpr();
        const close = try self.expect(.rparen, "')'");
        return try self.makeExpr(start.span.join(close.span), .{ .extract = .{ .field = field, .source = source } });
    }

    fn parseSubstring(self: *Parser) Error!*Expr {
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
        while (self.eat(.comma)) {
            try args.append(self.arena, .{ .expr = try self.parseExpr() });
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

    fn parseTrim(self: *Parser) Error!*Expr {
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

    fn parsePosition(self: *Parser) Error!*Expr {
        const start = self.advance(); // POSITION
        _ = try self.expect(.lparen, "'('");
        // The first operand stops at IN (binding power 30).
        const sub = try self.parseExprBp(31);
        _ = try self.expectKw(.in_, "IN");
        const string = try self.parseExpr();
        const close = try self.expect(.rparen, "')'");
        return try self.makeExpr(start.span.join(close.span), .{ .position = .{ .substring = sub, .string = string } });
    }

    fn parseOverlay(self: *Parser) Error!*Expr {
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

    fn parseFunctionCallRest(self: *Parser, name: QualifiedName) Error!ast.FunctionCall {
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
            var args: SmallVector(ast.FunctionCall.Arg, 4) = .{};
            while (true) {
                try args.append(self.arena, try self.parseFunctionArg());
                if (!self.eat(.comma)) break;
            }
            call.args = args;
            if (self.atKw(.order)) {
                call.order_by = try self.parseOrderBy();
            }
        }
        const close = try self.expect(.rparen, "')'");
        call.span = name.span.join(close.span);
        try self.parseCallSuffixes(&call);
        return call;
    }

    fn parseFunctionArg(self: *Parser) Error!ast.FunctionCall.Arg {
        // Named notation: name := expr or name => expr.
        if (self.atLooseNameStart() and
            (self.peek(1).kind == .colon_eq or self.peek(1).kind == .fat_arrow))
        {
            const name = try self.parseNameLoose();
            const op = self.advance();
            const value = try self.parseExpr();
            return .{ .named = .{ .name = name, .value = value, .fat_arrow = op.kind == .fat_arrow } };
        }
        return .{ .expr = try self.parseExpr() };
    }

    fn parseCallSuffixes(self: *Parser, call: *ast.FunctionCall) Error!void {
        if (self.eatKw(.within)) {
            _ = try self.expectKw(.group, "GROUP");
            _ = try self.expect(.lparen, "'('");
            call.within_group = try self.parseOrderBy();
            const close = try self.expect(.rparen, "')'");
            call.span = call.span.join(close.span);
        }
        if (self.eatKw(.filter)) {
            _ = try self.expect(.lparen, "'('");
            _ = try self.expectKw(.where, "WHERE");
            call.filter = try self.parseExpr();
            const close = try self.expect(.rparen, "')'");
            call.span = call.span.join(close.span);
        }
        if (self.eatKw(.over)) {
            call.over = try self.parseWindow();
            call.span = call.span.join(call.over.?.span);
        }
    }

    fn parseWindow(self: *Parser) Error!ast.Window {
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

    fn parseFrame(self: *Parser) Error!ast.Window.Frame {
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

    fn parseFrameBound(self: *Parser) Error!ast.Window.Bound {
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

    fn parseOrderBy(self: *Parser) Error!SmallVector(ast.OrderItem, 2) {
        _ = try self.expectKw(.order, "ORDER");
        _ = try self.expectKw(.by, "BY");
        var items: SmallVector(ast.OrderItem, 2) = .{};
        while (true) {
            try items.append(self.arena, try self.parseOrderItem());
            if (!self.eat(.comma)) break;
        }
        return items;
    }

    fn parseOrderItem(self: *Parser) Error!ast.OrderItem {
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

    /// Keywords that may appear inside a type name. Most type
    /// words (INT, VARCHAR, DOUBLE, INTERVAL, ...) are ordinary
    /// identifiers and continue a type name automatically; only
    /// WITH and WITHOUT (TIMESTAMP WITH TIME ZONE) are keywords.
    fn isTypeWord(kw: Keyword) bool {
        return switch (kw) {
            .with, .without => true,
            else => false,
        };
    }

    /// Parse a type name. When `required` is false an empty type
    /// (zero words) is returned instead of an error.
    fn parseTypeName(self: *Parser, required: bool) Error!ast.TypeName {
        var names: SmallVector(Name, 2) = .{};
        var span: Span = self.cur().span;
        while (true) {
            const t = self.cur();
            if (t.kind == .word) {
                // A keyword continues a type name only when it is a
                // type word (DOUBLE PRECISION, TIMESTAMP WITH TIME
                // ZONE, INTERVAL, ...). Any other keyword ends the
                // type name, so expression keywords such as LIKE
                // are never swallowed by typed-literal speculation.
                if (self.curKw()) |kw| {
                    if (!isTypeWord(kw)) break;
                }
                if (names.len > 0 and std.ascii.eqlIgnoreCase(t.text, "array")) break;
                _ = self.advance();
                try names.append(self.arena, try self.internName(t.span, t.text));
                span = if (names.len == 1) t.span else span.join(t.span);
                if (self.at(.dot) and (self.peek(1).kind == .word or
                    self.peek(1).kind == .quoted_ident or self.peek(1).kind == .backtick_ident))
                {
                    _ = self.advance();
                }
                continue;
            }
            if (t.kind == .quoted_ident or t.kind == .backtick_ident) {
                try names.append(self.arena, try self.parseName());
                span = span.join(names.constItems()[names.len - 1].span);
                continue;
            }
            break;
        }
        if (names.len == 0) {
            if (required) return self.fail(.expected_identifier, "type name");
            return .{ .span = self.cur().span, .names = .{} };
        }
        var params: SmallVector(i64, 2) = .{};
        if (self.eat(.lparen)) {
            while (true) {
                const neg = self.eat(.minus);
                _ = self.eat(.plus);
                const n = try self.expect(.number, "type parameter");
                var value = std.fmt.parseInt(i64, n.text, 10) catch
                    return self.failAt(n.span, .invalid_number, "integer type parameter");
                if (neg) value = -value;
                try params.append(self.arena, value);
                if (!self.eat(.comma)) break;
            }
            const close = try self.expect(.rparen, "')'");
            span = span.join(close.span);
        }
        var dims: SmallVector(?i64, 1) = .{};
        while (true) {
            if (self.at(.lbracket)) {
                _ = self.advance();
                var dim: ?i64 = null;
                if (self.at(.number)) {
                    const n = self.advance();
                    dim = std.fmt.parseInt(i64, n.text, 10) catch
                        return self.failAt(n.span, .invalid_number, "");
                }
                const close = try self.expect(.rbracket, "']'");
                span = span.join(close.span);
                try dims.append(self.arena, dim);
                continue;
            }
            if (self.cur().kind == .word and std.ascii.eqlIgnoreCase(self.cur().text, "array")) {
                _ = self.advance();
                var dim: ?i64 = null;
                if (self.eat(.lbracket)) {
                    if (self.at(.number)) {
                        const n = self.advance();
                        dim = std.fmt.parseInt(i64, n.text, 10) catch
                            return self.failAt(n.span, .invalid_number, "");
                    }
                    _ = try self.expect(.rbracket, "']'");
                }
                try dims.append(self.arena, dim);
                continue;
            }
            break;
        }
        return .{
            .span = span,
            .names = names,
            .params = params,
            .array_dims = dims,
        };
    }

    // -- queries ----------------------------------------------------------

    fn parseWith(self: *Parser) Error!ast.With {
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

    fn parseNameList(self: *Parser, comptime N: usize) Error!SmallVector(Name, N) {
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

    fn parseQueryWith(self: *Parser, with: ?ast.With) Error!*Query {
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

    fn parseLimitClause(self: *Parser) Error!?ast.Limit {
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

    fn setOpPrec(self: *const Parser) ?struct { op: @FieldType(QueryBody.SetOp, "op"), prec: u8 } {
        const kw = self.curKw() orelse return null;
        return switch (kw) {
            .union_ => .{ .op = .union_, .prec = 1 },
            .except => .{ .op = .except, .prec = 1 },
            .intersect => .{ .op = .intersect, .prec = 2 },
            else => null,
        };
    }

    fn parseQueryBodySet(self: *Parser, min_prec: u8) Error!*QueryBody {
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

    fn parseQueryBodyPrimary(self: *Parser) Error!*QueryBody {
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

    fn parseValuesRows(self: *Parser) Error![]SmallVector(*Expr, 4) {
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

    fn parseSelectCore(self: *Parser) Error!ast.SelectCore {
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

    fn parseGroupItem(self: *Parser) Error!ast.GroupItem {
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

    fn parseSelectList(self: *Parser) Error!SmallVector(ast.SelectItem, 4) {
        var items: SmallVector(ast.SelectItem, 4) = .{};
        while (true) {
            try items.append(self.arena, try self.parseSelectItem());
            if (!self.eat(.comma)) break;
        }
        return items;
    }

    fn parseSelectItem(self: *Parser) Error!ast.SelectItem {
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
    fn parseOptionalAlias(self: *Parser) Error!?Name {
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

    fn parseTableExprList(self: *Parser) Error!SmallVector(ast.TableExpr, 2) {
        var tables: SmallVector(ast.TableExpr, 2) = .{};
        while (true) {
            try tables.append(self.arena, try self.parseTableExpr());
            if (!self.eat(.comma)) break;
        }
        return tables;
    }

    fn parseTableExpr(self: *Parser) Error!ast.TableExpr {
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

    fn parseTablePrimary(self: *Parser) Error!ast.TableExpr {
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

    fn parseOptionalTableAlias(self: *Parser) Error!?ast.TableAlias {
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

    fn parseConflictAlgo(self: *Parser) Error!?ast.ConflictAlgo {
        if (self.eatKw(.rollback)) return .rollback;
        if (self.eatKw(.abort)) return .abort;
        if (self.eatKw(.fail)) return .fail;
        if (self.eatKw(.ignore)) return .ignore;
        if (self.eatKw(.replace)) return .replace;
        return null;
    }

    fn parseReturning(self: *Parser) Error!SmallVector(ast.SelectItem, 4) {
        if (!self.eatKw(.returning)) return .{};
        return try self.parseSelectList();
    }

    fn parseInsert(self: *Parser, with: ?ast.With, replace: bool) Error!Statement {
        const start = self.advance(); // INSERT or REPLACE
        var or_conflict: ?ast.ConflictAlgo = null;
        if (!replace and self.eatKw(.or_)) {
            or_conflict = try self.parseConflictAlgo() orelse
                return self.fail(.unexpected_token, "conflict algorithm");
        }
        _ = self.eatKw(.into); // INTO is optional in PostgreSQL.
        const table = try self.parseQualifiedName();
        var alias: ?Name = null;
        if (self.eatKw(.as)) alias = try self.parseNameLoose();
        var columns: SmallVector(Name, 4) = .{};
        if (self.eat(.lparen)) {
            columns = try self.parseNameList(4);
            _ = try self.expect(.rparen, "')'");
        }
        var source: ast.Insert.Source = undefined;
        if (self.atKw(.default)) {
            _ = self.advance();
            _ = try self.expectKw(.values, "VALUES");
            source = .default_values;
        } else if (self.atKw(.values)) {
            source = .{ .values = try self.parseValuesRows() };
        } else {
            source = .{ .query = try self.parseQuery() };
        }
        var on_conflict: ?ast.Insert.OnConflict = null;
        if (self.atKw(.on) and self.peekKw(1) == .conflict) {
            on_conflict = try self.parseOnConflict();
        }
        const returning = try self.parseReturning();
        return .{
            .span = start.span,
            .kind = .{ .insert = .{
                .span = start.span,
                .with = with,
                .replace = replace,
                .or_conflict = or_conflict,
                .table = table,
                .alias = alias,
                .columns = columns,
                .source = source,
                .on_conflict = on_conflict,
                .returning = returning,
            } },
        };
    }

    fn parseOnConflict(self: *Parser) Error!ast.Insert.OnConflict {
        _ = self.advance(); // ON
        _ = try self.expectKw(.conflict, "CONFLICT");
        var target: ?ast.Insert.Target = null;
        if (self.eat(.lparen)) {
            var t: ast.Insert.Target = .{};
            var cols: SmallVector(ast.IndexedColumn, 2) = .{};
            while (true) {
                try cols.append(self.arena, try self.parseIndexedColumn());
                if (!self.eat(.comma)) break;
            }
            _ = try self.expect(.rparen, "')'");
            t.columns = cols;
            if (self.eatKw(.where)) t.where = try self.parseExpr();
            target = t;
        } else if (self.eatKw(.on)) {
            _ = try self.expectKw(.constraint, "CONSTRAINT");
            target = .{ .constraint_name = try self.parseName() };
        }
        _ = try self.expectKw(.do, "DO");
        if (self.eatKw(.nothing)) {
            return .{ .target = target, .action = .nothing };
        }
        _ = try self.expectKw(.update, "UPDATE");
        _ = try self.expectKw(.set, "SET");
        const assignments = try self.parseAssignments();
        var where: ?*Expr = null;
        if (self.eatKw(.where)) where = try self.parseExpr();
        return .{
            .target = target,
            .action = .{ .update = .{ .assignments = assignments, .where = where } },
        };
    }

    fn parseAssignments(self: *Parser) Error!SmallVector(ast.Assignment, 4) {
        var assignments: SmallVector(ast.Assignment, 4) = .{};
        while (true) {
            const first = try self.parseAssignment();
            try assignments.append(self.arena, first);
            if (!self.eat(.comma)) break;
        }
        return assignments;
    }

    fn parseAssignment(self: *Parser) Error!ast.Assignment {
        var columns: SmallVector(Name, 4) = .{};
        var span: Span = self.cur().span;
        if (self.eat(.lparen)) {
            columns = try self.parseNameList(4);
            const close = try self.expect(.rparen, "')'");
            span = span.join(close.span);
        } else {
            const name = try self.parseName();
            span = name.span;
            try columns.append(self.arena, name);
        }
        _ = try self.expect(.eq, "'='");
        var value: ast.Assignment.Value = undefined;
        if (self.atKw(.default)) {
            _ = self.advance();
            value = .default;
        } else if (self.at(.lparen) and self.peekQueryStart(1)) {
            _ = self.advance();
            const q = try self.parseQuery();
            _ = try self.expect(.rparen, "')'");
            value = .{ .query = q };
        } else {
            const saved = self.allow_default;
            self.allow_default = true;
            value = .{ .expr = try self.parseExpr() };
            self.allow_default = saved;
        }
        return .{
            .span = span,
            .columns = columns,
            .value = value,
        };
    }

    fn peekQueryStart(self: *const Parser, off: usize) bool {
        const t = self.peek(off);
        return lexer.isKeyword(t, .select) or lexer.isKeyword(t, .with) or lexer.isKeyword(t, .values);
    }

    fn parseTableRef(self: *Parser) Error!ast.TableExpr.TableRef {
        const name = try self.parseQualifiedName();
        const alias = try self.parseOptionalTableAlias();
        var ref: ast.TableExpr.TableRef = .{ .name = name, .alias = alias };
        if (self.eatKw(.indexed)) {
            _ = try self.expectKw(.by, "BY");
            ref.indexed_by = try self.parseName();
        } else if (self.eatKw(.not)) {
            _ = try self.expectKw(.indexed, "INDEXED");
            ref.not_indexed = true;
        }
        return ref;
    }

    fn parseUpdate(self: *Parser, with: ?ast.With) Error!Statement {
        const start = try self.expectKw(.update, "UPDATE");
        var or_conflict: ?ast.ConflictAlgo = null;
        if (self.eatKw(.or_)) {
            or_conflict = try self.parseConflictAlgo() orelse
                return self.fail(.unexpected_token, "conflict algorithm");
        }
        const table = try self.parseTableRef();
        _ = try self.expectKw(.set, "SET");
        const assignments = try self.parseAssignments();
        var upd: ast.Update = .{
            .span = start.span,
            .with = with,
            .or_conflict = or_conflict,
            .table = table,
            .assignments = assignments,
        };
        if (self.eatKw(.from)) upd.from = try self.parseTableExprList();
        if (self.eatKw(.where)) upd.where = try self.parseExpr();
        upd.returning = try self.parseReturning();
        if (self.atKw(.order)) upd.order_by = try self.parseOrderBy();
        upd.limit = try self.parseLimitClause();
        return .{ .span = start.span, .kind = .{ .update = upd } };
    }

    fn parseDelete(self: *Parser, with: ?ast.With) Error!Statement {
        const start = try self.expectKw(.delete, "DELETE");
        _ = try self.expectKw(.from, "FROM");
        const table = try self.parseTableRef();
        var del: ast.Delete = .{
            .span = start.span,
            .with = with,
            .table = table,
        };
        if (self.eatKw(.using)) del.using = try self.parseTableExprList();
        if (self.eatKw(.where)) del.where = try self.parseExpr();
        del.returning = try self.parseReturning();
        if (self.atKw(.order)) del.order_by = try self.parseOrderBy();
        del.limit = try self.parseLimitClause();
        return .{ .span = start.span, .kind = .{ .delete = del } };
    }

    // -- DDL ----------------------------------------------------------------

    fn parseIndexedColumn(self: *Parser) Error!ast.IndexedColumn {
        const e = try self.parseExpr();
        var col: ast.IndexedColumn = .{ .span = e.span, .kind = undefined };
        var inner = e;
        if (e.kind == .collate) {
            col.collate = e.kind.collate.name;
            inner = e.kind.collate.expr;
        }
        if (inner.kind == .column and inner.kind.column.parts.len == 1) {
            col.kind = .{ .column = inner.kind.column.parts.constItems()[0] };
        } else {
            col.kind = .{ .expr = e };
            col.collate = null;
        }
        // Optional operator class name (PostgreSQL).
        if (self.atLooseNameStart() and !self.atKw(.asc) and !self.atKw(.desc) and
            !self.atKw(.nulls))
        {
            col.opclass = try self.parseQualifiedNameLoose();
        }
        if (self.eatKw(.asc)) {
            col.order = .asc;
        } else if (self.eatKw(.desc)) {
            col.order = .desc;
        }
        if (self.eatKw(.nulls)) {
            if (self.eatKw(.first)) {
                col.nulls = .first;
            } else if (self.eatKw(.last)) {
                col.nulls = .last;
            } else {
                return self.fail(.unexpected_token, "FIRST or LAST");
            }
        }
        return col;
    }

    fn parseIndexedColumnList(self: *Parser) Error!SmallVector(ast.IndexedColumn, 2) {
        var cols: SmallVector(ast.IndexedColumn, 2) = .{};
        while (true) {
            try cols.append(self.arena, try self.parseIndexedColumn());
            if (!self.eat(.comma)) break;
        }
        return cols;
    }

    fn parseFkAction(self: *Parser) Error!ast.ForeignKey.Action {
        if (self.eatKw(.cascade)) return .cascade;
        if (self.eatKw(.restrict)) return .restrict;
        if (self.eatKw(.set)) {
            if (self.eatKw(.null)) return .set_null;
            if (self.eatKw(.default)) return .set_default;
            return self.fail(.unexpected_token, "NULL or DEFAULT");
        }
        if (self.eatKw(.no)) {
            _ = try self.expectKw(.action, "ACTION");
            return .no_action;
        }
        return self.fail(.unexpected_token, "foreign key action");
    }

    fn parseForeignKeyRest(self: *Parser, start_span: Span) Error!ast.ForeignKey {
        const table = try self.parseQualifiedName();
        var fk: ast.ForeignKey = .{ .span = start_span, .table = table };
        if (self.eat(.lparen)) {
            fk.columns = try self.parseNameList(4);
            _ = try self.expect(.rparen, "')'");
        }
        while (true) {
            if (self.eatKw(.on)) {
                if (self.eatKw(.delete)) {
                    fk.on_delete = try self.parseFkAction();
                } else if (self.eatKw(.update)) {
                    fk.on_update = try self.parseFkAction();
                } else {
                    return self.fail(.unexpected_token, "DELETE or UPDATE");
                }
                continue;
            }
            if (self.eatKw(.match)) {
                if (self.eatKw(.full)) {
                    fk.match = .full;
                } else if (self.eatKw(.partial)) {
                    fk.match = .partial;
                } else if (self.eatKw(.simple)) {
                    fk.match = .simple;
                } else {
                    return self.fail(.unexpected_token, "FULL, PARTIAL, or SIMPLE");
                }
                continue;
            }
            if (self.eatKw(.deferrable)) {
                var initially_deferred = false;
                if (self.eatKw(.initially)) {
                    if (self.eatKw(.deferred)) {
                        initially_deferred = true;
                    } else {
                        _ = try self.expectKw(.immediate, "IMMEDIATE");
                    }
                }
                fk.deferrable = .{ .initially_deferred = initially_deferred };
                continue;
            }
            if (self.eatKw(.not)) {
                _ = try self.expectKw(.deferrable, "DEFERRABLE");
                if (self.eatKw(.initially)) {
                    if (!self.eatKw(.deferred)) _ = try self.expectKw(.immediate, "IMMEDIATE");
                }
                fk.deferrable = null;
                continue;
            }
            break;
        }
        return fk;
    }

    fn parseColumnConstraint(self: *Parser, name: ?Name) Error!ast.ColumnConstraint {
        const start = self.cur();
        var c: ast.ColumnConstraint = .{ .span = start.span, .name = name, .kind = undefined };
        if (self.eatKw(.primary)) {
            _ = try self.expectKw(.key, "KEY");
            var pk: ast.ColumnConstraint.PrimaryKey = .{};
            if (self.eatKw(.asc)) {
                pk.order = .asc;
            } else if (self.eatKw(.desc)) {
                pk.order = .desc;
            }
            if (self.eatKw(.on)) {
                _ = try self.expectKw(.conflict, "CONFLICT");
                pk.conflict = try self.parseConflictAlgo() orelse
                    return self.fail(.unexpected_token, "conflict algorithm");
            }
            if (self.eatKw(.autoincrement)) pk.autoincrement = true;
            c.kind = .{ .primary_key = pk };
        } else if (self.eatKw(.not)) {
            _ = try self.expectKw(.null, "NULL");
            var nn: ast.ColumnConstraint.NotNull = .{};
            if (self.eatKw(.on)) {
                _ = try self.expectKw(.conflict, "CONFLICT");
                nn.conflict = try self.parseConflictAlgo() orelse
                    return self.fail(.unexpected_token, "conflict algorithm");
            }
            c.kind = .{ .not_null = nn };
        } else if (self.eatKw(.null)) {
            c.kind = .null_;
        } else if (self.eatKw(.unique)) {
            var uq: ast.ColumnConstraint.Unique = .{};
            if (self.eatKw(.on)) {
                _ = try self.expectKw(.conflict, "CONFLICT");
                uq.conflict = try self.parseConflictAlgo() orelse
                    return self.fail(.unexpected_token, "conflict algorithm");
            }
            c.kind = .{ .unique = uq };
        } else if (self.eatKw(.check)) {
            _ = try self.expect(.lparen, "'('");
            const e = try self.parseExpr();
            _ = try self.expect(.rparen, "')'");
            c.kind = .{ .check = e };
        } else if (self.eatKw(.default)) {
            c.kind = .{ .default = try self.parseDefaultExpr() };
        } else if (self.eatKw(.references)) {
            c.kind = .{ .references = try self.parseForeignKeyRest(start.span) };
        } else if (self.eatKw(.collate)) {
            c.kind = .{ .collate = try self.parseNameLoose() };
        } else if (self.eatKw(.generated)) {
            c.kind = .{ .generated = try self.parseGenerated() };
        } else {
            return self.fail(.unexpected_token, "column constraint");
        }
        return c;
    }

    fn parseDefaultExpr(self: *Parser) Error!*Expr {
        // SQLite: signed number, literal, keyword constant, or a
        // parenthesized expression. PostgreSQL: a b_expr. Parse a
        // full expression; constraint keywords stop it naturally
        // because they are not operators.
        return try self.parseExprBp(0);
    }

    fn parseGenerated(self: *Parser) Error!ast.ColumnConstraint.Generated {
        if (self.eatKw(.always)) {
            if (self.eatKw(.as)) {
                if (self.eatKw(.identity)) {
                    return .{ .identity_always = try self.parseSequenceOptions() };
                }
                _ = try self.expect(.lparen, "'('");
                const e = try self.parseExpr();
                _ = try self.expect(.rparen, "')'");
                if (self.eatKw(.stored)) return .{ .stored = e };
                if (self.eatKw(.virtual)) return .{ .virtual = e };
                return .{ .virtual = e };
            }
            return self.fail(.unexpected_token, "AS");
        }
        if (self.eatKw(.by)) {
            _ = try self.expectKw(.default, "DEFAULT");
            _ = try self.expectKw(.as, "AS");
            _ = try self.expectKw(.identity, "IDENTITY");
            return .{ .identity_by_default = try self.parseSequenceOptions() };
        }
        // SQLite short form: AS (expr) [STORED|VIRTUAL].
        _ = try self.expectKw(.as, "AS");
        _ = try self.expect(.lparen, "'('");
        const e = try self.parseExpr();
        _ = try self.expect(.rparen, "')'");
        if (self.eatKw(.stored)) return .{ .stored = e };
        _ = self.eatKw(.virtual);
        return .{ .virtual = e };
    }

    fn parseSequenceOptions(self: *Parser) Error!?[]const u8 {
        if (!self.at(.lparen)) return null;
        const open = self.advance();
        var depth: usize = 1;
        var i = self.pos;
        while (i < self.tokens.len) : (i += 1) {
            switch (self.tokens[i].kind) {
                .lparen => depth += 1,
                .rparen => {
                    depth -= 1;
                    if (depth == 0) break;
                },
                .eof => return self.fail(.unexpected_eof, "')'"),
                else => {},
            }
        }
        const close = self.tokens[i];
        const raw = try self.dupe(self.source[open.span.end()..close.span.start]);
        self.pos = i + 1;
        return raw;
    }

    fn parseColumnDef(self: *Parser) Error!ast.ColumnDef {
        const name = try self.parseName();
        var def: ast.ColumnDef = .{ .span = name.span, .name = name, .type_name = null };
        const ty = try self.parseTypeName(false);
        if (ty.names.len > 0) def.type_name = ty;
        var constraints: SmallVector(ast.ColumnConstraint, 2) = .{};
        while (true) {
            var cname: ?Name = null;
            if (self.eatKw(.constraint)) {
                cname = try self.parseNameLoose();
            }
            const kw = self.curKw() orelse break;
            switch (kw) {
                .primary,
                .not,
                .null,
                .unique,
                .check,
                .default,
                .references,
                .collate,
                .generated,
                => try constraints.append(self.arena, try self.parseColumnConstraint(cname)),
                else => {
                    if (cname != null) return self.fail(.unexpected_token, "column constraint");
                    break;
                },
            }
        }
        def.constraints = constraints;
        return def;
    }

    fn atTableConstraintStart(self: *const Parser) bool {
        const kw = self.curKw() orelse return false;
        return switch (kw) {
            .primary => self.peekKw(1) == .key,
            .foreign => self.peekKw(1) == .key,
            .unique => self.peek(1).kind == .lparen,
            .check => self.peek(1).kind == .lparen,
            .constraint => {
                // CONSTRAINT name <constraint keyword>
                const k2 = self.peekKw(2) orelse return false;
                return switch (k2) {
                    .primary, .unique, .check, .foreign, .not => true,
                    else => false,
                };
            },
            else => false,
        };
    }

    fn parseTableConstraint(self: *Parser) Error!ast.TableConstraint {
        const start = self.cur();
        var c: ast.TableConstraint = .{ .span = start.span, .kind = undefined };
        if (self.eatKw(.constraint)) {
            c.name = try self.parseNameLoose();
        }
        if (self.eatKw(.primary)) {
            _ = try self.expectKw(.key, "KEY");
            _ = try self.expect(.lparen, "'('");
            const cols = try self.parseIndexedColumnList();
            _ = try self.expect(.rparen, "')'");
            var key: ast.TableConstraint.Key = .{ .columns = cols };
            if (self.eatKw(.on)) {
                _ = try self.expectKw(.conflict, "CONFLICT");
                key.conflict = try self.parseConflictAlgo() orelse
                    return self.fail(.unexpected_token, "conflict algorithm");
            }
            c.kind = .{ .primary_key = key };
        } else if (self.eatKw(.unique)) {
            _ = try self.expect(.lparen, "'('");
            const cols = try self.parseIndexedColumnList();
            _ = try self.expect(.rparen, "')'");
            var key: ast.TableConstraint.Key = .{ .columns = cols };
            if (self.eatKw(.on)) {
                _ = try self.expectKw(.conflict, "CONFLICT");
                key.conflict = try self.parseConflictAlgo() orelse
                    return self.fail(.unexpected_token, "conflict algorithm");
            }
            c.kind = .{ .unique = key };
        } else if (self.eatKw(.check)) {
            _ = try self.expect(.lparen, "'('");
            const e = try self.parseExpr();
            _ = try self.expect(.rparen, "')'");
            c.kind = .{ .check = e };
        } else if (self.eatKw(.foreign)) {
            _ = try self.expectKw(.key, "KEY");
            _ = try self.expect(.lparen, "'('");
            const cols = try self.parseNameList(2);
            _ = try self.expect(.rparen, "')'");
            _ = try self.expectKw(.references, "REFERENCES");
            const fk = try self.parseForeignKeyRest(start.span);
            c.kind = .{ .foreign_key = .{ .columns = cols, .fk = fk } };
        } else {
            return self.fail(.unexpected_token, "table constraint");
        }
        return c;
    }

    fn parseCreateTable(self: *Parser, temp: bool) Error!Statement {
        const start = try self.expectKw(.table, "TABLE");
        var ct: ast.CreateTable = .{
            .span = start.span,
            .temp = temp,
            .if_not_exists = false,
            .name = undefined,
        };
        if (self.eatKw(.if_)) {
            _ = try self.expectKw(.not, "NOT");
            _ = try self.expectKw(.exists, "EXISTS");
            ct.if_not_exists = true;
        }
        ct.name = try self.parseQualifiedName();
        if (self.at(.lparen)) {
            // Column list, or column names for AS SELECT.
            const save = self.pos;
            if (try self.tryParseAsColumns(&ct)) {
                return .{ .span = start.span, .kind = .{ .create_table = ct } };
            }
            self.pos = save;
            _ = self.advance(); // (
            var columns: SmallVector(ast.ColumnDef, 8) = .{};
            var constraints: SmallVector(ast.TableConstraint, 2) = .{};
            while (true) {
                if (self.atTableConstraintStart()) {
                    try constraints.append(self.arena, try self.parseTableConstraint());
                } else {
                    try columns.append(self.arena, try self.parseColumnDef());
                }
                if (!self.eat(.comma)) break;
            }
            _ = try self.expect(.rparen, "')'");
            ct.columns = columns;
            ct.constraints = constraints;
            try self.parseTableOptions(&ct);
            return .{ .span = start.span, .kind = .{ .create_table = ct } };
        }
        if (self.eatKw(.as)) {
            ct.as_query = try self.parseQuery();
            return .{ .span = start.span, .kind = .{ .create_table = ct } };
        }
        return self.fail(.unexpected_token, "'(' or AS");
    }

    fn tryParseAsColumns(self: *Parser, ct: *ast.CreateTable) Error!bool {
        // Speculative: '(' name [, name...] ')' AS query.
        const save = self.pos;
        const save_diag = self.diag;
        _ = self.advance(); // (
        var names: SmallVector(Name, 4) = .{};
        var ok = true;
        while (true) {
            const name = self.parseNameLoose() catch |err| switch (err) {
                error.OutOfMemory => return err,
                error.ParseError => {
                    ok = false;
                    break;
                },
            };
            names.append(self.arena, name) catch |err| return err;
            if (!self.eat(.comma)) break;
        }
        if (ok and self.eat(.rparen) and self.atKw(.as)) {
            _ = self.advance();
            ct.as_columns = names;
            ct.as_query = try self.parseQuery();
            return true;
        }
        self.pos = save;
        self.diag = save_diag;
        return false;
    }

    fn parseTableOptions(self: *Parser, ct: *ast.CreateTable) Error!void {
        while (true) {
            if (self.eatKw(.without)) {
                _ = try self.expectKw(.rowid, "ROWID");
                ct.without_rowid = true;
            } else if (self.eatKw(.strict)) {
                ct.strict = true;
            } else if (self.eatKw(.on)) {
                _ = try self.expectKw(.commit, "COMMIT");
                if (self.eatKw(.preserve)) {
                    _ = try self.expectKw(.rows, "ROWS");
                    ct.on_commit = .preserve_rows;
                } else if (self.eatKw(.delete)) {
                    _ = try self.expectKw(.rows, "ROWS");
                    ct.on_commit = .delete_rows;
                } else if (self.eatKw(.drop)) {
                    ct.on_commit = .drop;
                } else {
                    return self.fail(.unexpected_token, "PRESERVE ROWS, DELETE ROWS, or DROP");
                }
            } else if (self.cur().kind == .word and std.ascii.eqlIgnoreCase(self.cur().text, "tablespace")) {
                _ = self.advance();
                ct.tablespace = try self.parseNameLoose();
            } else {
                break;
            }
            _ = self.eat(.comma);
        }
    }

    fn parseCreateIndex(self: *Parser, unique: bool) Error!Statement {
        const start = try self.expectKw(.index, "INDEX");
        var ci: ast.CreateIndex = .{
            .span = start.span,
            .unique = unique,
            .if_not_exists = false,
            .name = null,
            .table = undefined,
            .columns = .{},
        };
        if (self.eatKw(.if_)) {
            _ = try self.expectKw(.not, "NOT");
            _ = try self.expectKw(.exists, "EXISTS");
            ci.if_not_exists = true;
        }
        if (!self.atKw(.on)) {
            ci.name = try self.parseQualifiedName();
        }
        _ = try self.expectKw(.on, "ON");
        ci.table = try self.parseQualifiedName();
        if (self.eatKw(.using)) {
            ci.method = try self.parseNameLoose();
        }
        _ = try self.expect(.lparen, "'('");
        ci.columns = try self.parseIndexedColumnList();
        _ = try self.expect(.rparen, "')'");
        if (self.eatKw(.include)) {
            _ = try self.expect(.lparen, "'('");
            ci.include = try self.parseNameList(2);
            _ = try self.expect(.rparen, "')'");
        }
        if (self.eatKw(.where)) {
            ci.where = try self.parseExpr();
        }
        return .{ .span = start.span, .kind = .{ .create_index = ci } };
    }

    fn parseCreateView(self: *Parser, temp: bool) Error!Statement {
        const start = try self.expectKw(.view, "VIEW");
        var cv: ast.CreateView = .{
            .span = start.span,
            .temp = temp,
            .if_not_exists = false,
            .name = undefined,
            .query = undefined,
        };
        if (self.eatKw(.if_)) {
            _ = try self.expectKw(.not, "NOT");
            _ = try self.expectKw(.exists, "EXISTS");
            cv.if_not_exists = true;
        }
        cv.name = try self.parseQualifiedName();
        if (self.eat(.lparen)) {
            cv.columns = try self.parseNameList(4);
            _ = try self.expect(.rparen, "')'");
        }
        _ = try self.expectKw(.as, "AS");
        cv.query = try self.parseQuery();
        return .{ .span = start.span, .kind = .{ .create_view = cv } };
    }

    fn parseCreateTrigger(self: *Parser, temp: bool) Error!Statement {
        const start = try self.expectKw(.trigger, "TRIGGER");
        var ct: ast.CreateTrigger = .{
            .span = start.span,
            .temp = temp,
            .if_not_exists = false,
            .name = undefined,
            .timing = undefined,
            .events = .{},
            .table = undefined,
            .body = undefined,
        };
        if (self.eatKw(.if_)) {
            _ = try self.expectKw(.not, "NOT");
            _ = try self.expectKw(.exists, "EXISTS");
            ct.if_not_exists = true;
        }
        ct.name = try self.parseQualifiedName();
        if (self.eatKw(.before)) {
            ct.timing = .before;
        } else if (self.eatKw(.after)) {
            ct.timing = .after;
        } else if (self.eatKw(.instead)) {
            _ = try self.expectKw(.of, "OF");
            ct.timing = .instead_of;
        } else {
            return self.fail(.unexpected_token, "BEFORE, AFTER, or INSTEAD OF");
        }
        var events: SmallVector(ast.CreateTrigger.Event, 2) = .{};
        while (true) {
            if (self.eatKw(.insert)) {
                try events.append(self.arena, .insert);
            } else if (self.eatKw(.delete)) {
                try events.append(self.arena, .delete);
            } else if (self.eatKw(.update)) {
                var cols: SmallVector(Name, 2) = .{};
                if (self.eatKw(.of)) cols = try self.parseNameList(2);
                try events.append(self.arena, .{ .update = cols });
            } else {
                return self.fail(.unexpected_token, "INSERT, UPDATE, or DELETE");
            }
            if (!self.eatKw(.or_)) break;
        }
        ct.events = events;
        _ = try self.expectKw(.on, "ON");
        ct.table = try self.parseQualifiedName();
        if (self.eatKw(.for_)) {
            _ = try self.expectKw(.each, "EACH");
            if (self.eatKw(.row)) {
                ct.for_each = .row;
            } else if (self.eatKw(.statement)) {
                ct.for_each = .statement;
            } else {
                return self.fail(.unexpected_token, "ROW or STATEMENT");
            }
        }
        if (self.eatKw(.when)) {
            ct.when = try self.parseExpr();
        }
        if (self.eatKw(.execute)) {
            var procedure = false;
            if (self.eatKw(.function)) {
                procedure = false;
            } else if (self.eatKw(.procedure)) {
                procedure = true;
            } else {
                return self.fail(.unexpected_token, "FUNCTION or PROCEDURE");
            }
            const fname = try self.parseQualifiedName();
            _ = try self.expect(.lparen, "'('");
            var args: SmallVector(*Expr, 2) = .{};
            if (!self.at(.rparen)) {
                while (true) {
                    try args.append(self.arena, try self.parseExpr());
                    if (!self.eat(.comma)) break;
                }
            }
            _ = try self.expect(.rparen, "')'");
            ct.body = .{ .execute = .{
                .procedure = procedure,
                .name = fname,
                .args = args,
            } };
        } else {
            _ = try self.expectKw(.begin, "BEGIN");
            var stmts: std.ArrayList(Statement) = .empty;
            while (!self.atKw(.end)) {
                while (self.eat(.semicolon)) {}
                if (self.atKw(.end)) break;
                if (self.atEof()) return self.fail(.unexpected_eof, "END");
                try stmts.append(self.arena, try self.parseStatement());
                if (!self.at(.semicolon) and !self.atKw(.end)) {
                    return self.fail(.unexpected_token, "';' or END");
                }
            }
            _ = try self.expectKw(.end, "END");
            ct.body = .{ .statements = try self.finishList(Statement, &stmts) };
        }
        return .{ .span = start.span, .kind = .{ .create_trigger = ct } };
    }

    fn parseCreate(self: *Parser) Error!Statement {
        _ = try self.expectKw(.create, "CREATE");
        _ = self.eatKw(.global) or self.eatKw(.local);
        var temp = false;
        if (self.eatKw(.temp) or self.eatKw(.temporary)) temp = true;
        if (self.atKw(.table)) return try self.parseCreateTable(temp);
        if (self.atKw(.view)) return try self.parseCreateView(temp);
        if (self.atKw(.trigger)) return try self.parseCreateTrigger(temp);
        const unique = self.eatKw(.unique);
        if (self.atKw(.index)) return try self.parseCreateIndex(unique);
        return self.fail(.unexpected_token, "TABLE, INDEX, VIEW, or TRIGGER");
    }

    fn parseDrop(self: *Parser) Error!Statement {
        const start = try self.expectKw(.drop, "DROP");
        var kind: @FieldType(ast.Drop, "kind") = undefined;
        if (self.eatKw(.table)) {
            kind = .table;
        } else if (self.eatKw(.index)) {
            kind = .index;
        } else if (self.eatKw(.view)) {
            kind = .view;
        } else if (self.eatKw(.trigger)) {
            kind = .trigger;
        } else {
            return self.fail(.unexpected_token, "TABLE, INDEX, VIEW, or TRIGGER");
        }
        var if_exists = false;
        if (self.eatKw(.if_)) {
            _ = try self.expectKw(.exists, "EXISTS");
            if_exists = true;
        }
        var names: SmallVector(QualifiedName, 2) = .{};
        while (true) {
            try names.append(self.arena, try self.parseQualifiedName());
            if (!self.eat(.comma)) break;
        }
        var on_table: ?QualifiedName = null;
        if (kind == .trigger and self.eatKw(.on)) {
            on_table = try self.parseQualifiedName();
        }
        var behavior: @FieldType(ast.Drop, "behavior") = null;
        if (self.eatKw(.cascade)) {
            behavior = .cascade;
        } else if (self.eatKw(.restrict)) {
            behavior = .restrict;
        }
        return .{
            .span = start.span,
            .kind = .{ .drop = .{
                .span = start.span,
                .kind = kind,
                .if_exists = if_exists,
                .names = names,
                .on_table = on_table,
                .behavior = behavior,
            } },
        };
    }

    fn parseAlterTable(self: *Parser) Error!Statement {
        const start = try self.expectKw(.alter, "ALTER");
        _ = try self.expectKw(.table, "TABLE");
        var if_exists = false;
        if (self.eatKw(.if_)) {
            _ = try self.expectKw(.exists, "EXISTS");
            if_exists = true;
        }
        const name = try self.parseQualifiedName();
        var actions: SmallVector(ast.AlterTable.Action, 1) = .{};
        while (true) {
            try actions.append(self.arena, try self.parseAlterAction());
            if (!self.eat(.comma)) break;
        }
        return .{
            .span = start.span,
            .kind = .{ .alter_table = .{
                .span = start.span,
                .if_exists = if_exists,
                .name = name,
                .actions = actions,
            } },
        };
    }

    fn parseAlterAction(self: *Parser) Error!ast.AlterTable.Action {
        if (self.eatKw(.add)) {
            if (self.atTableConstraintStart()) {
                return .{ .add_constraint = try self.parseTableConstraint() };
            }
            _ = self.eatKw(.column);
            var if_not_exists = false;
            if (self.eatKw(.if_)) {
                _ = try self.expectKw(.not, "NOT");
                _ = try self.expectKw(.exists, "EXISTS");
                if_not_exists = true;
            }
            const col = try self.parseColumnDef();
            return .{ .add_column = .{ .if_not_exists = if_not_exists, .column = col } };
        }
        if (self.eatKw(.drop)) {
            if (self.eatKw(.constraint)) {
                var if_exists = false;
                if (self.eatKw(.if_)) {
                    _ = try self.expectKw(.exists, "EXISTS");
                    if_exists = true;
                }
                const cname = try self.parseName();
                var behavior: @FieldType(ast.AlterTable.DropConstraint, "behavior") = null;
                if (self.eatKw(.cascade)) {
                    behavior = .cascade;
                } else if (self.eatKw(.restrict)) {
                    behavior = .restrict;
                }
                return .{ .drop_constraint = .{ .if_exists = if_exists, .name = cname, .behavior = behavior } };
            }
            _ = self.eatKw(.column);
            var if_exists = false;
            if (self.eatKw(.if_)) {
                _ = try self.expectKw(.exists, "EXISTS");
                if_exists = true;
            }
            const cname = try self.parseName();
            var behavior: @FieldType(ast.AlterTable.DropColumn, "behavior") = null;
            if (self.eatKw(.cascade)) {
                behavior = .cascade;
            } else if (self.eatKw(.restrict)) {
                behavior = .restrict;
            }
            return .{ .drop_column = .{ .if_exists = if_exists, .name = cname, .behavior = behavior } };
        }
        if (self.eatKw(.rename)) {
            if (self.eatKw(.to)) {
                return .{ .rename_to = try self.parseName() };
            }
            _ = self.eatKw(.column);
            const from = try self.parseName();
            _ = try self.expectKw(.to, "TO");
            const to = try self.parseName();
            return .{ .rename_column = .{ .from = from, .to = to } };
        }
        if (self.eatKw(.alter)) {
            _ = self.eatKw(.column);
            const cname = try self.parseName();
            if (self.eatKw(.set)) {
                if (self.eatKw(.data)) {
                    _ = try self.expectKw(.type, "TYPE");
                    const ty = try self.parseTypeName(true);
                    var using: ?*Expr = null;
                    if (self.eatKw(.using)) using = try self.parseExpr();
                    return .{ .alter_column = .{ .name = cname, .action = .{ .set_type = .{ .type_name = ty, .using = using } } } };
                }
                if (self.eatKw(.default)) {
                    return .{ .alter_column = .{ .name = cname, .action = .{ .set_default = try self.parseExpr() } } };
                }
                if (self.eatKw(.not)) {
                    _ = try self.expectKw(.null, "NULL");
                    return .{ .alter_column = .{ .name = cname, .action = .set_not_null } };
                }
                return self.fail(.unexpected_token, "DATA TYPE, DEFAULT, or NOT NULL");
            }
            if (self.eatKw(.drop)) {
                if (self.eatKw(.default)) {
                    return .{ .alter_column = .{ .name = cname, .action = .drop_default } };
                }
                if (self.eatKw(.not)) {
                    _ = try self.expectKw(.null, "NULL");
                    return .{ .alter_column = .{ .name = cname, .action = .drop_not_null } };
                }
                return self.fail(.unexpected_token, "DEFAULT or NOT NULL");
            }
            if (self.eatKw(.type)) {
                const ty = try self.parseTypeName(true);
                var using: ?*Expr = null;
                if (self.eatKw(.using)) using = try self.parseExpr();
                return .{ .alter_column = .{ .name = cname, .action = .{ .set_type = .{ .type_name = ty, .using = using } } } };
            }
            return self.fail(.unexpected_token, "SET, DROP, or TYPE");
        }
        return self.fail(.unexpected_token, "ADD, DROP, RENAME, or ALTER");
    }

    // -- transactions and misc statements -----------------------------------

    fn parseBegin(self: *Parser) Error!Statement {
        const start = try self.expectKw(.begin, "BEGIN");
        var begin: ast.Begin = .{ .span = start.span };
        if (self.eatKw(.deferred)) {
            begin.mode = .deferred;
        } else if (self.eatKw(.immediate)) {
            begin.mode = .immediate;
        } else if (self.eatKw(.exclusive)) {
            begin.mode = .exclusive;
        }
        _ = self.eatKw(.transaction) or self.eatKw(.work);
        // PostgreSQL transaction modes.
        while (true) {
            if (self.eatKw(.isolation)) {
                _ = try self.expectKw(.level, "LEVEL");
                if (self.eatKw(.read)) {
                    if (self.eatKw(.uncommitted)) {
                        begin.isolation = .read_uncommitted;
                    } else {
                        _ = try self.expectKw(.committed, "COMMITTED");
                        begin.isolation = .read_committed;
                    }
                } else if (self.eatKw(.repeatable)) {
                    _ = try self.expectKw(.read, "READ");
                    begin.isolation = .repeatable_read;
                } else if (self.eatKw(.serializable)) {
                    begin.isolation = .serializable;
                } else {
                    return self.fail(.unexpected_token, "isolation level");
                }
            } else if (self.eatKw(.read)) {
                if (self.eatKw(.only)) {
                    begin.access = .read_only;
                } else if (self.eatKw(.write)) {
                    begin.access = .read_write;
                } else {
                    return self.fail(.unexpected_token, "ONLY or WRITE");
                }
            } else if (self.eatKw(.not)) {
                _ = try self.expectKw(.deferrable, "DEFERRABLE");
                begin.deferrable = false;
            } else if (self.eatKw(.deferrable)) {
                begin.deferrable = true;
            } else {
                break;
            }
            // Modes may be comma-separated or space-separated.
            _ = self.eat(.comma);
        }
        return .{ .span = start.span, .kind = .{ .begin = begin } };
    }

    fn parseCommit(self: *Parser) Error!Statement {
        const start = self.advance(); // COMMIT or END
        _ = self.eatKw(.transaction) or self.eatKw(.work);
        var chain = false;
        if (self.eatKw(.and_)) {
            if (self.eatKw(.no)) {
                _ = try self.expectKw(.chain, "CHAIN");
                chain = false;
            } else {
                _ = try self.expectKw(.chain, "CHAIN");
                chain = true;
            }
        }
        return .{ .span = start.span, .kind = .{ .commit = .{ .span = start.span, .chain = chain } } };
    }

    fn parseRollback(self: *Parser) Error!Statement {
        const start = try self.expectKw(.rollback, "ROLLBACK");
        _ = self.eatKw(.transaction) or self.eatKw(.work);
        var rb: ast.Rollback = .{ .span = start.span };
        if (self.eatKw(.to)) {
            _ = self.eatKw(.savepoint);
            rb.to_savepoint = try self.parseName();
        }
        if (self.eatKw(.and_)) {
            if (self.eatKw(.no)) {
                _ = try self.expectKw(.chain, "CHAIN");
                rb.chain = false;
            } else {
                _ = try self.expectKw(.chain, "CHAIN");
                rb.chain = true;
            }
        }
        return .{ .span = start.span, .kind = .{ .rollback = rb } };
    }

    fn parseExplain(self: *Parser) Error!Statement {
        const start = try self.expectKw(.explain, "EXPLAIN");
        var ex: ast.Explain = .{ .span = start.span, .statement = undefined };
        if (self.eatKw(.query)) {
            _ = try self.expectKw(.plan, "PLAN");
            ex.query_plan = true;
        }
        if (self.eatKw(.analyze)) ex.analyze = true;
        if (self.eat(.lparen)) {
            var options: SmallVector(ast.Explain.Option, 2) = .{};
            while (true) {
                const name = try self.parseNameLoose();
                var value: ?[]const u8 = null;
                const t = self.cur();
                if (t.kind == .word or t.kind == .number) {
                    value = try self.dupe(t.text);
                    _ = self.advance();
                }
                try options.append(self.arena, .{ .name = name, .value = value });
                if (!self.eat(.comma)) break;
            }
            _ = try self.expect(.rparen, "')'");
            ex.options = options;
        }
        const inner = try self.parseStatement();
        ex.statement = try self.create(Statement, inner);
        return .{ .span = start.span, .kind = .{ .explain = ex } };
    }

    fn parsePragma(self: *Parser) Error!Statement {
        const start = try self.expectKw(.pragma, "PRAGMA");
        const first = try self.parseNameLoose();
        var schema: ?Name = null;
        var name = first;
        if (self.eat(.dot)) {
            schema = first;
            name = try self.parseNameLoose();
        }
        var arg: ast.Pragma.Arg = .none;
        if (self.eat(.eq)) {
            arg = .{ .eq = try self.parsePragmaValue() };
        } else if (self.eat(.lparen)) {
            const e = try self.parsePragmaValue();
            _ = try self.expect(.rparen, "')'");
            arg = .{ .paren = e };
        }
        return .{
            .span = start.span,
            .kind = .{ .pragma = .{ .span = start.span, .schema = schema, .name = name, .arg = arg } },
        };
    }

    /// PRAGMA values include bare words such as ON and WAL, which
    /// are not expression primaries. Accept a loose name as a
    /// column expression; anything else goes through the expression
    /// grammar.
    fn parsePragmaValue(self: *Parser) Error!*Expr {
        switch (self.cur().kind) {
            .word, .quoted_ident, .backtick_ident => {
                const qn = try self.parseQualifiedNameLoose();
                return try self.makeExpr(qn.span, .{ .column = qn });
            },
            else => return try self.parseExpr(),
        }
    }

    fn parseVacuum(self: *Parser) Error!Statement {
        const start = try self.expectKw(.vacuum, "VACUUM");
        var vac: Statement.Vacuum = .{ .schema = null, .into = null };
        if (self.atLooseNameStart() and !self.atKw(.into)) {
            vac.schema = try self.parseNameLoose();
        }
        if (self.eatKw(.into)) {
            const t = try self.expect(.string, "string literal");
            vac.into = try self.decodeString(t);
        }
        return .{ .span = start.span, .kind = .{ .vacuum = vac } };
    }

    fn parseAttach(self: *Parser) Error!Statement {
        const start = try self.expectKw(.attach, "ATTACH");
        _ = self.eatKw(.database);
        const e = try self.parseExpr();
        _ = try self.expectKw(.as, "AS");
        const name = try self.parseNameLoose();
        var key: ?*Expr = null;
        if (self.eatKw(.key)) key = try self.parseExpr();
        return .{
            .span = start.span,
            .kind = .{ .attach = .{ .expr = e, .name = name, .key = key } },
        };
    }

    // -- statement dispatch --------------------------------------------------

    /// Statement handlers dispatched by leading keyword.
    const StatementHandler = *const fn (*Parser, ?ast.With) Error!Statement;

    const statement_handlers = blk: {
        var table: [@typeInfo(Keyword).@"enum".field_names.len]?StatementHandler = @splat(null);
        const entries = .{
            .{ .select, &stmtQuery },      .{ .values, &stmtQuery },
            .{ .insert, &stmtInsert },     .{ .replace, &stmtReplace },
            .{ .update, &stmtUpdate },     .{ .delete, &stmtDelete },
            .{ .create, &stmtCreate },     .{ .drop, &stmtDrop },
            .{ .alter, &stmtAlter },       .{ .begin, &stmtBegin },
            .{ .commit, &stmtCommit },     .{ .end, &stmtCommit },
            .{ .rollback, &stmtRollback }, .{ .savepoint, &stmtSavepoint },
            .{ .release, &stmtRelease },   .{ .explain, &stmtExplain },
            .{ .pragma, &stmtPragma },     .{ .vacuum, &stmtVacuum },
            .{ .analyze, &stmtAnalyze },   .{ .reindex, &stmtReindex },
            .{ .attach, &stmtAttach },     .{ .detach, &stmtDetach },
        };
        for (entries) |entry| {
            table[@backingInt(@field(Keyword, @tagName(entry[0])))] = entry[1];
        }
        break :blk table;
    };

    fn stmtQuery(self: *Parser, with: ?ast.With) Error!Statement {
        const q = if (with) |w| try self.parseQueryWith(w) else try self.parseQuery();
        return .{ .span = q.span, .kind = .{ .query = q } };
    }

    fn stmtInsert(self: *Parser, with: ?ast.With) Error!Statement {
        return try self.parseInsert(with, false);
    }

    fn stmtReplace(self: *Parser, with: ?ast.With) Error!Statement {
        return try self.parseInsert(with, true);
    }

    fn stmtUpdate(self: *Parser, with: ?ast.With) Error!Statement {
        return try self.parseUpdate(with);
    }

    fn stmtDelete(self: *Parser, with: ?ast.With) Error!Statement {
        return try self.parseDelete(with);
    }

    fn stmtCreate(self: *Parser, _: ?ast.With) Error!Statement {
        return try self.parseCreate();
    }

    fn stmtDrop(self: *Parser, _: ?ast.With) Error!Statement {
        return try self.parseDrop();
    }

    fn stmtAlter(self: *Parser, _: ?ast.With) Error!Statement {
        return try self.parseAlterTable();
    }

    fn stmtBegin(self: *Parser, _: ?ast.With) Error!Statement {
        return try self.parseBegin();
    }

    fn stmtCommit(self: *Parser, _: ?ast.With) Error!Statement {
        return try self.parseCommit();
    }

    fn stmtRollback(self: *Parser, _: ?ast.With) Error!Statement {
        return try self.parseRollback();
    }

    fn stmtSavepoint(self: *Parser, _: ?ast.With) Error!Statement {
        const start = self.advance();
        return .{ .span = start.span, .kind = .{ .savepoint = try self.parseName() } };
    }

    fn stmtRelease(self: *Parser, _: ?ast.With) Error!Statement {
        const start = self.advance();
        _ = self.eatKw(.savepoint);
        return .{ .span = start.span, .kind = .{ .release = try self.parseName() } };
    }

    fn stmtExplain(self: *Parser, _: ?ast.With) Error!Statement {
        return try self.parseExplain();
    }

    fn stmtPragma(self: *Parser, _: ?ast.With) Error!Statement {
        return try self.parsePragma();
    }

    fn stmtVacuum(self: *Parser, _: ?ast.With) Error!Statement {
        return try self.parseVacuum();
    }

    fn stmtAnalyze(self: *Parser, _: ?ast.With) Error!Statement {
        const start = self.advance();
        var name: ?QualifiedName = null;
        if (self.atNameStart()) name = try self.parseQualifiedName();
        return .{ .span = start.span, .kind = .{ .analyze = .{ .name = name } } };
    }

    fn stmtReindex(self: *Parser, _: ?ast.With) Error!Statement {
        const start = self.advance();
        var name: ?QualifiedName = null;
        if (self.atNameStart()) name = try self.parseQualifiedName();
        return .{ .span = start.span, .kind = .{ .reindex = .{ .name = name } } };
    }

    fn stmtAttach(self: *Parser, _: ?ast.With) Error!Statement {
        return try self.parseAttach();
    }

    fn stmtDetach(self: *Parser, _: ?ast.With) Error!Statement {
        const start = self.advance();
        _ = self.eatKw(.database);
        return .{ .span = start.span, .kind = .{ .detach = try self.parseNameLoose() } };
    }

    pub fn parseStatement(self: *Parser) Error!Statement {
        try self.enter();
        defer self.leave();
        if (self.at(.invalid)) return self.fail(.unexpected_token, "");
        if (self.atKw(.with)) {
            const with = try self.parseWith();
            // After WITH, only DML and query handlers are valid.
            if (self.curKw()) |kw| {
                switch (kw) {
                    .insert, .replace, .update, .delete => {
                        return try statement_handlers[@backingInt(kw)].?(self, with);
                    },
                    else => {},
                }
            }
            return try stmtQuery(self, with);
        }
        if (self.at(.lparen)) return try stmtQuery(self, null);
        const kw = self.curKw() orelse return self.fail(.expected_statement, "");
        const handler = statement_handlers[@backingInt(kw)] orelse
            return self.fail(.expected_statement, "");
        return try handler(self, null);
    }

    /// Parse all statements in the input. Empty statements (stray
    /// semicolons) are skipped.
    pub fn parseStatements(self: *Parser) Error![]Statement {
        var stmts: std.ArrayList(Statement) = .empty;
        while (true) {
            while (self.eat(.semicolon)) {}
            if (self.atEof()) break;
            try stmts.append(self.arena, try self.parseStatement());
            if (!self.at(.semicolon) and !self.atEof()) {
                return self.fail(.unexpected_token, "';' or end of input");
            }
        }
        return try self.finishList(Statement, &stmts);
    }
};
