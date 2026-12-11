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

// -- frame-machine entry points -----------------------
// The special forms parse on the frame machine
// (machine.zig), like the rest of expression
// parsing: nesting spends heap frames, not
// call-stack frames.

pub fn parseCase(self: anytype) Error!*Expr {
    const target = self.frames.len;
    try self.pushFrame(.{ .case_ = .{} });
    try self.runMachine(target);
    return self.res_expr.?;
}

pub fn parseCast(self: anytype) Error!*Expr {
    const target = self.frames.len;
    try self.pushFrame(.{ .cast = .{} });
    try self.runMachine(target);
    return self.res_expr.?;
}

pub fn parseExtract(self: anytype) Error!*Expr {
    const target = self.frames.len;
    try self.pushFrame(.{ .extract = .{} });
    try self.runMachine(target);
    return self.res_expr.?;
}

pub fn parseSubstring(self: anytype) Error!*Expr {
    const target = self.frames.len;
    try self.pushFrame(.{ .substring = .{} });
    try self.runMachine(target);
    return self.res_expr.?;
}

pub fn parseTrim(self: anytype) Error!*Expr {
    const target = self.frames.len;
    try self.pushFrame(.{ .trim = .{} });
    try self.runMachine(target);
    return self.res_expr.?;
}

pub fn parsePosition(self: anytype) Error!*Expr {
    const target = self.frames.len;
    try self.pushFrame(.{ .position = .{} });
    try self.runMachine(target);
    return self.res_expr.?;
}

pub fn parseOverlay(self: anytype) Error!*Expr {
    const target = self.frames.len;
    try self.pushFrame(.{ .overlay = .{} });
    try self.runMachine(target);
    return self.res_expr.?;
}
