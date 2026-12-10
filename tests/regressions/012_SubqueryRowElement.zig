// Regression 012: subquery as first row element rejected.
//
// Bug: the query-start lookahead peeked past nested
// parentheses, so a parenthesized subquery in first
// position of a row value or IN list was misread as a
// parenthesized query operand and the following comma
// or operator failed.
// Failing behavior: "SELECT ((SELECT 1), 2)" and
// "SELECT a IN ((SELECT 1), (2)) FROM t" failed with
// "unexpected ',', expected ')'" (found by the
// grammar-based generator differential).
// Fix: atSubqueryStart treats a parenthesized query as
// a query operand only when the query continues past
// the closing parenthesis (set operation, ORDER BY,
// LIMIT); otherwise the inner query is a subquery
// expression element.

const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

test "regression 012: subquery row elements parse" {
    const cases = [_][]const u8{
        "SELECT ((SELECT 1), 2)",
        "SELECT ((SELECT 1) + 1, 2)",
        "SELECT ((VALUES (1)), 2)",
        "SELECT (1, 2) IN (((SELECT 1), 2))",
        "SELECT a IN ((SELECT 1), (2)) FROM t",
        "SELECT avg(DISTINCT (a) IN ((SELECT 1), (2))) FROM t",
        "SELECT ((SELECT 1))",
        "SELECT (x, (SELECT 1)) FROM t",
        "SELECT a = ANY ((SELECT 1)) FROM t",
    };
    // Parenthesized compound arms are a PostgreSQL
    // form; SQLite rejects them.
    const reject = [_][]const u8{
        "SELECT ((SELECT 1) UNION (SELECT 2))",
        "SELECT ((SELECT 1) ORDER BY 1)",
        "SELECT * FROM ((SELECT 1) UNION (SELECT 2))",
    };
    for (reject) |sql| {
        try testing.expectError(
            error.ParseError,
            sqlforge.parseOne(testing.allocator, sql, .sqlite),
        );
    }
    for (cases) |sql| {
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
