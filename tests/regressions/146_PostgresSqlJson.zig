//! Regression 146: PostgreSQL SQL/JSON forms and
//! remaining statement forms rejected or misread.
//!
//! Bug: the SQL/JSON special forms (JSON_OBJECT,
//! JSON_ARRAY, JSON_OBJECTAGG, JSON_ARRAYAGG,
//! JSON_EXISTS, JSON_VALUE, JSON_QUERY,
//! JSON_TABLE, and the IS JSON predicate) had no
//! PostgreSQL parser, printer, or checker
//! coverage; INSERT subscript and field targets,
//! CREATE TABLE AS EXECUTE, typed tables
//! (CREATE TABLE ... OF type), a subquery DEFAULT,
//! data-modifying CTE INSERT ... ON CONFLICT,
//! MERGE as a CTE body, CREATE RECURSIVE VIEW,
//! WITH CHECK OPTION, and trigger REFERENCING
//! likewise rejected where PostgreSQL accepts, and
//! a join ON constraint with no join accepted where
//! PostgreSQL rejects it syntactically.
//! Failing behavior: each form parses, prints, and
//! re-parses to an equal AST in PostgreSQL mode,
//! rejects in SQLite mode where the form is
//! PostgreSQL-only, and schema-checks with
//! PostgreSQL's verdicts for the decidable parts
//! (duplicate JSON_TABLE columns and PASSING
//! variables, literal path form and variable
//! scope, RETURNING and FORMAT JSON type rules,
//! duplicate INSERT targets,
//! unknown typed-table attributes, MERGE in WITH,
//! non-updatable CHECK OPTION views, and
//! REFERENCING event and naming rules).
//! Fix: boxed SQL/JSON payloads with shared clause
//! parsers, printers, and checker verdicts;
//! INSERT targets with indirection paths; the
//! statement forms through the existing DDL, DML,
//! and CTE seams. JSON_EXISTS, JSON_VALUE,
//! JSON_QUERY, and JSON_TABLE are the PostgreSQL
//! 17 forms; PostgreSQL 16.2 rejects them.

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
    "CREATE TYPE comp_t AS (x INT, y TEXT);" ++
    "CREATE TABLE t (a INT[], c comp_t, k INT PRIMARY KEY, v TEXT, j JSONB);" ++
    "CREATE TABLE w (k INT PRIMARY KEY, v TEXT);" ++
    "PREPARE p1 AS SELECT 1 AS x, 'a' AS y;" ++
    "CREATE FUNCTION f() RETURNS trigger LANGUAGE plpgsql AS $$ BEGIN RETURN NEW; END $$;";

