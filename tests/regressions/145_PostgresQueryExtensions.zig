//! Regression 145: PostgreSQL query extensions
//! rejected or misread.
//!
//! Bug: locking clauses, recursive SEARCH and
//! CYCLE clauses, TABLESAMPLE, AT TIME ZONE,
//! OVERLAPS, ORDER BY USING, whole-row values
//! (`t.*` as an expression), and the FROM
//! inheritance star had no PostgreSQL parser,
//! printer, or checker coverage, so forms
//! PostgreSQL 16.2 accepts rejected, and
//! WITH RECURSIVE ... MERGE accepted where
//! PostgreSQL rejects it.
//! Failing behavior: each form parses, prints,
//! and re-parses to an equal AST in PostgreSQL
//! mode, rejects in SQLite mode, and
//! schema-checks with PostgreSQL's verdicts for
//! unknown OF relations, invalid SEARCH and
//! CYCLE columns, unknown TABLESAMPLE methods,
//! and invalid ordering operators.
//! Fix: boxed query-clause payloads, shared
//! clause parsers with context parameters, and
//! checker coverage through the existing query,
//! table, and expression seams.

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
    "CREATE TABLE t (a INT, b TEXT, ts TIMESTAMP, tstz TIMESTAMPTZ);" ++
    "CREATE TABLE u (a INT);" ++
    "CREATE VIEW v AS SELECT * FROM t;" ++
    "CREATE MATERIALIZED VIEW mv AS SELECT * FROM t;";

test "145: locking clauses parse, print, and check" {
    try roundTrips("SELECT * FROM t FOR UPDATE");
    try roundTrips("SELECT * FROM t FOR NO KEY UPDATE OF t NOWAIT");
    try roundTrips("SELECT * FROM t FOR SHARE OF t SKIP LOCKED");
    try roundTrips("SELECT * FROM t FOR KEY SHARE");
    try roundTrips("SELECT * FROM t JOIN u ON t.a = u.a FOR UPDATE OF t, u");
    try roundTrips("SELECT * FROM t FOR UPDATE OF t NOWAIT FOR SHARE OF t");
    try roundTrips("SELECT * FROM t ORDER BY a FOR UPDATE LIMIT 1");
    try roundTrips("SELECT * FROM t ORDER BY a LIMIT 1 FOR UPDATE");
    try roundTrips("SELECT * FROM t FOR UPDATE FETCH FIRST 1 ROW ONLY");
    try roundTrips("SELECT * FROM t OFFSET 1 FOR UPDATE");
    try roundTrips("(SELECT * FROM t FOR UPDATE)");
    try roundTrips("TABLE t FOR UPDATE");
    try rejectsSqlite("SELECT * FROM t FOR UPDATE");
    try rejectsPostgres("SELECT * FROM t FOR UPDATE ORDER BY a");
    try rejectsPostgres("SELECT * FROM t FOR UPDATE LIMIT 1 FOR SHARE");
    try rejectsPostgres("SELECT * FROM t LIMIT 1 FOR UPDATE LIMIT 2");
    try rejectsPostgres("SELECT * FROM t FOR UPDATE OF public.t");
    try rejectsPostgres("SELECT * FROM t FOR UPDATE NOWAIT SKIP LOCKED");
    try testing.expectEqual(.ok, try status(base_ddl, "SELECT * FROM t FOR UPDATE OF t"));
    try testing.expectEqual(.ok, try status(base_ddl, "SELECT * FROM t AS x FOR UPDATE OF x"));
    try testing.expectEqual(.ok, try status(base_ddl, "SELECT * FROM v FOR UPDATE"));
    try testing.expectEqual(.failed, try status(base_ddl, "SELECT * FROM t FOR UPDATE OF nope"));
    try testing.expectEqual(.failed, try status(base_ddl, "SELECT * FROM t AS x FOR UPDATE OF t"));
    try testing.expectEqual(.failed, try status(base_ddl, "SELECT * FROM mv FOR UPDATE"));
    try testing.expectEqual(.failed, try status(base_ddl, "SELECT * FROM generate_series(1, 3) g FOR UPDATE OF g"));
    try testing.expectEqual(.failed, try status(
        base_ddl,
        "WITH c AS (SELECT * FROM t) SELECT * FROM c FOR UPDATE OF c",
    ));
    try testing.expectEqual(.failed, try status(base_ddl, "SELECT a FROM t UNION SELECT a FROM u FOR UPDATE"));
    try testing.expectEqual(.failed, try status(base_ddl, "VALUES (1) FOR UPDATE"));
    try testing.expectEqual(.failed, try status(base_ddl, "SELECT DISTINCT a FROM t FOR UPDATE"));
    try testing.expectEqual(.failed, try status(base_ddl, "SELECT a FROM t GROUP BY a FOR UPDATE"));
    try testing.expectEqual(.failed, try status(base_ddl, "SELECT count(*) FROM t FOR UPDATE"));
    try testing.expectEqual(.failed, try status(
        base_ddl,
        "SELECT row_number() OVER (ORDER BY a) FROM t FOR UPDATE",
    ));
}

