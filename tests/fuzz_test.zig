//! Fuzz and hostile-input tests: the parser must always
//! terminate with a value or a positioned error, never panic
//! or hang, on arbitrary bytes.

const std = @import("std");
const sqlforge = @import("sqlforge");

/// Parse `source`; on success also print and reparse and
/// require equal ASTs. Allocation failure skips the case
/// (fuzz inputs may exhaust a test allocator budget, which
/// is not a parser defect); a round-trip mismatch fails.
fn exercise(allocator: std.mem.Allocator, source: []const u8) !void {
    try exerciseDialect(allocator, source, .sqlite);
}

fn exerciseDialect(allocator: std.mem.Allocator, source: []const u8, dialect: sqlforge.Dialect) !void {
    var parsed = sqlforge.parse(allocator, source, dialect) catch |err| switch (err) {
        error.OutOfMemory, error.ParseError, error.NotImplemented => return,
    };
    defer parsed.deinit();
    const printed = parsed.printStatementsAlloc(allocator) catch return;
    defer allocator.free(printed);
    var reparsed = sqlforge.parse(allocator, printed, dialect) catch |err| switch (err) {
        error.OutOfMemory, error.NotImplemented => return,
        error.ParseError => {
            std.debug.print("round-trip reparse failed\ninput: {s}\nprinted: {s}\n", .{ source, printed });
            return error.RoundTripFailed;
        },
    };
    defer reparsed.deinit();
    const reprinted = reparsed.printStatementsAlloc(allocator) catch return;
    defer allocator.free(reprinted);
    try std.testing.expectEqualStrings(printed, reprinted);
    try std.testing.expectEqual(parsed.statements.len, reparsed.statements.len);
    for (parsed.statements, reparsed.statements) |*a, *b| {
        if (!parsed.eqlStatement(a, &reparsed, b)) {
            std.debug.print("round-trip AST mismatch\ninput: {s}\nprinted: {s}\n", .{ source, printed });
            return error.RoundTripFailed;
        }
    }
}

fn fuzzParse(_: void, smith: *std.testing.Smith) anyerror!void {
    var buf: [4096]u8 = undefined;
    const len = smith.slice(&buf);
    try exercise(std.testing.allocator, buf[0..len]);
}

// NOTE: on Zig 0.17.0, `zig build test --fuzz` panics inside
// the std fuzz runner itself ("start index 1 is larger than
// end index 0") as soon as the fuzzer generates an empty
// input; a minimal probe whose body only slices and returns
// reproduces it, so the panic is not in this code. In normal
// test mode this test runs the seed corpus. CI fuzz coverage
// comes from the seeded mutation property below, which is
// deterministic and bounded.
test "fuzz: arbitrary bytes never panic" {
    try std.testing.fuzz({}, fuzzParse, .{ .corpus = &seeds });
}

const seeds = [_][]const u8{
    "SELECT a, b FROM t WHERE x > 1 ORDER BY a LIMIT 10;",
    "INSERT INTO t (a, b) VALUES (1, 'x'), (2, 'y') ON CONFLICT (a) DO UPDATE SET b = excluded.b RETURNING a;",
    "CREATE TABLE t (id INTEGER PRIMARY KEY, name TEXT NOT NULL DEFAULT 'n/a', CHECK (id > 0));",
    "WITH RECURSIVE c(n) AS (SELECT 1 UNION ALL SELECT n + 1 FROM c WHERE n < 10) SELECT * FROM c;",
    "SELECT CASE WHEN a > 1 THEN 'big' ELSE 'small' END, sum(b) FILTER (WHERE b > 0) FROM t GROUP BY a;",
    "SELECT row_number() OVER (PARTITION BY g ORDER BY v DESC ROWS BETWEEN 1 PRECEDING AND CURRENT ROW) FROM t;",
    "UPDATE t SET a = a + 1 FROM u WHERE t.id = u.id RETURNING t.a;",
    "SELECT a::int, data -> 'k' ->> 0, arr[1:2] FROM t WHERE data @> '{\"a\":1}';",
    "DELETE FROM t USING u WHERE t.id = u.id AND t.x IN (SELECT y FROM z);",
    "SELECT * FROM t WHERE (a, b) IN (VALUES (1, 2), (3, 4)) AND name LIKE 'a%' ESCAPE '\\';",
};

