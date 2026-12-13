//! Source excerpt selection for diagnostic
//! rendering: which lines a span touches, how
//! wide each line and span segment measure in
//! display cells, and which window of a long
//! line is shown.
//!
//! This module computes positions only; writing
//! the excerpt and its caret row is layout.zig.
//! Line breaks follow the shared definition in
//! the span module (CRLF, LF, and CR each count
//! as one break), and widths follow width.zig.

const span_mod = @import("span");
const width_mod = @import("width.zig");

/// One source line: byte range excluding its break,
/// the start of the next line, and the 1-based
/// number.
pub const Line = struct {
    start: usize,
    end: usize,
    next: usize,
    number: u32,
};

pub fn lineAt(source: []const u8, pos: usize) Line {
    var start: usize = 0;
    var number: u32 = 1;
    var i: usize = 0;
    while (i < pos) {
        const len = span_mod.linebreak.breakLenAt(source, i);
        if (len > 0 and i + len <= pos) {
            number += 1;
            start = i + len;
            i += len;
        } else {
            i += 1;
        }
    }
    return finishLine(source, start, number);
}

pub fn finishLine(source: []const u8, start: usize, number: u32) Line {
    var i = start;
    while (i < source.len) {
        const len = span_mod.linebreak.breakLenAt(source, i);
        if (len > 0) {
            return .{ .start = start, .end = i, .next = i + len, .number = number };
        }
        i += 1;
    }
    return .{ .start = start, .end = source.len, .next = source.len, .number = number };
}

/// Display metrics of one line against the span
/// segment it carries.
pub const LineMetrics = struct {
    total: usize,
    seg_start: usize,
    seg_end: usize,
};

pub fn lineMetrics(
    source: []const u8,
    line: Line,
    seg_byte_start: usize,
    seg_byte_end: usize,
    tab_width: usize,
) LineMetrics {
    var col: usize = 0;
    var seg_start: usize = 0;
    var seg_end: usize = 0;
    var i = line.start;
    while (i < line.end) {
        const unit = width_mod.decodeFirst(source[i..line.end]);
        const unit_width = unitDisplayWidth(unit, col, tab_width);
        // A segment boundary inside a unit snaps to
        // the unit: start to its first cell, end past
        // its last.
        if (seg_byte_start >= i and seg_byte_start < i + unit.len) seg_start = col;
        if (seg_byte_end > i and seg_byte_end <= i + unit.len) seg_end = col + unit_width;
        col += unit_width;
        i += unit.len;
    }
    if (seg_byte_start >= line.end) seg_start = col;
    if (seg_byte_end >= line.end) seg_end = col;
    if (seg_end < seg_start) seg_end = seg_start;
    return .{ .total = col, .seg_start = seg_start, .seg_end = seg_end };
}

fn unitDisplayWidth(unit: width_mod.Unit, col: usize, tab_width: usize) usize {
    if (unit.codepoint == '\t') return tab_width - col % tab_width;
    return unit.width;
}

/// The visible window of a line, in display columns
/// and in byte offsets within the line.
pub const Window = struct {
    col_start: usize,
    col_end: usize,
    byte_start: usize,
    byte_end: usize,
};

pub fn lineWindow(
    source: []const u8,
    line: Line,
    metrics: LineMetrics,
    tab_width: usize,
    max_width: usize,
) Window {
    if (metrics.total <= max_width) {
        return .{
            .col_start = 0,
            .col_end = metrics.total,
            .byte_start = line.start,
            .byte_end = line.end,
        };
    }
    // Reserve room for both ellipsis markers; a side
    // that turns out uncut simply shows less.
    const budget = max_width - 6;
    var win_start: usize = 0;
    if (metrics.seg_end - metrics.seg_start > budget) {
        // The segment itself is wider than the window:
        // show its start with a little context.
        win_start = if (metrics.seg_start > 8) metrics.seg_start - 8 else 0;
    } else if (metrics.seg_start > 20) {
        win_start = metrics.seg_start - 20;
    }
    if (win_start + budget > metrics.total) {
        win_start = metrics.total - budget;
    }
    if (metrics.seg_end > win_start + budget and
        metrics.seg_end - metrics.seg_start <= budget)
    {
        win_start = metrics.seg_end - budget;
    }
    const win_end = win_start + budget;

    // Snap the column window to unit boundaries: the
    // left edge moves back over a unit it would cut
    // (and over a base character whose combining
    // marks open the window), the right edge moves
    // forward over a cut unit and its combining
    // marks.
    var col: usize = 0;
    var i = line.start;
    var byte_start = line.end;
    var col_start = metrics.total;
    var byte_end = line.end;
    var col_end = metrics.total;
    var prev_i = line.start;
    var prev_col: usize = 0;
    while (i < line.end) {
        const unit = width_mod.decodeFirst(source[i..line.end]);
        const unit_width = unitDisplayWidth(unit, col, tab_width);
        if (byte_start == line.end and col + unit_width > win_start) {
            if (unit_width == 0 and i > line.start) {
                byte_start = prev_i;
                col_start = prev_col;
            } else {
                byte_start = i;
                col_start = col;
            }
        }
        if (col >= win_end and unit_width > 0) {
            byte_end = i;
            col_end = col;
            break;
        }
        prev_i = i;
        prev_col = col;
        col += unit_width;
        i += unit.len;
    } else {
        byte_end = line.end;
        col_end = metrics.total;
    }
    if (byte_start == line.end) {
        // The segment is a point at the end of a long
        // line: the window ends at the point.
        byte_start = line.end;
        col_start = win_start;
    }
    return .{
        .col_start = col_start,
        .col_end = col_end,
        .byte_start = byte_start,
        .byte_end = byte_end,
    };
}
