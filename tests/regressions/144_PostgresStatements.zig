//! Regression 144: PostgreSQL statement forms
//! rejected as unknown statements.
//!
//! Bug: MERGE, GRANT, REVOKE, SET, SHOW, RESET,
//! TRUNCATE, PREPARE, EXECUTE, DEALLOCATE,
//! COMMENT ON, CREATE RULE, CREATE POLICY,
//! CREATE ROLE, CREATE MATERIALIZED VIEW,
//! CREATE CAST, CREATE OPERATOR, and
//! CREATE AGGREGATE had no parser dispatch in
//! PostgreSQL mode, so every form rejected with
//! "expected statement" where PostgreSQL 16.2
//! accepts it (the merge.sql, identity.sql, and
//! insert.sql regression statements among them).
//! Failing behavior: each form parses, prints,
//! and re-parses to an equal AST in PostgreSQL
//! mode, rejects in SQLite mode, and
//! schema-checks with PostgreSQL's verdicts for
//! unknown objects, duplicates, and invalid
//! privilege, policy, and action combinations.
//! Fix: boxed statement payloads with table
//! dispatch, shared clause parsers, and checker
//! coverage through the existing object seams.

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

const merge_ddl =
    "CREATE TABLE target (a INT PRIMARY KEY, b TEXT);" ++
    "CREATE TABLE source (a INT, b TEXT);";

test "144: MERGE parses, prints, and checks" {
    try roundTrips(
        "MERGE INTO target t USING source s ON t.a = s.a " ++
            "WHEN MATCHED AND s.b IS NOT NULL THEN UPDATE SET b = s.b " ++
            "WHEN MATCHED THEN DELETE " ++
            "WHEN NOT MATCHED THEN INSERT (a, b) VALUES (s.a, s.b)",
    );
    try roundTrips(
        "WITH c AS (SELECT * FROM source) " ++
            "MERGE INTO target USING c ON target.a = c.a " ++
            "WHEN MATCHED THEN DO NOTHING " ++
            "WHEN NOT MATCHED BY SOURCE THEN DELETE " ++
            "WHEN NOT MATCHED BY TARGET THEN INSERT VALUES (c.a, c.b)",
    );
    try roundTrips(
        "MERGE INTO target t USING (SELECT 10 AS s_a, 'x' AS s_b) s " ++
            "ON t.a = s.s_a WHEN NOT MATCHED THEN " ++
            "INSERT (a, b) OVERRIDING SYSTEM VALUE VALUES (s.s_a, s.s_b)",
    );
    try rejectsSqlite(
        "MERGE INTO target USING source ON target.a = source.a " ++
            "WHEN MATCHED THEN DO NOTHING",
    );
    // Action forms are restricted by match kind in
    // the grammar, as in PostgreSQL.
    try rejectsPostgres(
        "MERGE INTO target USING source ON target.a = source.a " ++
            "WHEN MATCHED THEN INSERT VALUES (1, 'x')",
    );
    try rejectsPostgres(
        "MERGE INTO target USING source ON target.a = source.a " ++
            "WHEN NOT MATCHED THEN DELETE",
    );
    try testing.expectEqual(.ok, try status(
        merge_ddl,
        "MERGE INTO target t USING source s ON t.a = s.a " ++
            "WHEN MATCHED THEN UPDATE SET b = s.b " ++
            "WHEN NOT MATCHED THEN INSERT VALUES (s.a, s.b)",
    ));
    try testing.expectEqual(.failed, try status(
        merge_ddl,
        "MERGE INTO missing t USING source s ON t.a = s.a " ++
            "WHEN MATCHED THEN DO NOTHING",
    ));
    try testing.expectEqual(.failed, try status(
        merge_ddl,
        "MERGE INTO target t USING source s ON t.a = s.a " ++
            "WHEN MATCHED THEN UPDATE SET nope = s.b",
    ));
    try testing.expectEqual(.failed, try status(
        merge_ddl,
        "MERGE INTO target t USING source s ON t.a " ++
            "WHEN MATCHED THEN DO NOTHING",
    ));
    try testing.expectEqual(.failed, try status(
        merge_ddl,
        "MERGE INTO target t USING source s ON t.a = s.a " ++
            "WHEN NOT MATCHED THEN INSERT (a, a) VALUES (s.a, s.a)",
    ));
}

