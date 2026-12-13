//! Regression 198: NUL bytes accepted in PostgreSQL
//! mode, raw and decoded.
//!
//! Bug: a NUL inside a string, dollar-quoted
//! string, quoted identifier, or comment parsed,
//! and E'\x00' decoded to a NUL byte. PostgreSQL
//! rejects NUL in every position and encoding:
//! text values cannot contain it. Fix: PostgreSQL
//! lexing scans for the first NUL and reports it
//! positioned; E-string decoding rejects escapes
//! that produce NUL. SQLite behavior is unchanged.

const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

test "198: nul rejects in postgres mode" {
    const reject = [_][]const u8{
        "SELECT \x00",
        "SELECT '\x00'",
        "SELECT $$\x00$$",
        "SELECT \"a\x00b\" FROM t",
        "SELECT 1 -- \x00\n",
        "SELECT /* \x00 */ 1",
        "SELECT E'\\x00'",
        "SELECT E'\\000'",
        "SELECT E'\\u0000'",
    };
    for (reject) |sql| {
        var diag: sqlforge.Diagnostic = undefined;
        try testing.expectError(
            error.ParseError,
            sqlforge.parseWithDiagnostic(testing.allocator, sql, .postgres, &diag),
        );
        try testing.expect(diag.span.start <= sql.len);
    }
}
