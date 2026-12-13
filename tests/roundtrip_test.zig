//! Round-trip invariant: parse -> print -> parse yields a
//! structurally equal AST, over the whole corpus and over targeted
//! precedence cases.

const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

fn expectRoundTrip(source: []const u8, dialect_: sqlforge.Dialect) !void {
    const alloc = testing.allocator;
    var first = try sqlforge.parse(alloc, source, dialect_);
    defer first.deinit();
    const printed = try first.printStatementsAlloc(alloc);
    defer alloc.free(printed);
    var second = sqlforge.parse(alloc, printed, dialect_) catch |err| {
        std.debug.print("reparse failed for:\n{s}\nprinted:\n{s}\n", .{ source, printed });
        return err;
    };
    defer second.deinit();
    // Printed text is stable: printing the reparse
    // reproduces the printed form byte for byte.
    const reprinted = try second.printStatementsAlloc(alloc);
    defer alloc.free(reprinted);
    try testing.expectEqualStrings(printed, reprinted);
    try testing.expectEqual(first.statements.len, second.statements.len);
    for (first.statements, second.statements) |*a, *b| {
        if (!first.eqlStatement(a, &second, b)) {
            const reprinted = try second.printStatementsAlloc(alloc);
            defer alloc.free(reprinted);
            std.debug.print("round-trip mismatch\nsource:\n{s}\nprinted:\n{s}\nreprinted:\n{s}\n", .{ source, printed, reprinted });
            return error.RoundTripMismatch;
        }
    }
}

fn expectRoundTripCase(source: []const u8) !void {
    errdefer std.debug.print("failing case: {s}\n", .{source});
    // Targeted precedence cases run in SQLite mode.
    try expectRoundTrip(source, .sqlite);
}

test "accept corpus round-trips" {
    try expectRoundTrip(@embedFile("corpus/accept/basic.sql"), .sqlite);
}

test "precedence round-trips" {
    const cases = [_][]const u8{
        "SELECT 1 + 2 * 3 - 4 / 5",
        "SELECT (1 + 2) * (3 - 4)",
        "SELECT a - (b - c), a - b - c, a + (b + c)",
        "SELECT NOT a AND b OR NOT c",
        "SELECT NOT (a AND b)",
        "SELECT - -x, -(-x)",
        "SELECT a = b = c",
        "SELECT a IS b IS c",
        "SELECT a || b || c, (a || b) || c",
        "SELECT a BETWEEN b AND c AND d",
        "SELECT a NOT IN (1, 2) AND b NOT LIKE 'x'",
        "SELECT 'a' COLLATE nocase || 'b'",
        "SELECT ('a' || 'b') COLLATE nocase",
        "SELECT a & b | c << 2 >> 1",
        "SELECT CASE a WHEN 1 THEN 'x' ELSE 'y' END",
        "SELECT a IS NOT NULL, b ISNULL, c NOTNULL",
        "SELECT a IS DISTINCT FROM b, a IS NOT DISTINCT FROM b",
        "SELECT x -> 'a' ->> 'b'",
        "SELECT f(g(h(1)), 2)",
        "SELECT (SELECT 1) + (SELECT 2)",
        "SELECT EXISTS (SELECT 1), NOT EXISTS (SELECT 1)",
        "SELECT (1, 2) = (1, 2), (a, b) IN ((1, 2), (3, 4))",
        "SELECT * FROM t1 UNION SELECT * FROM t2 INTERSECT SELECT * FROM t3 UNION SELECT * FROM t4",
        "SELECT * FROM t1 INTERSECT SELECT * FROM t2 UNION SELECT * FROM t3",
        "SELECT * FROM (t1 JOIN t2 ON t1.id = t2.id) JOIN t3 ON t2.id = t3.id",
        "SELECT * FROM t1 JOIN t2 ON t1.id = t2.id JOIN t3 ON t2.id = t3.id",
        "INSERT INTO t VALUES (1, 'a'), (2, 'b') ON CONFLICT (id) DO UPDATE SET v = excluded.v RETURNING *",
        "CREATE TABLE t (a INT PRIMARY KEY, b TEXT DEFAULT 'x' NOT NULL, c INT GENERATED ALWAYS AS (a + 1) STORED)",
        "SELECT sum(x) OVER (PARTITION BY y ORDER BY z ROWS BETWEEN 2 PRECEDING AND 2 FOLLOWING)",
        "WITH RECURSIVE r (n) AS (SELECT 1 UNION ALL SELECT n + 1 FROM r WHERE n < 5) SELECT * FROM r",
        "SELECT \"weird name\", [bracket name], `tick name` FROM t",
        "SELECT 1 AS \"select\", 2 AS \"from\"",
        "SELECT a AS \"order\", b AS \"group\" FROM t",
        "SELECT \"order\", \"group\", \"limit\" FROM t",
        "SELECT * FROM t WHERE x = ?1 AND y = $2 AND z = :nm",
        "UPDATE t SET (a, b) = (SELECT 1, 2) WHERE id = 1",
        "EXPLAIN QUERY PLAN SELECT * FROM t WHERE a IN (SELECT a FROM u)",
        "CREATE UNIQUE INDEX i ON t (a COLLATE nocase DESC NULLS LAST, (b + 1)) WHERE a > 0",
        "SELECT a FROM t ORDER BY a COLLATE nocase DESC NULLS FIRST LIMIT 1 + 2 OFFSET 3",
    };
    for (cases) |source| try expectRoundTripCase(source);
}

