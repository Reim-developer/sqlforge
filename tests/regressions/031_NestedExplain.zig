// Regression 031: nested EXPLAIN accepted.
//
// Bug: EXPLAIN accepted another EXPLAIN as its inner
// statement.
// Failing behavior: "EXPLAIN EXPLAIN SELECT 1"
// parsed; SQLite rejects it (found by the
// million-scale generator differential).
// Fix: the inner statement of EXPLAIN must not be an
// EXPLAIN.

const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

test "regression 031: nested EXPLAIN rejects" {
    try testing.expectError(
        error.ParseError,
        sqlforge.parseOne(testing.allocator, "EXPLAIN EXPLAIN SELECT 1", .unified),
    );
    var parsed = try sqlforge.parseOne(testing.allocator, "EXPLAIN QUERY PLAN SELECT 1", .unified);
    defer parsed.deinit();
}
