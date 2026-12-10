// Regression 040: bare ROLLUP, CUBE, and GROUPING items.
//
// Bug: ROLLUP, CUBE, and GROUPING in GROUP BY
// required their grouping-set forms.
// Failing behavior: "SELECT a FROM t GROUP BY CUBE"
// failed; SQLite reads bare CUBE, ROLLUP, and
// GROUPING as column references (found by the
// million-scale generator differential).
// Fix: the grouping-set forms require their
// parentheses or SETS keyword; otherwise the words
// parse as expressions.

const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

test "regression 040: bare grouping words parse as expressions" {
    const cases = [_][]const u8{
        "SELECT a FROM t GROUP BY CUBE",
        "SELECT a FROM t GROUP BY ROLLUP",
        "SELECT a FROM t GROUP BY GROUPING = 1",
        "SELECT a FROM t GROUP BY CUBE (a)",
    };
    for (cases) |sql| {
        var parsed = try sqlforge.parseOne(testing.allocator, sql, .sqlite);
        defer parsed.deinit();
    }
    // GROUPING SETS is a PostgreSQL form; SQLite
    // rejects it.
    try testing.expectError(
        error.ParseError,
        sqlforge.parseOne(testing.allocator, "SELECT a FROM t GROUP BY GROUPING SETS ((a))", .sqlite),
    );
}
