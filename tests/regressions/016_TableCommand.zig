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

const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

test "regression 016: TABLE command parses as a query" {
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
        var parsed = try sqlforge.parseOne(testing.allocator, sql, .unified);
        defer parsed.deinit();
        const printed = try parsed.printStatementsAlloc(testing.allocator);
        defer testing.allocator.free(printed);
        var reparsed = try sqlforge.parseOne(testing.allocator, printed, .unified);
        defer reparsed.deinit();
        try testing.expect(parsed.eqlStatement(
            &parsed.statements[0],
            &reparsed,
            &reparsed.statements[0],
        ));
    }
}
