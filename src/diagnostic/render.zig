//! Human-readable diagnostic rendering.
//!
//! A diagnostic renders as plain text in the form
//!
//!     error: <message>
//!       --> <line>:<col>
//!        |
//!     1  | <source line>
//!        | <spaces>^^^^ <label>
//!
//! The header position is the span start, under the
//! shared line-break definition (CRLF, LF, and CR
//! each count as one break) and the byte-column
//! convention of `span.lineCol`. Caret alignment is
//! by display width, not bytes: tabs expand to tab
//! stops, East Asian wide code points take two
//! cells, and combining marks take none (see
//! width.zig). Long lines are windowed around the
//! span with `...` marking each cut, a span covering
//! many lines elides its middle lines, and control
//! characters and invalid UTF-8 in the source render
//! as the replacement character, so a diagnostic
//! over hostile input cannot inject terminal
//! escapes. Output carries no ANSI color; color is
//! a caller concern.
//!
//! Rendering is presentation only: the diagnostic
//! kinds and spans stay in `diag` (parse) and
//! `schema` (schema checking), this module consumes
//! them, and no verdict changes with the rendering.

const std = @import("std");
const span_mod = @import("span");
const diag_mod = @import("diag");
const schema_mod = @import("schema");
const width_mod = @import("width.zig");

/// The display-width helpers the renderer aligns
/// carets with.
pub const width = width_mod;

/// A byte range in the source text, as carried by
/// every diagnostic.
pub const Span = span_mod.Span;

/// Rendering options. The defaults suit a terminal;
/// every field is clamped to a usable minimum, so
/// no option value can break the layout.
pub const Options = struct {
    /// Tab stop width in cells. Zero means the
    /// default of 4.
    tab_width: usize = 4,
    /// Widest source line shown, in cells, including
    /// the `...` markers of a windowed line. A line
    /// wider than this is windowed around the span.
    /// Values below 20 are treated as 20.
    max_line_width: usize = 80,
};

/// Render a parse diagnostic against its source
/// text, with default options. The output ends with
/// a newline.
pub fn renderParse(
    writer: *std.Io.Writer,
    source: []const u8,
    diag: diag_mod.Diagnostic,
) std.Io.Writer.Error!void {
    return renderParseOptions(writer, source, diag, .{});
}

/// Render a parse diagnostic against its source
/// text. The message names the failure with the
/// expected and found detail the parser recorded;
/// the label under the carets names what the grammar
/// admits at the span, or the failure itself. The
/// output ends with a newline.
pub fn renderParseOptions(
    writer: *std.Io.Writer,
    source: []const u8,
    diag: diag_mod.Diagnostic,
    options: Options,
) std.Io.Writer.Error!void {
    return renderCore(writer, source, diag.span, options, ParseText{ .diag = diag });
}

/// Render a parse diagnostic into a new string the
/// caller owns, with default options.
pub fn renderParseAlloc(
    allocator: std.mem.Allocator,
    source: []const u8,
    diag: diag_mod.Diagnostic,
) std.mem.Allocator.Error![]u8 {
    var aw: std.Io.Writer.Allocating = .init(allocator);
    errdefer aw.deinit();
    renderParse(&aw.writer, source, diag) catch return error.OutOfMemory;
    return aw.toOwnedSlice();
}

/// Render a schema-checking diagnostic against its
/// source text, with default options. The output
/// ends with a newline.
pub fn renderSchema(
    writer: *std.Io.Writer,
    source: []const u8,
    diag: schema_mod.Diagnostic,
) std.Io.Writer.Error!void {
    return renderSchemaOptions(writer, source, diag, .{});
}

/// Render a schema-checking diagnostic against its
/// source text. The message is the checker's
/// rendered description (a per-kind message when the
/// diagnostic carries none); the label under the
/// carets names the failure class. The output ends
/// with a newline.
pub fn renderSchemaOptions(
    writer: *std.Io.Writer,
    source: []const u8,
    diag: schema_mod.Diagnostic,
    options: Options,
) std.Io.Writer.Error!void {
    return renderCore(writer, source, diag.span, options, SchemaText{ .diag = diag });
}

