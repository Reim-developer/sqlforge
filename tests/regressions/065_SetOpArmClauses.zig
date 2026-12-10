// Regression 065: ORDER BY and LIMIT on compound arms.
//
// Bug: ORDER BY and LIMIT before a set operation were
// accepted by wrapping the arm as a parenthesized
// query, and parenthesized compound arms were
// accepted everywhere.
// Failing behavior: "SELECT a FROM t ORDER BY a UNION
// SELECT a FROM t" and "(SELECT 1) UNION (SELECT 2)"
// parsed; SQLite rejects both (SQLite TCL test
// corpus, verified against SQLite 3.45.1).
// Fix: arm-level ORDER BY/LIMIT followed by a set
// operation fails; a parenthesized query body is
// admitted only inside expression and table
// parentheses and takes no ORDER BY, LIMIT, or set
// operation. A VALUES tail likewise takes no
// ORDER BY or LIMIT.

const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

test "regression 065: compound arm clauses reject" {
    const reject = [_][]const u8{
        "SELECT a FROM t ORDER BY a UNION SELECT a FROM t",
        "SELECT a FROM t LIMIT 1 UNION SELECT a FROM t",
        "SELECT a FROM t ORDER BY a LIMIT 1 UNION ALL SELECT a FROM t",
        "SELECT 1 UNION SELECT 2 ORDER BY 1 UNION SELECT 3",
        "(SELECT 1) UNION (SELECT 2)",
        "SELECT ((SELECT 1) UNION (SELECT 2))",
        "SELECT ((SELECT 1) ORDER BY 1)",
        "VALUES (1) ORDER BY 1",
        "VALUES (1) LIMIT 1",
        "VALUES (1) UNION VALUES (2) ORDER BY 1",
        "SELECT 1 UNION VALUES (2) ORDER BY 1",
        "WITH q AS ((SELECT 1)) SELECT * FROM q",
        "SELECT EXISTS ((SELECT 1))",
    };
    for (reject) |sql| {
        try testing.expectError(
            error.ParseError,
            sqlforge.parseOne(testing.allocator, sql, .sqlite),
        );
    }
    const accept = [_][]const u8{
        "SELECT a FROM t UNION SELECT a FROM t ORDER BY a LIMIT 1",
        "VALUES (1) UNION SELECT 2 ORDER BY 1",
        "SELECT ((SELECT 1))",
        "SELECT * FROM ((SELECT 1))",
        "SELECT 1 IN ((SELECT 1))",
        "SELECT * FROM (VALUES (1) UNION VALUES (2)) ORDER BY 1",
    };
    for (accept) |sql| {
        var parsed = try sqlforge.parseOne(testing.allocator, sql, .sqlite);
        defer parsed.deinit();
        const printed = try parsed.printStatementsAlloc(testing.allocator);
        defer testing.allocator.free(printed);
        var reparsed = try sqlforge.parseOne(testing.allocator, printed, .sqlite);
        defer reparsed.deinit();
        try testing.expect(parsed.eqlStatement(
            &parsed.statements[0],
            &reparsed,
            &reparsed.statements[0],
        ));
    }
}
