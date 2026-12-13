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
    try roundTrips("CREATE RECURSIVE VIEW v (a) WITH (security_barrier) AS SELECT 1 AS a");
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

test "161: column CHECK NO INHERIT and index options" {
    try roundTrips("CREATE TABLE t (a int CHECK (a > 0) NO INHERIT)");
    try roundTrips("CREATE TABLE t (a int CONSTRAINT c CHECK (a > 0) NO INHERIT NOT NULL)");
    try roundTrips("ALTER TABLE t ADD COLUMN z int CHECK (z > 0) NO INHERIT");
    try roundTrips("CREATE DOMAIN dom AS int CHECK (VALUE > 0) NO INHERIT");
    try roundTrips("ALTER DOMAIN dom ADD CONSTRAINT c CHECK (VALUE > 1) NO INHERIT");
    try roundTrips("CREATE TABLE t (a int PRIMARY KEY USING INDEX TABLESPACE pg_default)");
    try roundTrips("CREATE TABLE t (a int UNIQUE USING INDEX TABLESPACE pg_default)");
    try roundTrips("CREATE TABLE t (a int PRIMARY KEY WITH (fillfactor = 70) USING INDEX TABLESPACE pg_default DEFERRABLE)");
    try roundTrips("CREATE TABLE t (a int UNIQUE NULLS NOT DISTINCT WITH (fillfactor = 70) USING INDEX TABLESPACE pg_default)");
    try rejectsPostgres("CREATE TABLE t (a int CHECK (a > 0) NO INHERIT NO INHERIT)");
    try rejectsPostgres("CREATE TABLE t (a int PRIMARY KEY INCLUDE (a))");
    try rejectsSqlite("CREATE TABLE t (a int CHECK (a > 0) NO INHERIT)");
    try rejectsSqlite("CREATE TABLE t (a int PRIMARY KEY USING INDEX TABLESPACE pg_default)");

    try testing.expectEqual(schema.Status.ok, try status(setup_ddl, "CREATE TABLE x (a int CHECK (a > 0) NO INHERIT)"));
    try testing.expectEqual(schema.Status.failed, try status(setup_ddl, "CREATE DOMAIN dom AS int CHECK (VALUE > 0) NO INHERIT"));
    try testing.expectEqual(schema.Status.ok, try status("CREATE DOMAIN dom AS int;", "ALTER DOMAIN dom ADD CONSTRAINT c CHECK (VALUE > 1) NO INHERIT"));
    try testing.expectEqual(schema.Status.failed, try status(setup_ddl, "CREATE TABLE x (a int PRIMARY KEY USING INDEX TABLESPACE nosuchts)"));
    try testing.expectEqual(schema.Status.failed, try status(setup_ddl, "CREATE TABLE x (a int UNIQUE WITH (nosuchparam = 1))"));
    try testing.expectEqual(schema.Status.ok, try status(setup_ddl, "CREATE TABLE x (a int UNIQUE WITH (deduplicate_items = false))"));
}

test "161: foreign key action column lists" {
    try roundTrips("CREATE TABLE t (x int, y int, FOREIGN KEY (x, y) REFERENCES p (b, c) ON DELETE SET NULL (x))");
    try roundTrips("CREATE TABLE t (x int, y int, FOREIGN KEY (x, y) REFERENCES p (b, c) ON DELETE SET DEFAULT (y))");
    try roundTrips("CREATE TABLE t (x int REFERENCES p (a) ON DELETE SET NULL (x))");
    try roundTrips("CREATE TABLE t (x int, y int, FOREIGN KEY (x, y) REFERENCES p (b, c) ON DELETE SET NULL (x, x))");
    try roundTrips("ALTER TABLE t ADD CONSTRAINT fk FOREIGN KEY (a, b) REFERENCES p (b, c) ON DELETE SET NULL (a)");
    try rejectsPostgres("CREATE TABLE t (x int, y int, FOREIGN KEY (x, y) REFERENCES p (b, c) ON DELETE CASCADE (x))");
    try rejectsPostgres("CREATE TABLE t (x int, y int, FOREIGN KEY (x, y) REFERENCES p (b, c) ON DELETE SET NULL ())");
    try rejectsSqlite("CREATE TABLE t (x int REFERENCES p (a) ON DELETE SET NULL (x))");

    try testing.expectEqual(schema.Status.ok, try status(setup_ddl, "CREATE TABLE x (u int, v int, FOREIGN KEY (u, v) REFERENCES p (b, c) ON DELETE SET NULL (u))"));
    try testing.expectEqual(schema.Status.failed, try status(setup_ddl, "CREATE TABLE x (u int, v int, FOREIGN KEY (u, v) REFERENCES p (b, c) ON UPDATE SET NULL (u))"));
    try testing.expectEqual(schema.Status.failed, try status(setup_ddl, "CREATE TABLE x (u int, v int, w int, FOREIGN KEY (u, v) REFERENCES p (b, c) ON DELETE SET NULL (w))"));
    try testing.expectEqual(schema.Status.failed, try status(setup_ddl, "CREATE TABLE x (u int REFERENCES p (a) ON UPDATE SET DEFAULT (u))"));
}