/// Render a schema-checking diagnostic into a new
/// string the caller owns, with default options.
pub fn renderSchemaAlloc(
    allocator: std.mem.Allocator,
    source: []const u8,
    diag: schema_mod.Diagnostic,
) std.mem.Allocator.Error![]u8 {
    var aw: std.Io.Writer.Allocating = .init(allocator);
    errdefer aw.deinit();
    renderSchema(&aw.writer, source, diag) catch return error.OutOfMemory;
    return aw.toOwnedSlice();
}

/// Render one span with a caller-supplied message
/// and label, with default options. An empty label
/// prints carets alone. The output ends with a
/// newline.
pub fn render(
    writer: *std.Io.Writer,
    source: []const u8,
    span: Span,
    message: []const u8,
    label: []const u8,
) std.Io.Writer.Error!void {
    return renderOptions(writer, source, span, message, label, .{});
}

/// Render one span with a caller-supplied message
/// and label. Message and label are single-line
/// text: control characters in them render as
/// spaces. The output ends with a newline.
pub fn renderOptions(
    writer: *std.Io.Writer,
    source: []const u8,
    span: Span,
    message: []const u8,
    label: []const u8,
    options: Options,
) std.Io.Writer.Error!void {
    return renderCore(writer, source, span, options, PlainText{
        .message = message,
        .label = label,
    });
}

/// Display width of `text` in terminal cells, with
/// tabs expanded against tab stops from column 0.
/// Invalid UTF-8 bytes and control characters count
/// as one cell each.
pub fn displayWidth(text: []const u8, tab_width: usize) usize {
    const stop = if (tab_width == 0) 4 else tab_width;
    var col: usize = 0;
    var rest = text;
    while (rest.len > 0) {
        const unit = width_mod.decodeFirst(rest);
        if (unit.codepoint == '\t') {
            col += stop - col % stop;
        } else {
            col += unit.width;
        }
        rest = rest[unit.len..];
    }
    return col;
}

// -- message and label text -------------------------

const PlainText = struct {
    message: []const u8,
    label: []const u8,

    fn writeMessage(self: PlainText, writer: *std.Io.Writer) !void {
        try writeInline(writer, self.message);
    }

    fn writeLabel(self: PlainText, writer: *std.Io.Writer) !void {
        try writeInline(writer, self.label);
    }

    fn hasLabel(self: PlainText) bool {
        return self.label.len > 0;
    }
};

