// Regression 042: GENERATED ALWAYS after a generated form.
//
// Bug: a GENERATED ALWAYS AS constraint accepted
// directly after a generated form without STORED or
// VIRTUAL.
// Failing behavior: "CREATE TABLE t (a INT AS (1)
// GENERATED ALWAYS AS (2))" parsed; SQLite rejects
// it, while the STORED and intervening-constraint
// forms are semantic errors (found by the clean
// million-scale generator run).
// Fix: a GENERATED ALWAYS form directly after an
// implicit generated form rejects.

const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

test "regression 042: adjacent double generated forms" {
    const reject = [_][]const u8{
        "CREATE TABLE t (a INT AS (1) GENERATED ALWAYS AS (2), b INT)",
        "CREATE TABLE t (a INT GENERATED ALWAYS AS (1) GENERATED ALWAYS AS (2), b INT)",
        "CREATE TABLE t (a INT GENERATED AS (1) GENERATED ALWAYS AS (2), b INT)",
    };
    for (reject) |sql| {
        try testing.expectError(
            error.ParseError,
            sqlforge.parseOne(testing.allocator, sql, .unified),
        );
    }
    const accept = [_][]const u8{
        "CREATE TABLE t (a INT AS (1) STORED GENERATED ALWAYS AS (2), b INT)",
        "CREATE TABLE t (a INT AS (1) NULL GENERATED ALWAYS AS (2), b INT)",
        "CREATE TABLE t (a INT AS (1) AS (2), b INT)",
    };
    for (accept) |sql| {
        var parsed = try sqlforge.parseOne(testing.allocator, sql, .unified);
        defer parsed.deinit();
    }
}
