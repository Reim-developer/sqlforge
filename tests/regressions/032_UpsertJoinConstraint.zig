// Regression 032: upsert rule rejected constrained joins.
//
// Bug: ON CONFLICT rejected after every SELECT source
// with a FROM clause and no WHERE clause.
// Failing behavior: "INSERT INTO t SELECT ... FROM t
// JOIN u ON a = x ON CONFLICT DO NOTHING" rejected;
// SQLite accepts it because the join constraint makes
// ON unambiguous, and accepts compound sources whose
// rightmost core ends in a constrained join (found by
// the million-scale generator differential).
// Fix: the rule inspects the rightmost SELECT core
// and allows ON CONFLICT when it ends in a join with
// an ON or USING constraint.

const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

test "regression 032: ON CONFLICT after constrained joins" {
    const accept = [_][]const u8{
        "INSERT INTO t SELECT a FROM t JOIN u ON a = x ON CONFLICT DO NOTHING",
        "INSERT INTO t SELECT a FROM t JOIN u USING (a) ON CONFLICT DO NOTHING",
        "INSERT INTO t VALUES (1) UNION SELECT x FROM u JOIN t ON x = a ON CONFLICT DO NOTHING",
    };
    for (accept) |sql| {
        var parsed = try sqlforge.parseOne(testing.allocator, sql, .unified);
        defer parsed.deinit();
    }
    const reject = [_][]const u8{
        "INSERT INTO t SELECT a FROM t NATURAL JOIN u ON CONFLICT DO NOTHING",
        "INSERT INTO t SELECT a FROM t CROSS JOIN u ON CONFLICT DO NOTHING",
        "INSERT INTO t VALUES (1) UNION SELECT x FROM u ON CONFLICT DO NOTHING",
    };
    for (reject) |sql| {
        try testing.expectError(
            error.ParseError,
            sqlforge.parseOne(testing.allocator, sql, .unified),
        );
    }
}
