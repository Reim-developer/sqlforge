//! Regression 158: PostgreSQL query and DML
//! completion forms rejected.
//!
//! Bug: GROUP BY DISTINCT, JOIN USING (...) AS
//! alias, ROWS FROM, ONLY (table), FETCH WITH
//! TIES, WHERE CURRENT OF, and SELECT INTO
//! GLOBAL TEMPORARY TABLE all rejected in
//! PostgreSQL mode.
//! Failing behavior: PostgreSQL 19.0 accepts each
//! form at prepare; FETCH WITH TIES without
//! ORDER BY and SELECT INTO GLOBAL TABLE reject.
//! Cursor existence for WHERE CURRENT OF is
//! unchecked and reported in the inventory.
//! Fix: the forms parse, print, and check with
//! the decidable verdicts.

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
    \\CREATE TABLE u (id int, c int);
    \\
;

test "158: GROUP BY DISTINCT and ALL" {
    try roundTrips("SELECT a FROM t GROUP BY DISTINCT a, b");
    try roundTrips("SELECT a FROM t GROUP BY ALL a");
    try roundTrips("SELECT a FROM t GROUP BY DISTINCT GROUPING SETS ((a), (b))");
    try rejectsSqlite("SELECT a FROM t GROUP BY DISTINCT a");
    try testing.expectEqual(schema.Status.ok, try status(setup_ddl, "SELECT a FROM t GROUP BY DISTINCT a"));
    try testing.expectEqual(schema.Status.ok, try status(setup_ddl, "SELECT a FROM t GROUP BY ALL a"));
}

test "158: JOIN USING alias, ROWS FROM, ONLY (table)" {
    try roundTrips("SELECT * FROM t JOIN u USING (id) AS j");
    try roundTrips("SELECT * FROM t LEFT JOIN u USING (id) AS j");
    try roundTrips("SELECT * FROM ROWS FROM (generate_series(1, 3), generate_series(4, 6)) WITH ORDINALITY AS r(a, b, ord)");
    try roundTrips("SELECT * FROM ROWS FROM (generate_series(1, 3))");
    try roundTrips("SELECT * FROM ONLY (t) AS x");
    try roundTrips("UPDATE ONLY (t) SET a = 1");
    try roundTrips("DELETE FROM ONLY (t)");
    try rejectsPostgres("SELECT * FROM t JOIN u ON t.id = u.id AS j");
    try rejectsPostgres("SELECT * FROM ROWS FROM (t)");

    try testing.expectEqual(schema.Status.ok, try status(setup_ddl, "SELECT j, id, t.id, u.id FROM t JOIN u USING (id) AS j"));
    try testing.expectEqual(schema.Status.ok, try status(setup_ddl, "SELECT * FROM ROWS FROM (generate_series(1, 3), generate_series(4, 6)) WITH ORDINALITY AS r(a, b, ord)"));
    try testing.expectEqual(schema.Status.ok, try status(setup_ddl, "SELECT a, ord FROM ROWS FROM (generate_series(1, 3)) WITH ORDINALITY AS r(a, ord)"));
    try testing.expectEqual(schema.Status.ok, try status(setup_ddl, "SELECT * FROM ONLY (t)"));
}

test "158: FETCH WITH TIES and WHERE CURRENT OF" {
    try roundTrips("SELECT a FROM t ORDER BY a FETCH FIRST 3 ROWS WITH TIES");
    try roundTrips("SELECT a FROM t ORDER BY a FETCH NEXT ROW WITH TIES");
    try roundTrips("UPDATE t SET a = 1 WHERE CURRENT OF c");
    try roundTrips("DELETE FROM t WHERE CURRENT OF c RETURNING id");
    try rejectsSqlite("UPDATE t SET a = 1 WHERE CURRENT OF c");

    try testing.expectEqual(schema.Status.ok, try status(setup_ddl, "SELECT a FROM t ORDER BY a FETCH FIRST 3 ROWS WITH TIES"));
    try testing.expectEqual(schema.Status.failed, try status(setup_ddl, "SELECT a FROM t FETCH FIRST 3 ROWS WITH TIES"));
    try testing.expectEqual(schema.Status.ok_with_unchecked, try status(setup_ddl, "UPDATE t SET a = 1 WHERE CURRENT OF c"));
    try testing.expectEqual(schema.Status.ok_with_unchecked, try status(setup_ddl, "DELETE FROM t WHERE CURRENT OF c"));
}

test "158: SELECT INTO GLOBAL and LOCAL TEMP" {
    try roundTrips("SELECT 1 INTO TEMP TABLE t2");
    try roundTrips("SELECT 1 INTO GLOBAL TEMPORARY TABLE t2");
    try roundTrips("SELECT 1 INTO LOCAL TEMP TABLE t2");
    try rejectsPostgres("SELECT 1 INTO GLOBAL TABLE t2");
    try rejectsSqlite("SELECT 1 INTO GLOBAL TEMPORARY TABLE t2");
}