test "145: SEARCH and CYCLE parse, print, and check" {
    try roundTrips(
        "WITH RECURSIVE x(n) AS (SELECT 1 UNION ALL SELECT n + 1 FROM x WHERE n < 3) " ++
            "SEARCH DEPTH FIRST BY n SET seq SELECT * FROM x",
    );
    try roundTrips(
        "WITH RECURSIVE x(n) AS (SELECT 1 UNION ALL SELECT n + 1 FROM x WHERE n < 3) " ++
            "SEARCH BREADTH FIRST BY n SET seq SELECT * FROM x",
    );
    try roundTrips(
        "WITH RECURSIVE x(n) AS (SELECT 1 UNION ALL SELECT n + 1 FROM x WHERE n < 3) " ++
            "CYCLE n SET cyc USING path SELECT * FROM x",
    );
    try roundTrips(
        "WITH RECURSIVE x(n) AS (SELECT 1 UNION ALL SELECT n + 1 FROM x WHERE n < 3) " ++
            "SEARCH DEPTH FIRST BY n SET seq CYCLE n SET cyc TO 'Y' DEFAULT 'N' USING path " ++
            "SELECT seq, cyc, path FROM x",
    );
    try rejectsSqlite(
        "WITH RECURSIVE x(n) AS (SELECT 1 UNION ALL SELECT n + 1 FROM x) " ++
            "SEARCH DEPTH FIRST BY n SET seq SELECT * FROM x",
    );
    try rejectsPostgres(
        "WITH RECURSIVE x(n) AS (SELECT 1 UNION ALL SELECT n + 1 FROM x) " ++
            "CYCLE n SET cyc USING path SEARCH DEPTH FIRST BY n SET seq SELECT * FROM x",
    );
    try rejectsPostgres(
        "WITH RECURSIVE x(n) AS (SELECT 1 UNION ALL SELECT n + 1 FROM x) " ++
            "CYCLE n SET cyc TO 1 + 1 DEFAULT 0 USING path SELECT * FROM x",
    );
    try testing.expectEqual(.ok, try status(
        base_ddl,
        "WITH RECURSIVE x(n) AS (SELECT 1 UNION ALL SELECT n + 1 FROM x WHERE n < 3 AND NOT cyc) " ++
            "CYCLE n SET cyc USING path SELECT n, cyc, path FROM x",
    ));
    try testing.expectEqual(.failed, try status(
        base_ddl,
        "WITH x(n) AS (SELECT 1) SEARCH DEPTH FIRST BY n SET seq SELECT * FROM x",
    ));
    try testing.expectEqual(.failed, try status(
        base_ddl,
        "WITH RECURSIVE x(n) AS (SELECT 1 UNION ALL SELECT n + 1 FROM x) " ++
            "SEARCH DEPTH FIRST BY nope SET seq SELECT * FROM x",
    ));
    try testing.expectEqual(.failed, try status(
        base_ddl,
        "WITH RECURSIVE x(n) AS (SELECT 1 UNION ALL SELECT n + 1 FROM x) " ++
            "CYCLE n, n SET cyc USING path SELECT * FROM x",
    ));
    try testing.expectEqual(.failed, try status(
        base_ddl,
        "WITH RECURSIVE x(n) AS (SELECT 1 UNION ALL SELECT n + 1 FROM x) " ++
            "SEARCH DEPTH FIRST BY n SET n SELECT * FROM x",
    ));
    try testing.expectEqual(.failed, try status(
        base_ddl,
        "WITH RECURSIVE x(n) AS (SELECT 1 UNION ALL SELECT n + 1 FROM x) " ++
            "CYCLE n SET cyc TO 'Y' DEFAULT 0 USING path SELECT * FROM x",
    ));
}