test "146: SQL/JSON constructors parse, print, and check" {
    try roundTrips("SELECT JSON_OBJECT('a': 1, 'b' VALUE 2 ABSENT ON NULL WITH UNIQUE KEYS RETURNING jsonb)");
    try roundTrips("SELECT JSON_OBJECT()");
    try roundTrips("SELECT JSON_OBJECT(RETURNING text FORMAT JSON ENCODING UTF8)");
    try roundTrips("SELECT JSON_OBJECT('a', 1)");
    try roundTrips("SELECT JSON_OBJECT(k VALUE v FORMAT JSON) FROM t");
    try roundTrips("SELECT JSON_ARRAY(1, 'x' FORMAT JSON, NULL ABSENT ON NULL RETURNING jsonb)");
    try roundTrips("SELECT JSON_ARRAY(SELECT k FROM t RETURNING jsonb)");
    try roundTrips("SELECT JSON_ARRAY()");
    try roundTrips("SELECT JSON_OBJECTAGG(k: v ABSENT ON NULL WITH UNIQUE RETURNING jsonb) FILTER (WHERE k > 0) FROM t");
    try roundTrips("SELECT JSON_ARRAYAGG(v FORMAT JSON ORDER BY k DESC NULL ON NULL RETURNING text) OVER (PARTITION BY k) FROM t");
    try roundTrips("SELECT j IS JSON OBJECT WITH UNIQUE KEYS, j IS NOT JSON SCALAR FROM t");
    try rejectsPostgres("SELECT JSON_OBJECT(NULL ON NULL)");
    try rejectsPostgres("SELECT JSON_OBJECT('a'::text VALUE 1)");
    try rejectsPostgres("SELECT JSON_ARRAY(ABSENT ON NULL)");
    try rejectsPostgres("SELECT JSON_OBJECTAGG('a', 1) FROM t");
    try rejectsPostgres("SELECT JSON_ARRAYAGG(DISTINCT v) FROM t");
    try rejectsPostgres("SELECT pg_catalog.JSON_OBJECT('a': 1)");
    try rejectsSqlite("SELECT JSON_OBJECT('a': 1)");
    try rejectsSqlite("SELECT JSON_ARRAY(1 ABSENT ON NULL)");
    try testing.expectEqual(.ok, try status(base_ddl, "SELECT JSON_OBJECT('a': k) FROM t"));
    try testing.expectEqual(.ok, try status(base_ddl, "SELECT JSON_OBJECT(NULL: 1) FROM t"));
    try testing.expectEqual(.failed, try status(base_ddl, "SELECT JSON_OBJECT('a': 1 RETURNING int)"));
    try testing.expectEqual(.failed, try status(base_ddl, "SELECT JSON_ARRAY(1 FORMAT JSON)"));
    try testing.expectEqual(.failed, try status(base_ddl, "SELECT JSON_OBJECT('a': 'x' FORMAT JSON ENCODING NOPE)"));
    try testing.expectEqual(.ok, try status(base_ddl, "SELECT j IS JSON FROM t"));
}

test "146: SQL/JSON query functions parse, print, and check" {
    try roundTrips("SELECT JSON_EXISTS(j, '$.a' PASSING 1 AS v RETURNING boolean ON ERROR UNKNOWN) FROM t");
    try roundTrips("SELECT JSON_VALUE(j, '$.a' RETURNING int ON EMPTY DEFAULT 0 ON ERROR NULL) FROM t");
    try roundTrips("SELECT JSON_QUERY(j, '$.a' WITH CONDITIONAL ARRAY WRAPPER OMIT QUOTES ON SCALAR STRING ON EMPTY EMPTY ARRAY ON ERROR DEFAULT '{}') FROM t");
    try roundTrips("SELECT JSON_QUERY(j, '$.a' WITHOUT ARRAY WRAPPER KEEP QUOTES) FROM t");
    try roundTrips("SELECT JSON_VALUE(j FORMAT JSON ENCODING UTF8, '$.a') FROM t");
    try rejectsPostgres("SELECT JSON_EXISTS(j, '$.a' ON EMPTY TRUE) FROM t");
    try rejectsPostgres("SELECT JSON_VALUE(j, '$.a' ON ERROR TRUE) FROM t");
    try rejectsSqlite("SELECT JSON_EXISTS(j, '$.a' PASSING 1 AS v) FROM t");
    try testing.expectEqual(.ok, try status(base_ddl, "SELECT JSON_EXISTS(j, '$.a') FROM t"));
    try testing.expectEqual(.failed, try status(base_ddl, "SELECT JSON_VALUE(j, 'nope') FROM t"));
    try testing.expectEqual(.failed, try status(base_ddl, "SELECT JSON_VALUE(j, '$.a ? (@ > $v)') FROM t"));
    try testing.expectEqual(.ok, try status(base_ddl, "SELECT JSON_VALUE(j, '$.a ? (@ > $v)' PASSING 1 AS v) FROM t"));
    try testing.expectEqual(.failed, try status(base_ddl, "SELECT JSON_EXISTS(j, '$.a' PASSING 1 AS v, 2 AS v) FROM t"));
    try testing.expectEqual(.failed, try status(base_ddl, "SELECT JSON_EXISTS(j, '$.a' RETURNING int) FROM t"));
}

