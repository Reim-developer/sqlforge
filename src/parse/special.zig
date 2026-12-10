//! Special-form expression parsing: CASE, CAST,
//! EXTRACT, SUBSTRING, TRIM, POSITION, OVERLAY,
//! RAISE, and typed literals.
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
        // The message is a string literal; SQLite's
        // parser also accepts a bare identifier and
        // rejects other expressions syntactically.
        const t = self.cur();
        if (t.kind == .string) {
            _ = self.advance();
            try args.append(self.arena, .{ .expr = try self.makeExpr(t.span, .{ .literal = .{ .string = try self.decodeString(t) } }) });
        } else if (t.kind == .word and self.peek(1).kind != .lparen and self.peek(1).kind != .dot) {
            _ = self.advance();
            try args.append(self.arena, .{ .expr = try self.makeExpr(t.span, .{ .literal = .{ .string = try self.dupe(t.text) } }) });
        } else {
            return self.fail(.unexpected_token, "string literal");
        }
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