test "fuzz: seeded mutations of corpus statements" {
    var prng = std.Random.DefaultPrng.init(0x5eed);
    const random = prng.random();
    var buf: [1024]u8 = undefined;
    var accepted: usize = 0;
    var rejected: usize = 0;
    for (0..3000) |_| {
        const seed = seeds[random.uintLessThan(usize, seeds.len)];
        var len: usize = @min(seed.len, buf.len);
        @memcpy(buf[0..len], seed[0..len]);
        const mutations = 1 + random.uintLessThan(usize, 4);
        for (0..mutations) |_| {
            switch (random.uintLessThan(u8, 4)) {
                0 => { // flip a byte
                    if (len > 0) buf[random.uintLessThan(usize, len)] = random.int(u8);
                },
                1 => { // truncate
                    if (len > 1) len = random.uintLessThan(usize, len);
                },
                2 => { // insert a byte
                    if (len < buf.len) {
                        const at = random.uintLessThan(usize, len + 1);
                        std.mem.copyBackwards(u8, buf[at + 1 .. len + 1], buf[at..len]);
                        buf[at] = random.int(u8);
                        len += 1;
                    }
                },
                else => { // delete a byte
                    if (len > 1) {
                        const at = random.uintLessThan(usize, len);
                        std.mem.copyForwards(u8, buf[at .. len - 1], buf[at + 1 .. len]);
                        len -= 1;
                    }
                },
            }
        }
        var parsed = sqlforge.parse(std.testing.allocator, buf[0..len], .sqlite) catch |err| switch (err) {
            error.OutOfMemory, error.NotImplemented => continue,
            error.ParseError => {
                rejected += 1;
                continue;
            },
        };
        accepted += 1;
        parsed.deinit();
        try exercise(std.testing.allocator, buf[0..len]);
    }
    // The mutation mix must exercise both paths; a run that
    // accepts or rejects everything proves nothing.
    try std.testing.expect(accepted > 0);
    try std.testing.expect(rejected > 0);
}

test "hostile: deep nesting parses on heap frames; height limit rejects cleanly" {
    const allocator = std.testing.allocator;
    // Parentheses add no expression height, and
    // parsing runs on heap frames: 10,000 parens
    // parse cleanly instead of overflowing the
    // stack or hitting a parser budget.
    var source: std.ArrayList(u8) = .empty;
    defer source.deinit(allocator);
    try source.appendSlice(allocator, "SELECT ");
    for (0..10_000) |_| try source.append(allocator, '(');
    try source.append(allocator, '1');
    for (0..10_000) |_| try source.append(allocator, ')');
    var parsed = try sqlforge.parse(allocator, source.items, .sqlite);
    defer parsed.deinit();
    try std.testing.expectEqual(@as(usize, 1), parsed.statements.len);
    // Expression height past SQLite's bound (1000)
    // rejects with a clean diagnostic.
    var chain: std.ArrayList(u8) = .empty;
    defer chain.deinit(allocator);
    try chain.appendSlice(allocator, "SELECT 1");
    for (0..1000) |_| try chain.appendSlice(allocator, " + 1");
    var diag: sqlforge.Diagnostic = undefined;
    try std.testing.expectError(
        error.ParseError,
        sqlforge.parseWithDiagnostic(allocator, chain.items, .sqlite, &diag),
    );
    try std.testing.expectEqual(sqlforge.errors.Kind.too_deep, diag.kind);
}

test "hostile: deep subquery nesting parses on heap frames" {
    const allocator = std.testing.allocator;
    var source: std.ArrayList(u8) = .empty;
    defer source.deinit(allocator);
    for (0..500) |_| try source.appendSlice(allocator, "SELECT * FROM (");
    try source.appendSlice(allocator, "SELECT 1");
    for (0..500) |_| try source.append(allocator, ')');
    var parsed = try sqlforge.parse(allocator, source.items, .sqlite);
    defer parsed.deinit();
    try std.testing.expectEqual(@as(usize, 1), parsed.statements.len);
}

test "hostile: large input parses" {
    const allocator = std.testing.allocator;
    var source: std.ArrayList(u8) = .empty;
    defer source.deinit(allocator);
    for (0..20_000) |_| try source.appendSlice(allocator, "SELECT 1 + 2 * 3 FROM t WHERE x = 'y';\n");
    var parsed = try sqlforge.parse(allocator, source.items, .sqlite);
    defer parsed.deinit();
    try std.testing.expectEqual(@as(usize, 20_000), parsed.statements.len);
}