test "146: JSON_TABLE parses, prints, and checks" {
    try roundTrips("SELECT * FROM JSON_TABLE(j, '$.a[*]' AS r PASSING 1 AS v COLUMNS (n FOR ORDINALITY, a int PATH '$.a', b boolean EXISTS PATH '$.b' ON ERROR FALSE, c jsonb FORMAT JSON PATH '$.c' WITH ARRAY WRAPPER OMIT QUOTES ON EMPTY EMPTY ARRAY ON ERROR DEFAULT '[]', NESTED PATH '$.d[*]' AS d COLUMNS (e int, f text PATH '$.f')) ON ERROR EMPTY) AS jt");
    try roundTrips("SELECT jt.a FROM t, LATERAL JSON_TABLE(t.j, '$' COLUMNS (a int)) AS jt");
    try rejectsPostgres("SELECT * FROM JSON_TABLE(j, '$' COLUMNS ()) AS jt");
    try rejectsSqlite("SELECT * FROM JSON_TABLE(j, '$' COLUMNS (a int)) AS jt");
    try testing.expectEqual(.ok_with_unchecked, try status(base_ddl, "SELECT jt.a FROM t, JSON_TABLE(t.j, '$' COLUMNS (a int)) jt"));
    try testing.expectEqual(.failed, try status(base_ddl, "SELECT a FROM JSON_TABLE('{}'::jsonb, '$' COLUMNS (a int, a text)) jt"));
    try testing.expectEqual(.failed, try status(base_ddl, "SELECT a FROM JSON_TABLE('{}'::jsonb, '$' COLUMNS (a int, NESTED PATH '$.d' COLUMNS (a text))) jt"));
    try testing.expectEqual(.failed, try status(base_ddl, "SELECT a FROM JSON_TABLE('{}'::jsonb, 'nope' COLUMNS (a int)) jt"));
}

test "146: INSERT indirection targets" {
    try roundTrips("INSERT INTO t (a[1], a[2]) VALUES (1, 2)");
    try roundTrips("INSERT INTO t (c.x, c.y) VALUES (1, 'a')");
    try roundTrips("INSERT INTO t (a[1:2]) VALUES (ARRAY[1, 2])");
    try roundTrips("MERGE INTO t USING w ON t.k = w.k WHEN NOT MATCHED THEN INSERT (a[1]) VALUES (1)");
    try rejectsSqlite("INSERT INTO t (a[1]) VALUES (1)");
    try testing.expectEqual(.ok_with_unchecked, try status(base_ddl, "INSERT INTO t (a[1], a[2]) VALUES (1, 2)"));
    try testing.expectEqual(.failed, try status(base_ddl, "INSERT INTO t (a, a[1]) VALUES (ARRAY[1], 2)"));
    try testing.expectEqual(.failed, try status(base_ddl, "INSERT INTO t (a[1], a) VALUES (1, ARRAY[2])"));
    try testing.expectEqual(.failed, try status(base_ddl, "INSERT INTO t (nope[1]) VALUES (1)"));
}

test "146: CREATE TABLE AS EXECUTE and typed tables" {
    try roundTrips("CREATE TABLE t2 AS EXECUTE p1");
    try roundTrips("CREATE TABLE t2 (x, y) AS EXECUTE p1(1, 'a')");
    try roundTrips("CREATE TABLE t2 OF comp_t");
    try roundTrips("CREATE TABLE t2 OF comp_t (x WITH OPTIONS GENERATED ALWAYS AS IDENTITY, y NOT NULL, PRIMARY KEY (x))");
    try roundTrips("CREATE TABLE t2 (a int DEFAULT (SELECT 1))");
    try rejectsSqlite("CREATE TABLE t2 (a int DEFAULT (SELECT 1))");
    try testing.expectEqual(.ok, try status(base_ddl, "CREATE TABLE t2 AS EXECUTE p1"));
    try testing.expectEqual(.failed, try status(base_ddl, "CREATE TABLE t2 (x) AS EXECUTE p1"));
    try testing.expectEqual(.failed, try status(base_ddl, "CREATE TABLE t2 AS EXECUTE nosuch"));
    try testing.expectEqual(.ok, try status(base_ddl, "CREATE TABLE t2 OF comp_t (x WITH OPTIONS GENERATED ALWAYS AS IDENTITY)"));
    try testing.expectEqual(.failed, try status(base_ddl, "CREATE TABLE t2 OF comp_t (z NOT NULL)"));
    try testing.expectEqual(.failed, try status(base_ddl, "CREATE TABLE t2 OF nosuch_t"));
    try testing.expectEqual(.failed, try status(base_ddl, "CREATE TABLE t2 (a int DEFAULT (SELECT 1))"));
}

