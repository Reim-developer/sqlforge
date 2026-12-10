// Regression 016: PostgreSQL TABLE command rejected.
//
// Bug: the TABLE command parsed in no query position.
// Failing behavior: "TABLE t", "SELECT EXISTS (TABLE t)",
// and "SELECT * FROM t INTERSECT TABLE t" failed with
// "expected SELECT" (found by the grammar-based
// generator differential).
// Fix: TABLE [ONLY] name [*] parses as a query body
// equivalent to SELECT * FROM name, in statement,
// subquery, and set-operation positions.
//
// PostgreSQL support is parked: the TABLE command is
// a PostgreSQL form, so SQLite mode rejects it. This
// regression now pins the SQLite-mode rejection; the
// accept cases return when PostgreSQL resumes.

const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

test "regression 016: TABLE command rejects in sqlite mode" {
    const cases = [_][]const u8{
        "TABLE t",
        "TABLE ONLY t",
        "TABLE t ORDER BY a LIMIT 1",
        "SELECT EXISTS (TABLE t)",
        "SELECT * FROM t INTERSECT TABLE t",
        "SELECT * FROM t WHERE a IN (TABLE u)",
        "WITH c AS (TABLE t) SELECT * FROM c",
    };
    for (cases) |sql| {
        try testing.expectError(
            error.ParseError,
            sqlforge.parseOne(testing.allocator, sql, .sqlite),
        );
    }
}
