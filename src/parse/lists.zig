//! Comma-separated list parsing helpers, generic
//! over the item parser.

const std = @import("std");
const ast = @import("ast");
const lexer = @import("lex");
const errors = @import("diag");
const interner_mod = @import("interner");
const mem = @import("mem");
const parser_mod = @import("parser.zig");
const SmallVector = mem.SmallVector;
const Token = lexer.Token;
const Error = parser_mod.Error;

// -- comma-separated lists ------------------------------------------

/// Parse one or more comma-separated items into a small vector.
pub fn parseCommaList(
    self: anytype,
    comptime T: type,
    comptime N: usize,
    comptime parseFn: anytype,
) Error!SmallVector(T, N) {
    var list: SmallVector(T, N) = .{};
    try self.parseCommaListRest(T, N, parseFn, &list);
    return list;
}

/// Append comma-separated items to `list`, parsing at least one
/// item. Used when earlier items are already parsed and the
/// separating comma has been consumed.
pub fn parseCommaListRest(
    self: anytype,
    comptime T: type,
    comptime N: usize,
    comptime parseFn: anytype,
    list: *SmallVector(T, N),
) Error!void {
    while (true) {
        try list.append(self.arena, try parseFn(self));
        if (!self.eat(.comma)) break;
    }
}

/// Parse a possibly empty comma-separated list up to a closing
/// token, which is consumed and returned with the items. The
/// opening token is already consumed by the caller.
pub fn parseParenCommaList(
    self: anytype,
    comptime T: type,
    comptime N: usize,
    comptime parseFn: anytype,
    close: lexer.Kind,
    close_msg: []const u8,
) Error!struct { items: SmallVector(T, N), close: Token } {
    var list: SmallVector(T, N) = .{};
    if (!self.at(close)) try self.parseCommaListRest(T, N, parseFn, &list);
    return .{ .items = list, .close = try self.expect(close, close_msg) };
}

/// Parse one or more comma-separated items into an owned slice.
pub fn parseCommaListAlloc(
    self: anytype,
    comptime T: type,
    comptime parseFn: anytype,
) Error![]T {
    var list: SmallVector(T, 4) = .{};
    while (true) {
        try list.append(self.arena, try parseFn(self));
        if (!self.eat(.comma)) break;
    }
    return try self.finishList(T, 4, &list);
}