test "161: CREATE TRIGGER TRUNCATE" {
    try roundTrips("CREATE TRIGGER trg AFTER TRUNCATE ON t FOR EACH STATEMENT EXECUTE FUNCTION f()");
    try roundTrips("CREATE TRIGGER trg BEFORE TRUNCATE ON t FOR EACH STATEMENT EXECUTE FUNCTION f()");
    try roundTrips("CREATE TRIGGER trg AFTER TRUNCATE ON t EXECUTE FUNCTION f()");
    try roundTrips("CREATE TRIGGER trg AFTER INSERT OR TRUNCATE ON t FOR EACH STATEMENT EXECUTE FUNCTION f()");
    try roundTrips("CREATE TRIGGER trg AFTER UPDATE OF a OR TRUNCATE ON t FOR EACH STATEMENT WHEN (true) EXECUTE FUNCTION f()");
    try rejectsPostgres("CREATE TRIGGER trg AFTER TRUNCATE OR TRUNCATE ON t FOR EACH STATEMENT EXECUTE FUNCTION f()");
    try rejectsPostgres("CREATE TRIGGER trg AFTER INSERT OR INSERT ON t FOR EACH ROW EXECUTE FUNCTION f()");
    try rejectsPostgres("CREATE TRIGGER trg INSERT ON t FOR EACH ROW EXECUTE FUNCTION f()");
    try rejectsSqlite("CREATE TRIGGER trg AFTER TRUNCATE ON t BEGIN SELECT 1; END");
    try rejectsSqlite("CREATE TRIGGER trg AFTER INSERT OR DELETE ON t BEGIN SELECT 1; END");

    const ddl =
        \\CREATE TABLE t (a int);
        \\CREATE VIEW v AS SELECT a FROM t;
        \\CREATE FUNCTION tf() RETURNS trigger LANGUAGE plpgsql AS $$ BEGIN RETURN NULL; END $$;
        \\
    ;
    try testing.expectEqual(schema.Status.ok, try status(ddl, "CREATE TRIGGER trg AFTER TRUNCATE ON t FOR EACH STATEMENT EXECUTE FUNCTION tf()"));
    try testing.expectEqual(schema.Status.failed, try status(ddl, "CREATE TRIGGER trg AFTER TRUNCATE ON t FOR EACH ROW EXECUTE FUNCTION tf()"));
    try testing.expectEqual(schema.Status.failed, try status(ddl, "CREATE TRIGGER trg AFTER TRUNCATE ON t REFERENCING OLD TABLE AS o FOR EACH STATEMENT EXECUTE FUNCTION tf()"));
    try testing.expectEqual(schema.Status.failed, try status(ddl, "CREATE TRIGGER trg AFTER TRUNCATE ON v FOR EACH STATEMENT EXECUTE FUNCTION tf()"));
}

