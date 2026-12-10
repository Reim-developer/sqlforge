// Regression 033: string-literal names rejected.
//
// Bug: string literals rejected as column, table,
// constraint, and index names.
// Failing behavior: "CREATE TABLE t ('x' INT)" and
// "SELECT * FROM 't'" failed; SQLite's nm rule
// accepts string literals as names in those
// positions (found by the million-scale generator
// differential).
// Fix: those name positions accept a string literal
// and intern its decoded content.

const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

test "regression 033: string-literal names parse" {
    const cases = [_][]const u8{
        "CREATE TABLE t ('x' INT)",
        "CREATE TABLE 'g' (a INT)",
        "SELECT * FROM 't'",
        "CREATE TABLE t (a INT, CONSTRAINT 'c' UNIQUE (a))",
        "CREATE INDEX 'i' ON t (a)",
        "CREATE TABLE t ('a b' INT)",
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
