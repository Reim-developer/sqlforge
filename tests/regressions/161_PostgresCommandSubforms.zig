//! Regression 161: PostgreSQL subforms of the
//! implemented commands rejected.
//!
//! Bug: CREATE TABLE AS WITH [NO] DATA, CREATE
//! VIEW WITH (...) options, CREATE SCHEMA
//! embedded GRANT and IF NOT EXISTS
//! AUTHORIZATION, column CHECK NO INHERIT,
//! foreign-key action column lists, column
//! PRIMARY KEY / UNIQUE index options, CREATE
//! TRIGGER TRUNCATE, EXTERNAL SECURITY, ALTER
//! TABLE ALTER CONSTRAINT, SET EXPRESSION, and
//! inheritance-star forms, trailing sequence AS
//! type, role GRANT options, SET SCHEMA / SET
//! NAMES, and COMMENT ON CONSTRAINT ON DOMAIN
//! rejected in PostgreSQL mode.
//! Failing behavior: PostgreSQL 19.0 accepts
//! each form at prepare and rejects the
//! conflicting and misplaced variants with
//! syntax-class or semantic errors as noted per
//! test.
//! Fix: each form parses, prints, round-trips,
//! and checks with the decidable verdicts.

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
    \\CREATE TABLE t (a int, b int, c int, s text);
    \\CREATE TABLE p (a int PRIMARY KEY, b int, c int, UNIQUE (b, c));
    \\
;

test "161: CREATE TABLE AS WITH DATA and WITH NO DATA" {
    try roundTrips("CREATE TABLE ct AS SELECT 1 AS x WITH DATA");
    try roundTrips("CREATE TABLE ct AS SELECT 1 AS x WITH NO DATA");
    try roundTrips("CREATE TABLE ct (y) AS SELECT 1 AS x WITH NO DATA");
    try roundTrips("CREATE TABLE ct AS TABLE p WITH NO DATA");
    try roundTrips("CREATE TABLE ct AS EXECUTE q1 WITH NO DATA");
    try roundTrips("CREATE TABLE ct AS EXECUTE q1(1) WITH DATA");
    try roundTrips("CREATE TEMP TABLE ct AS SELECT 1 WITH NO DATA");
    try roundTrips("CREATE UNLOGGED TABLE ct AS SELECT 1 WITH DATA");
    try roundTrips("CREATE TABLE ct AS (SELECT 1) WITH NO DATA");
    try roundTrips("CREATE TABLE ct AS VALUES (1) WITH NO DATA");
    try roundTrips("CREATE TABLE ct AS WITH q AS (SELECT 1 AS x) SELECT * FROM q WITH NO DATA");
    try roundTrips("CREATE TABLE ct AS SELECT 1 UNION SELECT 2 WITH NO DATA");
    try roundTrips("CREATE TABLE ct (y) USING heap AS SELECT 1 WITH NO DATA");
    try roundTrips("CREATE TABLE ct (y) WITH (fillfactor = 70) AS SELECT 1 WITH NO DATA");
    try roundTrips("CREATE TABLE ct TABLESPACE pg_default AS SELECT 1 WITH NO DATA");
    try roundTrips("CREATE TABLE ct WITHOUT OIDS AS SELECT 1 AS x WITH NO DATA");
    try rejectsPostgres("CREATE TABLE ct AS SELECT 1 WITH NO DATA WITH DATA");
    try rejectsPostgres("CREATE TABLE ct AS SELECT 1 WITH DATA TABLESPACE pg_default");
    try rejectsPostgres("CREATE TABLE ct INHERITS (p) AS SELECT 1 AS x");
    try rejectsPostgres("CREATE TABLE ct (y) INHERITS (p) AS SELECT 1");
    try rejectsPostgres("CREATE TABLE ct USING heap");
    try rejectsPostgres("CREATE TABLE ct INHERITS (p)");
    try rejectsSqlite("CREATE TABLE ct AS SELECT 1 WITH NO DATA");

    try testing.expectEqual(schema.Status.ok, try status(setup_ddl, "CREATE TABLE ct AS SELECT a FROM t WITH NO DATA"));
    try testing.expectEqual(schema.Status.failed, try status(setup_ddl, "CREATE TABLE ct AS SELECT nosuch FROM t WITH NO DATA"));
    try testing.expectEqual(schema.Status.failed, try status(setup_ddl, "CREATE TABLE ct WITH (nosuchparam = 1) AS SELECT a FROM t WITH NO DATA"));
}

