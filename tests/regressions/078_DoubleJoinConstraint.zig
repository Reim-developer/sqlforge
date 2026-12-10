// Regression 078: second join constraint folded.
//
// Bug: an ON or USING after a join that already
// carries a constraint was folded into a comma-join
// constraint, and the printer emitted both
// constraints, which does not re-parse.
// Failing behavior: "SELECT * FROM t1, t2 LEFT JOIN
// t3 ON t2.dt3 ON t2.d = 1" parsed and printed with
// two ON clauses; SQLite rejects the second
// constraint as a syntax error (found by the 5M
// mutation run, mutation 1374185).
// Fix: a constraint after a constrained join fails;
// ON CONFLICT after a constrained join remains the
// upsert clause.

const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

test "regression 078: one constraint per join" {
    const reject = [_][]const u8{
        "SELECT * FROM t1, t2 LEFT JOIN t3 ON t2.dt3 ON t2.d = 1",
        "SELECT * FROM t1 JOIN t2 ON 1 ON 2",
        "SELECT * FROM t1 JOIN t2 USING (a) ON 1",
        "SELECT * FROM t1 JOIN t2 ON 1 USING (a)",
    };
    for (reject) |sql| {
        try testing.expectError(
            error.ParseError,
            sqlforge.parseOne(testing.allocator, sql, .sqlite),
        );
    }
    const accept = [_][]const u8{
        "SELECT * FROM t1, t2 ON 1",
        "SELECT * FROM t1 CROSS JOIN t2 ON 1",
        "INSERT INTO t SELECT a FROM t JOIN u ON a = x ON CONFLICT DO NOTHING",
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
