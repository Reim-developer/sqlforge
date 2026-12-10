// Regression 014: subquery assignment value with operator.
//
// Bug: an assignment value starting with a
// parenthesized query was always parsed as a query
// value, so an operator after the closing parenthesis
// (making the value a subquery expression) failed.
// Failing behavior: "UPDATE t SET a = (SELECT 1) OR b"
// failed at OR (found by the grammar-based generator
// differential).
// Fix: the query-value path is taken only when the
// parenthesized query continues past its closing
// parenthesis (atSubqueryStart); otherwise the value
// parses as an expression.

const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

test "regression 014: assignment values with subqueries" {
    const cases = [_][]const u8{
        "UPDATE t SET a = (SELECT 1) OR b",
        "UPDATE t SET a = (SELECT 1) + 1",
        "UPDATE t SET a = (SELECT 1)",
        "UPDATE t SET a = (SELECT 1 UNION SELECT 2)",
        "UPDATE t SET a = ((SELECT 1), 2)",
        "UPDATE t SET a = (SELECT max(b) FROM u) WHERE a > 0",
        "INSERT INTO t VALUES (1) ON CONFLICT (a) DO UPDATE SET b = (SELECT 1) || 'x'",
    };
    try testing.expectError(
        error.ParseError,
        sqlforge.parseOne(testing.allocator, "UPDATE t SET a = ((SELECT 1) UNION (SELECT 2))", .sqlite),
    );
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