test "161: EXTERNAL SECURITY DEFINER and INVOKER" {
    try roundTrips("CREATE FUNCTION f() RETURNS int LANGUAGE sql EXTERNAL SECURITY DEFINER AS 'SELECT 1'");
    try roundTrips("CREATE FUNCTION f() RETURNS int LANGUAGE sql EXTERNAL SECURITY INVOKER AS 'SELECT 1'");
    try roundTrips("CREATE PROCEDURE pr() LANGUAGE sql EXTERNAL SECURITY DEFINER AS 'SELECT 1'");
    try roundTrips("ALTER FUNCTION f() EXTERNAL SECURITY DEFINER");
    try roundTrips("ALTER PROCEDURE pr() EXTERNAL SECURITY INVOKER");
    try rejectsPostgres("CREATE FUNCTION f() RETURNS int LANGUAGE sql SECURITY DEFINER EXTERNAL SECURITY INVOKER AS 'SELECT 1'");
    try rejectsPostgres("CREATE FUNCTION f() RETURNS int LANGUAGE sql EXTERNAL SECURITY DEFINER SECURITY DEFINER AS 'SELECT 1'");
    try rejectsPostgres("ALTER FUNCTION f() EXTERNAL SECURITY DEFINER EXTERNAL SECURITY INVOKER");

    const ddl =
        \\CREATE FUNCTION f() RETURNS int LANGUAGE sql AS 'SELECT 1';
        \\CREATE PROCEDURE pr() LANGUAGE sql AS 'SELECT 1';
        \\
    ;
    try testing.expectEqual(schema.Status.ok, try status(ddl, "ALTER FUNCTION f() EXTERNAL SECURITY DEFINER"));
    try testing.expectEqual(schema.Status.ok, try status(ddl, "ALTER PROCEDURE pr() EXTERNAL SECURITY INVOKER"));
    try testing.expectEqual(schema.Status.ok_with_unchecked, try status(ddl, "CREATE FUNCTION g() RETURNS int LANGUAGE sql EXTERNAL SECURITY DEFINER AS 'SELECT 1'"));
}

test "161: ALTER TABLE constraint deferrability, SET EXPRESSION, and inheritance star" {
    try roundTrips("ALTER TABLE t ALTER CONSTRAINT fk DEFERRABLE");
    try roundTrips("ALTER TABLE t ALTER CONSTRAINT fk NOT DEFERRABLE");
    try roundTrips("ALTER TABLE t ALTER CONSTRAINT fk INITIALLY DEFERRED");
    try roundTrips("ALTER TABLE t ALTER CONSTRAINT fk INITIALLY IMMEDIATE");
    try roundTrips("ALTER TABLE t ALTER CONSTRAINT fk DEFERRABLE INITIALLY DEFERRED, ADD COLUMN c int");
    try roundTrips("ALTER TABLE t ALTER COLUMN b SET EXPRESSION AS (a + 2)");
    try roundTrips("ALTER TABLE t ALTER b SET EXPRESSION AS (a + 2)");
    try roundTrips("ALTER TABLE t * ADD COLUMN c int");
    try roundTrips("ALTER TABLE t* ADD COLUMN c int");
    try roundTrips("ALTER TABLE IF EXISTS t * ADD COLUMN c int");
    try roundTrips("ALTER TABLE ONLY (t) ADD COLUMN c int");
    try rejectsPostgres("ALTER TABLE t ALTER CONSTRAINT fk DEFERRABLE NOT DEFERRABLE");
    try rejectsPostgres("ALTER TABLE t ALTER CONSTRAINT fk INITIALLY DEFERRED INITIALLY IMMEDIATE");
    try rejectsPostgres("ALTER TABLE t ALTER CONSTRAINT fk NOT DEFERRABLE INITIALLY DEFERRED");
    try rejectsPostgres("ALTER TABLE t ALTER COLUMN b SET EXPRESSION AS a + 2");
    try rejectsPostgres("ALTER TABLE ONLY t * ADD COLUMN c int");

    const ddl =
        \\CREATE TABLE parent (id int PRIMARY KEY);
        \\CREATE TABLE child (a int, b int GENERATED ALWAYS AS (a + 1) STORED,
        \\    CONSTRAINT child_fk FOREIGN KEY (a) REFERENCES parent (id),
        \\    CONSTRAINT child_check CHECK (a > 0));
        \\
    ;
    try testing.expectEqual(schema.Status.ok, try status(ddl, "ALTER TABLE child ALTER CONSTRAINT child_fk DEFERRABLE INITIALLY DEFERRED"));
    try testing.expectEqual(schema.Status.failed, try status(ddl, "ALTER TABLE child ALTER CONSTRAINT child_check DEFERRABLE"));
    try testing.expectEqual(schema.Status.failed, try status(ddl, "ALTER TABLE child ALTER CONSTRAINT missing DEFERRABLE"));
    try testing.expectEqual(schema.Status.ok, try status(ddl, "ALTER TABLE child ALTER COLUMN b SET EXPRESSION AS (a + 2)"));
    try testing.expectEqual(schema.Status.failed, try status(ddl, "ALTER TABLE child ALTER COLUMN a SET EXPRESSION AS (1)"));
    try testing.expectEqual(schema.Status.failed, try status(ddl, "ALTER TABLE child ALTER COLUMN b SET EXPRESSION AS (b + 1)"));
    try testing.expectEqual(schema.Status.failed, try status(ddl, "ALTER TABLE child ALTER COLUMN b SET EXPRESSION AS (random())"));
    try testing.expectEqual(schema.Status.ok, try status(ddl, "ALTER TABLE child * ADD COLUMN c int"));
}

