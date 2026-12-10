// Regression 062: SQLite join-word forms were
// rejected.
//
// Bug: the join parser accepted only the standard
// keyword combinations, rejected ON/USING after
// NATURAL, and rejected ON/USING with no join.
// Failing behavior: "SELECT * FROM t1 INNER OUTER
// JOIN t2", "SELECT * FROM t1 NATURAL JOIN t2 ON
// t1.a = t2.b", and "SELECT * FROM t1 USING (a)"
// rejected; SQLite parses all three and reports the
// problems semantically (SQLite TCL test corpus).
// Fix: up to three join words are collected and the
// kind derived from them; constraints parse after
// NATURAL; a join-less constraint parses and is
// dropped. PostgreSQL keeps the standard
// combinations only.

const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

test "regression 062: join-word forms" {
    const cases = [_][]const u8{
        "SELECT * FROM t1 INNER OUTER JOIN t2",
        "SELECT * FROM t1 LEFT BOGUS JOIN t2",
        "SELECT * FROM t1 NATURAL JOIN t2 ON t1.a = t2.b",
        "SELECT * FROM t1 USING (a)",
        "SELECT * FROM t1 NATURAL LEFT FULL JOIN t2",
    };
    for (cases) |sql| {
        var parsed = try sqlforge.parseOne(testing.allocator, sql, .sqlite);
        defer parsed.deinit();
        const printed = try parsed.printStatementsAlloc(testing.allocator);
        defer testing.allocator.free(printed);
        var reparsed = try sqlforge.parseOne(testing.allocator, printed, .sqlite);
        defer reparsed.deinit();
    }
    try testing.expectError(error.NotImplemented, sqlforge.parseOne(testing.allocator, "SELECT * FROM t1 INNER OUTER JOIN t2", .postgres));
}
