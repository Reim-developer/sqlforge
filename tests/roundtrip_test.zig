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
    // Targeted precedence cases mix dialect constructs;
    // they run in explicit unified mode.
    try expectRoundTrip(source, .unified);
}

test "accept corpus round-trips" {
    try expectRoundTrip(@embedFile("corpus/accept/basic.sql"), .unified);
}

test "postgresql corpus round-trips" {
    try expectRoundTrip(@embedFile("corpus/pg/basic.sql"), .postgres);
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
        "SELECT (a + b)[1], (a).b.c",
        "SELECT -x::int, (-x)::int",
        "SELECT a::int + b::text",
        "SELECT 'a' COLLATE nocase || 'b'",
        "SELECT ('a' || 'b') COLLATE nocase",
        "SELECT a & b | c << 2 >> 1",
        "SELECT 2 ^ 3 ^ 2",
        "SELECT (2 ^ 3) ^ 2",
        "SELECT CASE a WHEN 1 THEN 'x' ELSE 'y' END",
        "SELECT a IS NOT NULL, b ISNULL, c NOTNULL",
        "SELECT a IS DISTINCT FROM b, a IS NOT DISTINCT FROM b",
        "SELECT x -> 'a' ->> 'b', y #> '{a}' #>> '{b}'",
        "SELECT * FROM t WHERE a = ANY (SELECT b FROM u)",
        "SELECT * FROM t WHERE a <> ALL (ARRAY[1, 2])",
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
        "SELECT 'it''s', E'a\\nb', $$raw 'text'$$, X'00ff'",
        "SELECT \"weird name\", [bracket name], `tick name` FROM t",
        "SELECT 1 AS \"select\", 2 AS \"from\"",
        "SELECT a AS \"order\", b AS \"group\" FROM t",
        "SELECT \"order\", \"group\", \"limit\" FROM t",
        "SELECT * FROM t WHERE x = ?1 AND y = $2 AND z = :nm",
        "UPDATE t SET (a, b) = (SELECT 1, 2) WHERE id = 1",
        "DELETE FROM t USING u WHERE t.id = u.id RETURNING t.*",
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
