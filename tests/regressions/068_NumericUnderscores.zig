// Regression 068: malformed numeric underscores.
//
// Bug: numeric literals accepted underscores in any
// position.
// Failing behavior: "SELECT 123__456" parsed;
// underscores must sit between two digits (SQLite
// TCL test corpus). SQLite 3.47+ accepts the
// well-formed separators; the 3.45.1 differential
// oracle rejects them, which the TCL divergence
// list classifies.
// Fix: the lexer validates underscore placement.

const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

test "regression 068: underscore placement in numbers" {
    const reject = [_][]const u8{
        "SELECT 123__456",
        "SELECT 1_",
        "SELECT 1_.5",
        "SELECT 1._5",
    };
    for (reject) |sql| {
        try testing.expectError(
            error.ParseError,
            sqlforge.parseOne(testing.allocator, sql, .sqlite),
        );
    }
    var parsed = try sqlforge.parseOne(testing.allocator, "SELECT 1_000, 1_0.5_5", .sqlite);
    defer parsed.deinit();
}
