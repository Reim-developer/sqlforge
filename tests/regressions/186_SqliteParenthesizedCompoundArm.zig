//! Regression 186: SQLite parenthesized compound
//! right arm over-accepted, breaking round-trip.
//!
//! Bug: inside a subquery context the parser sets
//! paren_query_ok for the whole query, so a
//! parenthesized right arm of a compound
//! (SELECT a UNION (SELECT b FROM t1)) parsed in
//! SQLite mode. SQLite rejects parenthesized
//! compound arms on both sides; the paren form is
//! only the whole subquery body. The printer then
//! printed the arm bare, so the reparse AST lost
//! the paren node and round-trip failed. Found by
//! the seeded mutation fuzzer (sqlite seed 0x5eed,
//! shard 0, index 605356).
//! Failing behavior: parse accepted, round-trip
//! AST mismatch, on SELECT a FROM t1 INTERSECT
//! SELECT a FROM t1 ORDER BY a IN (SELECT a UNION
//! (SELECT b FROM t1) ORDER BY b).
//! Fix: stepBodySet rejects a parenthesized body
//! in SQLite mode when it is a compound arm on
//! either side: a set operation follows it, or the
//! frame is the right side of one (min_prec > 0).
//! PostgreSQL parenthesized arms are unchanged.

const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

fn expectReject(sql: []const u8) !void {
    var diag: sqlforge.Diagnostic = undefined;
    try testing.expectError(
        error.ParseError,
        sqlforge.parseWithDiagnostic(testing.allocator, sql, .sqlite, &diag),
    );
}

fn expectRoundTrip(sql: []const u8, dialect: sqlforge.Dialect) !void {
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

test "sqlite rejects parenthesized compound arms" {
    try expectReject("SELECT 1 UNION (SELECT 2)");
    try expectReject("SELECT 1 WHERE 1 IN (SELECT 1 UNION (SELECT 2))");
    try expectReject("SELECT * FROM (SELECT 1 UNION (SELECT 2))");
    try expectReject("SELECT (SELECT 1 UNION (SELECT 2))");
    try expectReject("SELECT EXISTS (SELECT 1 INTERSECT (SELECT 2))");
    try expectReject(
        "SELECT a FROM t1 INTERSECT SELECT a FROM t1 ORDER BY a IN (SELECT a UNION (SELECT b FROM t1) ORDER BY b)",
    );
    try expectReject("SELECT 1 UNION SELECT 2 INTERSECT (SELECT 3)");
    try expectReject("SELECT 1 WHERE 1 IN ((SELECT 1) UNION SELECT 2)");
}

test "sqlite whole-subquery parens still round-trip" {
    try expectRoundTrip("SELECT 1 WHERE 1 IN ((SELECT 1))", .sqlite);
    try expectRoundTrip("SELECT 1 WHERE 1 IN (SELECT 1 UNION SELECT 2)", .sqlite);
    try expectRoundTrip("SELECT * FROM ((SELECT 1))", .sqlite);
    try expectRoundTrip(
        "SELECT 1 UNION SELECT 2 ORDER BY 1 LIMIT 1",
        .sqlite,
    );
}

test "postgres parenthesized compound arms round-trip" {
    try expectRoundTrip("SELECT 1 UNION (SELECT 2)", .postgres);
    try expectRoundTrip(
        "SELECT a FROM t1 UNION (SELECT b FROM t1 ORDER BY b LIMIT 1)",
        .postgres,
    );
}