test "144: INSERT OVERRIDING identity values" {
    const ddl = "CREATE TABLE t (id INT GENERATED ALWAYS AS IDENTITY, v TEXT);";
    try roundTrips("INSERT INTO t (id, v) OVERRIDING SYSTEM VALUE VALUES (1, 'x')");
    try testing.expectEqual(.failed, try status(
        ddl,
        "INSERT INTO t (id, v) VALUES (1, 'x')",
    ));
    try testing.expectEqual(.ok, try status(
        ddl,
        "INSERT INTO t (id, v) OVERRIDING SYSTEM VALUE VALUES (1, 'x')",
    ));
    try testing.expectEqual(.failed, try status(
        ddl,
        "INSERT INTO t (id, v) OVERRIDING USER VALUE VALUES (1, 'x')",
    ));
}

test "SET SHOW RESET parse and round-trip" {
    try roundTrips("SET LOCAL search_path TO public, pg_catalog");
    try roundTrips("SET enable_seqscan = on");
    try roundTrips("SET work_mem TO DEFAULT");
    try roundTrips("SET search_path FROM CURRENT");
    try roundTrips("SET SESSION CHARACTERISTICS AS TRANSACTION READ ONLY, DEFERRABLE");
    try roundTrips("SET TRANSACTION ISOLATION LEVEL SERIALIZABLE");
    try roundTrips("SET LOCAL TRANSACTION READ WRITE");
    try roundTrips("SET CONSTRAINTS ALL DEFERRED");
    try roundTrips("SET ROLE NONE");
    try roundTrips("SET SESSION AUTHORIZATION DEFAULT");
    try roundTrips("SET TIME ZONE INTERVAL '1' HOUR");
    try roundTrips("SET TIME ZONE LOCAL");
    try roundTrips("SHOW ALL");
    try roundTrips("SHOW search_path");
    try roundTrips("SHOW TRANSACTION ISOLATION LEVEL");
    try roundTrips("SHOW TIME ZONE");
    try roundTrips("RESET ALL");
    try roundTrips("RESET ROLE");
    try roundTrips("RESET work_mem");
    try rejectsSqlite("SET work_mem = '4MB'");
    try rejectsSqlite("SHOW ALL");
    try rejectsSqlite("RESET ALL");
}

test "SET SHOW RESET checking" {
    // A value assignment is honest unchecked;
    // name verdicts are decided.
    try testing.expectEqual(
        sqlforge.schema.Status.ok_with_unchecked,
        try status("CREATE TABLE t (a int)", "SET work_mem = '4MB'"),
    );
    try testing.expectEqual(
        sqlforge.schema.Status.failed,
        try status("CREATE TABLE t (a int)", "SET bogus_param_xyz = 1"),
    );
    try testing.expectEqual(
        sqlforge.schema.Status.failed,
        try status("CREATE TABLE t (a int)", "SET shared_buffers = '128MB'"),
    );
    try testing.expectEqual(
        sqlforge.schema.Status.ok,
        try status("CREATE TABLE t (a int)", "SHOW shared_buffers"),
    );
    try testing.expectEqual(
        sqlforge.schema.Status.failed,
        try status("CREATE TABLE t (a int)", "SHOW bogus_param_xyz"),
    );
    try testing.expectEqual(
        sqlforge.schema.Status.failed,
        try status("CREATE TABLE t (a int)", "SET ROLE nosuchrole"),
    );
    try testing.expectEqual(
        sqlforge.schema.Status.ok,
        try status("CREATE TABLE t (a int)", "SET ROLE postgres"),
    );
    try testing.expectEqual(
        sqlforge.schema.Status.ok,
        try status("CREATE TABLE t (a int, CONSTRAINT c1 CHECK (a > 0))", "SET CONSTRAINTS c1 DEFERRED"),
    );
    try testing.expectEqual(
        sqlforge.schema.Status.failed,
        try status("CREATE TABLE t (a int)", "SET CONSTRAINTS nosuch DEFERRED"),
    );
}

