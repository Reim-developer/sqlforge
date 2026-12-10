// Regression 048: DEFERRABLE column constraints and
// table CHECK conflict clauses rejected.
//
// Bug: DEFERRABLE parsed only inside foreign key
// clauses, and a table-level CHECK took no ON CONFLICT
// clause.
// Failing behavior: "CREATE TABLE t9 (a INT UNIQUE ON
// CONFLICT ABORT DEFERRABLE)", "CREATE TABLE t9 (a INT
// DEFERRABLE)", and "CREATE TABLE t9 (a INT, CHECK
// (a > 0) ON CONFLICT ABORT)" failed to parse; SQLite
// accepts all of them. In SQLite DEFERRABLE is a
// column constraint of its own, so it may stand alone
// or repeat, and it follows the constraint it
// qualifies. Found by the SQLite statement-form audit.
// Fix: ColumnConstraint gains a deferrable kind
// (including NOT DEFERRABLE and INITIALLY forms), and
// TableConstraint.Check gains a conflict clause.

const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

test "regression 048: DEFERRABLE column constraints parse" {
    const cases = [_][]const u8{
        "CREATE TABLE t9 (a INT DEFERRABLE)",
        "CREATE TABLE t9 (a INT UNIQUE ON CONFLICT ABORT DEFERRABLE)",
        "CREATE TABLE t9 (a INT PRIMARY KEY AUTOINCREMENT DEFERRABLE)",
        "CREATE TABLE t9 (a INT NOT NULL DEFERRABLE INITIALLY IMMEDIATE)",
        "CREATE TABLE t9 (a INT DEFAULT 1 NOT DEFERRABLE)",
        "CREATE TABLE t9 (a INT UNIQUE DEFERRABLE DEFERRABLE)",
        "CREATE TABLE t9 (a INT CONSTRAINT c DEFERRABLE)",
        "CREATE TABLE t9 (a INT AS (1) DEFERRABLE, b INT)",
    };
    for (cases) |sql| {
        var parsed = try sqlforge.parseOne(testing.allocator, sql, .unified);
        defer parsed.deinit();
    }
}

test "regression 048: table CHECK takes ON CONFLICT" {
    var parsed = try sqlforge.parseOne(
        testing.allocator,
        "CREATE TABLE t9 (a INT, CHECK (a > 0) ON CONFLICT ABORT)",
        .unified,
    );
    defer parsed.deinit();
    const stmt = parsed.statements[0];
    const constraint = stmt.kind.create_table.constraints.constItems()[0];
    try testing.expect(constraint.kind == .check);
    try testing.expect(constraint.kind.check.conflict == .abort);
}

test "regression 048: misplaced DEFERRABLE rejects" {
    const cases = [_][]const u8{
        "CREATE TABLE t9 (a INT UNIQUE DEFERRABLE ON CONFLICT ABORT)",
        "CREATE TABLE t9 (a INT PRIMARY KEY DEFERRABLE AUTOINCREMENT)",
        "CREATE TABLE t9 (a INT, CHECK (a > 0) DEFERRABLE)",
        "CREATE TABLE t9 (a INT DEFERRABLE INITIALLY)",
    };
    for (cases) |sql| {
        try testing.expectError(
            error.ParseError,
            sqlforge.parseOne(testing.allocator, sql, .unified),
        );
    }
}
