// Regression 034: GENERATED clause after other constraints.
//
// Bug: the GENERATED form of a generated column
// parsed after other column constraints and after a
// constraint name.
// Failing behavior: "CREATE TABLE t (a INT NULL
// GENERATED AS (1))" parsed; SQLite requires the
// GENERATED form before other constraints and
// rejects it after a constraint name (found by the
// million-scale generator differential).
// Fix: the GENERATED form parses only immediately
// after the type name (named identity clauses keep
// the PostgreSQL form); the printer writes the AS
// short form elsewhere so output re-parses.

const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

test "regression 034: GENERATED position is enforced" {
    const reject = [_][]const u8{
        "CREATE TABLE t (a INT NULL GENERATED AS (1), b INT)",
        "CREATE TABLE t (a INT CONSTRAINT c GENERATED AS (1), b INT)",
        "CREATE TABLE t (a INT AS (1) GENERATED AS (2), b INT)",
    };
    for (reject) |sql| {
        try testing.expectError(
            error.ParseError,
            sqlforge.parseOne(testing.allocator, sql, .sqlite),
        );
    }
    const accept = [_][]const u8{
        "CREATE TABLE t (a INT GENERATED AS (1) NULL, b INT)",
        "CREATE TABLE t (a INT NULL AS (1), b INT)",
        "CREATE TABLE t (a INT CONSTRAINT c AS (1), b INT)",
    };
    // Named identity clauses are a PostgreSQL form.
    try testing.expectError(
        error.ParseError,
        sqlforge.parseOne(testing.allocator, "CREATE TABLE t (a INT CONSTRAINT c GENERATED ALWAYS AS IDENTITY, b INT)", .sqlite),
    );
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
}
