// Regression 066: standalone OFFSET accepted.
//
// Bug: OFFSET without LIMIT parsed in SQLite mode.
// Failing behavior: "SELECT 1 OFFSET 2" parsed;
// SQLite requires LIMIT before OFFSET (SQLite TCL
// test corpus).
// Fix: a bare OFFSET is a PostgreSQL form; SQLite
// mode leaves it unconsumed, so the statement fails.

const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

test "regression 066: OFFSET requires LIMIT in sqlite mode" {
    try testing.expectError(
        error.ParseError,
        sqlforge.parseOne(testing.allocator, "SELECT 1 OFFSET 2", .sqlite),
    );
    var parsed = try sqlforge.parseOne(testing.allocator, "SELECT 1 LIMIT 1 OFFSET 2", .sqlite);
    defer parsed.deinit();
    var parsed2 = try sqlforge.parseOne(testing.allocator, "SELECT 1 LIMIT 2, 1", .sqlite);
    defer parsed2.deinit();
}
