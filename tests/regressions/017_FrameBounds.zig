// Regression 017: invalid window frame bounds accepted.
//
// Bug: UNBOUNDED FOLLOWING parsed as a frame start and
// UNBOUNDED PRECEDING as a frame end.
// Failing behavior: "sum(a) OVER (ORDER BY a RANGE
// BETWEEN UNBOUNDED FOLLOWING AND CURRENT ROW)" parsed
// (found by the grammar-based generator differential).
// Fix: frame bounds are checked against their position:
// a start bound is never UNBOUNDED FOLLOWING and an end
// bound is never UNBOUNDED PRECEDING.

const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

test "regression 017: invalid frame bounds reject" {
    const cases = [_][]const u8{
        "SELECT sum(a) OVER (ORDER BY a RANGE BETWEEN UNBOUNDED FOLLOWING AND CURRENT ROW) FROM t",
        "SELECT sum(a) OVER (ORDER BY a ROWS BETWEEN CURRENT ROW AND UNBOUNDED PRECEDING) FROM t",
        "SELECT sum(a) OVER (ORDER BY a GROUPS UNBOUNDED FOLLOWING) FROM t",
    };
    for (cases) |sql| {
        try testing.expectError(
            error.ParseError,
            sqlforge.parseOne(testing.allocator, sql, .unified),
        );
    }
}

test "regression 017: valid frame bounds parse" {
    const cases = [_][]const u8{
        "SELECT sum(a) OVER (ORDER BY a RANGE BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) FROM t",
        "SELECT sum(a) OVER (ORDER BY a ROWS BETWEEN 2 FOLLOWING AND 5 FOLLOWING) FROM t",
        "SELECT sum(a) OVER (ORDER BY a ROWS UNBOUNDED PRECEDING) FROM t",
    };
    for (cases) |sql| {
        var parsed = try sqlforge.parseOne(testing.allocator, sql, .unified);
        defer parsed.deinit();
    }
}
