// Regression 018: bare parameter and expression defaults.
//
// Bug: a column DEFAULT accepted any expression,
// including parameters and operators.
// Failing behavior: "CREATE TABLE t (a INT DEFAULT
// :name)" and "DEFAULT 1 + 2" parsed; SQLite rejects
// both (found by the grammar-based generator
// differential).
// Fix: a column default is a signed number, a literal, a
// keyword constant, a bare word (a string literal of
// the word text in SQLite), a PostgreSQL function call
// or typed literal, or a parenthesized expression. The
// printer parenthesizes non-literal defaults so they
// re-parse.

const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

test "regression 018: invalid column defaults reject" {
    const cases = [_][]const u8{
        "CREATE TABLE t (a INT DEFAULT :name)",
        "CREATE TABLE t (a INT DEFAULT ?)",
        "CREATE TABLE t (a INT DEFAULT 1 + 2)",
        "CREATE TABLE t (a TEXT DEFAULT 'x' || 'y')",
    };
    for (cases) |sql| {
        try testing.expectError(
            error.ParseError,
            sqlforge.parseOne(testing.allocator, sql, .unified),
        );
    }
}

test "regression 018: valid column defaults parse and round-trip" {
    const cases = [_][]const u8{
        "CREATE TABLE t (a INT DEFAULT -5)",
        "CREATE TABLE t (a INT DEFAULT (1 + 2))",
        "CREATE TABLE t (a TEXT DEFAULT 'x')",
        "CREATE TABLE t (a INT DEFAULT CURRENT_TIMESTAMP)",
        "CREATE TABLE t (a INT DEFAULT now())",
        "CREATE TABLE t (a INT DEFAULT (abs(-1)))",
        "CREATE TABLE t (a INT DEFAULT b)",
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
