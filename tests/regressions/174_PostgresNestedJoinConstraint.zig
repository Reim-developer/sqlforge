//! Regression 174: PostgreSQL nested join constraint
//! binding rejected, bare joins accepted.
//!
//! Bug: a PostgreSQL join chain whose ON or USING
//! constraints bind innermost-first, as in
//! "a JOIN b JOIN c ON x ON y", rejected at the second
//! ON; a bare non-CROSS, non-NATURAL join with no
//! constraint, a CROSS or NATURAL join carrying ON, and
//! a parenthesized single table or comma list were
//! accepted. Found by the PostgreSQL SQLsmith
//! differential (seed 777).
//! Failing behavior: PostgreSQL 19.0 accepts the nested
//! form (the first ON binds the inner join, the second
//! the outer) and rejects the bare, cross/natural-ON,
//! and parenthesized forms syntactically. SQLite
//! rejects the nested form and accepts the bare and
//! parenthesized comma forms.
//! Fix: the PostgreSQL right join operand is a full
//! table expression, CROSS and NATURAL joins take no
//! constraint, other PostgreSQL joins require one, and
//! PostgreSQL parentheses hold a joined table only.

const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

fn roundTrips(sql: []const u8, dialect: sqlforge.Dialect) !void {
    var parsed = try sqlforge.parse(testing.allocator, sql, dialect);
    defer parsed.deinit();
    const printed = try parsed.printStatementsAlloc(testing.allocator);
    defer testing.allocator.free(printed);
    var reparsed = try sqlforge.parse(testing.allocator, printed, dialect);
    defer reparsed.deinit();
    try testing.expectEqual(parsed.statements.len, reparsed.statements.len);
    for (parsed.statements, reparsed.statements) |*a, *b| {
        try testing.expect(parsed.eqlStatement(a, &reparsed, b));
    }
}

fn rejects(sql: []const u8, dialect: sqlforge.Dialect) !void {
    try testing.expectError(
        error.ParseError,
        sqlforge.parse(testing.allocator, sql, dialect),
    );
}

test "174: nested join constraints round-trip in PostgreSQL mode" {
    try roundTrips("SELECT * FROM a INNER JOIN b INNER JOIN c ON true ON true", .postgres);
    try roundTrips("SELECT * FROM a LEFT JOIN b INNER JOIN c ON true ON true", .postgres);
    try roundTrips("SELECT * FROM a JOIN b JOIN c USING (x) ON true", .postgres);
    try roundTrips("SELECT * FROM a JOIN b ON true JOIN c JOIN d ON true ON true", .postgres);
    try roundTrips("SELECT * FROM a JOIN b CROSS JOIN c ON true", .postgres);
    try roundTrips("SELECT * FROM a CROSS JOIN b JOIN c ON true", .postgres);
    try roundTrips("SELECT * FROM a NATURAL JOIN b JOIN c ON true", .postgres);
    try roundTrips("SELECT * FROM (a JOIN b ON true) AS x", .postgres);
    try roundTrips("SELECT * FROM ((SELECT 1 AS a)) AS q", .postgres);
    try roundTrips("SELECT * FROM ((VALUES (1))) AS v", .postgres);
    try roundTrips("MERGE INTO a USING b INNER JOIN c ON true ON true WHEN MATCHED THEN DELETE", .postgres);
}

test "174: PostgreSQL join forms PostgreSQL rejects" {
    try rejects("SELECT * FROM a INNER JOIN b", .postgres);
    try rejects("SELECT * FROM a LEFT JOIN b", .postgres);
    try rejects("SELECT * FROM a JOIN b JOIN c ON true JOIN d ON true", .postgres);
    try rejects("SELECT * FROM a CROSS JOIN b ON true", .postgres);
    try rejects("SELECT * FROM a NATURAL JOIN b ON true", .postgres);
    try rejects("SELECT * FROM a JOIN b ON true ON true", .postgres);
    try rejects("SELECT * FROM (a)", .postgres);
    try rejects("SELECT * FROM (a, b)", .postgres);
    try rejects("SELECT * FROM (a, b ON true)", .postgres);
    try rejects("SELECT * FROM ((a))", .postgres);
    try rejects("SELECT * FROM ((generate_series(1, 3))) AS g", .postgres);
}

test "174: SQLite join verdicts unchanged" {
    try roundTrips("SELECT * FROM a INNER JOIN b", .sqlite);
    try roundTrips("SELECT * FROM (a, b ON true)", .sqlite);
    try rejects("SELECT * FROM a INNER JOIN b INNER JOIN c ON true ON true", .sqlite);
}
