//! Regression 204: a second LIMIT, FETCH, or OFFSET
//! clause in one query parsed by overwriting the
//! first, so FETCH FIRST ... WITH TIES LIMIT ALL
//! printed as LIMIT ALL and broke the round-trip
//! invariant (PostgreSQL mutation rerun after the
//! master merge). PostgreSQL admits one limit
//! clause (LIMIT or FETCH) and one OFFSET clause,
//! in either order; SQLite admits one LIMIT clause
//! with an optional OFFSET or comma offset. Both
//! engines reject a repeated clause as a syntax
//! error.

const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

fn roundTrip(sql: []const u8, dialect: sqlforge.Dialect) !void {
    var parsed = try sqlforge.parse(testing.allocator, sql, dialect);
    defer parsed.deinit();
    const printed = try parsed.printStatementsAlloc(testing.allocator);
    defer testing.allocator.free(printed);
    var reparsed = try sqlforge.parse(testing.allocator, printed, dialect);
    defer reparsed.deinit();
    try testing.expect(parsed.eqlStatement(
        &parsed.statements[0],
        &reparsed,
        &reparsed.statements[0],
    ));
    const reprinted = try reparsed.printStatementsAlloc(testing.allocator);
    defer testing.allocator.free(reprinted);
    try testing.expectEqualStrings(printed, reprinted);
}

fn rejects(sql: []const u8, dialect: sqlforge.Dialect) !void {
    var diag: sqlforge.Diagnostic = undefined;
    try testing.expectError(
        error.ParseError,
        sqlforge.parseWithDiagnostic(
            testing.allocator,
            sql,
            dialect,
            &diag,
        ),
    );
}

test "duplicate limit clause rejects in postgres" {
    try rejects(
        "SELECT * FROM accounts FETCH FIRST 10 ROWS WITH TIES LIMIT ALL",
        .postgres,
    );
    try rejects(
        "SELECT * FROM t LIMIT 5 FETCH FIRST 10 ROWS ONLY",
        .postgres,
    );
    try rejects("SELECT * FROM t LIMIT 5 LIMIT 6", .postgres);
    try rejects(
        "SELECT * FROM t FETCH FIRST 10 ROWS WITH TIES " ++
            "FETCH NEXT 5 ROWS ONLY",
        .postgres,
    );
    try rejects("SELECT * FROM t OFFSET 1 OFFSET 2", .postgres);
    try rejects(
        "SELECT * FROM t LIMIT 5 OFFSET 1 OFFSET 2",
        .postgres,
    );
}

test "single limit and offset clauses round-trip in postgres" {
    try roundTrip("SELECT * FROM t OFFSET 1 LIMIT 5", .postgres);
    try roundTrip(
        "SELECT * FROM t OFFSET 1 FETCH FIRST 10 ROWS ONLY",
        .postgres,
    );
    try roundTrip(
        "SELECT * FROM t FETCH FIRST 10 ROWS ONLY OFFSET 1",
        .postgres,
    );
    try roundTrip(
        "SELECT * FROM t ORDER BY a FETCH FIRST 3 ROWS WITH TIES",
        .postgres,
    );
    try roundTrip("SELECT * FROM t LIMIT ALL OFFSET 1", .postgres);
}

test "duplicate limit clause rejects in sqlite" {
    try rejects("SELECT * FROM t LIMIT 5 LIMIT 6", .sqlite);
    try rejects(
        "SELECT * FROM t LIMIT 5 OFFSET 1 OFFSET 2",
        .sqlite,
    );
    try rejects("SELECT * FROM t LIMIT 1, 2 OFFSET 3", .sqlite);
}

test "single limit clause round-trips in sqlite" {
    try roundTrip("SELECT * FROM t LIMIT 1, 2", .sqlite);
    try roundTrip("SELECT * FROM t LIMIT 5 OFFSET 1", .sqlite);
}
