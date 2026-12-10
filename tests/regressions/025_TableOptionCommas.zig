// Regression 025: table options without commas.
//
// Bug: CREATE TABLE options parsed without the commas
// that separate them.
// Failing behavior: "CREATE TABLE t (a INT PRIMARY
// KEY) STRICT WITHOUT ROWID" parsed; SQLite rejects
// it (found by the million-scale generator
// differential).
// Fix: options after the first require a comma.

const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

test "regression 025: table options require commas" {
    const reject = [_][]const u8{
        "CREATE TABLE t (a INT PRIMARY KEY) STRICT WITHOUT ROWID",
        "CREATE TABLE t (a INT PRIMARY KEY) WITHOUT ROWID STRICT",
        "CREATE TABLE t (a INT) STRICT STRICT",
        "CREATE TABLE t (a INT) STRICT,",
    };
    for (reject) |sql| {
        try testing.expectError(
            error.ParseError,
            sqlforge.parseOne(testing.allocator, sql, .unified),
        );
    }
    const accept = [_][]const u8{
        "CREATE TABLE t (a INT PRIMARY KEY) STRICT, WITHOUT ROWID",
        "CREATE TABLE t (a INT) STRICT, STRICT",
        "CREATE TABLE t (a INT)",
    };
    for (accept) |sql| {
        var parsed = try sqlforge.parseOne(testing.allocator, sql, .unified);
        defer parsed.deinit();
    }
}