test "TRUNCATE parses, round-trips, and checks" {
    try roundTrips("TRUNCATE TABLE t *, ONLY s RESTART IDENTITY CASCADE");
    try roundTrips("TRUNCATE t CONTINUE IDENTITY RESTRICT");
    try rejectsSqlite("TRUNCATE t");
    const ddl = "CREATE TABLE p (a int PRIMARY KEY); CREATE TABLE c (b int REFERENCES p)";
    try testing.expectEqual(
        sqlforge.schema.Status.ok,
        try status(ddl, "TRUNCATE p, c"),
    );
    try testing.expectEqual(
        sqlforge.schema.Status.failed,
        try status(ddl, "TRUNCATE p"),
    );
    try testing.expectEqual(
        sqlforge.schema.Status.ok,
        try status(ddl, "TRUNCATE p CASCADE"),
    );
    try testing.expectEqual(
        sqlforge.schema.Status.failed,
        try status("CREATE TABLE t (a int); CREATE VIEW v AS SELECT a FROM t", "TRUNCATE v"),
    );
    try testing.expectEqual(
        sqlforge.schema.Status.failed,
        try status("CREATE TABLE t (a int)", "TRUNCATE nosuch"),
    );
}

test "PREPARE EXECUTE DEALLOCATE parse, round-trip, and check" {
    try roundTrips("PREPARE p (int, text) AS SELECT $1, $2");
    try roundTrips("EXECUTE p (1, 'x')");
    try roundTrips("DEALLOCATE PREPARE p");
    try roundTrips("DEALLOCATE ALL");
    try rejectsSqlite("PREPARE p AS SELECT 1");
    try rejectsPostgres("PREPARE p () AS SELECT 1");
    try rejectsPostgres("EXECUTE p ()");
    try rejectsPostgres("PREPARE p AS CREATE TABLE x (a int)");
    const ddl = "CREATE TABLE t (a int); PREPARE p (int) AS SELECT a FROM t WHERE a = $1";
    try testing.expectEqual(
        sqlforge.schema.Status.ok,
        try status(ddl, "EXECUTE p (1)"),
    );
    try testing.expectEqual(
        sqlforge.schema.Status.failed,
        try status(ddl, "EXECUTE p (1, 2)"),
    );
    try testing.expectEqual(
        sqlforge.schema.Status.failed,
        try status(ddl, "EXECUTE nosuchprep (1)"),
    );
    try testing.expectEqual(
        sqlforge.schema.Status.failed,
        try status(ddl, "PREPARE p AS SELECT 1"),
    );
    try testing.expectEqual(
        sqlforge.schema.Status.ok,
        try status(ddl, "DEALLOCATE p"),
    );
    try testing.expectEqual(
        sqlforge.schema.Status.failed,
        try status(ddl, "DEALLOCATE nosuchprep"),
    );
}