const ParseText = struct {
    diag: diag_mod.Diagnostic,

    fn writeMessage(self: ParseText, writer: *std.Io.Writer) !void {
        const diag = self.diag;
        switch (diag.kind) {
            .not_implemented => try writer.writeAll("dialect not implemented"),
            .unexpected_token => {
                try writer.writeAll("unexpected ");
                if (diag.found.len > 0) {
                    try writeInline(writer, diag.found);
                } else {
                    try writer.writeAll("token");
                }
            },
            .unexpected_eof => try writer.writeAll("unexpected end of input"),
            .unterminated_string => try writer.writeAll("unterminated string literal"),
            .unterminated_quoted_ident => try writer.writeAll("unterminated quoted identifier"),
            .unterminated_comment => try writer.writeAll("unterminated comment"),
            .unterminated_dollar_string => try writer.writeAll("unterminated dollar-quoted string"),
            .invalid_number => try writer.writeAll("invalid numeric literal"),
            .invalid_character => try writer.writeAll("invalid character"),
            .invalid_escape => try writer.writeAll("invalid escape sequence"),
            .invalid_blob => try writer.writeAll("invalid blob literal"),
            .expected_expression => try writer.writeAll("expected expression"),
            .expected_identifier => try writer.writeAll("expected identifier"),
            .expected_statement => try writer.writeAll("expected statement"),
            .too_deep => try writer.writeAll("input nested too deeply"),
            .trailing_input => try writer.writeAll("unexpected trailing input"),
            .invalid_parameter => try writer.writeAll("invalid parameter placeholder"),
            .empty_input => try writer.writeAll("input contains no statement"),
            .unsupported => try writer.writeAll("unsupported syntax"),
        }
        if (diag.expected.len > 0) {
            try writer.writeAll(", expected ");
            try writeInline(writer, diag.expected);
        }
        if (diag.kind != .unexpected_token and diag.found.len > 0) {
            try writer.writeAll(", found ");
            try writeInline(writer, diag.found);
        }
    }

    fn writeLabel(self: ParseText, writer: *std.Io.Writer) !void {
        const diag = self.diag;
        switch (diag.kind) {
            .not_implemented => try writer.writeAll("not implemented"),
            .unexpected_token, .unexpected_eof => {
                if (diag.expected.len > 0) {
                    try writer.writeAll("expected ");
                    try writeInline(writer, diag.expected);
                } else if (diag.kind == .unexpected_eof) {
                    try writer.writeAll("input ends here");
                } else {
                    try writer.writeAll("unexpected token");
                }
            },
            .unterminated_string => try writer.writeAll("this string literal is not closed"),
            .unterminated_quoted_ident => try writer.writeAll("this quoted identifier is not closed"),
            .unterminated_comment => try writer.writeAll("this comment is not closed"),
            .unterminated_dollar_string => try writer.writeAll("this dollar-quoted string is not closed"),
            .invalid_number => try writer.writeAll("invalid numeric literal"),
            .invalid_character => try writer.writeAll("invalid character"),
            .invalid_escape => try writer.writeAll("invalid escape sequence"),
            .invalid_blob => try writer.writeAll("invalid blob literal"),
            .expected_expression => try writer.writeAll("expected expression"),
            .expected_identifier => try writer.writeAll("expected identifier"),
            .expected_statement => try writer.writeAll("expected statement"),
            .too_deep => try writer.writeAll("nesting is too deep here"),
            .trailing_input => try writer.writeAll("extra input starts here"),
            .invalid_parameter => try writer.writeAll("invalid parameter placeholder"),
            .empty_input => try writer.writeAll("no statement here"),
            .unsupported => try writer.writeAll("unsupported syntax"),
        }
    }

    fn hasLabel(self: ParseText) bool {
        _ = self;
        return true;
    }
};

const SchemaText = struct {
    diag: schema_mod.Diagnostic,

    fn writeMessage(self: SchemaText, writer: *std.Io.Writer) !void {
        if (self.diag.message.len > 0) {
            try writeInline(writer, self.diag.message);
            return;
        }
        try writeSchemaKindText(writer, self.diag.kind, self.diag.name);
    }

    fn writeLabel(self: SchemaText, writer: *std.Io.Writer) !void {
        try writeSchemaKindText(writer, self.diag.kind, "");
    }

    fn hasLabel(self: SchemaText) bool {
        _ = self;
        return true;
    }
};

