// Regression 084: comments were discarded by the
// lexer, so no round-trip could preserve them.
//
// Bug: skipSpaceAndComments dropped every comment;
// the token stream carried no trivia and printing
// lost all comments.
// Failing behavior: parsing
// "-- lead\nSELECT a /* mid */ FROM t -- trail"
// and printing yielded the statement with no
// comments, and no API exposed them.
// Fix: the lexer records comments as trivia keyed by
// token index with leading/trailing attachment, the
// parse retains them, and the printer can emit them
// at statement boundaries.
const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

const source =
    \\-- lead comment
    \\SELECT a /* mid */ FROM t; -- trail comment
    \\/* own line */ INSERT INTO t VALUES (1);
    \\-- final comment
;

test "regression 084: comments survive a print round-trip" {
    var parsed = try sqlforge.parse(testing.allocator, source, .sqlite);
    defer parsed.deinit();
    try testing.expectEqual(@as(usize, 5), parsed.comments.len);

    const printed = try parsed.printStatementsAllocWithComments(testing.allocator);
    defer testing.allocator.free(printed);
    for ([_][]const u8{ "-- lead comment", "/* mid */", "-- trail comment", "/* own line */", "-- final comment" }) |text| {
        try testing.expect(std.mem.indexOf(u8, printed, text) != null);
    }

    var reparsed = try sqlforge.parse(testing.allocator, printed, .sqlite);
    defer reparsed.deinit();
    try testing.expectEqual(parsed.statements.len, reparsed.statements.len);
    for (parsed.statements, reparsed.statements) |*a, *b| {
        try testing.expect(parsed.eqlStatement(a, &reparsed, b));
    }
    try testing.expectEqual(parsed.comments.len, reparsed.comments.len);

    // Printing is idempotent: the second print equals
    // the first.
    const reprinted = try reparsed.printStatementsAllocWithComments(testing.allocator);
    defer testing.allocator.free(reprinted);
    try testing.expectEqualStrings(printed, reprinted);
}

test "regression 084: trivia attaches by token index" {
    const res = try sqlforge.lexer.lex(testing.allocator, "SELECT a -- after a\nFROM t");
    defer testing.allocator.free(res.tokens);
    defer testing.allocator.free(res.line_starts);
    defer testing.allocator.free(res.trivia);
    var it = res.trailingComments(1);
    const c = it.next().?;
    try testing.expectEqualStrings("-- after a", c.text);
    try testing.expectEqual(sqlforge.CommentKind.line, c.kind);
    try testing.expect(it.next() == null);
}
