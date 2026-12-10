// Regression 079: TRUE and FALSE before a dot.
//
// Bug: TRUE and FALSE always lexed as literals in
// primary position, so a qualified name starting with
// them failed at the dot.
// Failing behavior: "SELECT 9 IN (false.false)"
// rejected; SQLite reads false.false as a qualified
// column name (SQLite TCL test corpus).
// Fix: TRUE and FALSE take the literal form only
// without a following '(' or '.'; before a dot they
// parse as qualified names. NULL and CURRENT_DATE
// before a dot remain syntax errors, as in SQLite.

const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

test "regression 079: true and false as name parts" {
    const accept = [_][]const u8{
        "SELECT 9 IN (false.false)",
        "SELECT true.x FROM t",
        "SELECT false",
        "SELECT true",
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
    const reject = [_][]const u8{
        "SELECT null.x",
        "SELECT current_date.x",
    };
    for (reject) |sql| {
        try testing.expectError(
            error.ParseError,
            sqlforge.parseOne(testing.allocator, sql, .sqlite),
        );
    }
}
