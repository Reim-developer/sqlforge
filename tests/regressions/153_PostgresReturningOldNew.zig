//! Regression 153: MERGE RETURNING, the
//! RETURNING WITH (OLD AS ..., NEW AS ...)
//! alias clause, and qualified or indirection
//! SET targets rejected or misjudged.
//!
//! Bug: MERGE had no RETURNING clause, the
//! RETURNING alias clause had no parser, the
//! old and new row images did not bind in
//! RETURNING, MERGE_ACTION() rejected as an
//! unknown function everywhere, MERGE in a
//! WITH body rejected, and a SET target with
//! a field or subscript path (including the
//! qualified form SET t.b) rejected at parse
//! stage.
//! Failing behavior: the PostgreSQL 19.0
//! regression harvest diverged on the MERGE
//! RETURNING, RETURNING WITH, and qualified
//! SET statements (sqlforge rejects,
//! PostgreSQL accepts), and schema checking
//! rejected old and new references and
//! MERGE_ACTION() in a MERGE RETURNING list
//! that PostgreSQL 19.0 accepts.
//! Fix: one shared RETURNING clause parser
//! and printer for INSERT, UPDATE, DELETE,
//! and MERGE; the old and new images bind as
//! qualified-only relations under their
//! written or default names; MERGE_ACTION()
//! is a special form admitted only in a
//! MERGE RETURNING list; MERGE checks as a
//! data-modifying CTE body; SET targets
//! carry indirection paths like INSERT
//! targets, with the plain and indirection
//! duplicate rule.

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

const ddl =
    \\CREATE TYPE comp_t AS (x INT, y TEXT);
    \\CREATE TABLE t (a INT PRIMARY KEY, b TEXT, c comp_t, arr INT[]);
    \\CREATE TABLE s (a INT, b TEXT);
;

fn status(sql: []const u8) !schema.Status {
    var s = try schema.fromDdl(testing.allocator, ddl, schema.postgres);
    defer s.deinit();
    var report = try schema.check(testing.allocator, &s, sql, .{});
    defer report.deinit();
    return report.status;
}

test "153: MERGE RETURNING and RETURNING WITH parse and round-trip" {
    try roundTrips("MERGE INTO t USING s ON t.a = s.a WHEN MATCHED THEN UPDATE SET b = s.b WHEN NOT MATCHED THEN INSERT VALUES (s.a, s.b) RETURNING merge_action(), t.a, s.a");
    try roundTrips("MERGE INTO t USING s ON t.a = s.a WHEN MATCHED THEN DELETE RETURNING WITH (OLD AS o, NEW AS n) merge_action(), o.a, n.a");
    try roundTrips("UPDATE t SET b = 'z' RETURNING WITH (OLD AS o, NEW AS n) o.b, n.b, *");
    try roundTrips("INSERT INTO t DEFAULT VALUES RETURNING WITH (new AS t2) *");
    try roundTrips("DELETE FROM t RETURNING WITH (OLD AS \"old row\") \"old row\".*");
    try roundTrips("WITH m AS (MERGE INTO t USING s ON t.a = s.a WHEN MATCHED THEN DO NOTHING RETURNING merge_action()) SELECT * FROM m");
    try rejectsPostgres("UPDATE t SET b = 'z' RETURNING WITH (nonsuch AS x) *");
    try rejectsPostgres("UPDATE t SET b = 'z' RETURNING WITH (OLD o) o.b");
    try rejectsPostgres("UPDATE t SET b = 'z' RETURNING WITH () *");
    try rejectsPostgres("SELECT merge_action(1)");
    try rejectsPostgres("SELECT merge_action() OVER ()");
    try rejectsSqlite("MERGE INTO t USING s ON t.a = s.a WHEN MATCHED THEN DELETE RETURNING *");
    try rejectsSqlite("UPDATE t SET b = 'z' RETURNING WITH (OLD AS o) o.b");
}

