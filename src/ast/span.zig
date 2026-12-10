//! Source spans: byte ranges into the SQL source text.

const std = @import("std");

/// A byte range in the source text. `start` is the byte offset of the
/// first byte and `len` is the length in bytes.
pub const Span = struct {
    start: u32,
    len: u32,

    pub const empty: Span = .{ .start = 0, .len = 0 };

    /// Byte offset one past the last byte of the span.
    pub fn end(span: Span) u32 {
        return span.start + span.len;
    }

    /// Smallest span covering both `a` and `b`.
    pub fn join(a: Span, b: Span) Span {
        const start = @min(a.start, b.start);
        const stop = @max(a.end(), b.end());
        return .{ .start = start, .len = stop - start };
    }

    /// The source text covered by the span.
    pub fn slice(span: Span, source: []const u8) []const u8 {
        return source[span.start..span.end()];
    }
};

/// A 1-based line and column position.
pub const LineCol = struct {
    line: u32,
    col: u32,
};

/// Compute the 1-based line and column of a byte offset. Columns are
/// counted in bytes; a tab counts as one column.
pub fn lineCol(source: []const u8, offset: u32) LineCol {
    var line: u32 = 1;
    var line_start: u32 = 0;
    const stop = @min(offset, @as(u32, @intCast(source.len)));
    for (source[0..stop], 0..) |c, i| {
        if (c == '\n') {
            line += 1;
            line_start = @intCast(i + 1);
        }
    }
    return .{ .line = line, .col = offset - line_start + 1 };
}

test "span join and slice" {
    const a: Span = .{ .start = 2, .len = 3 };
    const b: Span = .{ .start = 7, .len = 1 };
    const j = a.join(b);
    try std.testing.expectEqual(@as(u32, 2), j.start);
    try std.testing.expectEqual(@as(u32, 6), j.len);
    try std.testing.expectEqualStrings("cde", a.slice("abcdefgh"));
}

test "lineCol" {
    const src = "ab\ncde\nf";
    try std.testing.expectEqual(LineCol{ .line = 1, .col = 1 }, lineCol(src, 0));
    try std.testing.expectEqual(LineCol{ .line = 2, .col = 3 }, lineCol(src, 5));
    try std.testing.expectEqual(LineCol{ .line = 3, .col = 2 }, lineCol(src, 8));
}
