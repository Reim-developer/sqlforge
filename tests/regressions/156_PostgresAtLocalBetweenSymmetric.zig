//! Regression 156: PostgreSQL AT LOCAL, BETWEEN
//! SYMMETRIC, bare USER and CURRENT_SCHEMA, prefix
//! @, and the substring SIMILAR form rejected.
//!
//! Bug: `now() AT LOCAL`, `x BETWEEN SYMMETRIC 1
//! AND 2`, `SELECT USER`, `SELECT CURRENT_SCHEMA`,
//! `SELECT @x`, and `substring(x SIMILAR 'a%'
//! ESCAPE '!')` all rejected in PostgreSQL mode;
//! the lexer read @x as a named parameter, which
//! PostgreSQL does not have.
//! Failing behavior: PostgreSQL 19.0 accepts each
//! form at prepare; AT LOCAL on an integer and
//! substring SIMILAR with an integer pattern
//! reject at prepare, and substring SIMILAR
//! without ESCAPE is a syntax error.
//! Fix: AT LOCAL rides the AT TIME ZONE node with
//! no zone operand, BETWEEN carries a symmetric
//! flag, USER and CURRENT_SCHEMA are value
//! literals, @ lexes as the prefix operator in
//! PostgreSQL mode, and substring carries the
//! SIMILAR pattern and escape.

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

fn rejectsPostgres(sql: []const u8) !void {
    try testing.expectError(
        error.ParseError,
        sqlforge.parse(testing.allocator, sql, .postgres),
    );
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

const base_ddl =
    "CREATE TABLE t (a INT, b TEXT, ts TIMESTAMP, tstz TIMESTAMPTZ, tm TIME, tmtz TIMETZ);";

test "156: AT LOCAL parses, prints, and checks" {
    try roundTrips("SELECT now() AT LOCAL");
    try roundTrips("SELECT tstz AT LOCAL FROM t");
    try roundTrips("SELECT ts AT TIME ZONE 'UTC' AT LOCAL FROM t");
    try roundTrips("SELECT tstz AT LOCAL AT TIME ZONE 'UTC' FROM t");
    try rejectsSqlite("SELECT now() AT LOCAL");
    try testing.expectEqual(.ok, try status(base_ddl, "SELECT tstz AT LOCAL FROM t"));
    try testing.expectEqual(.ok, try status(base_ddl, "SELECT ts AT LOCAL FROM t"));
    try testing.expectEqual(.ok, try status(base_ddl, "SELECT tm AT LOCAL, tmtz AT LOCAL FROM t"));
    try testing.expectEqual(.failed, try status(base_ddl, "SELECT a AT LOCAL FROM t"));
    try testing.expectEqual(.failed, try status(base_ddl, "SELECT b AT LOCAL FROM t"));
}

test "156: BETWEEN SYMMETRIC parses, prints, and checks" {
    try roundTrips("SELECT a FROM t WHERE a BETWEEN SYMMETRIC 2 AND 1");
    try roundTrips("SELECT a FROM t WHERE a NOT BETWEEN SYMMETRIC 2 AND 1");
    try roundTrips("SELECT a FROM t WHERE a BETWEEN ASYMMETRIC 1 AND 2");
    try rejectsSqlite("SELECT a FROM t WHERE a BETWEEN SYMMETRIC 2 AND 1");
    try testing.expectEqual(
        .ok,
        try status(base_ddl, "SELECT a FROM t WHERE a BETWEEN SYMMETRIC 2 AND 1"),
    );
    try testing.expectEqual(
        .failed,
        try status(base_ddl, "SELECT a FROM t WHERE a BETWEEN SYMMETRIC 'x' AND 1"),
    );
}

test "156: bare USER and CURRENT_SCHEMA" {
    try roundTrips("SELECT USER, CURRENT_SCHEMA");
    try roundTrips("SELECT CURRENT_SCHEMA()");
    try rejectsPostgres("SELECT USER()");
    try rejectsPostgres("SELECT USER.x");
    try rejectsPostgres("SELECT CURRENT_SCHEMA.x");
    try testing.expectEqual(.ok, try status(base_ddl, "SELECT USER, CURRENT_SCHEMA"));
}

test "156: prefix @ is absolute value in PostgreSQL mode" {
    try roundTrips("SELECT @a, @(-5) FROM t");
    try roundTrips("SELECT -@a FROM t");
    try testing.expectEqual(.ok, try status(base_ddl, "SELECT @a FROM t"));
    try testing.expectEqual(.failed, try status(base_ddl, "SELECT @b FROM t"));
    // SQLite keeps the @name parameter.
    var parsed = try sqlforge.parse(testing.allocator, "SELECT @a", .sqlite);
    defer parsed.deinit();
}

test "156: substring SIMILAR form" {
    try roundTrips("SELECT substring(b SIMILAR 'a%' ESCAPE '!') FROM t");
    try rejectsPostgres("SELECT substring(b SIMILAR 'a%') FROM t");
    try rejectsSqlite("SELECT substring(b SIMILAR 'a%' ESCAPE '!') FROM t");
    try testing.expectEqual(
        .ok,
        try status(base_ddl, "SELECT substring(b SIMILAR 'a%' ESCAPE '!') FROM t"),
    );
    try testing.expectEqual(
        .failed,
        try status(base_ddl, "SELECT substring(b SIMILAR a ESCAPE '!') FROM t"),
    );
    try testing.expectEqual(
        .failed,
        try status(base_ddl, "SELECT substring(a SIMILAR 'a%' ESCAPE '!') FROM t"),
    );
}
