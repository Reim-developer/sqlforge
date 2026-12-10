// Regression 027: VALUES insert source with set operations.
//
// Bug: an INSERT VALUES source stopped at the rows, so
// a following set operation failed to parse.
// Failing behavior: "INSERT INTO t VALUES (1) UNION
// SELECT 2" failed at UNION; SQLite accepts it (found
// by the million-scale generator differential).
// Fix: a VALUES source followed by a set operation or
// query clause reparses as a query.

const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

test "regression 027: VALUES source continues as a query" {
    const cases = [_][]const u8{
        "INSERT INTO t VALUES (1) UNION SELECT 2",
        "INSERT INTO t VALUES (1) UNION SELECT 2 ORDER BY 1",
        "REPLACE INTO t VALUES (1) UNION VALUES (2)",
        "INSERT INTO t VALUES (1) ON CONFLICT DO NOTHING",
        "INSERT INTO t VALUES (1), (2)",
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