test "153: old and new images bind in RETURNING" {
    try testing.expectEqual(.ok, try status("UPDATE t SET b = 'z' RETURNING old.b, new.b, t.b, b"));
    try testing.expectEqual(.ok, try status("INSERT INTO t VALUES (1, 'x', NULL, NULL) RETURNING old.a, new.a"));
    try testing.expectEqual(.ok, try status("DELETE FROM t RETURNING old.a, new.a"));
    try testing.expectEqual(.ok, try status("UPDATE t SET b = 'z' RETURNING WITH (OLD AS o) o.b, new.b"));
    try testing.expectEqual(.failed, try status("UPDATE t SET b = 'z' RETURNING WITH (OLD AS o) old.b"));
    try testing.expectEqual(.failed, try status("UPDATE t SET b = 'z' RETURNING WITH (OLD AS o, OLD AS p) *"));
    try testing.expectEqual(.failed, try status("UPDATE t SET b = 'z' RETURNING WITH (NEW AS n, NEW AS m) *"));
    try testing.expectEqual(.failed, try status("UPDATE t SET b = 'z' RETURNING WITH (OLD AS x, NEW AS x) *"));
    try testing.expectEqual(.failed, try status("UPDATE t SET b = 'z' RETURNING WITH (OLD AS t) *"));
    try testing.expectEqual(.failed, try status("UPDATE t SET b = old.b"));
    try testing.expectEqual(.failed, try status("UPDATE t SET b = 'z' WHERE old.a = 1"));
}

test "153: MERGE RETURNING checks with MERGE_ACTION" {
    try testing.expectEqual(.ok, try status("MERGE INTO t USING s ON t.a = s.a WHEN MATCHED THEN UPDATE SET b = s.b WHEN NOT MATCHED THEN INSERT VALUES (s.a, s.b, NULL, NULL) RETURNING merge_action(), t.a, s.a, old.b, new.b"));
    try testing.expectEqual(.ok, try status("MERGE INTO t USING s ON t.a = s.a WHEN MATCHED THEN DO NOTHING RETURNING (SELECT merge_action())"));
    try testing.expectEqual(.ok, try status("WITH m AS (MERGE INTO t USING s ON t.a = s.a WHEN MATCHED THEN DO NOTHING RETURNING merge_action()) SELECT * FROM m"));
    try testing.expectEqual(.failed, try status("WITH m AS (MERGE INTO t USING s ON t.a = s.a WHEN MATCHED THEN DO NOTHING) SELECT * FROM m"));
    try testing.expectEqual(.failed, try status("SELECT merge_action()"));
    try testing.expectEqual(.failed, try status("UPDATE t SET b = 'z' RETURNING merge_action()"));
    try testing.expectEqual(.failed, try status("MERGE INTO t USING s ON t.a = s.a AND merge_action() = 'UPDATE' WHEN MATCHED THEN DO NOTHING RETURNING *"));
    try testing.expectEqual(.failed, try status("MERGE INTO t USING s ON t.a = s.a WHEN MATCHED THEN UPDATE SET b = merge_action() RETURNING *"));
}

test "153: SET targets carry indirection paths" {
    try roundTrips("UPDATE t SET t.b = 'z'");
    try roundTrips("UPDATE t SET c.x = 1, c.y = 'a', arr[1] = 2, arr[2:3] = ARRAY[3, 4]");
    try roundTrips("UPDATE t SET (c.x, a) = (1, 2)");
    try roundTrips("UPDATE t SET c.* = ROW(1, 'a')");
    try rejectsSqlite("UPDATE t SET c.x = 1");
    try testing.expectEqual(.failed, try status("UPDATE t SET t.b = 'z'"));
    try testing.expectEqual(.failed, try status("UPDATE t AS tt SET tt.b = 'z'"));
    try testing.expectEqual(.ok_with_unchecked, try status("UPDATE t SET c.x = 1, c.y = 'a'"));
    try testing.expectEqual(.ok_with_unchecked, try status("UPDATE t SET arr[1] = 2, arr[1] = 3"));
    try testing.expectEqual(.failed, try status("UPDATE t SET c = ROW(1, 'a'), c.x = 2"));
    try testing.expectEqual(.failed, try status("UPDATE t SET c.x = 2, c = ROW(1, 'a')"));
    try testing.expectEqual(.failed, try status("UPDATE t SET b = 'x', b = 'y'"));
    try testing.expectEqual(.failed, try status("UPDATE t SET (a, a) = (1, 2)"));
    try testing.expectEqual(.failed, try status("UPDATE t SET nosuch.x = 1"));
    try testing.expectEqual(.failed, try status("UPDATE t SET c.* = ROW(1, 'a')"));
    try testing.expectEqual(.failed, try status("UPDATE t SET c.x = DEFAULT"));
    try testing.expectEqual(.failed, try status("INSERT INTO t (a) VALUES (1) ON CONFLICT (a) DO UPDATE SET t.b = 'z'"));
    try testing.expectEqual(.failed, try status("INSERT INTO t (a) VALUES (1) ON CONFLICT (a) DO UPDATE SET b = 'x', b = 'y'"));
}
