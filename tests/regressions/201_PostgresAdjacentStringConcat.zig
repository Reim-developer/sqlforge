//! Regression 201: plain string constants separated
//! by a newline did not concatenate in PostgreSQL
//! mode.
//!
//! Bug: SELECT 'a' newline 'b' rejected as trailing
//! input. PostgreSQL concatenates plain string
//! constants separated by a newline into one literal
//! (a line comment ends in a newline; a newline
//! inside a block comment does not count), and no
//! other quoting form concatenates. Fix: the shared
//! string decode consumes following plain literals
//! across a line break, PostgreSQL mode only.

const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

test "201: newline-separated strings concatenate" {
    const accept = [_][]const u8{
        "SELECT 'a'\n'b'",
        "SELECT 'a' --x\n'b'",
        "SELECT DATE '2020-01-'\n'01'",
        "CREATE TABLE t2 (x text DEFAULT 'a'\n'b')",
    };
    for (accept) |sql| {
        var parsed = try sqlforge.parse(testing.allocator, sql, .postgres);
        defer parsed.deinit();
        const printed = try parsed.printStatementsAlloc(testing.allocator);
        defer testing.allocator.free(printed);
        var reparsed = try sqlforge.parse(testing.allocator, printed, .postgres);
        defer reparsed.deinit();
        try testing.expect(parsed.eqlStatement(
            &parsed.statements[0],
            &reparsed,
            &reparsed.statements[0],
        ));
    }
    const reject = [_][]const u8{
        "SELECT 'a' 'b'",
        "SELECT 'a' /*x\ny*/ 'b'",
        "SELECT E'a'\n'b'",
        "SELECT $$a$$\n$$b$$",
    };
    for (reject) |sql| {
        try testing.expectError(
            error.ParseError,
            sqlforge.parse(testing.allocator, sql, .postgres),
        );
    }
}
