//! Regression 159: PostgreSQL type completion
//! forms rejected.
//!
//! Bug: timestamp(3) with time zone, anchored
//! types in CREATE FUNCTION, and the
//! moving-aggregate options FINALFUNC_EXTRA,
//! FINALFUNC_MODIFY, MFINALFUNC_EXTRA, and
//! MFINALFUNC_MODIFY all rejected in PostgreSQL
//! mode.
//! Failing behavior: PostgreSQL 19.0 accepts each
//! form at prepare; timestamp with time zone(3),
//! an anchored type outside a function signature,
//! an unknown anchored relation or column, and
//! invalid FINALFUNC_MODIFY or PARALLEL values
//! reject.
//! Fix: precision prints before the zone clause,
//! anchored types resolve to the referenced
//! column type, and the aggregate options parse
//! under their single-word spellings with value
//! validation.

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

fn status(ddl: []const u8, sql: []const u8) !schema.Status {
    var s = try schema.fromDdl(testing.allocator, ddl, schema.postgres);
    defer s.deinit();
    var report = try schema.check(testing.allocator, &s, sql, .{});
    defer report.deinit();
    return report.status;
}

const setup_ddl =
    \\CREATE TABLE t (id int, a int, b text);
    \\
;

test "159: precision before the zone clause" {
    try roundTrips("SELECT CAST(now() AS timestamp(3) with time zone)");
    try roundTrips("SELECT CAST(now() AS timestamp(3) without time zone)");
    try roundTrips("SELECT CAST(now() AS time(3) with time zone)");
    try roundTrips("CREATE TABLE tz (a timestamp(3) with time zone, b time(2) without time zone)");
    try rejectsPostgres("SELECT CAST(now() AS timestamp with time zone(3))");
    try testing.expectEqual(schema.Status.ok, try status(setup_ddl, "SELECT CAST(now() AS timestamp(3) with time zone)"));
}

test "159: anchored types in function signatures" {
    try roundTrips("CREATE FUNCTION pt(x t.a%TYPE) RETURNS t.b%TYPE LANGUAGE sql AS 'SELECT ''x'''");
    try roundTrips("CREATE FUNCTION pt() RETURNS TABLE (x t.a%TYPE) LANGUAGE sql AS 'SELECT 1'");
    try rejectsPostgres("CREATE TABLE pt7 (x t.a%TYPE)");
    try rejectsPostgres("SELECT CAST(1 AS t.a%TYPE)");

    try testing.expectEqual(schema.Status.ok_with_unchecked, try status(setup_ddl, "CREATE FUNCTION pt(x t.a%TYPE) RETURNS t.b%TYPE LANGUAGE sql AS 'SELECT ''x'''"));
    try testing.expectEqual(schema.Status.failed, try status(setup_ddl, "CREATE FUNCTION pt(x nosuch.a%TYPE) RETURNS int LANGUAGE sql AS 'SELECT 1'"));
    try testing.expectEqual(schema.Status.failed, try status(setup_ddl, "CREATE FUNCTION pt(x t.nosuch%TYPE) RETURNS int LANGUAGE sql AS 'SELECT 1'"));
}

test "159: CREATE AGGREGATE moving-aggregate options" {
    try roundTrips("CREATE AGGREGATE agg(int) (sfunc = int4pl, stype = int, finalfunc_modify = read_only, parallel = safe)");
    try roundTrips("CREATE AGGREGATE agg(int) (sfunc = int4pl, stype = int, msfunc = int4pl, minvfunc = int4mi, mstype = int, msspace = 8, mfinalfunc_extra, mfinalfunc_modify = shareable, minitcond = '0')");
    try roundTrips("CREATE AGGREGATE agg(int) (sfunc = int4pl, stype = int, sspace = 8, combinefunc = int4pl, serialfunc = int4send, deserialfunc = int4recv, initcond = '0', sortop = <)");

    try testing.expectEqual(schema.Status.ok, try status(setup_ddl, "CREATE AGGREGATE agg(int) (sfunc = int4pl, stype = int, finalfunc_modify = read_only)"));
    try testing.expectEqual(schema.Status.failed, try status(setup_ddl, "CREATE AGGREGATE agg(int) (sfunc = int4pl, stype = int, finalfunc_modify = bogus)"));
    try testing.expectEqual(schema.Status.failed, try status(setup_ddl, "CREATE AGGREGATE agg(int) (sfunc = int4pl, stype = int, parallel = bogus)"));
    try testing.expectEqual(schema.Status.failed, try status(setup_ddl, "CREATE AGGREGATE agg(int) (sfunc = int4pl, stype = int, msspace = 8)"));
}