test "146: data-modifying CTE forms" {
    try roundTrips("WITH x AS (INSERT INTO w SELECT k, v FROM t ON CONFLICT (k) DO UPDATE SET v = w.v || 'x' RETURNING *) SELECT * FROM x");
    try roundTrips("WITH foo AS (MERGE INTO t USING w ON t.k = w.k WHEN MATCHED THEN DELETE) SELECT * FROM foo");
    try testing.expectEqual(.ok, try status(base_ddl, "WITH x AS (INSERT INTO w SELECT k, v FROM t ON CONFLICT (k) DO UPDATE SET v = 'x' RETURNING *) SELECT * FROM x"));
    try testing.expectEqual(.failed, try status(base_ddl, "WITH foo AS (MERGE INTO t USING w ON true WHEN MATCHED THEN DELETE) SELECT * FROM foo"));
    try rejectsPostgres("SELECT * FROM t x ON true");
}

test "146: recursive views, CHECK OPTION, and REFERENCING" {
    try roundTrips("CREATE RECURSIVE VIEW rv (n) AS SELECT 1 UNION ALL SELECT n + 1 FROM rv WHERE n < 3");
    try roundTrips("CREATE OR REPLACE RECURSIVE VIEW rv (n) AS SELECT 1 UNION ALL SELECT n + 1 FROM rv");
    try roundTrips("CREATE VIEW v AS SELECT k FROM t WITH CHECK OPTION");
    try roundTrips("CREATE VIEW v AS SELECT k FROM t WITH LOCAL CHECK OPTION");
    try roundTrips("CREATE VIEW v AS SELECT k FROM t WITH CASCADED CHECK OPTION");
    try roundTrips("CREATE TRIGGER tr AFTER UPDATE ON t REFERENCING OLD TABLE AS ot NEW TABLE AS nt FOR EACH STATEMENT EXECUTE FUNCTION f()");
    try roundTrips("CREATE TRIGGER tr AFTER INSERT ON t REFERENCING NEW ROW AS n FOR EACH ROW EXECUTE PROCEDURE f()");
    try rejectsPostgres("CREATE RECURSIVE VIEW rv AS SELECT 1");
    try rejectsSqlite("CREATE VIEW v AS SELECT k FROM t WITH CHECK OPTION");
    try testing.expectEqual(.ok, try status(base_ddl, "CREATE RECURSIVE VIEW rv (n) AS SELECT 1 UNION ALL SELECT n + 1 FROM rv WHERE n < 3"));
    try testing.expectEqual(.ok, try status(base_ddl, "CREATE VIEW v AS SELECT k FROM t WITH CHECK OPTION"));
    try testing.expectEqual(.failed, try status(base_ddl, "CREATE VIEW v AS SELECT 1 AS a WITH CHECK OPTION"));
    try testing.expectEqual(.ok, try status(base_ddl, "CREATE TRIGGER tr AFTER UPDATE ON t REFERENCING OLD TABLE AS ot NEW TABLE AS nt FOR EACH STATEMENT EXECUTE FUNCTION f()"));
    try testing.expectEqual(.failed, try status(base_ddl, "CREATE TRIGGER tr AFTER INSERT ON t REFERENCING OLD TABLE AS ot FOR EACH STATEMENT EXECUTE FUNCTION f()"));
    try testing.expectEqual(.failed, try status(base_ddl, "CREATE TRIGGER tr AFTER UPDATE ON t REFERENCING OLD TABLE AS x NEW TABLE AS x FOR EACH STATEMENT EXECUTE FUNCTION f()"));
    try testing.expectEqual(.failed, try status(base_ddl, "CREATE TRIGGER tr AFTER INSERT ON t REFERENCING NEW ROW AS n FOR EACH ROW EXECUTE FUNCTION f()"));
}
