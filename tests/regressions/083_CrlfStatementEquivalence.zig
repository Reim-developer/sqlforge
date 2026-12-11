// Regression 083: CRLF and CR forms of a statement
// must parse identically to the LF form, including
// breaks inside multiline strings and block comments.
//
// Bug class: line handling assumed LF, so equivalent
// inputs under other line endings could diverge in
// acceptance or in reported positions.
// Fix: the shared line-break definition drives the
// lexer line index; spans stay byte offsets.
const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

test "regression 083: CRLF and CR statements equal LF form" {
    const lf = "SELECT a, c /* x\ny */\nFROM t WHERE c > 1";
    const crlf = "SELECT a, c /* x\r\ny */\r\nFROM t WHERE c > 1";
    const cr = "SELECT a, c /* x\ry */\rFROM t WHERE c > 1";
    var base = try sqlforge.parseOne(testing.allocator, lf, .sqlite);
    defer base.deinit();
    for ([_][]const u8{ crlf, cr }) |src| {
        var other = try sqlforge.parseOne(testing.allocator, src, .sqlite);
        defer other.deinit();
        try testing.expect(base.eqlStatement(&base.statements[0], &other, &other.statements[0]));
    }
}

test "regression 083: multiline strings parse under every break form" {
    // The string values differ by break bytes, so the
    // statements are not structurally equal; each form
    // must still parse and round-trip.
    for ([_][]const u8{
        "SELECT 'a\nb' FROM t",
        "SELECT 'a\r\nb' FROM t",
        "SELECT 'a\rb' FROM t",
    }) |src| {
        var parsed = try sqlforge.parseOne(testing.allocator, src, .sqlite);
        defer parsed.deinit();
        const printed = try parsed.printStatementsAlloc(testing.allocator);
        defer testing.allocator.free(printed);
        var reparsed = try sqlforge.parseOne(testing.allocator, printed, .sqlite);
        defer reparsed.deinit();
        try testing.expect(parsed.eqlStatement(&parsed.statements[0], &reparsed, &reparsed.statements[0]));
    }
}

test "regression 083: line index counts CRLF as one break" {
    var parsed = try sqlforge.parseOne(testing.allocator, "SELECT a\r\nFROM t", .sqlite);
    defer parsed.deinit();
    try testing.expectEqualSlices(u32, &.{ 0, 10 }, parsed.line_starts);
    try testing.expectEqual(sqlforge.span.LineCol{ .line = 2, .col = 1 }, parsed.lineCol(10));
}