test "161: CREATE VIEW WITH options" {
    try roundTrips("CREATE VIEW v WITH (security_barrier = true) AS SELECT a FROM t");
    try roundTrips("CREATE VIEW v WITH (security_invoker) AS SELECT a FROM t");
    try roundTrips("CREATE VIEW v WITH (check_option = local) AS SELECT a FROM t WHERE a > 0");
    try roundTrips("CREATE VIEW v WITH (check_option = cascaded) AS SELECT a FROM t");
    try roundTrips("CREATE VIEW v WITH (security_barrier = false, security_invoker = true, check_option = local) AS SELECT a FROM t");
    try roundTrips("CREATE OR REPLACE VIEW v WITH (security_barrier) AS SELECT a FROM t");
    try roundTrips("CREATE VIEW v (x) WITH (check_option = local) AS SELECT a FROM t");
    try roundTrips("CREATE TEMP VIEW v WITH (security_barrier) AS SELECT a FROM t");
    try rejectsPostgres("CREATE RECURSIVE VIEW v (a) WITH (security_barrier) AS SELECT 1 AS a");
    try rejectsSqlite("CREATE VIEW v WITH (security_barrier) AS SELECT a FROM t");

    try testing.expectEqual(schema.Status.ok, try status(setup_ddl, "CREATE VIEW v WITH (security_barrier = true, check_option = local) AS SELECT a FROM t"));
    try testing.expectEqual(schema.Status.ok, try status(setup_ddl, "CREATE VIEW v WITH (security_invoker = 'yes') AS SELECT a FROM t"));
    try testing.expectEqual(schema.Status.failed, try status(setup_ddl, "CREATE VIEW v WITH (fillfactor = 70) AS SELECT a FROM t"));
    try testing.expectEqual(schema.Status.failed, try status(setup_ddl, "CREATE VIEW v WITH (check_option) AS SELECT a FROM t"));
    try testing.expectEqual(schema.Status.failed, try status(setup_ddl, "CREATE VIEW v WITH (check_option = foo) AS SELECT a FROM t"));
    try testing.expectEqual(schema.Status.failed, try status(setup_ddl, "CREATE VIEW v WITH (security_barrier = foo) AS SELECT a FROM t"));
    try testing.expectEqual(schema.Status.failed, try status(setup_ddl, "CREATE VIEW v WITH (security_barrier, security_barrier) AS SELECT a FROM t"));
    try testing.expectEqual(schema.Status.failed, try status(setup_ddl, "CREATE VIEW v WITH (check_option = local) AS SELECT a FROM t WITH CHECK OPTION"));
    try testing.expectEqual(schema.Status.failed, try status(setup_ddl, "CREATE VIEW v WITH (check_option = local) AS SELECT a + 1 AS x FROM t"));
    try testing.expectEqual(schema.Status.ok, try status(setup_ddl, "CREATE VIEW v WITH (check_option = cascaded) AS SELECT a, b + 1 AS x FROM t"));
}

test "161: CREATE SCHEMA embedded GRANT and AUTHORIZATION" {
    try roundTrips("CREATE SCHEMA s CREATE TABLE s.tt (a int) GRANT SELECT ON s.tt TO PUBLIC");
    try roundTrips("CREATE SCHEMA s GRANT SELECT ON ALL TABLES IN SCHEMA s TO PUBLIC");
    try roundTrips("CREATE SCHEMA s GRANT SELECT ON TABLE t TO PUBLIC CREATE VIEW s.v AS SELECT a FROM t");
    try roundTrips("CREATE SCHEMA IF NOT EXISTS AUTHORIZATION r");
    try roundTrips("CREATE SCHEMA AUTHORIZATION r");
    try roundTrips("CREATE SCHEMA IF NOT EXISTS s AUTHORIZATION r CREATE TABLE s.tt (a int)");
    try rejectsPostgres("CREATE SCHEMA s REVOKE SELECT ON TABLE t FROM PUBLIC");
    try rejectsPostgres("CREATE SCHEMA s GRANT r1 TO r2");
    try rejectsPostgres("CREATE SCHEMA s CREATE INDEX i ON t (a) GRANT r1 TO r2");

    var derived = try schema.fromDdl(testing.allocator, "CREATE TABLE t (a int); CREATE SCHEMA s CREATE TABLE s.tt (a int) GRANT SELECT ON s.tt TO PUBLIC;", schema.postgres);
    defer derived.deinit();
    var report = try schema.check(testing.allocator, &derived, "SELECT a FROM s.tt", .{});
    defer report.deinit();
    try testing.expectEqual(schema.Status.ok, report.status);
    try testing.expectError(error.DeriveFailed, schema.fromDdl(testing.allocator, "CREATE SCHEMA s GRANT SELECT ON TABLE nosuch TO PUBLIC;", schema.postgres));
}
