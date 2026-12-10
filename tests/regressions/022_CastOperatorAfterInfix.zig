// Regression 022: :: cast after infix forms and clauses.
//
// Bug: the :: cast operator parsed only after primaries,
// and its type name swallowed following clause keywords
// as type words.
// Failing behavior: "SELECT a IN (1, 2)::INT FROM t"
// failed at ::, and "SELECT a::INT WINDOW w AS
// (PARTITION BY a) FROM t" failed at the window clause
// (found by the grammar-based generator differential).
// Fix: the Pratt loop accepts :: after IS, IN, BETWEEN,
// and LIKE forms, and the type name after :: follows
// PostgreSQL type-name rules so clause keywords end it.

const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

test "regression 022: :: after infix forms parses" {
    const cases = [_][]const u8{
        "SELECT a IN (1, 2)::INT FROM t",
        "SELECT a IS NOT FALSE::REAL FROM t",
        "SELECT a BETWEEN 1 AND 2::INT FROM t",
        "SELECT a::INT FROM t WINDOW w AS (PARTITION BY a)",
        "SELECT a::INT WINDOW w AS (PARTITION BY a)",
        "SELECT x::TIMESTAMP WITH TIME ZONE FROM t",
        "SELECT x::INTERVAL YEAR TO MONTH FROM t",
        "SELECT OVERLAY(a::INT PLACING 'y' FROM 1 FOR 2) FROM t",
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