test "GRANT and REVOKE parse and round-trip" {
    try roundTrips("GRANT SELECT (a), UPDATE (b) ON TABLE t TO PUBLIC");
    try roundTrips("GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO PUBLIC");
    try roundTrips("GRANT SELECT ON t TO PUBLIC WITH GRANT OPTION");
    try roundTrips("REVOKE GRANT OPTION FOR SELECT ON t FROM PUBLIC CASCADE");
    try roundTrips("GRANT pg_monitor TO postgres WITH ADMIN OPTION");
    try roundTrips("REVOKE ADMIN OPTION FOR pg_monitor FROM postgres");
    try roundTrips("GRANT ALTER SYSTEM ON PARAMETER work_mem TO PUBLIC");
    try roundTrips("GRANT EXECUTE ON FUNCTION pg_catalog.abs (int) TO PUBLIC GRANTED BY CURRENT_USER");
    try roundTrips("GRANT SELECT ON t TO GROUP postgres");
    try roundTrips("GRANT USAGE ON SEQUENCE seq1 TO PUBLIC");
    try roundTrips("GRANT CONNECT, TEMPORARY ON DATABASE postgres TO PUBLIC");
    try rejectsSqlite("GRANT SELECT ON t TO PUBLIC");
    try rejectsSqlite("REVOKE SELECT ON t FROM PUBLIC");
}

test "GRANT and REVOKE checking" {
    const ddl = "CREATE TABLE t (a int, b int); CREATE SEQUENCE seq1";
    try testing.expectEqual(
        sqlforge.schema.Status.ok_with_unchecked,
        try status(ddl, "GRANT SELECT (a) ON t TO PUBLIC"),
    );
    try testing.expectEqual(
        sqlforge.schema.Status.failed,
        try status(ddl, "GRANT SELECT (nosuch) ON t TO PUBLIC"),
    );
    try testing.expectEqual(
        sqlforge.schema.Status.failed,
        try status(ddl, "GRANT boguspriv ON t TO PUBLIC"),
    );
    try testing.expectEqual(
        sqlforge.schema.Status.failed,
        try status(ddl, "GRANT EXECUTE ON t TO PUBLIC"),
    );
    try testing.expectEqual(
        sqlforge.schema.Status.failed,
        try status(ddl, "GRANT SELECT ON t TO nosuchrole"),
    );
    try testing.expectEqual(
        sqlforge.schema.Status.failed,
        try status(ddl, "GRANT SELECT ON t TO PUBLIC WITH GRANT OPTION"),
    );
    try testing.expectEqual(
        sqlforge.schema.Status.failed,
        try status(ddl, "GRANT SELECT ON SEQUENCE t TO PUBLIC"),
    );
    try testing.expectEqual(
        sqlforge.schema.Status.ok_with_unchecked,
        try status(ddl, "GRANT USAGE ON SEQUENCE seq1 TO PUBLIC"),
    );
    try testing.expectEqual(
        sqlforge.schema.Status.failed,
        try status(ddl, "GRANT SELECT ON nosuchtable TO PUBLIC"),
    );
    try testing.expectEqual(
        sqlforge.schema.Status.failed,
        try status(ddl, "GRANT pg_monitor TO PUBLIC"),
    );
}

test "COMMENT ON parses, round-trips, and checks" {
    try roundTrips("COMMENT ON TABLE t IS 'x'");
    try roundTrips("COMMENT ON COLUMN t.a IS NULL");
    try roundTrips("COMMENT ON CONSTRAINT c1 ON t IS 'x'");
    try roundTrips("COMMENT ON CAST (int AS text) IS 'x'");
    try roundTrips("COMMENT ON OPERATOR + (int, int) IS 'x'");
    try roundTrips("COMMENT ON AGGREGATE sum (int) IS 'x'");
    try roundTrips("COMMENT ON FUNCTION pg_catalog.abs (int) IS 'x'");
    try roundTrips("COMMENT ON SCHEMA public IS 'x'");
    try roundTrips("COMMENT ON ROLE postgres IS 'x'");
    try roundTrips("COMMENT ON TEXT SEARCH CONFIGURATION pg_catalog.english IS 'x'");
    try rejectsSqlite("COMMENT ON TABLE t IS 'x'");
    const ddl = "CREATE TABLE t (a int, CONSTRAINT c1 CHECK (a > 0))";
    try testing.expectEqual(
        sqlforge.schema.Status.ok,
        try status(ddl, "COMMENT ON TABLE t IS 'x'"),
    );
    try testing.expectEqual(
        sqlforge.schema.Status.ok,
        try status(ddl, "COMMENT ON COLUMN t.a IS 'x'"),
    );
    try testing.expectEqual(
        sqlforge.schema.Status.failed,
        try status(ddl, "COMMENT ON COLUMN t.nosuch IS 'x'"),
    );
    try testing.expectEqual(
        sqlforge.schema.Status.failed,
        try status(ddl, "COMMENT ON TABLE nosuch IS 'x'"),
    );
    try testing.expectEqual(
        sqlforge.schema.Status.failed,
        try status(ddl, "COMMENT ON CONSTRAINT nosuch ON t IS 'x'"),
    );
    try testing.expectEqual(
        sqlforge.schema.Status.ok,
        try status(ddl, "COMMENT ON CAST (int AS bigint) IS 'x'"),
    );
    try testing.expectEqual(
        sqlforge.schema.Status.failed,
        try status(ddl, "COMMENT ON CAST (int AS text) IS 'x'"),
    );
}

