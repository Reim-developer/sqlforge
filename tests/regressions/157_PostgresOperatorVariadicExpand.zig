//! Regression 157: PostgreSQL OPERATOR forms,
//! VARIADIC call arguments, and (expr).* row
//! expansion rejected.
//!
//! Bug: `a OPERATOR(pg_catalog.=) 1`,
//! `OPERATOR(pg_catalog.-) a`,
//! `f(VARIADIC ARRAY[1, 2])`, and
//! `SELECT (ROW(1, 2)).*` all rejected in
//! PostgreSQL mode, and `-@a` read as negation
//! of an absolute value instead of the single
//! operator -@.
//! Failing behavior: PostgreSQL 19.0 accepts each
//! form at prepare; an unknown operator schema,
//! an operator with no matching operand types, a
//! VARIADIC argument that is not last, and row
//! expansion outside a select or RETURNING list
//! reject.
//! Fix: qualified and custom prefix operators
//! resolve against the catalog and modeled user
//! operators, VARIADIC arguments match the
//! variadic parameter as one array, and row
//! expansion expands record and composite fields
//! in select and RETURNING lists.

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

const setup_ddl =
    \\CREATE TABLE t (id int, a int, b text);
    \\CREATE TYPE comp_t AS (x int, y text);
    \\CREATE FUNCTION fc() RETURNS comp_t LANGUAGE sql AS 'SELECT ROW(1, ''a'')::comp_t';
    \\CREATE FUNCTION fs(int) RETURNS int LANGUAGE sql AS 'SELECT $1';
    \\CREATE FUNCTION farr(int[]) RETURNS int LANGUAGE sql AS 'SELECT $1[1]';
    \\CREATE FUNCTION fv(VARIADIC int[]) RETURNS int LANGUAGE sql AS 'SELECT $1[1]';
    \\CREATE FUNCTION fmix(int, VARIADIC int[]) RETURNS int LANGUAGE sql AS 'SELECT $1';
    \\CREATE OPERATOR public.=== (LEFTARG = int, RIGHTARG = int, FUNCTION = int4eq);
    \\
;

test "157: OPERATOR infix and prefix parse, print, and check" {
    try roundTrips("SELECT a OPERATOR(pg_catalog.=) 1 FROM t");
    try roundTrips("SELECT a OPERATOR(=) 1 FROM t");
    try roundTrips("SELECT OPERATOR(pg_catalog.-) a FROM t");
    try roundTrips("SELECT OPERATOR(-) a FROM t");
    try roundTrips("SELECT 1 OPERATOR(pg_catalog.+) 2 OPERATOR(pg_catalog.*) 3");
    try roundTrips("SELECT a OPERATOR(public.===) 1 FROM t");
    try roundTrips("SELECT a === 1 FROM t");
    try roundTrips("SELECT * FROM t ORDER BY a USING OPERATOR(pg_catalog.<)");
    try rejectsSqlite("SELECT a OPERATOR(pg_catalog.=) 1 FROM t");

    try testing.expectEqual(schema.Status.ok, try status(setup_ddl, "SELECT a OPERATOR(pg_catalog.=) 1 FROM t"));
    try testing.expectEqual(schema.Status.ok, try status(setup_ddl, "SELECT OPERATOR(pg_catalog.-) a FROM t"));
    try testing.expectEqual(schema.Status.ok, try status(setup_ddl, "SELECT a OPERATOR(public.===) 1 FROM t"));
    try testing.expectEqual(schema.Status.ok, try status(setup_ddl, "SELECT a === 1 FROM t"));
    try testing.expectEqual(schema.Status.failed, try status(setup_ddl, "SELECT a OPERATOR(nosuch.+) 1 FROM t"));
    try testing.expectEqual(schema.Status.failed, try status(setup_ddl, "SELECT a OPERATOR(pg_catalog.+) b FROM t"));
    try testing.expectEqual(schema.Status.failed, try status(setup_ddl, "SELECT OPERATOR(public.-) a FROM t"));
    try testing.expectEqual(schema.Status.failed, try status(setup_ddl, "SELECT -@a FROM t"));
    try testing.expectEqual(schema.Status.failed, try status(setup_ddl, "SELECT @-1"));
    try testing.expectEqual(schema.Status.ok, try status(setup_ddl, "SELECT - @a FROM t"));
    try testing.expectEqual(schema.Status.failed, try status(setup_ddl, "SELECT * FROM t ORDER BY a USING OPERATOR(nosuch.<)"));
    try testing.expectEqual(schema.Status.failed, try status(setup_ddl, "SELECT * FROM t ORDER BY a USING OPERATOR(pg_catalog.+)"));
}

test "157: VARIADIC arguments parse, print, and check" {
    try roundTrips("SELECT fv(VARIADIC ARRAY[1, 2])");
    try roundTrips("SELECT fmix(1, VARIADIC ARRAY[2])");
    try roundTrips("SELECT concat(VARIADIC ARRAY['a', 'b'])");
    try rejectsPostgres("SELECT fmix(1, VARIADIC ARRAY[2], 3)");
    try rejectsSqlite("SELECT fv(VARIADIC ARRAY[1])");

    try testing.expectEqual(schema.Status.ok, try status(setup_ddl, "SELECT fv(VARIADIC ARRAY[1, 2])"));
    try testing.expectEqual(schema.Status.ok, try status(setup_ddl, "SELECT fmix(1, VARIADIC ARRAY[2])"));
    try testing.expectEqual(schema.Status.ok, try status(setup_ddl, "SELECT farr(VARIADIC ARRAY[1, 2])"));
    try testing.expectEqual(schema.Status.ok, try status(setup_ddl, "SELECT concat(VARIADIC ARRAY['a', 'b'])"));
    try testing.expectEqual(schema.Status.ok, try status(setup_ddl, "SELECT fv(1, 2)"));
    try testing.expectEqual(schema.Status.failed, try status(setup_ddl, "SELECT fs(VARIADIC ARRAY[1])"));
    try testing.expectEqual(schema.Status.failed, try status(setup_ddl, "SELECT fv(VARIADIC 1)"));
    try testing.expectEqual(schema.Status.failed, try status(setup_ddl, "SELECT fmix(VARIADIC ARRAY[2])"));
}

test "157: row expansion parses, prints, and checks" {
    try roundTrips("SELECT (ROW(1, 2)).*");
    try roundTrips("SELECT (fc()).*");
    try roundTrips("SELECT ((ROW(1, 2)).*)");
    try roundTrips("UPDATE t SET a = 1 RETURNING (fc()).*");
    try rejectsPostgres("SELECT ROW(1, 2).*");
    try rejectsSqlite("SELECT (ROW(1, 2)).*");

    try testing.expectEqual(schema.Status.ok, try status(setup_ddl, "SELECT (ROW(1, 2)).*"));
    try testing.expectEqual(schema.Status.ok, try status(setup_ddl, "SELECT (fc()).*"));
    try testing.expectEqual(schema.Status.ok, try status(setup_ddl, "SELECT (NULL::comp_t).*"));
    try testing.expectEqual(schema.Status.ok, try status(setup_ddl, "UPDATE t SET a = 1 RETURNING (fc()).*"));
    try testing.expectEqual(schema.Status.failed, try status(setup_ddl, "SELECT (fs(1)).*"));
    try testing.expectEqual(schema.Status.failed, try status(setup_ddl, "SELECT (ROW(1, 2)).* + 1"));
    try testing.expectEqual(schema.Status.failed, try status(setup_ddl, "SELECT * FROM t WHERE (ROW(1, 2)).*"));
}
