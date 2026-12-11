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

/// Line-break definitions shared by the lexer and by
/// diagnostic rendering (CRLF, LF, and CR each count
/// as one break).
pub const linebreak = @import("linebreak.zig");

/// A 1-based line and column position.
pub const LineCol = linebreak.LineCol;

/// Compute the 1-based line and column of a byte
/// offset under the shared line-break definition.
pub fn lineCol(source: []const u8, offset: u32) LineCol {
    return linebreak.lineCol(source, offset);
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
