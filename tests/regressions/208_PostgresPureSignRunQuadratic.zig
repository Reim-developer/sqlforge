//! Regression 208: a pure PostgreSQL sign run
//! rescanned its remainder for every sign token.
//!
//! Bug: lexing a run like many '+' characters
//! scanned the whole run, trimmed it to one sign
//! token, then rescanned the remainder for the next
//! sign, costing quadratic time in the run length.
//! The same held for the trailing signs of a run
//! like '<<<<' followed by many '+'.
//! Fix: the operator scan remembers the end of the
//! trimmed trailing sign run, so each remaining sign
//! emits in constant time. The run holds no "--"
//! pair, because the scan stops before a comment
//! start, so comment boundaries are unchanged.

const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

fn lexPostgres(source: []const u8) !sqlforge.lex.Result {
    return sqlforge.lex.lexWithOptions(
        testing.allocator,
        source,
        sqlforge.dialect.lexOptionsForMode(.postgres),
    );
}

fn freeResult(res: sqlforge.lex.Result) void {
    testing.allocator.free(res.tokens);
    testing.allocator.free(res.line_starts);
    testing.allocator.free(res.trivia);
}

fn expectOperatorTexts(source: []const u8, expected: []const []const u8) !void {
    const res = try lexPostgres(source);
    defer freeResult(res);
    try testing.expect(res.diag == null);
    // Skip the leading and trailing words and eof.
    const ops = res.tokens[1 .. res.tokens.len - 2];
    try testing.expectEqual(expected.len, ops.len);
    for (expected, ops) |text, tok| {
        try testing.expectEqualStrings(text, tok.text);
    }
}

test "208: sign runs keep operator and comment boundaries" {
    try expectOperatorTexts("a ++++ b", &.{ "+", "+", "+", "+" });
    try expectOperatorTexts("a +-+- b", &.{ "+", "-", "+", "-" });
    try expectOperatorTexts("a <<<<++++ b", &.{ "<<<<", "+", "+", "+", "+" });
    try expectOperatorTexts("a ==-+ b", &.{ "==", "-", "+" });
    // A comment start still ends the run: the signs
    // before it are tokens, the rest is a comment.
    const res = try lexPostgres("a ++-- tail\n+ b");
    defer freeResult(res);
    try testing.expect(res.diag == null);
    try testing.expectEqual(@as(usize, 1), res.trivia.len);
    try testing.expectEqualStrings("-- tail", res.trivia[0].text);
    const kinds = [_]sqlforge.lex.Kind{ .word, .plus, .plus, .plus, .word, .eof };
    try testing.expectEqual(kinds.len, res.tokens.len);
    for (kinds, res.tokens) |kind, tok| {
        try testing.expectEqual(kind, tok.kind);
    }
}

test "208: long pure sign run lexes as one token per sign" {
    const alloc = testing.allocator;
    // With the remainder rescan this input cost
    // quadratic time; the assertion is the exact
    // token stream, reached in one scan plus one
    // constant-time emit per sign.
    const count = 60_000;
    const source = try alloc.alloc(u8, count);
    defer alloc.free(source);
    @memset(source, '+');
    const res = try lexPostgres(source);
    defer freeResult(res);
    try testing.expect(res.diag == null);
    try testing.expectEqual(@as(usize, count + 1), res.tokens.len);
    for (res.tokens[0..count], 0..) |tok, i| {
        try testing.expectEqual(sqlforge.lex.Kind.plus, tok.kind);
        try testing.expectEqual(@as(u32, @intCast(i)), tok.span.start);
        try testing.expectEqual(@as(u32, 1), tok.span.len);
    }
    try testing.expectEqual(sqlforge.lex.Kind.eof, res.tokens[count].kind);
}

test "208: long trailing sign run after an operator prefix" {
    const alloc = testing.allocator;
    const count = 60_000;
    const plus = try alloc.alloc(u8, count);
    defer alloc.free(plus);
    @memset(plus, '+');
    const source = try std.mem.concat(alloc, u8, &.{ "a <<<<", plus, " b" });
    defer alloc.free(source);
    const res = try lexPostgres(source);
    defer freeResult(res);
    try testing.expect(res.diag == null);
    // Word, the '<<<<' operator, one token per sign,
    // the trailing word, and eof.
    try testing.expectEqual(@as(usize, count + 4), res.tokens.len);
    try testing.expectEqualStrings("<<<<", res.tokens[1].text);
    for (res.tokens[2 .. 2 + count]) |tok| {
        try testing.expectEqual(sqlforge.lex.Kind.plus, tok.kind);
    }
}
