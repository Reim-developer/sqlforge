// Regression 039: comma join constraints and LEFT NATURAL.
//
// Bug: comma joins rejected ON and USING constraints,
// CROSS JOIN rejected constraints, and LEFT NATURAL
// JOIN rejected.
// Failing behavior: "SELECT * FROM t, u USING (a)"
// and "SELECT * FROM t LEFT NATURAL JOIN u" failed;
// SQLite accepts both (found by the million-scale
// generator differential).
// Fix: comma joins carry constraints as cross joins,
// CROSS JOIN accepts constraints, and NATURAL may
// follow LEFT, RIGHT, and FULL.

const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

test "regression 039: comma and cross join constraints parse" {
    const cases = [_][]const u8{
        "SELECT * FROM t, u USING (a)",
        "SELECT * FROM t, u ON a = x",
        "SELECT * FROM t LEFT JOIN u, t AS q USING (a)",
        "SELECT * FROM t CROSS JOIN u ON a = x",
        "SELECT * FROM t LEFT NATURAL JOIN u",
        "SELECT * FROM t FULL OUTER NATURAL JOIN u",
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
