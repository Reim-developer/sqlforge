//! Regression 207: PostgreSQL operator lexing
//! rescanned the operator prefix for every trailing
//! sign it trimmed.
//!
//! Bug: the trailing +/- rule rescanned the whole
//! prefix looking for a special character on each
//! decrement, so a run like many '<' followed by
//! many '+' cost quadratic time in the run length
//! before the operator-length bound rejected it.
//! Fix: track whether the run contains a special
//! character during the single maximal-munch scan;
//! trailing signs are not special, so that one bit
//! decides the trim for the whole run.

const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

fn expectOperatorTexts(source: []const u8, expected: []const []const u8) !void {
    const alloc = testing.allocator;
    const res = try sqlforge.lex.lexWithOptions(
        alloc,
        source,
        sqlforge.dialect.lexOptionsForMode(.postgres),
    );
    defer alloc.free(res.tokens);
    defer alloc.free(res.line_starts);
    defer alloc.free(res.trivia);
    try testing.expect(res.diag == null);
    // Skip the leading and trailing words and eof.
    const ops = res.tokens[1 .. res.tokens.len - 2];
    try testing.expectEqual(expected.len, ops.len);
    for (expected, ops) |text, tok| {
        try testing.expectEqualStrings(text, tok.text);
    }
}

test "207: trailing sign trim keeps operator boundaries" {
    // No special character: trailing signs separate.
    try expectOperatorTexts("a <+ b", &.{ "<", "+" });
    try expectOperatorTexts("a <++ b", &.{ "<", "+", "+" });
    try expectOperatorTexts("a =+ b", &.{ "=", "+" });
    try expectOperatorTexts("a ==+ b", &.{ "==", "+" });
    try expectOperatorTexts("a +- b", &.{ "+", "-" });
    try expectOperatorTexts("a <- b", &.{ "<", "-" });
    // A special character anywhere keeps one operator.
    try expectOperatorTexts("a ~+ b", &.{"~+"});
    try expectOperatorTexts("a @?+ b", &.{"@?+"});
    try expectOperatorTexts("a %+- b", &.{"%+-"});
    try expectOperatorTexts("a <~+ b", &.{"<~+"});
}

test "207: long sign-trimmed operator run is bounded work" {
    const alloc = testing.allocator;
    // 100 '<' then 400_000 '+': the trim separates
    // every sign, leaving a 100-byte operator that
    // the 63-byte bound rejects. With the prefix
    // rescan this input took quadratic time; the
    // assertion is the rejection itself, reached in
    // one scan plus one trim pass.
    const lt = try alloc.alloc(u8, 100);
    defer alloc.free(lt);
    @memset(lt, '<');
    const plus = try alloc.alloc(u8, 400_000);
    defer alloc.free(plus);
    @memset(plus, '+');
    const source = try std.mem.concat(alloc, u8, &.{
        "SELECT a ",
        lt,
        plus,
        " b FROM t",
    });
    defer alloc.free(source);
    try testing.expectError(
        error.ParseError,
        sqlforge.parse(alloc, source, .postgres),
    );
}
