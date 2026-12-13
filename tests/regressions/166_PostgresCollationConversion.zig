//! Regression 166: PostgreSQL collation and
//! conversion kinds rejected or unchecked.
//!
//! Bug: CREATE and ALTER COLLATION, CREATE and
//! ALTER CONVERSION, and their DROP forms
//! rejected in PostgreSQL mode; COLLATE names
//! resolved only against the catalog set, so a
//! user collation could never be named, and
//! schema-qualified COLLATE names did not
//! parse.
//! Failing behavior: PostgreSQL 19.0 accepts
//! each form and rejects the duplicate,
//! unknown-option, provider-rule, and
//! dependent-object variants as noted per
//! test.
//! Fix: each form parses, prints, round-trips,
//! registers in derivation, and checks with the
//! decidable verdicts; locale validity, the
//! collation version, and conversion function
//! behavior are reported unchecked.

const std = @import("std");
const sqlforge = @import("sqlforge");
const schema = sqlforge.schema;
const testing = std.testing;

fn roundTrips(sql: []const u8) !void {
    var parsed = try sqlforge.parse(testing.allocator, sql, .postgres);
    defer parsed.deinit();
    const printed = try parsed.printStatementsAlloc(testing.allocator);
    defer testing.allocator.free(printed);
    var reparsed = try sqlforge.parse(testing.allocator, printed, .postgres);
    defer reparsed.deinit();
    try testing.expectEqual(parsed.statements.len, reparsed.statements.len);
    for (parsed.statements, reparsed.statements) |*a, *b| {
        try testing.expect(parsed.eqlStatement(a, &reparsed, b));
    }
}

fn rejectsSqlite(sql: []const u8) !void {
    try testing.expectError(
        error.ParseError,
        sqlforge.parse(testing.allocator, sql, .sqlite),
    );
}

fn status(ddl: []const u8, sql: []const u8) !schema.Status {
    var s = try schema.fromDdl(testing.allocator, ddl, schema.postgres);
    defer s.deinit();
    var report = try schema.check(testing.allocator, &s, sql, .{});
    defer report.deinit();
    return report.status;
}

test "166: collation and conversion forms round-trip" {
    try roundTrips("CREATE COLLATION c1 (locale = 'C')");
    try roundTrips("CREATE COLLATION s1.c1 (provider = icu, locale = 'en', deterministic = false, rules = '&a<b')");
    try roundTrips("CREATE COLLATION c1 FROM \"C\"");
    try roundTrips("ALTER COLLATION s1.c1 RENAME TO c2");
    try roundTrips("ALTER COLLATION c1 REFRESH VERSION");
    try roundTrips("CREATE DEFAULT CONVERSION v1 FOR 'UTF8' TO 'LATIN1' FROM utf8_to_iso8859_1");
    try roundTrips("ALTER CONVERSION v1 SET SCHEMA s1");
    try roundTrips("DROP COLLATION c1, s1.c2 CASCADE");
    try roundTrips("DROP CONVERSION IF EXISTS v1");
    try roundTrips("SELECT x COLLATE s1.c1 FROM t");
    try rejectsSqlite("CREATE COLLATION c1 (locale = 'C')");
    try rejectsSqlite("CREATE CONVERSION v1 FOR 'UTF8' TO 'LATIN1' FROM utf8_to_iso8859_1");
}

test "166: collation checking and registration" {
    try testing.expectEqual(.ok_with_unchecked, try status("", "CREATE COLLATION c1 (locale = 'C')"));
    try testing.expectEqual(.failed, try status("CREATE COLLATION c1 (locale = 'C');", "CREATE COLLATION c1 (locale = 'C')"));
    try testing.expectEqual(.failed, try status("", "CREATE COLLATION c1 (provider = libc, locale = 'C', deterministic = false)"));
    try testing.expectEqual(.failed, try status("", "CREATE COLLATION c1 (bogus_option = 'x', locale = 'C')"));
    try testing.expectEqual(.ok, try status("CREATE COLLATION c1 (locale = 'C'); CREATE TABLE t (x text);", "SELECT x COLLATE c1 FROM t"));
    try testing.expectEqual(.failed, try status("CREATE TABLE t (x text);", "SELECT x COLLATE c1 FROM t"));
    try testing.expectEqual(.ok, try status("CREATE SCHEMA s1; CREATE COLLATION s1.c1 (locale = 'C'); CREATE TABLE t (x text);", "SELECT x COLLATE s1.c1 FROM t"));
    try testing.expectEqual(.failed, try status("CREATE COLLATION c1 (locale = 'C'); CREATE TABLE t (x text COLLATE c1);", "DROP COLLATION c1"));
    try testing.expectEqual(.ok, try status("CREATE COLLATION c1 (locale = 'C'); CREATE TABLE t (x text COLLATE c1);", "DROP COLLATION c1 CASCADE"));
    try testing.expectEqual(.failed, try status("", "DROP COLLATION \"C\""));
}

test "166: conversion checking and registration" {
    try testing.expectEqual(.ok_with_unchecked, try status("", "CREATE CONVERSION v1 FOR 'UTF8' TO 'LATIN1' FROM utf8_to_iso8859_1"));
    try testing.expectEqual(.failed, try status("", "CREATE CONVERSION v1 FOR 'BOGUSENC' TO 'LATIN1' FROM utf8_to_iso8859_1"));
    try testing.expectEqual(.failed, try status("", "CREATE CONVERSION v1 FOR 'UTF8' TO 'LATIN1' FROM nosuchfunction"));
    try testing.expectEqual(.failed, try status("CREATE CONVERSION v1 FOR 'UTF8' TO 'LATIN1' FROM utf8_to_iso8859_1;", "CREATE CONVERSION v1 FOR 'UTF8' TO 'LATIN1' FROM utf8_to_iso8859_1"));
    try testing.expectEqual(.ok, try status("CREATE CONVERSION v1 FOR 'UTF8' TO 'LATIN1' FROM utf8_to_iso8859_1;", "ALTER CONVERSION v1 RENAME TO v2"));
    try testing.expectEqual(.failed, try status("", "ALTER CONVERSION nosuchconversion RENAME TO v2"));
}
