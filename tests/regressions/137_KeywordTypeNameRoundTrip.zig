//! Regression 137: quoted keyword type names and
//! expression PRAGMA values broke the round-trip
//! invariant (CI fuzz failures on PR #32).
//!
//! Bug: the type-name printer printed keyword type
//! words bare unless they were PostgreSQL reserved
//! or col-name keywords, so a SQLite hard-reserved
//! word quoted as a type name (CREATE TABLE t (a
//! "ON", c), mutation 109889 at seed 24301) printed
//! bare and did not re-parse; PostgreSQL join
//! keywords and SETOF quoted as column types had
//! the same failure. Separately, PRAGMA values
//! parsed as full expressions, so the libFuzzer
//! crash input PRAGMA i=(GMA )=S accepted an
//! equality expression SQLite rejects, and its
//! printed form did not re-parse.
//! Failing behavior: SQLite accepts a quoted
//! keyword as a type name and rejects it bare
//! (CREATE TABLE t (a ON) is a syntax error), and
//! a pragma value is a signed number, a name, or
//! a string literal, never an expression
//! (PRAGMA journal_mode=(WAL) and
//! PRAGMA user_version=1+2 are syntax errors).
//! Fix: the printer quotes type-name words that
//! are hard-reserved or join keywords in the
//! printing mode and quotes SETOF outside
//! function argument types, and the pragma value
//! parser accepts exactly the SQLite pragma-value
//! forms.

const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

fn roundTrips(sql: []const u8, mode: sqlforge.Dialect) !void {
    var parsed = try sqlforge.parse(testing.allocator, sql, mode);
    defer parsed.deinit();
    const printed = try parsed.printStatementsAlloc(testing.allocator);
    defer testing.allocator.free(printed);
    var reparsed = try sqlforge.parse(testing.allocator, printed, mode);
    defer reparsed.deinit();
    try testing.expectEqual(parsed.statements.len, reparsed.statements.len);
    for (parsed.statements, reparsed.statements) |*a, *b| {
        try testing.expect(parsed.eqlStatement(a, &reparsed, b));
    }
}

fn rejects(sql: []const u8, mode: sqlforge.Dialect) !void {
    try testing.expectError(error.ParseError, sqlforge.parse(
        testing.allocator,
        sql,
        mode,
    ));
}

test "137: quoted keyword type names round-trip" {
    // The minimized mutation-fuzz input and its
    // SQLite hard-reserved class, in column and
    // CAST type positions.
    try roundTrips("CREATE TABLE t (a \"ON\", c);", .sqlite);
    try roundTrips("CREATE TABLE t (a \"SELECT\", b \"add\", c \"between\");", .sqlite);
    try roundTrips("CREATE TABLE t (a foo \"on\");", .sqlite);
    try roundTrips("SELECT CAST(x AS \"ON\");", .sqlite);
    try rejects("CREATE TABLE t (a ON);", .sqlite);
    // PostgreSQL join keywords and SETOF quote as
    // column and CAST types; SETOF stays bare in
    // function argument types, where the quoted
    // form does not parse.
    try roundTrips("CREATE TABLE t (a \"left\", b \"inner\", c \"setof\");", .postgres);
    try roundTrips("CREATE TABLE t (a \"setof\" int);", .postgres);
    try roundTrips("SELECT CAST(x AS \"setof\");", .postgres);
    try roundTrips("CREATE FUNCTION f(a SETOF int, b \"left\") RETURNS int LANGUAGE sql AS 'SELECT 1';", .postgres);
    try roundTrips("CREATE FUNCTION f(a SETOF timestamp(3) with time zone) RETURNS int LANGUAGE sql AS 'SELECT 1';", .postgres);
    try roundTrips("CREATE FUNCTION f(a SETOF pg_catalog.int4) RETURNS int LANGUAGE sql AS 'SELECT 1';", .postgres);
    // Bare type keywords keep printing bare.
    try roundTrips("CREATE TABLE t (a int, b bigint, c timestamp with time zone);", .postgres);
    try roundTrips("CREATE TABLE t (a TIMESTAMP WITH TIME ZONE);", .sqlite);
}

test "137: pragma values are not expressions" {
    // The libFuzzer crash input and its class:
    // SQLite rejects every expression pragma value.
    try rejects("PRAGMA i=(GMA )=S", .sqlite);
    try rejects("PRAGMA journal_mode=(WAL);", .sqlite);
    try rejects("PRAGMA user_version=1+2;", .sqlite);
    try rejects("PRAGMA x=a.b;", .sqlite);
    try rejects("PRAGMA x=-y;", .sqlite);
    try rejects("PRAGMA x=NULL;", .sqlite);
    try rejects("PRAGMA x(1+2);", .sqlite);
    // The pragma-value forms keep parsing and
    // round-tripping: signed numbers, names
    // (including ON, DELETE, and DEFAULT), and
    // string literals.
    try roundTrips("PRAGMA foreign_keys = ON;", .sqlite);
    try roundTrips("PRAGMA journal_mode = DELETE;", .sqlite);
    try roundTrips("PRAGMA cache_size = -2000;", .sqlite);
    try roundTrips("PRAGMA user_version = +1;", .sqlite);
    try roundTrips("PRAGMA encoding = 'UTF-8';", .sqlite);
    try roundTrips("PRAGMA table_info(people);", .sqlite);
    try roundTrips("PRAGMA main.foreign_keys;", .sqlite);
}
