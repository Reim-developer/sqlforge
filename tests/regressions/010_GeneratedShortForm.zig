// Regression 010: generated column short form rejected.
//
// Bug: the column constraint loop did not recognize AS
// as a constraint start, so the SQLite short form of a
// generated column (AS (expr) without GENERATED) failed
// unless a type name absorbed it.
// Failing behavior: "CREATE TABLE t (a INT, b AS (a + 1)
// STORED)" failed at AS (found by the grammar-based
// generator differential).
// Fix: AS starts a generated column constraint, parsed
// by the existing generated-column parser; constraints
// after the generated clause continue normally.

const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

test "regression 010: generated short form parses" {
    const cases = [_][]const u8{
        "CREATE TABLE t (a INT, b AS (a + 1) STORED)",
        "CREATE TABLE t (a INT, b AS (a + 1) VIRTUAL)",
        "CREATE TABLE t (a INT, b AS (a + 1))",
        "CREATE TABLE t (a INT, b INT AS (a + 1) STORED CHECK (b > 0))",
        "CREATE TABLE t (a INT, b GENERATED ALWAYS AS (a + 1) STORED)",
        "CREATE TABLE t (a INT, b INT CONSTRAINT c1 AS (a + 1) STORED)",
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
