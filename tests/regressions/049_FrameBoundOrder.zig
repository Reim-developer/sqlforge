// Regression 049: out-of-order window frame bounds
// parsed.
//
// Bug: parseFrame checked only the UNBOUNDED ends, not
// the relative order of the two bounds.
// Failing behavior: "ROWS 1 FOLLOWING" and "ROWS
// BETWEEN CURRENT ROW AND 1 PRECEDING" parsed; SQLite
// rejects both as unsupported frame specifications.
// Found by the SQLite statement-form audit.
// Fix: bounds carry a frame-order rank (UNBOUNDED
// PRECEDING, expr PRECEDING, CURRENT ROW, expr
// FOLLOWING, UNBOUNDED FOLLOWING); a start rank above
// the end rank rejects. A single-bound frame ends at
// CURRENT ROW. Bounds of the same class keep their
// written order, as in SQLite.

const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

test "regression 049: out-of-order frame bounds reject" {
    const cases = [_][]const u8{
        "SELECT sum(a) OVER (ORDER BY a ROWS 1 FOLLOWING) FROM t",
        "SELECT sum(a) OVER (ORDER BY a ROWS BETWEEN CURRENT ROW AND 1 PRECEDING) FROM t",
        "SELECT sum(a) OVER (ORDER BY a RANGE BETWEEN 1 FOLLOWING AND CURRENT ROW) FROM t",
        "SELECT sum(a) OVER (ORDER BY a GROUPS BETWEEN CURRENT ROW AND UNBOUNDED PRECEDING) FROM t",
    };
    for (cases) |sql| {
        try testing.expectError(
            error.ParseError,
            sqlforge.parseOne(testing.allocator, sql, .unified),
        );
    }
}

test "regression 049: ordered frame bounds parse" {
    const cases = [_][]const u8{
        "SELECT sum(a) OVER (ORDER BY a ROWS BETWEEN 1 FOLLOWING AND 2 FOLLOWING) FROM t",
        "SELECT sum(a) OVER (ORDER BY a ROWS BETWEEN 2 FOLLOWING AND 1 FOLLOWING) FROM t",
        "SELECT sum(a) OVER (ORDER BY a ROWS BETWEEN 1 PRECEDING AND 2 PRECEDING) FROM t",
        "SELECT sum(a) OVER (ORDER BY a ROWS BETWEEN CURRENT ROW AND CURRENT ROW) FROM t",
        "SELECT sum(a) OVER (ORDER BY a ROWS UNBOUNDED PRECEDING) FROM t",
        "SELECT sum(a) OVER (ORDER BY a ROWS BETWEEN 1 FOLLOWING AND UNBOUNDED FOLLOWING) FROM t",
    };
    for (cases) |sql| {
        var parsed = try sqlforge.parseOne(testing.allocator, sql, .unified);
        defer parsed.deinit();
    }
}