test "161: sequence AS type in any option position" {
    try roundTrips("CREATE SEQUENCE seq START 5 AS bigint");
    try roundTrips("CREATE SEQUENCE seq AS bigint START 5");
    try roundTrips("CREATE SEQUENCE seq START WITH 5 INCREMENT BY 2 AS smallint CACHE 10 CYCLE");
    try roundTrips("ALTER SEQUENCE seq RESTART AS smallint");
    try roundTrips("ALTER SEQUENCE seq START 10 AS bigint RESTART");
    try roundTrips("ALTER SEQUENCE seq AS bigint");
    try rejectsPostgres("CREATE SEQUENCE seq AS bigint AS smallint");
    try rejectsPostgres("CREATE SEQUENCE seq START 5 AS bigint AS smallint");
    try rejectsPostgres("ALTER SEQUENCE seq AS bigint RESTART AS smallint");

    const ddl = "CREATE SEQUENCE seq;\n";
    try testing.expectEqual(schema.Status.ok, try status(ddl, "ALTER SEQUENCE seq RESTART AS smallint"));
    try testing.expectEqual(schema.Status.ok, try status(ddl, "CREATE SEQUENCE seq2 START 5 AS bigint"));
}

test "161: role GRANT options and GRANTED BY" {
    try roundTrips("GRANT r1 TO r2 WITH ADMIN OPTION");
    try roundTrips("GRANT r1 TO r2 WITH INHERIT OPTION");
    try roundTrips("GRANT r1 TO r2 WITH SET OPTION");
    try roundTrips("GRANT r1 TO r2 WITH ADMIN OPTION, INHERIT OPTION, SET OPTION");
    try roundTrips("GRANT r1 TO r2 WITH INHERIT TRUE");
    try roundTrips("GRANT r1 TO r2 WITH INHERIT FALSE, SET TRUE");
    try roundTrips("GRANT r1 TO r2 WITH ADMIN TRUE, INHERIT OPTION, SET FALSE");
    try roundTrips("GRANT r1 TO r2 WITH ADMIN OPTION GRANTED BY r1");
    try roundTrips("GRANT SELECT ON t TO r2 WITH GRANT OPTION GRANTED BY CURRENT_USER");
    try roundTrips("REVOKE ADMIN OPTION FOR r1 FROM r2");
    try roundTrips("REVOKE INHERIT OPTION FOR r1 FROM r2 GRANTED BY r1");
    try roundTrips("REVOKE SET OPTION FOR r1 FROM r2 CASCADE");
    try roundTrips("REVOKE GRANT OPTION FOR SELECT ON t FROM r2");
    try rejectsPostgres("GRANT r1 TO r2 WITH GRANT OPTION");
    try rejectsPostgres("GRANT SELECT ON t TO r2 WITH ADMIN OPTION");
    try rejectsPostgres("GRANT r1 TO r2 WITH ADMIN, INHERIT, SET OPTION");
    try rejectsPostgres("GRANT r1 TO r2 WITH ADMIN");
    try rejectsPostgres("REVOKE GRANT OPTION FOR r1 FROM r2");
    try rejectsPostgres("REVOKE ADMIN OPTION FOR SELECT ON t FROM r2");
    try rejectsPostgres("REVOKE INHERIT FOR r1 FROM r2");

    const ddl =
        \\CREATE ROLE r1;
        \\CREATE ROLE r2;
        \\CREATE TABLE t (a int);
        \\
    ;
    try testing.expectEqual(schema.Status.ok_with_unchecked, try status(ddl, "GRANT r1 TO r2 WITH ADMIN OPTION, INHERIT FALSE, SET TRUE"));
    try testing.expectEqual(schema.Status.ok_with_unchecked, try status(ddl, "REVOKE INHERIT OPTION FOR r1 FROM r2"));
    try testing.expectEqual(schema.Status.ok_with_unchecked, try status(ddl, "GRANT SELECT ON t TO r2 WITH GRANT OPTION GRANTED BY CURRENT_USER"));
    try testing.expectEqual(schema.Status.failed, try status(ddl, "GRANT r1 TO r2 WITH ADMIN OPTION GRANTED BY missing_role"));
}

