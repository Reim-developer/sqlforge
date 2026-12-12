//! Regression 140: PostgreSQL ALTER SEQUENCE,
//! TYPE, DOMAIN, and FUNCTION were rejected.
//!
//! Bug: every ALTER form other than ALTER TABLE
//! had no grammar, so sqlforge rejected statements
//! PostgreSQL 16.2 accepts (oracle-verified; the
//! harvest alter gaps include ALTER SEQUENCE
//! OWNED BY NONE).
//! Failing behavior: every form below parses and
//! round-trips in PostgreSQL mode; SQLite mode
//! rejects them.
//! Fix: the four ALTER object statements carry
//! their full action sets.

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

test "140: alter sequence" {
    try roundTrips("ALTER SEQUENCE s RESTART WITH 5 INCREMENT BY 2 OWNED BY t.a;", .postgres);
    try roundTrips("ALTER SEQUENCE IF EXISTS s AS bigint RESTART;", .postgres);
    try roundTrips("ALTER SEQUENCE s OWNED BY NONE;", .postgres);
    try roundTrips("ALTER SEQUENCE s RENAME TO s2;", .postgres);
    try roundTrips("ALTER SEQUENCE s OWNER TO r;", .postgres);
    try roundTrips("ALTER SEQUENCE s SET SCHEMA sc;", .postgres);
    try roundTrips("ALTER SEQUENCE s SET UNLOGGED;", .postgres);
    try rejects("ALTER SEQUENCE s RESTART;", .sqlite);
}

test "140: alter type" {
    try roundTrips("ALTER TYPE mood ADD VALUE IF NOT EXISTS 'x' BEFORE 'y';", .postgres);
    try roundTrips("ALTER TYPE mood RENAME VALUE 'x' TO 'y';", .postgres);
    try roundTrips("ALTER TYPE c ADD ATTRIBUTE a int COLLATE \"C\" CASCADE;", .postgres);
    try roundTrips("ALTER TYPE c ALTER ATTRIBUTE a SET DATA TYPE text RESTRICT;", .postgres);
    try roundTrips("ALTER TYPE c DROP ATTRIBUTE IF EXISTS a CASCADE;", .postgres);
    try roundTrips("ALTER TYPE c ADD ATTRIBUTE a int, DROP ATTRIBUTE b;", .postgres);
    try roundTrips("ALTER TYPE c RENAME ATTRIBUTE a TO b;", .postgres);
    try roundTrips("ALTER TYPE c SET SCHEMA s;", .postgres);
    try roundTrips("ALTER TYPE c OWNER TO r;", .postgres);
    try rejects("ALTER TYPE mood ADD VALUE 'x';", .sqlite);
}

test "140: alter domain" {
    try roundTrips("ALTER DOMAIN d SET DEFAULT 1;", .postgres);
    try roundTrips("ALTER DOMAIN d DROP DEFAULT;", .postgres);
    try roundTrips("ALTER DOMAIN d SET NOT NULL;", .postgres);
    try roundTrips("ALTER DOMAIN d DROP NOT NULL;", .postgres);
    try roundTrips("ALTER DOMAIN d ADD CONSTRAINT c CHECK (VALUE > 0) NOT VALID;", .postgres);
    try roundTrips("ALTER DOMAIN d DROP CONSTRAINT IF EXISTS c CASCADE;", .postgres);
    try roundTrips("ALTER DOMAIN d VALIDATE CONSTRAINT c;", .postgres);
    try roundTrips("ALTER DOMAIN d RENAME CONSTRAINT a TO b;", .postgres);
    try roundTrips("ALTER DOMAIN d OWNER TO r;", .postgres);
    try rejects("ALTER DOMAIN d SET NOT NULL;", .sqlite);
}

test "140: alter function and procedure" {
    try roundTrips("ALTER FUNCTION f(int) IMMUTABLE SECURITY DEFINER SET search_path = public COST 10;", .postgres);
    try roundTrips("ALTER FUNCTION f(int) RESET ALL;", .postgres);
    try roundTrips("ALTER FUNCTION f(int) RESET search_path;", .postgres);
    try roundTrips("ALTER PROCEDURE p() RENAME TO q;", .postgres);
    try roundTrips("ALTER FUNCTION f() OWNER TO r;", .postgres);
    try roundTrips("ALTER FUNCTION f() SET SCHEMA s;", .postgres);
    try roundTrips("ALTER FUNCTION f() NO DEPENDS ON EXTENSION e;", .postgres);
    try rejects("ALTER FUNCTION f() IMMUTABLE;", .sqlite);
}