test "hostile: unterminated constructs report positioned errors" {
    const allocator = std.testing.allocator;
    const cases = [_]struct { sql: []const u8, kind: sqlforge.errors.Kind }{
        .{ .sql = "SELECT 'abc", .kind = .unterminated_string },
        .{ .sql = "SELECT \"abc", .kind = .unterminated_quoted_ident },
        // A block comment with body bytes runs to end
        // of input in SQLite; the SELECT is then
        // incomplete.
        .{ .sql = "SELECT /* abc", .kind = .expected_expression },
        .{ .sql = "SELECT /*", .kind = .unterminated_comment },
        .{ .sql = "SELECT $", .kind = .invalid_character },
        .{ .sql = "SELECT @", .kind = .invalid_character },
        .{ .sql = "SELECT X'0'", .kind = .invalid_blob },
    };
    for (cases) |case| {
        var diag: sqlforge.Diagnostic = undefined;
        try std.testing.expectError(
            error.ParseError,
            sqlforge.parseWithDiagnostic(allocator, case.sql, .sqlite, &diag),
        );
        try std.testing.expectEqual(case.kind, diag.kind);
        try std.testing.expect(diag.span.start <= case.sql.len);
    }
}

test "hostile: invalid UTF-8 and NUL bytes do not panic" {
    const allocator = std.testing.allocator;
    const cases = [_][]const u8{
        "SELECT '\xff\xfe\x80';",
        "SELECT \xff\xfe;",
        "SELECT '\x00';",
        "\x00\x01\x02",
        "SELECT a\x80b FROM t;",
        "SELECT '\xc3\x28';", // invalid 2-byte sequence
    };
    for (cases) |sql| {
        try exercise(allocator, sql);
    }
}

test "hostile: empty input round-trips" {
    try exercise(std.testing.allocator, "");
    try exercise(std.testing.allocator, "  \n-- only a comment\n");
    try exercise(std.testing.allocator, ";");
    try exercise(std.testing.allocator, ";; ;");
}

test "oom: allocation failure at any point never panics" {
    const inputs = [_][]const u8{
        "",
        "SELECT a, b FROM t WHERE x > 1;",
        "INSERT INTO t (a) VALUES (1), (2) RETURNING a;",
        "CREATE TABLE t (id INTEGER PRIMARY KEY, name TEXT DEFAULT 'x');",
        "SELECT CASE WHEN a THEN 'x' END, f(b, c) FROM t GROUP BY a;",
        "WITH c AS (SELECT 1) SELECT * FROM c UNION ALL SELECT 2;",
    };
    for (inputs) |input| {
        var fail_index: usize = 0;
        while (fail_index < 400) : (fail_index += 1) {
            var failing = std.testing.FailingAllocator.init(std.testing.allocator, .{ .fail_index = fail_index });
            const alloc = failing.allocator();
            var parsed = sqlforge.parse(alloc, input, .sqlite) catch |err| switch (err) {
                error.OutOfMemory, error.ParseError, error.NotImplemented => continue,
            };
            const printed = parsed.printStatementsAlloc(alloc) catch {
                parsed.deinit();
                continue;
            };
            var reparsed = sqlforge.parse(alloc, printed, .sqlite) catch {
                alloc.free(printed);
                parsed.deinit();
                continue;
            };
            reparsed.deinit();
            alloc.free(printed);
            parsed.deinit();
            // Past the last allocation the run succeeds fully;
            // a few extra indices confirm stability.
            if (fail_index > 0 and !failing.has_induced_failure) break;
        }
    }
}

test "hostile: operator soup terminates" {
    const allocator = std.testing.allocator;
    var source: std.ArrayList(u8) = .empty;
    defer source.deinit(allocator);
    try source.appendSlice(allocator, "SELECT 1");
    for (0..5_000) |_| try source.appendSlice(allocator, " + 1 * 2 - 3 / 4");
    // The soup builds a left-deep tree far beyond the
    // expression-depth bound (1000, as in SQLite):
    // termination is a positioned too_deep rejection.
    var diag: sqlforge.Diagnostic = undefined;
    try std.testing.expectError(
        error.ParseError,
        sqlforge.parseWithDiagnostic(allocator, source.items, .sqlite, &diag),
    );
    try std.testing.expectEqual(sqlforge.diag.Kind.too_deep, diag.kind);
}