/// The failure-class text of a schema kind, with
/// the offending name appended when one is given
/// and the class names a named object.
fn writeSchemaKindText(
    writer: *std.Io.Writer,
    kind: schema_mod.DiagnosticKind,
    name: []const u8,
) !void {
    const text: []const u8 = switch (kind) {
        .parse_error => "statement does not parse",
        .unknown_table => "no such table",
        .unknown_column => "no such column",
        .unknown_index => "no such index",
        .unknown_trigger => "no such trigger",
        .ambiguous_column => "ambiguous column",
        .unknown_schema => "no such schema",
        .duplicate_table => "duplicate table",
        .duplicate_column => "duplicate column",
        .arity_mismatch => "wrong number of columns",
        .type_mismatch => "incompatible types",
        .generated_column_write => "cannot write a generated column",
        .unknown_function => "no such function",
        .function_arity => "wrong number of arguments",
        .aggregate_misuse => "aggregate function is not allowed here",
        .ungrouped_column => "column is neither grouped nor aggregated",
        .invalid_literal => "invalid literal",
        .unknown_type => "no such type",
        .ordinal_out_of_range => "ordinal is out of range",
        .subquery_arity => "subquery returns more than one column",
        .missing_alias => "missing alias",
        .constraint_violation => "constraint violation",
        .unknown_collation => "no such collation",
        .generated_column_loop => "generated columns form a cycle",
        .duplicate_object => "name is already taken",
        .too_many_columns => "too many columns",
        .misplaced_clause => "clause is not allowed here",
        .too_many_from_terms => "too many FROM terms",
        .too_many_compound_terms => "too many compound terms",
    };
    try writer.writeAll(text);
    if (name.len > 0) {
        try writer.writeAll(": ");
        try writeInline(writer, name);
    }
}

/// Write single-line text: control characters become
/// spaces and invalid UTF-8 bytes become the
/// replacement character, so message and label text
/// cannot break the layout or inject escapes.
fn writeInline(writer: *std.Io.Writer, text: []const u8) !void {
    var rest = text;
    while (rest.len > 0) {
        const unit = width_mod.decodeFirst(rest);
        if (unit.codepoint) |cp| {
            if (width_mod.isSanitized(cp)) {
                try writer.writeByte(' ');
            } else {
                try writer.writeAll(rest[0..unit.len]);
            }
        } else {
            try writer.writeAll("\u{fffd}");
        }
        rest = rest[unit.len..];
    }
}

// -- layout -----------------------------------------

/// One source line: byte range excluding its break,
/// the start of the next line, and the 1-based
/// number.
const Line = struct {
    start: usize,
    end: usize,
    next: usize,
    number: u32,
};

