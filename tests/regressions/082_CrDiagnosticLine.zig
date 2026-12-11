// Regression 082: diagnostics after CR line breaks
// reported line 1.
//
// Bug: line/column derivation counted only LF as a
// line break, so errors in CR-line-ending input (and
// after a CR in mixed input) pointed at the wrong
// line.
// Failing behavior: the error in
// "SELECT a\rFROM t\rWHERE x = = 1" rendered at 1:col
// instead of line 3.
// Fix: one line-break definition (CRLF, LF, CR) for
// the lexer line index and diagnostic rendering.
const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

test "regression 082: diagnostic line after CR breaks" {
    const src = "SELECT a\rFROM t\rWHERE x = = 1";
    var d: sqlforge.Diagnostic = undefined;
    try testing.expectError(
        error.ParseError,
        sqlforge.parseWithDiagnostic(testing.allocator, src, .sqlite, &d),
    );
    const lc = sqlforge.span.lineCol(src, d.span.start);
    try testing.expectEqual(@as(u32, 3), lc.line);
}

test "regression 082: diagnostic line after mixed breaks" {
    const src = "SELECT a\r\nFROM t\rWHERE x = = 1";
    var d: sqlforge.Diagnostic = undefined;
    try testing.expectError(
        error.ParseError,
        sqlforge.parseWithDiagnostic(testing.allocator, src, .sqlite, &d),
    );
    const lc = sqlforge.span.lineCol(src, d.span.start);
    try testing.expectEqual(@as(u32, 3), lc.line);
    var buf: [128]u8 = undefined;
    var w: std.Io.Writer = .fixed(&buf);
    try d.render(src, &w);
    try testing.expect(std.mem.startsWith(u8, w.buffered(), "3:"));
}
