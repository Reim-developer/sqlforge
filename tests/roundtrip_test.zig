//! Round-trip invariant: parse -> print -> parse yields a
//! structurally equal AST, over the whole corpus and over targeted
//! precedence cases.

const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

fn expectRoundTrip(source: []const u8) !void {
    const alloc = testing.allocator;
    var first = try sqlforge.parse(alloc, source);
    defer first.deinit();
    const printed = try first.printStatementsAlloc(alloc);
    defer alloc.free(printed);
    var second = sqlforge.parse(alloc, printed) catch |err| {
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
    try expectRoundTrip(source);
}

test "accept corpus round-trips" {
    try expectRoundTrip(@embedFile("corpus/accept/basic.sql"));
}

test "postgresql corpus round-trips" {
    try expectRoundTrip(@embedFile("corpus/pg/basic.sql"));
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
        "SELECT a AS order, b AS group FROM t",
        "SELECT order, group, limit FROM t",
        "SELECT * FROM t WHERE x = ?1 AND y = $2 AND z = :nm",
        "UPDATE t SET (a, b) = (SELECT 1, 2) WHERE id = 1",
        "DELETE FROM t USING u WHERE t.id = u.id RETURNING t.*",
        "EXPLAIN QUERY PLAN SELECT * FROM t WHERE a IN (SELECT a FROM u)",
        "CREATE UNIQUE INDEX i ON t (a COLLATE nocase DESC NULLS LAST, (b + 1)) WHERE a > 0",
        "SELECT a FROM t ORDER BY a COLLATE nocase DESC NULLS FIRST LIMIT 1 + 2 OFFSET 3",
    };
    for (cases) |source| try expectRoundTripCase(source);
}

/// Reference equality with the previous span rule (skip fields
/// named "span"), kept to prove the type-based span skip in
/// ast.eql agrees with it over the corpora.
fn eqlByNameSkip(
    comptime T: type,
    a_interner: *const sqlforge.Interner,
    a: T,
    b_interner: *const sqlforge.Interner,
    b: T,
) bool {
    if (T == sqlforge.Name) {
        return std.mem.eql(u8, a_interner.str(a.id), b_interner.str(b.id));
    }
    if (T == sqlforge.ast.Parameter.Named) {
        return a.sigil == b.sigil and
            std.mem.eql(u8, a_interner.str(a.name), b_interner.str(b.name));
    }
    switch (@typeInfo(T)) {
        .@"struct" => |info| {
            if (comptime @hasDecl(T, "is_small_vector")) {
                if (a.len != b.len) return false;
                for (a.constItems(), b.constItems()) |x, y| {
                    if (!eqlByNameSkip(T.Element, a_interner, x, b_interner, y)) return false;
                }
                return true;
            }
            inline for (info.field_names) |field_name| {
                if (comptime std.mem.eql(u8, field_name, "span")) continue;
                if (!eqlByNameSkip(@FieldType(T, field_name), a_interner, @field(a, field_name), b_interner, @field(b, field_name)))
                    return false;
            }
            return true;
        },
        .@"union" => |info| {
            if (std.meta.activeTag(a) != std.meta.activeTag(b)) return false;
            inline for (info.field_names) |field_name| {
                if (std.meta.activeTag(a) == @field(std.meta.Tag(T), field_name)) {
                    return eqlByNameSkip(@FieldType(T, field_name), a_interner, @field(a, field_name), b_interner, @field(b, field_name));
                }
            }
            unreachable;
        },
        .optional => |info| {
            if (a == null and b == null) return true;
            if (a == null or b == null) return false;
            return eqlByNameSkip(info.child, a_interner, a.?, b_interner, b.?);
        },
        .pointer => |info| {
            switch (info.size) {
                .one => return eqlByNameSkip(info.child, a_interner, a.*, b_interner, b.*),
                .slice => {
                    if (info.child == u8) return std.mem.eql(u8, a, b);
                    if (a.len != b.len) return false;
                    for (a, b) |x, y| {
                        if (!eqlByNameSkip(info.child, a_interner, x, b_interner, y)) return false;
                    }
                    return true;
                },
                else => return a == b,
            }
        },
        .array => |info| {
            for (a, b) |x, y| {
                if (!eqlByNameSkip(info.child, a_interner, x, b_interner, y)) return false;
            }
            return true;
        },
        else => return a == b,
    }
}

fn expectEqlAgreement(source: []const u8) !void {
    const alloc = testing.allocator;
    var first = try sqlforge.parse(alloc, source);
    defer first.deinit();
    const printed = try first.printStatementsAlloc(alloc);
    defer alloc.free(printed);
    var second = try sqlforge.parse(alloc, printed);
    defer second.deinit();
    try testing.expectEqual(first.statements.len, second.statements.len);
    for (first.statements, second.statements) |*a, *b| {
        const reference = eqlByNameSkip(sqlforge.Statement, &first.interner, a.*, &second.interner, b.*);
        try testing.expectEqual(reference, first.eqlStatement(a, &second, b));
        try testing.expect(reference);
    }
    // Cross pairs: the two rules must also agree when the answer
    // is false.
    if (first.statements.len > 1) {
        for (first.statements[0 .. first.statements.len - 1], second.statements[1..]) |*a, *b| {
            const reference = eqlByNameSkip(sqlforge.Statement, &first.interner, a.*, &second.interner, b.*);
            try testing.expectEqual(reference, first.eqlStatement(a, &second, b));
        }
    }
}

test "type-based span skip agrees with name-based span skip" {
    try expectEqlAgreement(@embedFile("corpus/accept/basic.sql"));
    try expectEqlAgreement(@embedFile("corpus/pg/basic.sql"));
}