test "CREATE RULE parses, round-trips, and checks" {
    try roundTrips("CREATE RULE r1 AS ON INSERT TO t DO INSTEAD NOTHING");
    try roundTrips("CREATE OR REPLACE RULE r1 AS ON UPDATE TO t WHERE old.a > 0 DO INSTEAD UPDATE t SET a = new.a");
    try roundTrips("CREATE RULE r1 AS ON DELETE TO t DO ALSO (DELETE FROM s WHERE s.a = old.a; NOTIFY ch, 'x')");
    try rejectsSqlite("CREATE RULE r1 AS ON INSERT TO t DO INSTEAD NOTHING");
    const ddl = "CREATE TABLE t (a int); CREATE TABLE s (a int)";
    try testing.expectEqual(
        sqlforge.schema.Status.ok,
        try status(ddl, "CREATE RULE r1 AS ON INSERT TO t DO INSTEAD INSERT INTO s VALUES (new.a)"),
    );
    try testing.expectEqual(
        sqlforge.schema.Status.failed,
        try status(ddl, "CREATE RULE r1 AS ON SELECT TO t DO INSTEAD SELECT * FROM t"),
    );
    try testing.expectEqual(
        sqlforge.schema.Status.failed,
        try status(ddl, "CREATE RULE r1 AS ON INSERT TO nosuch DO INSTEAD NOTHING"),
    );
    const with_rule = "CREATE TABLE t (a int); CREATE RULE r1 AS ON INSERT TO t DO INSTEAD NOTHING";
    try testing.expectEqual(
        sqlforge.schema.Status.failed,
        try status(with_rule, "CREATE RULE r1 AS ON INSERT TO t DO INSTEAD NOTHING"),
    );
    try testing.expectEqual(
        sqlforge.schema.Status.ok,
        try status(with_rule, "DROP RULE r1 ON t"),
    );
    try testing.expectEqual(
        sqlforge.schema.Status.ok,
        try status(with_rule, "ALTER RULE r1 ON t RENAME TO r2"),
    );
}

