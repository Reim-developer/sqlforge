// Regression 007: DISTINCT with empty argument list rejected.
//
// Bug: the function-call parser required an argument
// after DISTINCT or ALL. SQLite parses count(DISTINCT)
// and rejects it only semantically (wrong argument
// count), so a parser must accept the form.
// Failing behavior: "SELECT count(DISTINCT) FROM t"
// failed with "expected expression, found ')'" (found
// by the grammar-based generator differential).
// Fix: after DISTINCT or ALL, an immediate closing
// parenthesis yields a call with no arguments.

const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

test "regression 007: DISTINCT with no arguments parses" {
    const cases = [_][]const u8{
        "SELECT count(DISTINCT) FROM t",
        "SELECT sum(DISTINCT) FROM t",
        "SELECT total(ALL) FROM t",
        "SELECT count(DISTINCT a) FROM t",
        "SELECT count(*) FROM t",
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
