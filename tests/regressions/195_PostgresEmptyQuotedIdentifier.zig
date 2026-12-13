//! Regression 195: empty quoted identifiers accepted
//! in PostgreSQL mode.
//!
//! Bug: SELECT "" FROM t, CREATE TABLE "" (x int),
//! and SELECT a AS "" FROM t all parsed. PostgreSQL
//! 19.0 rejects a zero-length delimited identifier
//! in every position. Fix: PostgreSQL lexing rejects
//! "" and U&"" at the token; the empty string
//! literal stays valid, and SQLite quoting is
//! unchanged.

const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

test "195: empty quoted identifier rejects in postgres mode" {
    const reject = [_][]const u8{
        "SELECT \"\" FROM t",
        "CREATE TABLE \"\" (x int)",
        "SELECT a AS \"\" FROM t",
        "SELECT U&\"\" FROM t",
    };
    for (reject) |sql| {
        try testing.expectError(
            error.ParseError,
            sqlforge.parse(testing.allocator, sql, .postgres),
        );
    }
    var parsed = try sqlforge.parse(testing.allocator, "SELECT ''", .postgres);
    parsed.deinit();
}