test "CREATE POLICY parses, round-trips, and checks" {
    try roundTrips("CREATE POLICY p1 ON t");
    try roundTrips("CREATE POLICY p1 ON t AS RESTRICTIVE FOR UPDATE TO PUBLIC, postgres USING (a > 0) WITH CHECK (a < 10)");
    try roundTrips("ALTER POLICY p1 ON t RENAME TO p2");
    try roundTrips("DROP POLICY IF EXISTS p1 ON t CASCADE");
    try rejectsSqlite("CREATE POLICY p1 ON t");
    const ddl = "CREATE TABLE t (a int)";
    try testing.expectEqual(
        sqlforge.schema.Status.ok,
        try status(ddl, "CREATE POLICY p1 ON t USING (a > 0)"),
    );
    try testing.expectEqual(
        sqlforge.schema.Status.failed,
        try status(ddl, "CREATE POLICY p1 ON t FOR INSERT USING (a > 0)"),
    );
    try testing.expectEqual(
        sqlforge.schema.Status.failed,
        try status(ddl, "CREATE POLICY p1 ON t FOR SELECT WITH CHECK (a > 0)"),
    );
    try testing.expectEqual(
        sqlforge.schema.Status.failed,
        try status(ddl, "CREATE POLICY p1 ON t USING (nosuch > 0)"),
    );
    const with_policy = "CREATE TABLE t (a int); CREATE POLICY p1 ON t";
    try testing.expectEqual(
        sqlforge.schema.Status.failed,
        try status(with_policy, "CREATE POLICY p1 ON t"),
    );
    try testing.expectEqual(
        sqlforge.schema.Status.ok,
        try status(with_policy, "DROP POLICY p1 ON t"),
    );
}

test "CREATE ROLE parses, round-trips, and checks" {
    try roundTrips("CREATE ROLE r1 WITH LOGIN PASSWORD 'x' VALID UNTIL 'infinity' CONNECTION LIMIT 5");
    try roundTrips("CREATE USER u1");
    try roundTrips("CREATE GROUP g1 WITH USER postgres");
    try roundTrips("ALTER ROLE r1 WITH NOLOGIN");
    try roundTrips("ALTER ROLE ALL SET work_mem = '4MB'");
    try roundTrips("ALTER ROLE r1 IN DATABASE postgres SET work_mem = '4MB'");
    try roundTrips("DROP ROLE IF EXISTS r1, u1");
    try rejectsSqlite("CREATE ROLE r1");
    const ddl = "CREATE TABLE t (a int)";
    try testing.expectEqual(
        sqlforge.schema.Status.ok,
        try status(ddl, "CREATE ROLE r1 WITH LOGIN"),
    );
    try testing.expectEqual(
        sqlforge.schema.Status.failed,
        try status(ddl, "CREATE ROLE public"),
    );
    try testing.expectEqual(
        sqlforge.schema.Status.failed,
        try status(ddl, "CREATE ROLE pg_monitor"),
    );
    const with_role = "CREATE TABLE t (a int); CREATE ROLE r1 WITH LOGIN";
    try testing.expectEqual(
        sqlforge.schema.Status.failed,
        try status(with_role, "CREATE ROLE r1"),
    );
    try testing.expectEqual(
        sqlforge.schema.Status.ok_with_unchecked,
        try status(with_role, "GRANT SELECT ON t TO r1"),
    );
    try testing.expectEqual(
        sqlforge.schema.Status.ok,
        try status(with_role, "ALTER ROLE r1 RENAME TO r2"),
    );
    try testing.expectEqual(
        sqlforge.schema.Status.ok_with_unchecked,
        try status(with_role, "DROP ROLE r1"),
    );
    try testing.expectEqual(
        sqlforge.schema.Status.failed,
        try status(ddl, "DROP ROLE pg_monitor"),
    );
}

