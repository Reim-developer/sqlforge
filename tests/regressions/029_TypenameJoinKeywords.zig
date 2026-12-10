// Regression 029: join keywords accepted as type words.
//
// Bug: type names accepted join keywords such as LEFT.
// Failing behavior: "CREATE TABLE t (a LEFT)" and
// "CAST(1 AS LEFT)" parsed; SQLite rejects join
// keywords in type names (found by the million-scale
// generator differential).
// Fix: type words reject the join-keyword set, as
// collation names do.

const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

test "regression 029: join keywords reject as type words" {
    const reject = [_][]const u8{
        "CREATE TABLE t (a LEFT)",
        "CREATE TABLE t (a UNSIGNED LEFT BIG INT)",
        "SELECT CAST(1 AS LEFT)",
        "SELECT CAST(1 AS INDEXED)",
        "SELECT CAST(1 AS NATURAL)",
    };
    for (reject) |sql| {
        try testing.expectError(
            error.ParseError,
            sqlforge.parseOne(testing.allocator, sql, .unified),
        );
    }
    var parsed = try sqlforge.parseOne(testing.allocator, "CREATE TABLE t (a DOUBLE PRECISION, b TIMESTAMP WITH TIME ZONE)", .unified);
    defer parsed.deinit();
}
