// Regression 005: postfix NOT NULL predicate rejected.
//
// Bug: the expression parser accepted the one-word SQLite
// postfix forms ISNULL and NOTNULL but not the two-word
// form "expr NOT NULL" (IS NOT NULL).
// Failing behavior: "SELECT x FROM t1 WHERE x NOT NULL"
// failed at NOT with "expected ';' or end of input"
// (found by the full SQLLogicTest extraction,
// evidence/slt_lang_aggfunc.test).
// Fix: NOT followed by NULL in postfix position parses as
// the negated IsNull node, at the same binding power as
// ISNULL and NOTNULL; NOT before IN, LIKE, BETWEEN, and
// the other infix forms is unaffected.

const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

test "regression 005: postfix NOT NULL parses as IS NOT NULL" {
    const cases = [_][]const u8{
        "SELECT x FROM t1 WHERE x NOT NULL ORDER BY x",
        "SELECT DISTINCT x FROM t1 WHERE x NOT NULL ORDER BY x",
        "SELECT a FROM t WHERE a NOT NULL AND b > 1",
        "SELECT a FROM t WHERE NOT a NOT NULL",
    };
    for (cases) |sql| {
        var parsed = try sqlforge.parseOne(testing.allocator, sql, .unified);
        defer parsed.deinit();
        const printed = try parsed.printStatementsAlloc(testing.allocator);
        defer testing.allocator.free(printed);
        try testing.expect(std.mem.indexOf(u8, printed, "IS NOT NULL") != null);
        var reparsed = try sqlforge.parseOne(testing.allocator, printed, .unified);
        defer reparsed.deinit();
        try testing.expect(parsed.eqlStatement(
            &parsed.statements[0],
            &reparsed,
            &reparsed.statements[0],
        ));
    }
}

test "regression 005: NOT infix forms unaffected" {
    const cases = [_][]const u8{
        "SELECT a FROM t WHERE a NOT IN (1, 2)",
        "SELECT a FROM t WHERE a NOT LIKE 'x%'",
        "SELECT a FROM t WHERE a NOT BETWEEN 1 AND 5",
        "SELECT a FROM t WHERE a NOTNULL",
        "SELECT a FROM t WHERE a ISNULL",
    };
    for (cases) |sql| {
        var parsed = try sqlforge.parseOne(testing.allocator, sql, .unified);
        defer parsed.deinit();
    }
}