fn lineAt(source: []const u8, pos: usize) Line {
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

fn finishLine(source: []const u8, start: usize, number: u32) Line {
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

fn digits(value: u32) usize {
    var count: usize = 1;
    var rest = value / 10;
    while (rest > 0) : (rest /= 10) count += 1;
    return count;
}

fn writeSpaces(writer: *std.Io.Writer, count: usize) !void {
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
fn writeGutter(writer: *std.Io.Writer, gutter: usize, number: ?u32) !void {
    if (number) |n| {
        try writeSpaces(writer, gutter - digits(n));
        try writer.print("{d}", .{n});
    } else {
        try writeSpaces(writer, gutter);
    }
    try writer.writeAll("  | ");
}

fn renderCore(
    writer: *std.Io.Writer,
    source: []const u8,
    span: Span,
    options: Options,
    text: anytype,
) std.Io.Writer.Error!void {
    const tab_width = if (options.tab_width == 0) 4 else options.tab_width;
    const max_width = @max(options.max_line_width, 20);

    // Clamp the span into the source: a span past the
    // end (or an empty source) renders at the end.
    const start = @min(@as(usize, span.start), source.len);
    const end = @min(@max(@as(usize, span.start) + span.len, start), source.len);
    const last_pos = if (end > start) end - 1 else start;

    const first_line = lineAt(source, start);
    const last_line = lineAt(source, last_pos);
    const total_lines = last_line.number - first_line.number + 1;
    const gutter = digits(last_line.number);
    const head_col = start - first_line.start + 1;

    try writer.writeAll("error: ");
    try text.writeMessage(writer);
    try writer.writeByte('\n');
    try writeSpaces(writer, gutter + 1);
    try writer.print("--> {d}:{d}\n", .{ first_line.number, head_col });
    try writeSpaces(writer, gutter + 2);
    try writer.writeAll("|\n");

    // A span over many lines shows its first lines
    // and its last lines; the middle elides to one
    // row. The label rides the last caret row.
    const show_head: u32 = 4;
    const show_tail: u32 = 3;
    const elide = total_lines > show_head + show_tail + 1;
    var line = first_line;
    var index: u32 = 0;
    var elision_written = false;
    while (true) {
        const shown = !elide or index < show_head or
            index >= total_lines - show_tail;
        if (shown) {
            const is_last = line.number == last_line.number;
            try renderLine(
                writer,
                source,
                line,
                start,
                end,
                gutter,
                tab_width,
                max_width,
                text,
                is_last and text.hasLabel(),
            );
        } else if (!elision_written) {
            try writeGutter(writer, gutter, null);
            try writer.writeAll("...\n");
            elision_written = true;
        }
        if (line.number == last_line.number) break;
        line = finishLine(source, line.next, line.number + 1);
        index += 1;
    }
}

/// Display metrics of one line against the span
/// segment it carries.
const LineMetrics = struct {
    total: usize,
    seg_start: usize,
    seg_end: usize,
};

fn lineMetrics(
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
const Window = struct {
    col_start: usize,
    col_end: usize,
    byte_start: usize,
    byte_end: usize,
};

fn lineWindow(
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

fn renderLine(
    writer: *std.Io.Writer,
    source: []const u8,
    line: Line,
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
    const metrics = lineMetrics(source, line, seg_byte_start, seg_byte_end, tab_width);
    const window = lineWindow(source, line, metrics, tab_width, max_width);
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
    window: Window,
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

// -- tests ------------------------------------------

fn renderToString(
    allocator: std.mem.Allocator,
    source: []const u8,
    span: Span,
    message: []const u8,
    label: []const u8,
) ![]u8 {
    var aw: std.Io.Writer.Allocating = .init(allocator);
    errdefer aw.deinit();
    try render(&aw.writer, source, span, message, label);
    return aw.toOwnedSlice();
}

test "golden parse diagnostic" {
    const alloc = std.testing.allocator;
    const source = "SELECT * FORM people;";
    const out = try renderParseAlloc(alloc, source, .{
        .span = .{ .start = 9, .len = 4 },
        .kind = .unexpected_token,
        .expected = "';' or end of input",
        .found = "identifier",
    });
    defer alloc.free(out);
    try std.testing.expectEqualStrings(
        \\error: unexpected identifier, expected ';' or end of input
        \\  --> 1:10
        \\   |
        \\1  | SELECT * FORM people;
        \\   |          ^^^^ expected ';' or end of input
        \\
    , out);
}

test "golden schema diagnostic" {
    const alloc = std.testing.allocator;
    const source = "SELECT nme FROM people";
    const out = try renderSchemaAlloc(alloc, source, .{
        .span = .{ .start = 7, .len = 3 },
        .kind = .unknown_column,
        .name = "nme",
        .message = "no such column: nme",
    });
    defer alloc.free(out);
    try std.testing.expectEqualStrings(
        \\error: no such column: nme
        \\  --> 1:8
        \\   |
        \\1  | SELECT nme FROM people
        \\   |        ^^^ no such column
        \\
    , out);
}

test "golden eof and empty source" {
    const alloc = std.testing.allocator;
    const eof = try renderToString(alloc, "SELECT * FROM", .{ .start = 13, .len = 0 }, "expected identifier", "expected identifier");
    defer alloc.free(eof);
    try std.testing.expectEqualStrings(
        \\error: expected identifier
        \\  --> 1:14
        \\   |
        \\1  | SELECT * FROM
        \\   |              ^ expected identifier
        \\
    , eof);

    const empty = try renderToString(alloc, "", .{ .start = 0, .len = 0 }, "input contains no statement", "no statement here");
    defer alloc.free(empty);
    try std.testing.expectEqualStrings(
        "error: input contains no statement\n" ++
            "  --> 1:1\n" ++
            "   |\n" ++
            "1  | \n" ++
            "   | ^ no statement here\n",
        empty,
    );
}

test "golden multiline span" {
    const alloc = std.testing.allocator;
    const source = "SELECT 'abc\ndef' FORM t";
    // Span covers the string literal across two lines.
    const out = try renderToString(alloc, source, .{ .start = 7, .len = 9 }, "unterminated string literal", "this string literal is not closed");
    defer alloc.free(out);
    try std.testing.expectEqualStrings(
        \\error: unterminated string literal
        \\  --> 1:8
        \\   |
        \\1  | SELECT 'abc
        \\   |        ^^^^
        \\2  | def' FORM t
        \\   | ^^^^ this string literal is not closed
        \\
    , out);
}

test "golden tab expansion" {
    const alloc = std.testing.allocator;
    const source = "SELECT\tFORM t";
    const out = try renderToString(alloc, source, .{ .start = 7, .len = 4 }, "unexpected identifier", "unexpected token");
    defer alloc.free(out);
    // The tab after SELECT (column 6) expands to two
    // spaces, so FORM starts at display column 8.
    try std.testing.expectEqualStrings(
        "error: unexpected identifier\n" ++
            "  --> 1:8\n" ++
            "   |\n" ++
            "1  | SELECT  FORM t\n" ++
            "   |         ^^^^ unexpected token\n",
        out,
    );
}

test "golden unicode width alignment" {
    const alloc = std.testing.allocator;
    // A wide CJK character and a combining acute
    // before the span; the span itself is wide.
    const source = "SELECT '\u{4e2d}e\u{301}' , \u{4e2d}\u{6587}";
    const start: u32 = @intCast(std.mem.indexOf(u8, source, "\u{4e2d}\u{6587}").?);
    const out = try renderToString(alloc, source, .{ .start = start, .len = 6 }, "unexpected token", "unexpected token");
    defer alloc.free(out);
    // Display columns: SELECT(6) space(1) '(1) wide(2)
    // e+combining(1) '(1) space(1) ,(1) space(1) = 15
    // cells before the span; the span is two wide
    // characters, four carets.
    try std.testing.expectEqualStrings(
        "error: unexpected token\n" ++
            "  --> 1:19\n" ++
            "   |\n" ++
            "1  | SELECT '\u{4e2d}e\u{301}' , \u{4e2d}\u{6587}\n" ++
            "   |                ^^^^ unexpected token\n",
        out,
    );
}

test "golden long line windowing" {
    const alloc = std.testing.allocator;
    const source = "SELECT a, a, a, a, a, a, a, a, a, a, a, a, a, a, a, a, a, a, a, a, a, a, a, a, a, a, a, a, a, a, a, a, a, a, a, a, a, a, a, a, FORM t";
    const start: u32 = @intCast(std.mem.indexOf(u8, source, "FORM").?);
    const out = try renderToString(alloc, source, .{ .start = start, .len = 4 }, "unexpected identifier", "expected FROM");
    defer alloc.free(out);
    var lines = std.mem.splitScalar(u8, out, '\n');
    _ = lines.next(); // error
    _ = lines.next(); // arrow
    _ = lines.next(); // gutter
    const shown = lines.next().?;
    const carets = lines.next().?;
    // The shown line is windowed with a left ellipsis
    // and fits the width budget plus the gutter.
    try std.testing.expect(std.mem.indexOf(u8, shown, "...") != null);
    try std.testing.expect(shown.len <= 6 + 80);
    // Carets sit exactly under FORM.
    const form_at = std.mem.indexOf(u8, shown, "FORM").?;
    const caret_at = std.mem.indexOfScalar(u8, carets, '^').?;
    try std.testing.expectEqual(form_at, caret_at);
    try std.testing.expect(std.mem.indexOf(u8, carets, "^^^^ expected FROM") != null);
}

test "control characters are sanitized" {
    const alloc = std.testing.allocator;
    const source = "SELECT \x1b[31mFORM\x00";
    const out = try renderToString(alloc, source, .{ .start = 7, .len = 1 }, "invalid character", "invalid character");
    defer alloc.free(out);
    try std.testing.expect(std.mem.indexOfScalar(u8, out, 0x1b) == null);
    try std.testing.expect(std.mem.indexOfScalar(u8, out, 0) == null);
    try std.testing.expect(std.mem.indexOf(u8, out, "\u{fffd}") != null);
}

test "crlf and cr line breaks" {
    const alloc = std.testing.allocator;
    const source = "SELECT a\r\nFROM t\rFORM";
    const start: u32 = @intCast(std.mem.indexOf(u8, source, "FORM").?);
    const out = try renderToString(alloc, source, .{ .start = start, .len = 4 }, "unexpected identifier", "unexpected token");
    defer alloc.free(out);
    try std.testing.expect(std.mem.indexOf(u8, out, "--> 3:1") != null);
    try std.testing.expect(std.mem.indexOf(u8, out, "3  | FORM") != null);
}

test "many-line span elides its middle" {
    const alloc = std.testing.allocator;
    const source = "/*\nx\nx\nx\nx\nx\nx\nx\nx\nx\nx\nx\nx\nx\nx\nx\nx\nx\nx\nx\nx\n*/";
    const out = try renderToString(alloc, source, .{ .start = 0, .len = @intCast(source.len) }, "unterminated comment", "this comment is not closed");
    defer alloc.free(out);
    try std.testing.expect(std.mem.indexOf(u8, out, "| ...\n") != null);
    try std.testing.expect(std.mem.indexOf(u8, out, "22  | */") != null);
    try std.testing.expect(std.mem.indexOf(u8, out, "^^ this comment is not closed") != null);
}

test "every parse kind renders a message and a label" {
    const alloc = std.testing.allocator;
    inline for (@typeInfo(diag_mod.Kind).@"enum".field_names) |field_name| {
        const kind: diag_mod.Kind = @field(diag_mod.Kind, field_name);
        const out = try renderParseAlloc(alloc, "SELECT FORM t", .{
            .span = .{ .start = 7, .len = 4 },
            .kind = kind,
            .expected = "FROM",
            .found = "identifier",
        });
        defer alloc.free(out);
        try std.testing.expect(std.mem.startsWith(u8, out, "error: "));
        try std.testing.expect(std.mem.indexOf(u8, out, "^^^^ ") != null);
        try std.testing.expect(std.mem.endsWith(u8, out, "\n"));
    }
}

test "every schema kind renders a message and a label" {
    const alloc = std.testing.allocator;
    inline for (@typeInfo(schema_mod.DiagnosticKind).@"enum".field_names) |field_name| {
        const kind: schema_mod.DiagnosticKind = @field(schema_mod.DiagnosticKind, field_name);
        // No checker message: the per-kind fallback
        // must still produce message and label.
        const out = try renderSchemaAlloc(alloc, "SELECT nme FROM t", .{
            .span = .{ .start = 7, .len = 3 },
            .kind = kind,
            .name = "nme",
        });
        defer alloc.free(out);
        try std.testing.expect(std.mem.startsWith(u8, out, "error: "));
        try std.testing.expect(std.mem.indexOf(u8, out, "^^^ ") != null);
        try std.testing.expect(std.mem.endsWith(u8, out, "\n"));
    }
}

test "span past the end clamps to the end" {
    const alloc = std.testing.allocator;
    const out = try renderToString(alloc, "SELECT 1", .{ .start = 100, .len = 50 }, "unexpected end of input", "input ends here");
    defer alloc.free(out);
    try std.testing.expect(std.mem.indexOf(u8, out, "--> 1:9") != null);
    try std.testing.expect(std.mem.indexOf(u8, out, "         ^ input ends here") != null);
}