test "161: SET SCHEMA, SET NAMES, and COMMENT ON CONSTRAINT ON DOMAIN" {
    try roundTrips("SET SCHEMA 'probe'");
    try roundTrips("SET LOCAL SCHEMA 'probe'");
    try roundTrips("SET NAMES 'UTF8'");
    try roundTrips("SET SESSION NAMES 'UTF8'");
    try roundTrips("SET NAMES DEFAULT");
    try roundTrips("COMMENT ON CONSTRAINT ck ON DOMAIN dom IS 'x'");
    try roundTrips("COMMENT ON CONSTRAINT ck ON DOMAIN dom IS NULL");
    try rejectsPostgres("SET SCHEMA probe");
    try rejectsPostgres("SET SCHEMA DEFAULT");
    try rejectsPostgres("SET NAMES UTF8");
    try rejectsPostgres("COMMENT ON CONSTRAINT ck ON TABLE t IS 'x'");

    const ddl =
        \\CREATE DOMAIN dom AS int CONSTRAINT ck CHECK (VALUE > 0);
        \\
    ;
    try testing.expectEqual(schema.Status.ok, try status(ddl, "SET SCHEMA 'nosuchschema'"));
    try testing.expectEqual(schema.Status.ok, try status(ddl, "SET NAMES 'UTF-8'"));
    try testing.expectEqual(schema.Status.ok, try status(ddl, "SET NAMES DEFAULT"));
    try testing.expectEqual(schema.Status.failed, try status(ddl, "SET NAMES 'nosuchencoding'"));
    try testing.expectEqual(schema.Status.failed, try status(ddl, "SET schema TO 'probe'"));
    try testing.expectEqual(schema.Status.ok, try status(ddl, "COMMENT ON CONSTRAINT ck ON DOMAIN dom IS 'x'"));
    try testing.expectEqual(schema.Status.failed, try status(ddl, "COMMENT ON CONSTRAINT missing ON DOMAIN dom IS 'x'"));
    try testing.expectEqual(schema.Status.failed, try status(ddl, "COMMENT ON CONSTRAINT ck ON DOMAIN missing IS 'x'"));
}

test "161: column DEFERRABLE placement" {
    try roundTrips("CREATE TABLE t (a int PRIMARY KEY DEFERRABLE)");
    try roundTrips("CREATE TABLE t (a int PRIMARY KEY INITIALLY DEFERRED)");
    try roundTrips("CREATE TABLE t (a int UNIQUE INITIALLY IMMEDIATE)");
    try roundTrips("CREATE TABLE t (a int CHECK (a > 0) NO INHERIT)");
    try rejectsPostgres("CREATE TABLE t (a int CHECK (a > 0) DEFERRABLE)");
    try rejectsPostgres("CREATE TABLE t (a int CHECK (a > 0) NO INHERIT DEFERRABLE)");
    try rejectsPostgres("CREATE TABLE t (a int DEFERRABLE)");
    try rejectsPostgres("CREATE TABLE t (a int NOT NULL DEFERRABLE)");
    try rejectsPostgres("CREATE TABLE t (a int PRIMARY KEY NOT DEFERRABLE INITIALLY DEFERRED)");
    try rejectsPostgres("CREATE TABLE t (a int PRIMARY KEY CONSTRAINT c2 DEFERRABLE)");
}

test "161: empty column list with a table tail" {
    try roundTrips("CREATE TABLE t () WITH (fillfactor=70)");
    try roundTrips("CREATE TEMP TABLE t () WITHOUT OIDS");
    try roundTrips("CREATE TABLE t () INHERITS (p)");
    try rejectsPostgres("CREATE TABLE t WITH (fillfactor=70)");
    try rejectsPostgres("CREATE TABLE t INHERITS (p)");
}

test "161: CREATE SCHEMA AUTHORIZATION CURRENT_USER" {
    try testing.expectEqual(schema.Status.ok, try status("", "CREATE SCHEMA IF NOT EXISTS AUTHORIZATION CURRENT_USER"));
    try testing.expectEqual(schema.Status.ok, try status("", "CREATE SCHEMA s AUTHORIZATION SESSION_USER"));
    try testing.expectEqual(schema.Status.failed, try status("", "CREATE SCHEMA s AUTHORIZATION missing_role"));
}