test "equality ignores spans but not structure" {
    const alloc = testing.allocator;
    var plain = try sqlforge.parse(alloc, "SELECT a, b + 1 FROM t WHERE a > 2", .sqlite);
    defer plain.deinit();
    var shifted = try sqlforge.parse(alloc, "  SELECT   a,\n b + 1\nFROM t WHERE a > 2", .sqlite);
    defer shifted.deinit();
    try testing.expect(plain.eqlStatement(&plain.statements[0], &shifted, &shifted.statements[0]));

    var other_col = try sqlforge.parse(alloc, "SELECT a, c + 1 FROM t WHERE a > 2", .sqlite);
    defer other_col.deinit();
    try testing.expect(!plain.eqlStatement(&plain.statements[0], &other_col, &other_col.statements[0]));

    var other_table = try sqlforge.parse(alloc, "SELECT a, b + 1 FROM u WHERE a > 2", .sqlite);
    defer other_table.deinit();
    try testing.expect(!plain.eqlStatement(&plain.statements[0], &other_table, &other_table.statements[0]));

    var other_op = try sqlforge.parse(alloc, "SELECT a, b + 1 FROM t WHERE a >= 2", .sqlite);
    defer other_op.deinit();
    try testing.expect(!plain.eqlStatement(&plain.statements[0], &other_op, &other_op.statements[0]));
}

const pg_shards = [_][]const u8{
    @embedFile("corpus/pg/statements-00.sql"),
    @embedFile("corpus/pg/statements-01.sql"),
    @embedFile("corpus/pg/statements-02.sql"),
    @embedFile("corpus/pg/statements-03.sql"),
};

test "postgres regression shards round-trip" {
    // Every shard statement either rejects with a
    // positioned diagnostic (the shards carry
    // oracle-agreeing rejections) or round-trips:
    // parse, print, reparse, equal ASTs, stable
    // printed text. The chunk total pins the corpus;
    // the accepted floor keeps a mass-rejection
    // regression from passing as oracle agreement.
    var accepted: usize = 0;
    var rejected: usize = 0;
    for (pg_shards) |shard| {
        var chunks = std.mem.splitSequence(u8, shard, "\n--#\n");
        while (chunks.next()) |chunk| {
            const trimmed = std.mem.trim(u8, chunk, " \t\r\n");
            if (trimmed.len == 0) continue;
            var diag: sqlforge.Diagnostic = undefined;
            var parsed = sqlforge.parseWithDiagnostic(testing.allocator, trimmed, .postgres, &diag) catch |err| {
                try testing.expectEqual(error.ParseError, err);
                try testing.expect(diag.span.start <= trimmed.len);
                rejected += 1;
                continue;
            };
            parsed.deinit();
            accepted += 1;
            expectRoundTrip(trimmed, .postgres) catch |err| {
                std.debug.print("postgres shard round-trip failed:\n{s}\n", .{trimmed});
                return err;
            };
        }
    }
    try testing.expectEqual(@as(usize, 2732), accepted + rejected);
    try testing.expect(accepted >= 2400);
}

