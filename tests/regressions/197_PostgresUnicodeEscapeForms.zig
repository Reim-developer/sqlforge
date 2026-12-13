//! Regression 197: U& string and identifier forms
//! did not lex as PostgreSQL forms.
//!
//! Bug: SELECT U&'\0041' read as the column u, the
//! bitwise-and operator, and a string, so checking
//! rejected a statement PostgreSQL accepts; the
//! UESCAPE clause and U&"..." identifiers had no
//! form at all. Fix: U&'...' and U&"..." lex as
//! dedicated tokens in PostgreSQL mode and decode
//! with the PostgreSQL escape rules (four or six
//! hex digits, doubled escape character, surrogate
//! pairs combining, lone surrogates and code point
//! zero rejecting), consuming a following UESCAPE
//! clause at the shared decode point.

const std = @import("std");
const sqlforge = @import("sqlforge");
const schema = sqlforge.schema;
const testing = std.testing;

test "197: unicode escape forms parse and check" {
    var s = try schema.fromDdl(
        testing.allocator,
        "CREATE TABLE t (a int);",
        schema.postgres,
    );
    defer s.deinit();
    const accept = [_][]const u8{
        "SELECT U&'\\0041'",
        "SELECT U&'\\+000041'",
        "SELECT U&'\\D83D\\DE00'",
        "SELECT U&'!0041' UESCAPE '!'",
        "SELECT U&\"\\0061\" FROM t",
        "SELECT a FROM t WHERE a = U&'\\0031'::int",
    };
    for (accept) |sql| {
        var report = try schema.check(testing.allocator, &s, sql, .{});
        defer report.deinit();
        try testing.expectEqual(schema.Status.ok, report.status);
    }
    const reject = [_][]const u8{
        "SELECT U&'\\D83D'",
        "SELECT U&'\\0000'",
        "SELECT U&'\\+110000'",
        "SELECT U&'\\x'",
        "SELECT U&'\\0041' UESCAPE ''",
        "SELECT U&'\\0041' UESCAPE 'a'",
    };
    for (reject) |sql| {
        try testing.expectError(
            error.ParseError,
            sqlforge.parse(testing.allocator, sql, .postgres),
        );
    }
}