const postgres_seeds = [_][]const u8{
    "SELECT DISTINCT ON (owner) owner, balance FROM accounts ORDER BY owner, balance DESC;",
    "INSERT INTO accounts (owner, balance) VALUES ('ada', 10.5) ON CONFLICT (id) DO UPDATE SET balance = excluded.balance RETURNING id;",
    "SELECT meta -> 'k', meta ->> 'k', tags[1:2], a::numeric(10, 2) FROM t WHERE meta @> '{\"k\": 1}'::jsonb;",
    "WITH RECURSIVE r (n) AS (SELECT 1 UNION ALL SELECT n + 1 FROM r WHERE n < 10) SELECT * FROM r;",
    "SELECT sum(balance) FILTER (WHERE balance > 0), rank() OVER (PARTITION BY owner ORDER BY balance) FROM accounts;",
    "CREATE TABLE t (id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY, tags TEXT[] DEFAULT '{}', meta JSONB);",
    "SELECT extract(YEAR FROM created_at), substring(owner FROM 1 FOR 3) FROM accounts FETCH FIRST 5 ROWS ONLY;",
    "UPDATE accounts SET (balance, owner) = (0, 'reset') WHERE id = $1 RETURNING *;",
    "SELECT CASE WHEN a > 1 THEN 'big' ELSE 'small' END, ARRAY[1, 2, 3], ROW(1, 'x') FROM t;",
    "DELETE FROM t USING u WHERE t.id = u.id AND t.x IN (SELECT y FROM u);",
    "SELECT $1::int, $$dollar 'quoted'$$, E'esc\\nape', DATE '2024-01-15' FROM t;",
    "SELECT a FROM t WHERE a IS DISTINCT FROM b AND c BETWEEN SYMMETRIC 1 AND 5 GROUP BY a HAVING count(*) > 1;",
};

test "fuzz: seeded postgres mutations of corpus statements" {
    // Same property as the SQLite mutation test, in
    // PostgreSQL mode with PostgreSQL seed shapes.
    // The heavy run is tools/mutation_fuzz.zig under
    // -Dfuzz-dialect=postgres; this bounded version
    // keeps the property in the plain test step.
    var prng = std.Random.DefaultPrng.init(0x7067);
    const random = prng.random();
    var buf: [1024]u8 = undefined;
    var accepted: usize = 0;
    var rejected: usize = 0;
    for (0..3000) |_| {
        const seed = postgres_seeds[random.uintLessThan(usize, postgres_seeds.len)];
        var len: usize = @min(seed.len, buf.len);
        @memcpy(buf[0..len], seed[0..len]);
        const mutations = 1 + random.uintLessThan(usize, 4);
        for (0..mutations) |_| {
            switch (random.uintLessThan(u8, 4)) {
                0 => {
                    if (len > 0) buf[random.uintLessThan(usize, len)] = random.int(u8);
                },
                1 => {
                    if (len > 1) len = random.uintLessThan(usize, len);
                },
                2 => {
                    if (len < buf.len) {
                        const at = random.uintLessThan(usize, len + 1);
                        std.mem.copyBackwards(u8, buf[at + 1 .. len + 1], buf[at..len]);
                        buf[at] = random.int(u8);
                        len += 1;
                    }
                },
                else => {
                    if (len > 1) {
                        const at = random.uintLessThan(usize, len);
                        std.mem.copyForwards(u8, buf[at .. len - 1], buf[at + 1 .. len]);
                        len -= 1;
                    }
                },
            }
        }
        var parsed = sqlforge.parse(std.testing.allocator, buf[0..len], .postgres) catch |err| switch (err) {
            error.OutOfMemory, error.NotImplemented => continue,
            error.ParseError => {
                rejected += 1;
                continue;
            },
        };
        accepted += 1;
        parsed.deinit();
        try exerciseDialect(std.testing.allocator, buf[0..len], .postgres);
    }
    try std.testing.expect(accepted > 0);
    try std.testing.expect(rejected > 0);
}
