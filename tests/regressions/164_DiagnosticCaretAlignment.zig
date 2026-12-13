//! Regression 164: diagnostic carets misaligned
//! after wide, combining, and tab characters.
//!
//! Bug: caret placement counted bytes, so a span
//! after a multi-byte character, a combining mark,
//! or a tab pointed at the wrong column, and a
//! windowed long line lost the span entirely.
//! Failing behavior: the caret row must align by
//! display width - wide code points take two cells,
//! combining marks take none, tabs expand to tab
//! stops - and a long line windows around the span
//! with the carets still under it.
//! Fix: the diagnostic renderer measures display
//! width (src/diagnostic/) and windows long lines
//! around the span.

const std = @import("std");
const sqlforge = @import("sqlforge");
const diagnostic = sqlforge.diagnostic;
const testing = std.testing;

fn renderAlloc(source: []const u8, span: sqlforge.Span) ![]u8 {
    var aw: std.Io.Writer.Allocating = .init(testing.allocator);
    errdefer aw.deinit();
    try diagnostic.render(&aw.writer, source, span, "unexpected token", "unexpected token");
    return aw.toOwnedSlice();
}

test "carets align after wide and combining characters" {
    // Two wide characters and a combining mark
    // precede the span; byte counting would place
    // the carets five columns too far right.
    const source = "SELECT '\u{4e2d}\u{6587}e\u{301}' FORM t";
    const start: u32 = @intCast(std.mem.indexOf(u8, source, "FORM").?);
    const out = try renderAlloc(source, .{ .start = start, .len = 4 });
    defer testing.allocator.free(out);
    var lines = std.mem.splitScalar(u8, out, '\n');
    _ = lines.next();
    _ = lines.next();
    _ = lines.next();
    const shown = lines.next().?;
    const carets = lines.next().?;
    // Display columns before FORM: SELECT(6) space
    // quote wide(2) wide(2) e+combining(1) quote
    // space = 15 cells, plus the 5-cell gutter.
    try testing.expectEqual(@as(usize, 20), std.mem.indexOfScalar(u8, carets, '^').?);
    try testing.expect(std.mem.indexOf(u8, shown, "FORM") != null);
    try testing.expect(std.mem.indexOf(u8, carets, "^^^^ unexpected token") != null);
}

test "carets align after a tab" {
    const source = "SELECT\t\tFORM t";
    const out = try renderAlloc(source, .{ .start = 8, .len = 4 });
    defer testing.allocator.free(out);
    // Tabs expand to the 4-cell stops: SELECT ends
    // at column 6, the tabs reach columns 8 and 12,
    // so FORM starts at display column 12.
    try testing.expect(std.mem.indexOf(u8, out, "1  | SELECT      FORM t\n") != null);
    try testing.expect(std.mem.indexOf(u8, out, "   |             ^^^^ unexpected token\n") != null);
}

test "carets stay under the span on a windowed long line" {
    const source = "SELECT a, a, a, a, a, a, a, a, a, a, a, a, a, a, a, a, a, a, a, a, a, a, a, a, a, a, a, a, a, a, a, a, a, a, a, a, a, a, a, a, a, a, a, a, a, a, a, a, a, a, a, a, a, a, a, a, a, a, a, a, FORM t";
    const start: u32 = @intCast(std.mem.indexOf(u8, source, "FORM").?);
    const out = try renderAlloc(source, .{ .start = start, .len = 4 });
    defer testing.allocator.free(out);
    var lines = std.mem.splitScalar(u8, out, '\n');
    _ = lines.next();
    _ = lines.next();
    _ = lines.next();
    const shown = lines.next().?;
    const carets = lines.next().?;
    try testing.expect(std.mem.indexOf(u8, shown, "...") != null);
    try testing.expectEqual(
        std.mem.indexOf(u8, shown, "FORM").?,
        std.mem.indexOfScalar(u8, carets, '^').?,
    );
}