test "CREATE MATERIALIZED VIEW parses, round-trips, and checks" {
    try roundTrips("CREATE MATERIALIZED VIEW mv AS SELECT a FROM t WITH NO DATA");
    try roundTrips("CREATE MATERIALIZED VIEW IF NOT EXISTS mv (x) USING heap WITH (fillfactor = 70) TABLESPACE pg_default AS SELECT a FROM t WITH DATA");
    try rejectsPostgres("REFRESH MATERIALIZED VIEW CONCURRENTLY mv WITH NO DATA");
    try roundTrips("REFRESH MATERIALIZED VIEW CONCURRENTLY mv WITH DATA");
    try roundTrips("ALTER MATERIALIZED VIEW IF EXISTS mv RENAME TO mv2");
    try roundTrips("DROP MATERIALIZED VIEW IF EXISTS mv CASCADE");
    try rejectsSqlite("CREATE MATERIALIZED VIEW mv AS SELECT 1");
    const ddl = "CREATE TABLE t (a int); CREATE MATERIALIZED VIEW mv AS SELECT a FROM t";
    try testing.expectEqual(
        sqlforge.schema.Status.ok,
        try status(ddl, "SELECT a FROM mv"),
    );
    try testing.expectEqual(
        sqlforge.schema.Status.failed,
        try status(ddl, "INSERT INTO mv VALUES (1)"),
    );
    try testing.expectEqual(
        sqlforge.schema.Status.ok,
        try status(ddl, "TRUNCATE mv"),
    );
    try testing.expectEqual(
        sqlforge.schema.Status.ok,
        try status(ddl, "DROP MATERIALIZED VIEW mv"),
    );
    try testing.expectEqual(
        sqlforge.schema.Status.failed,
        try status(ddl, "DROP VIEW mv"),
    );
    try testing.expectEqual(
        sqlforge.schema.Status.failed,
        try status(ddl, "DROP MATERIALIZED VIEW t"),
    );
}

test "CREATE CAST, OPERATOR, and AGGREGATE parse, round-trip, and check" {
    try roundTrips("CREATE CAST (int AS text) WITH INOUT AS ASSIGNMENT");
    try roundTrips("CREATE OPERATOR === (FUNCTION = int4eq, LEFTARG = int, RIGHTARG = int, COMMUTATOR = ===, HASHES, MERGES)");
    try roundTrips("CREATE AGGREGATE myagg (int) (SFUNC = int4pl, STYPE = int, INITCOND = '0', FINALFUNC = int4abs, PARALLEL = SAFE)");
    try roundTrips("CREATE OR REPLACE AGGREGATE myagg (int ORDER BY int) (SFUNC = int4pl, STYPE = int, HYPOTHETICAL)");
    try roundTrips("ALTER AGGREGATE sum (int) RENAME TO sum2");
    try roundTrips("ALTER OPERATOR + (int, int) SET SCHEMA public");
    try rejectsSqlite("CREATE CAST (int AS text) WITH INOUT");
    const ddl = "CREATE TABLE t (a int)";
    try testing.expectEqual(
        sqlforge.schema.Status.ok,
        try status(ddl, "CREATE CAST (int AS text) WITH INOUT"),
    );
    try testing.expectEqual(
        sqlforge.schema.Status.failed,
        try status(ddl, "CREATE CAST (int AS bigint) WITH INOUT"),
    );
    try testing.expectEqual(
        sqlforge.schema.Status.ok,
        try status(ddl, "CREATE AGGREGATE myagg (int) (SFUNC = int4pl, STYPE = int)"),
    );
    try testing.expectEqual(
        sqlforge.schema.Status.failed,
        try status(ddl, "CREATE AGGREGATE badagg (int) (STYPE = int)"),
    );
    const with_agg = "CREATE TABLE t (a int); CREATE AGGREGATE myagg (int) (SFUNC = int4pl, STYPE = int)";
    try testing.expectEqual(
        sqlforge.schema.Status.ok,
        try status(with_agg, "SELECT myagg(a) FROM t"),
    );
    try testing.expectEqual(
        sqlforge.schema.Status.failed,
        try status(with_agg, "CREATE AGGREGATE myagg (int) (SFUNC = int4pl, STYPE = int)"),
    );
    try testing.expectEqual(
        sqlforge.schema.Status.ok,
        try status(ddl, "CREATE OPERATOR === (FUNCTION = int4eq, LEFTARG = int, RIGHTARG = int)"),
    );
    try testing.expectEqual(
        sqlforge.schema.Status.failed,
        try status(ddl, "CREATE OPERATOR === (LEFTARG = int, RIGHTARG = int)"),
    );
}