test "145: TABLESAMPLE parses, prints, and checks" {
    try roundTrips("SELECT * FROM t TABLESAMPLE bernoulli (10)");
    try roundTrips("SELECT * FROM t AS x TABLESAMPLE system (10) REPEATABLE (42)");
    try roundTrips("SELECT * FROM ONLY t TABLESAMPLE pg_catalog.bernoulli (10)");
    try roundTrips("SELECT * FROM t * TABLESAMPLE bernoulli (10)");
    try roundTrips(
        "SELECT * FROM t, LATERAL (SELECT * FROM u TABLESAMPLE bernoulli (t.a) REPEATABLE (t.a)) s",
    );
    try rejectsSqlite("SELECT * FROM t TABLESAMPLE bernoulli (10)");
    try rejectsPostgres("SELECT * FROM t TABLESAMPLE bernoulli (10) AS x");
    try rejectsPostgres("SELECT * FROM (SELECT * FROM t) s TABLESAMPLE bernoulli (10)");
    try testing.expectEqual(.ok, try status(base_ddl, "SELECT * FROM t TABLESAMPLE bernoulli (10)"));
    try testing.expectEqual(.ok, try status(base_ddl, "SELECT * FROM mv TABLESAMPLE bernoulli (10)"));
    try testing.expectEqual(.failed, try status(base_ddl, "SELECT * FROM t TABLESAMPLE nosuchmethod (10)"));
    try testing.expectEqual(.failed, try status(base_ddl, "SELECT * FROM t TABLESAMPLE bernoulli (10, 20)"));
    try testing.expectEqual(.failed, try status(base_ddl, "SELECT * FROM v TABLESAMPLE bernoulli (10)"));
    try testing.expectEqual(.failed, try status(
        base_ddl,
        "WITH c AS (SELECT * FROM t) SELECT * FROM c TABLESAMPLE bernoulli (10)",
    ));
    try testing.expectEqual(.failed, try status(base_ddl, "SELECT * FROM t TABLESAMPLE bernoulli (a)"));
    try testing.expectEqual(.failed, try status(
        base_ddl,
        "SELECT * FROM t, u TABLESAMPLE bernoulli (t.a)",
    ));
    try testing.expectEqual(.failed, try status(
        base_ddl,
        "SELECT * FROM t TABLESAMPLE bernoulli (10) REPEATABLE ('x')",
    ));
}

test "145: AT TIME ZONE and OVERLAPS parse, print, and check" {
    try roundTrips("SELECT ts AT TIME ZONE 'UTC' FROM t");
    try roundTrips("SELECT tstz AT TIME ZONE 'UTC' AT TIME ZONE 'UTC' FROM t");
    try roundTrips("SELECT ts AT TIME ZONE interval '1 hour' FROM t");
    try roundTrips("SELECT ts::timestamp AT TIME ZONE 'UTC'::text FROM t");
    try roundTrips("SELECT b || 'x' AT TIME ZONE 'UTC' FROM t");
    try roundTrips("SELECT (ts AT TIME ZONE 'UTC') IS NOT NULL FROM t");
    try roundTrips(
        "SELECT (DATE '2020-01-01', DATE '2020-01-02') OVERLAPS " ++
            "(DATE '2020-01-01', INTERVAL '1 day')",
    );
    try roundTrips("SELECT ROW(ts, tstz) OVERLAPS (ts, INTERVAL '1 day') FROM t");
    try roundTrips("SELECT NOT (ts, ts) OVERLAPS (ts, ts) FROM t");
    try rejectsSqlite("SELECT ts AT TIME ZONE 'UTC' FROM t");
    try rejectsSqlite("SELECT (1, 2) OVERLAPS (1, 3)");
    try rejectsPostgres("SELECT ts AT LOCAL FROM t");
    try rejectsPostgres("SELECT (1, 2, 3) OVERLAPS (1, 3)");
    try rejectsPostgres("SELECT (1, 2) OVERLAPS (1, 2, 3)");
    try rejectsPostgres("SELECT 1 OVERLAPS 2");
    try rejectsPostgres("SELECT a overlaps FROM t");
    try testing.expectEqual(.ok, try status(base_ddl, "SELECT ts AT TIME ZONE 'UTC' FROM t"));
    try testing.expectEqual(.failed, try status(base_ddl, "SELECT a AT TIME ZONE 'UTC' FROM t"));
    try testing.expectEqual(.failed, try status(base_ddl, "SELECT ts AT TIME ZONE a FROM t"));
    try testing.expectEqual(.failed, try status(
        base_ddl,
        "SELECT interval '1 day' AT TIME ZONE 'UTC' FROM t",
    ));
    try testing.expectEqual(.ok, try status(base_ddl, "SELECT (ts, tstz) OVERLAPS (ts, tstz) FROM t"));
    try testing.expectEqual(.failed, try status(base_ddl, "SELECT (a, a) OVERLAPS (a, a) FROM t"));
}

