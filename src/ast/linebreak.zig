//! Line breaks in source text.
//!
//! One definition of a line break, shared by the lexer
//! (line tracking, line-comment termination) and by
//! diagnostic rendering: CRLF (`\r\n`) is a single
//! break, LF (`\n`) is a break, and a lone CR (`\r`)
//! is a break. Spans stay byte offsets; line and
//! column are derived from the breaks.

const std = @import("std");

/// A 1-based line and column position. Columns are
/// counted in bytes; a tab counts as one column.
pub const LineCol = struct {
    line: u32,
    col: u32,
};

/// Length of the line break starting at byte `i`, or 0
/// when no break starts there. CRLF counts as one
/// break of length 2.
pub fn breakLenAt(source: []const u8, i: usize) usize {
    if (i >= source.len) return 0;
    return switch (source[i]) {
        '\n' => 1,
        '\r' => if (i + 1 < source.len and source[i + 1] == '\n') 2 else 1,
        else => 0,
    };
}

/// Whether a line break occurs in `source[start..end]`.
pub fn hasBreakBetween(source: []const u8, start: usize, end: usize) bool {
    var i = start;
    while (i < end) {
        const len = breakLenAt(source, i);
        if (len > 0) return true;
        i += 1;
    }
    return false;
}

/// Compute the 1-based line and column of a byte
/// offset. A break counts once the offset reaches past
/// it, so the first byte after a break is column 1 of
/// the next line.
pub fn lineCol(source: []const u8, offset: u32) LineCol {
    var line: u32 = 1;
    var line_start: u32 = 0;
    const stop = @min(offset, @as(u32, @intCast(source.len)));
    var i: u32 = 0;
    while (i < stop) {
        const len = breakLenAt(source, i);
        if (len > 0 and i + len <= stop) {
            line += 1;
            line_start = i + @as(u32, @intCast(len));
            i += @intCast(len);
        } else {
            i += 1;
        }
    }
    return .{ .line = line, .col = offset - line_start + 1 };
}

/// Build the line-start index of `source`: the byte
/// offset of the first byte of every line, starting
/// with 0. The caller owns the returned slice.
pub fn lineStarts(allocator: std.mem.Allocator, source: []const u8) ![]u32 {
    var starts: std.ArrayList(u32) = .empty;
    errdefer starts.deinit(allocator);
    try starts.append(allocator, 0);
    var i: usize = 0;
    while (i < source.len) {
        const len = breakLenAt(source, i);
        if (len > 0) {
            try starts.append(allocator, @intCast(i + len));
            i += len;
        } else {
            i += 1;
        }
    }
    return starts.toOwnedSlice(allocator);
}

/// Line and column of `offset` from a line-start index
/// built by `lineStarts` (or tracked by the lexer).
pub fn lineColFromIndex(starts: []const u32, offset: u32) LineCol {
    var lo: usize = 0;
    var hi: usize = starts.len;
    while (lo + 1 < hi) {
        const mid = lo + (hi - lo) / 2;
        if (starts[mid] <= offset) {
            lo = mid;
        } else {
            hi = mid;
        }
    }
    return .{ .line = @intCast(lo + 1), .col = offset - starts[lo] + 1 };
}

test "breakLenAt" {
    const src = "a\r\nb\rc\nd";
    try std.testing.expectEqual(@as(usize, 0), breakLenAt(src, 0));
    try std.testing.expectEqual(@as(usize, 2), breakLenAt(src, 1));
    try std.testing.expectEqual(@as(usize, 1), breakLenAt(src, 4));
    try std.testing.expectEqual(@as(usize, 1), breakLenAt(src, 6));
    try std.testing.expectEqual(@as(usize, 0), breakLenAt(src, src.len));
}

test "lineCol across break forms" {
    const src = "ab\r\ncd\ref\ngh";
    // offsets: a0 b1 \r2 \n3 c4 d5 \r6 e7 f8 \n9 g10 h11
    try std.testing.expectEqual(LineCol{ .line = 1, .col = 1 }, lineCol(src, 0));
    try std.testing.expectEqual(LineCol{ .line = 2, .col = 1 }, lineCol(src, 4));
    try std.testing.expectEqual(LineCol{ .line = 2, .col = 3 }, lineCol(src, 6));
    try std.testing.expectEqual(LineCol{ .line = 3, .col = 1 }, lineCol(src, 7));
    try std.testing.expectEqual(LineCol{ .line = 4, .col = 2 }, lineCol(src, 11));
}

test "line index agrees with lineCol" {
    const alloc = std.testing.allocator;
    const src = "one\r\ntwo\rthree\nfour";
    const starts = try lineStarts(alloc, src);
    defer alloc.free(starts);
    try std.testing.expectEqualSlices(u32, &.{ 0, 5, 9, 15 }, starts);
    var off: u32 = 0;
    while (off <= src.len) : (off += 1) {
        try std.testing.expectEqual(lineCol(src, off), lineColFromIndex(starts, off));
    }
}
