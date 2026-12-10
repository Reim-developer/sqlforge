// Regression 026: REPLACE without INTO.
//
// Bug: REPLACE accepted a missing INTO keyword.
// Failing behavior: "REPLACE t VALUES (1)" parsed;
// SQLite requires INTO and PostgreSQL has no REPLACE
// statement (found by the million-scale generator
// differential).
// Fix: REPLACE requires INTO; INSERT keeps the
// PostgreSQL-optional form.

const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

test "regression 026: REPLACE requires INTO" {
    try testing.expectError(
        error.ParseError,
        sqlforge.parseOne(testing.allocator, "REPLACE t VALUES (1)", .unified),
    );
    var parsed = try sqlforge.parseOne(testing.allocator, "REPLACE INTO t VALUES (1)", .unified);
    defer parsed.deinit();
    var parsed2 = try sqlforge.parseOne(testing.allocator, "INSERT t VALUES (1)", .unified);
    defer parsed2.deinit();
}
