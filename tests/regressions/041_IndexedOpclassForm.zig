// Regression 041: operator class after a bare expression.
//
// Bug: an operator class name accepted after a bare
// indexed expression.
// Failing behavior: "CREATE INDEX i ON kv (v, v,
// 'x' k)" parsed; neither dialect permits an
// operator class there (found by the million-scale
// generator differential).
// Fix: an operator class follows a column name or a
// parenthesized expression only.

const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

test "regression 041: operator class position is restricted" {
    const accept = [_][]const u8{
        "CREATE INDEX i ON t (a btree)",
        "CREATE INDEX i ON t ((a + 1) int4_ops)",
        "CREATE INDEX i ON t (abs(a))",
    };
    for (accept) |sql| {
        var parsed = try sqlforge.parseOne(testing.allocator, sql, .unified);
        defer parsed.deinit();
    }
    try testing.expectError(
        error.ParseError,
        sqlforge.parseOne(testing.allocator, "CREATE INDEX i ON kv (v, v, 'x' k)", .unified),
    );
}
