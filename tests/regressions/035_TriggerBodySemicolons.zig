// Regression 035: trigger body statements without semicolons.
//
// Bug: trigger body statements accepted a missing
// semicolon, empty statements, and an empty body.
// Failing behavior: "CREATE TRIGGER tr AFTER INSERT
// ON t BEGIN SELECT 1 END" parsed; SQLite requires
// a semicolon after each body statement and at least
// one statement (found by the million-scale
// generator differential).
// Fix: each body statement requires its semicolon;
// an empty body rejects.

const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

test "regression 035: trigger body semicolons are required" {
    const reject = [_][]const u8{
        "CREATE TRIGGER tr AFTER INSERT ON t BEGIN SELECT 1 END",
        "CREATE TRIGGER tr AFTER INSERT ON t BEGIN ; SELECT 1; END",
        "CREATE TRIGGER tr AFTER INSERT ON t BEGIN SELECT 1;; END",
        "CREATE TRIGGER tr AFTER INSERT ON t BEGIN END",
    };
    for (reject) |sql| {
        try testing.expectError(
            error.ParseError,
            sqlforge.parseOne(testing.allocator, sql, .unified),
        );
    }
    var parsed = try sqlforge.parseOne(testing.allocator, "CREATE TRIGGER tr AFTER INSERT ON t BEGIN SELECT 1; UPDATE t SET a = 1; END", .unified);
    defer parsed.deinit();
}
