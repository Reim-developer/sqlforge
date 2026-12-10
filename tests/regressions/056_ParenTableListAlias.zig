// Regression 056: parenthesized table lists and
// parenthesized-join aliases were rejected.
//
// Bug: a parenthesized table expression accepted one
// table expression and no alias.
// Failing behavior: "SELECT 1 FROM t1, (t1 AS a0,
// t1)" and "SELECT c.* FROM (a, b) AS c" rejected;
// SQLite accepts both (SQLite TCL test corpus).
// Fix: comma lists inside parentheses form cross
// joins, and the parenthesized form carries an alias
// written inside or after the parentheses.

const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

test "regression 056: parenthesized table lists and aliases" {
    const cases = [_][]const u8{
        "SELECT 1 FROM t1, (t1 AS a0, t1)",
        "SELECT c.* FROM (a, b) AS c",
        "SELECT * FROM t5 JOIN ((t4 JOIN (t5 JOIN t6)) t7)",
    };
    for (cases) |sql| {
        var parsed = try sqlforge.parseOne(testing.allocator, sql, .sqlite);
        defer parsed.deinit();
        const printed = try parsed.printStatementsAlloc(testing.allocator);
        defer testing.allocator.free(printed);
        var reparsed = try sqlforge.parseOne(testing.allocator, printed, .sqlite);
        defer reparsed.deinit();
    }
}
