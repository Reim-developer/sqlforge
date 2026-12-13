//! Row layout for diagnostic rendering: the
//! gutter, the windowed source line, and the
//! caret row under it.
//!
//! Caret alignment is by display width, not
//! bytes: tabs expand to tab stops, East Asian
//! wide code points take two cells, and
//! combining marks take none (see width.zig).
//! The excerpt and window being laid out are
//! computed in excerpt.zig; control characters
//! and invalid UTF-8 in the source render as
//! the replacement character.

const std = @import("std");
const width_mod = @import("width.zig");
const excerpt = @import("excerpt.zig");

pub fn digits(value: u32) usize {
    var count: usize = 1;
    var rest = value / 10;
    while (rest > 0) : (rest /= 10) count += 1;
    return count;
}

pub fn writeSpaces(writer: *std.Io.Writer, count: usize) !void {
    var remaining = count;
    const chunk = "                                ";
    while (remaining > 0) {
        const take = @min(remaining, chunk.len);
        try writer.writeAll(chunk[0..take]);
        remaining -= take;
    }
}

/// The gutter before the `|` of a content row: the
/// line number right-aligned in `gutter` cells, or
/// blanks for the rows that carry no number.
pub fn writeGutter(writer: *std.Io.Writer, gutter: usize, number: ?u32) !void {
    if (number) |n| {
        try writeSpaces(writer, gutter - digits(n));
        try writer.print("{d}", .{n});
    } else {
        try writeSpaces(writer, gutter);
    }
    try writer.writeAll("  | ");
}

pub fn renderLine(
    writer: *std.Io.Writer,
    source: []const u8,
    line: excerpt.Line,
    span_start: usize,
    span_end: usize,
    gutter: usize,
    tab_width: usize,
    max_width: usize,
    label_text: anytype,
    show_label: bool,
) std.Io.Writer.Error!void {
    const seg_byte_start = @min(@max(span_start, line.start), line.end);
    const seg_byte_end = @min(@max(span_end, seg_byte_start), line.end);
    const metrics = excerpt.lineMetrics(source, line, seg_byte_start, seg_byte_end, tab_width);
    const window = excerpt.lineWindow(source, line, metrics, tab_width, max_width);
    const cut_left = window.byte_start > line.start;
    const cut_right = window.byte_end < line.end;

    try writeGutter(writer, gutter, line.number);
    if (cut_left) try writer.writeAll("...");
    try writeSourceSlice(writer, source, window, tab_width);
    if (cut_right) try writer.writeAll("...");
    try writer.writeByte('\n');

    try writeGutter(writer, gutter, null);
    const caret_offset = (metrics.seg_start - window.col_start) +
        @as(usize, if (cut_left) 3 else 0);
    try writeSpaces(writer, caret_offset);
    var carets = metrics.seg_end - metrics.seg_start;
    var truncated = false;
    if (carets == 0) {
        carets = 1;
    } else if (metrics.seg_end > window.col_end) {
        carets = window.col_end - metrics.seg_start;
        truncated = true;
    }
    var written: usize = 0;
    while (written < carets) : (written += 1) try writer.writeByte('^');
    if (truncated) try writer.writeAll("...");
    if (show_label) {
        try writer.writeByte(' ');
        try label_text.writeLabel(writer);
    }
    try writer.writeByte('\n');
}

/// Write the windowed slice of a line with tabs
/// expanded to their tab stops and sanitized units
/// replaced. Column tracking starts at the window
/// start so tab stops match the caret row.
fn writeSourceSlice(
    writer: *std.Io.Writer,
    source: []const u8,
    window: excerpt.Window,
    tab_width: usize,
) !void {
    var col = window.col_start;
    var i = window.byte_start;
    while (i < window.byte_end) {
        const unit = width_mod.decodeFirst(source[i..window.byte_end]);
        if (unit.codepoint == '\t') {
            const spaces = tab_width - col % tab_width;
            try writeSpaces(writer, spaces);
            col += spaces;
        } else if (unit.codepoint) |cp| {
            if (width_mod.isSanitized(cp)) {
                try writer.writeAll("\u{fffd}");
            } else {
                try writer.writeAll(source[i .. i + unit.len]);
            }
            col += unit.width;
        } else {
            try writer.writeAll("\u{fffd}");
            col += 1;
        }
        i += unit.len;
    }
}