test "145: ORDER BY USING parses, prints, and checks" {
    try roundTrips("SELECT * FROM t ORDER BY a USING >");
    try roundTrips("SELECT * FROM t ORDER BY a USING < NULLS FIRST, b USING >");
    try roundTrips("SELECT * FROM t ORDER BY a USING OPERATOR(pg_catalog.<)");
    try roundTrips("SELECT string_agg(b, ',' ORDER BY a USING >) FROM t");
    try roundTrips("SELECT row_number() OVER (ORDER BY a USING >) FROM t");
    try rejectsSqlite("SELECT * FROM t ORDER BY a USING >");
    try rejectsPostgres("SELECT * FROM t ORDER BY a USING < ASC");
    try rejectsPostgres("SELECT * FROM t ORDER BY a ASC USING <");
    try rejectsPostgres("SELECT * FROM t ORDER BY a USING pg_catalog.<");
    try testing.expectEqual(.ok, try status(base_ddl, "SELECT * FROM t ORDER BY a USING >"));
    try testing.expectEqual(.ok, try status(base_ddl, "SELECT * FROM t ORDER BY 1 USING <"));
    try testing.expectEqual(.failed, try status(base_ddl, "SELECT * FROM t ORDER BY a USING <="));
    try testing.expectEqual(.failed, try status(base_ddl, "SELECT * FROM t ORDER BY a USING <=>"));
    try testing.expectEqual(.failed, try status(
        base_ddl,
        "SELECT * FROM t ORDER BY a USING OPERATOR(public.<)",
    ));
}

test "145: whole-row values and inheritance star" {
    try roundTrips("SELECT t.* FROM t");
    try roundTrips("SELECT t.* AS x FROM t");
    try roundTrips("SELECT (t.*) AS x FROM t");
    try roundTrips("SELECT (t).* FROM t");
    try roundTrips("SELECT count(t.*) FROM t");
    try roundTrips("SELECT t.*::text FROM t");
    try roundTrips("SELECT (t.*).a FROM t");
    try roundTrips("SELECT * FROM t * AS x");
    try rejectsSqlite("SELECT t.* AS x FROM t");
    try rejectsSqlite("SELECT count(t.*) FROM t");
    try rejectsSqlite("SELECT main.t.* FROM t");
    try rejectsPostgres("SELECT t.*.a FROM t");
    try testing.expectEqual(.ok, try status(base_ddl, "SELECT t.* AS x FROM t"));
    try testing.expectEqual(.ok, try status(base_ddl, "SELECT count(t.*) FROM t"));
    try testing.expectEqual(.failed, try status(base_ddl, "SELECT nope.* FROM t"));
    try testing.expectEqual(.ok, try status(base_ddl, "SELECT public.t.* FROM t"));
    try testing.expectEqual(.failed, try status(base_ddl, "SELECT public.t.* FROM t AS x"));
    try testing.expectEqual(.failed, try status(base_ddl, "SELECT t.* FROM t AS x"));
}

test "145: WITH RECURSIVE MERGE rejects" {
    try rejectsPostgres(
        "WITH RECURSIVE x(n) AS (SELECT 1 AS n) " ++
            "MERGE INTO t USING x ON t.a = x.n WHEN MATCHED THEN DO NOTHING",
    );
    try roundTrips(
        "WITH x(n) AS (SELECT 1 AS n) " ++
            "MERGE INTO t USING x ON t.a = x.n WHEN MATCHED THEN DO NOTHING",
    );
}
