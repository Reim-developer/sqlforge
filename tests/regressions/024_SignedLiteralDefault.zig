// Regression 024: signed literal column defaults.
//
// Bug: a column default accepted a sign only before a
// number, and the printer wrote signed non-number
// literals bare.
// Failing behavior: "DEFAULT (-'x')" parsed, printed
// as "DEFAULT -'x'", and failed to reparse; SQLite
// accepts signed string, blob, NULL, and CURRENT_*
// defaults and rejects signed TRUE (found by the
// million-scale generator differential).
// Fix: the parser accepts a sign before any literal
// except TRUE and FALSE; the printer writes signed
// non-number literals parenthesized.

const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

test "regression 024: signed literal defaults round-trip" {
    const cases = [_][]const u8{
        "CREATE TABLE t (a INT DEFAULT -'x')",
        "CREATE TABLE t (a INT DEFAULT (-'x'))",
        "CREATE TABLE t (a INT DEFAULT +x'00')",
        "CREATE TABLE t (a INT DEFAULT +NULL)",
        "CREATE TABLE t (a INT DEFAULT -CURRENT_DATE)",
        "CREATE TABLE t (a INT DEFAULT -5)",
        "CREATE TABLE t (a INT DEFAULT (-TRUE))",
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

test "regression 024: signed TRUE defaults reject" {
    try testing.expectError(
        error.ParseError,
        sqlforge.parseOne(testing.allocator, "CREATE TABLE t (a INT DEFAULT -TRUE)", .unified),
    );
}