test "postgres corpora round-trip" {
    try expectRoundTrip(@embedFile("corpus/pg/basic.sql"), .postgres);
    try expectRoundTrip(@embedFile("corpus/pg_only/basic.sql"), .postgres);
    try expectRoundTrip(@embedFile("corpus/pg/keyword_names.sql"), .postgres);
    try expectRoundTrip(@embedFile("corpus/pg/setup.sql"), .postgres);
}

test "postgres precedence and operator round-trips" {
    const cases = [_][]const u8{
        "SELECT a::int::text, -x::int, (a + b)::numeric(10, 2)",
        "SELECT meta -> 'k' ->> 0, meta #> '{a,b}' #>> '{c}' FROM t",
        "SELECT tags[1], tags[1:2], (ARRAY[1, 2])[1] FROM t",
        "SELECT a @> b, a <@ b, a ? 'k', a ?| ARRAY['x'], a @@ b FROM t",
        "SELECT 2 ^ 3 ^ 2, -2 ^ 2, @(-5), |/ 16.0, ||/ 27.0",
        "SELECT a || b || c, a || (b || c) FROM t",
        "SELECT NOT a AND b OR NOT c FROM t WHERE x BETWEEN SYMMETRIC 1 AND 5",
        "SELECT * FROM t WHERE a IS DISTINCT FROM b AND c IS NOT DISTINCT FROM d",
        "SELECT DISTINCT ON (a) a, b FROM t ORDER BY a, b DESC NULLS LAST",
        "SELECT sum(x) FILTER (WHERE x > 0), rank() OVER w FROM t WINDOW w AS (PARTITION BY a)",
        "SELECT percentile_cont(0.5) WITHIN GROUP (ORDER BY x) FROM t",
        "SELECT * FROM t FETCH FIRST 10 PERCENT ROWS WITH TIES",
        "INSERT INTO t (a) VALUES (1) ON CONFLICT (a) WHERE a > 0 DO UPDATE SET b = excluded.b WHERE t.b > 0 RETURNING *",
        "SELECT extract(YEAR FROM created_at), substring(name FROM 1 FOR 3), trim(BOTH ' ' FROM name) FROM t",
        "SELECT CASE a WHEN 1 THEN 'x' WHEN 2 THEN 'y' ELSE 'z' END FROM t",
        "WITH RECURSIVE r (n) AS (SELECT 1 UNION ALL SELECT n + 1 FROM r WHERE n < 5) SELECT * FROM r",
        "SELECT $1, $2::int, $$body$$, $tag$x$tag$",
        "SELECT E'esc\\nape', B'0101', X'1F', DATE '2024-01-15', INTERVAL '3 days'",
        "CREATE TABLE t (a INT GENERATED ALWAYS AS IDENTITY, b TEXT[] DEFAULT '{}', c JSONB, PRIMARY KEY (a))",
        "SELECT a AT TIME ZONE 'UTC' AT TIME ZONE 'Europe/Paris' FROM t",
        "SELECT * FROM t WHERE (a, b) IN (SELECT a, b FROM u) AND EXISTS (SELECT 1 FROM u)",
        "SELECT row_number() OVER (ORDER BY x ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW EXCLUDE TIES) FROM t",
    };
    for (cases) |source| {
        errdefer std.debug.print("failing case: {s}\n", .{source});
        try expectRoundTrip(source, .postgres);
    }
}
