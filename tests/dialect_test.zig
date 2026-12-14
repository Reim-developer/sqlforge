//! Dialect-mode tests.
//!
//! PostgreSQL-only constructs must be rejected in
//! SQLite mode and parse in PostgreSQL mode.
//! Operator precedence is dialect-relative.

const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

const pg_only = @embedFile("corpus/pg_only/basic.sql");
const pg_new = @embedFile("corpus/pg_new/basic.sql");
const accept_corpus = @embedFile("corpus/accept/basic.sql");

/// Split a corpus file into statements on semicolon
/// line ends, dropping comment lines.
fn statements(alloc: std.mem.Allocator, source: []const u8) ![][]const u8 {
    var list: std.ArrayList([]const u8) = .empty;
    errdefer list.deinit(alloc);
    var chunks = std.mem.splitSequence(u8, source, ";\n");
    var pending: std.ArrayList(u8) = .empty;
    defer pending.deinit(alloc);
    while (chunks.next()) |chunk| {
        // Trigger bodies contain semicolons; rejoin
        // chunks until the closing END.
        if (pending.items.len > 0) {
            try pending.appendSlice(alloc, ";\n");
            try pending.appendSlice(alloc, chunk);
            const upper = try std.ascii.allocUpperString(alloc, pending.items);
            defer alloc.free(upper);
            if (std.mem.indexOf(u8, upper, "END") == null) continue;
            const joined = try pending.toOwnedSlice(alloc);
            defer alloc.free(joined);
            try appendStatement(alloc, &list, joined);
            continue;
        }
        const upper = try std.ascii.allocUpperString(alloc, chunk);
        defer alloc.free(upper);
        if (std.mem.indexOf(u8, upper, "CREATE TRIGGER") != null and
            std.mem.indexOf(u8, upper, "BEGIN") != null and
            std.mem.indexOf(u8, upper, "END") == null)
        {
            try pending.appendSlice(alloc, chunk);
            continue;
        }
        try appendStatement(alloc, &list, chunk);
    }
    return list.toOwnedSlice(alloc);
}

fn appendStatement(alloc: std.mem.Allocator, list: *std.ArrayList([]const u8), chunk: []const u8) !void {
    {
        var body: std.ArrayList(u8) = .empty;
        defer body.deinit(alloc);
        var lines = std.mem.splitScalar(u8, chunk, '\n');
        while (lines.next()) |line| {
            const trimmed = std.mem.trim(u8, line, " \t\r");
            if (std.mem.startsWith(u8, trimmed, "--")) continue;
            try body.appendSlice(alloc, line);
            try body.append(alloc, '\n');
        }
        const text = std.mem.trim(u8, body.items, " \t\r\n");
        if (text.len == 0) return;
        try list.append(alloc, try alloc.dupe(u8, text));
    }
}

fn expectAccepts(mode: sqlforge.DialectMode, sql: []const u8) !void {
    var parsed = try sqlforge.parseOne(testing.allocator, sql, mode);
    defer parsed.deinit();
}

fn expectRejects(mode: sqlforge.DialectMode, sql: []const u8) !void {
    try testing.expectError(
        error.ParseError,
        sqlforge.parseOne(testing.allocator, sql, mode),
    );
}

fn expectRoundTrips(mode: sqlforge.DialectMode, sql: []const u8) !void {
    var parsed = try sqlforge.parseOne(testing.allocator, sql, mode);
    defer parsed.deinit();
    const printed = try parsed.printStatementsAlloc(testing.allocator);
    defer testing.allocator.free(printed);
    var reparsed = try sqlforge.parseOne(testing.allocator, printed, mode);
    defer reparsed.deinit();
    try testing.expect(parsed.eqlStatement(
        &parsed.statements[0],
        &reparsed,
        &reparsed.statements[0],
    ));
}

test "pg-only constructs reject in sqlite mode" {
    const stmts = try statements(testing.allocator, pg_only);
    defer {
        for (stmts) |s| testing.allocator.free(s);
        testing.allocator.free(stmts);
    }
    try testing.expect(stmts.len > 30);
    for (stmts) |sql| {
        expectRejects(.sqlite, sql) catch |err| {
            std.debug.print("sqlite mode accepted pg-only: {s}\n", .{sql});
            return err;
        };
    }
}

test "hook constructs (SELECT INTO, DML CTEs) reject in sqlite mode" {
    const stmts = try statements(testing.allocator, pg_new);
    defer {
        for (stmts) |s| testing.allocator.free(s);
        testing.allocator.free(stmts);
    }
    try testing.expect(stmts.len > 5);
    for (stmts) |sql| {
        try expectRejects(.sqlite, sql);
    }
}

test "postgres selection parses" {
    try expectRoundTrips(.postgres, "SELECT 1");
    var diag: sqlforge.Diagnostic = undefined;
    try testing.expectError(
        error.ParseError,
        sqlforge.parseOneWithDiagnostic(testing.allocator, "SELECT * FORM t", .postgres, &diag),
    );
    try testing.expect(diag.span.start > 0);
}

test "accept corpus round-trips in sqlite mode" {
    const stmts = try statements(testing.allocator, accept_corpus);
    defer {
        for (stmts) |s| testing.allocator.free(s);
        testing.allocator.free(stmts);
    }
    try testing.expect(stmts.len > 100);
    for (stmts) |sql| {
        expectRoundTrips(.sqlite, sql) catch |err| {
            std.debug.print("sqlite-mode round-trip failed: {s}\n", .{sql});
            return err;
        };
    }
}

test "sqlite-only constructs accept in sqlite mode" {
    const cases = [_][]const u8{
        "PRAGMA foreign_keys = ON",
        "CREATE VIRTUAL TABLE t USING fts5(x)",
        "SELECT * FROM t WHERE a GLOB 'x*'",
        "SELECT * FROM t WHERE a REGEXP 'x'",
        "SELECT a AS 'alias' FROM t",
        "BEGIN IMMEDIATE",
        "VACUUM INTO 'backup.db'",
        "EXPLAIN QUERY PLAN SELECT 1",
        "SELECT `quoted` FROM t",
        "SELECT [quoted] FROM t",
        "SELECT ?1",
        "SELECT :name",
        "SELECT @name",
        "SELECT $name",
        "CREATE TABLE t (a INTEGER PRIMARY KEY AUTOINCREMENT)",
        "CREATE TABLE t (a INT) STRICT",
        "CREATE TABLE t (a INT PRIMARY KEY) WITHOUT ROWID",
        "INSERT OR IGNORE INTO t VALUES (1)",
        "REPLACE INTO t VALUES (1)",
        "UPDATE t SET a = 1 ORDER BY a LIMIT 1",
        "DELETE FROM t ORDER BY a LIMIT 1",
        "CREATE TRIGGER trg AFTER INSERT ON t BEGIN SELECT raise(ABORT, 'x'); END",
        "ATTACH 'db' AS other",
        "SELECT * FROM t INDEXED BY idx",
        "SELECT 'x' || 'y' GLOB 'z'",
        "SELECT * FROM t WHERE a IN t2",
    };
    for (cases) |sql| {
        try expectAccepts(.sqlite, sql);
    }
}

fn expectSameTree(mode: sqlforge.DialectMode, a_sql: []const u8, b_sql: []const u8) !void {
    var a = try sqlforge.parseOne(testing.allocator, a_sql, mode);
    defer a.deinit();
    var b = try sqlforge.parseOne(testing.allocator, b_sql, mode);
    defer b.deinit();
    try testing.expect(a.eqlStatement(&a.statements[0], &b, &b.statements[0]));
}

test "concat precedence follows sqlite" {
    // SQLite: || binds tighter than +.
    try expectSameTree(.sqlite, "SELECT a || b + c", "SELECT (a || b) + c");
    try expectRoundTrips(.sqlite, "SELECT a || b + c");
    try expectRoundTrips(.sqlite, "SELECT a || (b + c)");
}

test "power operator is not sqlite" {
    // SQLite has no ^ operator; it is a PostgreSQL
    // form and rejects in SQLite mode.
    try expectRejects(.sqlite, "SELECT 2 ^ 3");
    try expectRejects(.sqlite, "SELECT -2 ^ 2");
}

test "hostile inputs fail cleanly" {
    // Operator soup.
    try expectRejects(.sqlite, "SELECT a + * b");
    try expectRejects(.sqlite, "SELECT a || | b");
    try expectRejects(.sqlite, "SELECT a @> b");
    // Deeply nested virtual-table arguments.
    var deep: std.ArrayList(u8) = .empty;
    defer deep.deinit(testing.allocator);
    try deep.appendSlice(testing.allocator, "CREATE VIRTUAL TABLE t USING m(");
    for (0..500) |_| try deep.append(testing.allocator, '(');
    for (0..500) |_| try deep.append(testing.allocator, ')');
    try deep.append(testing.allocator, ')');
    // Balanced nesting within the raw-args scan is a
    // valid module argument list; unbalanced is not.
    try expectAccepts(.sqlite, deep.items);
    try expectRejects(.sqlite, deep.items[0 .. deep.items.len - 1]);
}

/// Parse `sql` with the internal PostgreSQL parser
/// type and round-trip it through the printer in
/// PostgreSQL mode.
fn expectPgSeamRoundTrips(sql: []const u8) !void {
    const alloc = testing.allocator;
    var arena = std.heap.ArenaAllocator.init(alloc);
    defer arena.deinit();
    const aalloc = arena.allocator();

    var interner = sqlforge.Interner.init(alloc);
    defer interner.deinit();
    const lexed = try sqlforge.lex.lexWithOptions(aalloc, sql, sqlforge.dialect.lexOptionsForMode(.postgres));
    var p = sqlforge.parser.ParserFor(.postgres).init(aalloc, &interner, sql, lexed);
    const stmts = try p.parseStatements();
    try testing.expectEqual(@as(usize, 1), stmts.len);

    var aw: std.Io.Writer.Allocating = .init(alloc);
    defer aw.deinit();
    try sqlforge.printer.printStatements(&aw.writer, .{ .interner = &interner, .mode = .postgres, .alloc = alloc }, stmts);
    const printed = aw.written();

    var interner2 = sqlforge.Interner.init(alloc);
    defer interner2.deinit();
    const lexed2 = try sqlforge.lex.lexWithOptions(aalloc, printed, sqlforge.dialect.lexOptionsForMode(.postgres));
    var p2 = sqlforge.parser.ParserFor(.postgres).init(aalloc, &interner2, printed, lexed2);
    const stmts2 = try p2.parseStatements();
    try testing.expectEqual(@as(usize, 1), stmts2.len);
    try testing.expect(sqlforge.ast.eqlStatement(&interner, &stmts[0], &interner2, &stmts2[0]));
}

test "pg seam fragments round-trip at the ParserType level" {
    // SELECT INTO (afterSelectList hook).
    try expectPgSeamRoundTrips("SELECT id INTO TEMP TABLE tmp_ids FROM accounts");
    try expectPgSeamRoundTrips("SELECT id, tags INTO accounts_copy FROM accounts");
    // Data-modifying CTEs (parseCteBody hook).
    try expectPgSeamRoundTrips("WITH moved AS (DELETE FROM accounts WHERE id = 1 RETURNING id) SELECT * FROM moved");
    try expectPgSeamRoundTrips("WITH ins AS (INSERT INTO accounts (id) VALUES (1) RETURNING id) SELECT * FROM ins");
    try expectPgSeamRoundTrips("WITH upd AS (UPDATE accounts SET tags = ARRAY['x'] WHERE id = 2 RETURNING id) SELECT * FROM upd");
    // Grouping sets (tryParseGroupItem hook).
    try expectPgSeamRoundTrips("SELECT a, b, count(*) FROM t GROUP BY GROUPING SETS ((a, b), (a), ())");
    try expectPgSeamRoundTrips("SELECT a, sum(x) FROM t GROUP BY ROLLUP (a, b)");
    try expectPgSeamRoundTrips("SELECT a, sum(x) FROM t GROUP BY CUBE (a, b)");
    // DISTINCT ON (parseDistinct hook).
    try expectPgSeamRoundTrips("SELECT DISTINCT ON (a) a, b FROM t ORDER BY a, b");
    // FETCH FIRST (tryParseFetch hook).
    try expectPgSeamRoundTrips("SELECT a FROM t ORDER BY a FETCH FIRST 3 ROWS ONLY");
    // TABLE command (statement handler hook).
    try expectPgSeamRoundTrips("TABLE accounts");
    // Fragment operators and casts.
    try expectPgSeamRoundTrips("SELECT x::INT FROM t WHERE y ILIKE 'a%'");
    try expectPgSeamRoundTrips("SELECT a FROM t WHERE a = ANY (SELECT a FROM u)");
}

test "mysql core forms round-trip" {
    const forms = [_][]const u8{
        "SELECT SQL_CALC_FOUND_ROWS * FROM t LIMIT 1, 1",
        "SELECT HIGH_PRIORITY SQL_BIG_RESULT DISTINCTROW a FROM t",
        "SELECT a FROM t GROUP BY a WITH ROLLUP",
        "SELECT a INTO @v FROM t LIMIT 1",
        "SELECT a FROM t ORDER BY id LIMIT 1 INTO @v",
        "SELECT a FROM t FOR UPDATE NOWAIT",
        "SELECT a FROM t LOCK IN SHARE MODE",
        "INSERT INTO t (id, a) VALUES (1, 'x') ON DUPLICATE KEY UPDATE a = VALUES(a)",
        "INSERT INTO t VALUES (7, 'q', 1) AS new ON DUPLICATE KEY UPDATE a = new.a",
        "INSERT IGNORE INTO t SET a = 's', b = 3",
        "REPLACE INTO t (id, a) VALUES (1, 'z')",
        "UPDATE t JOIN u ON t.id = u.id SET t.b = u.b",
        "DELETE t FROM t JOIN u ON t.id = u.id",
        "CREATE TABLE t (id INT AUTO_INCREMENT PRIMARY KEY, a VARCHAR(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4",
        "CREATE TABLE t (e ENUM('a', 'b') DEFAULT 'a', s SET('x', 'y'), KEY idx_e (e), UNIQUE KEY uq_s (s))",
        "SELECT 1 DIV 2, 5 MOD 2, id <=> 1, @x := 1, @@global.sql_mode FROM t",
        "SELECT NOW() + INTERVAL 1 DAY, a REGEXP '^x', a SOUNDS LIKE 'x' FROM t",
        "SELECT CAST(1 AS UNSIGNED), CONVERT(1, CHAR), _utf8mb4'hi', N'hi'",
        "SELECT 'a' 'b', `weird name` FROM t",
        "SELECT 1 FROM DUAL",
        "CREATE TABLE c (id INT PRIMARY KEY) PARTITION BY HASH(id) PARTITIONS 4",
        "CREATE TABLE c LIKE t",
        "CREATE INDEX idx ON t (a(5)) ALGORITHM = INPLACE LOCK = NONE",
        "SELECT * FROM t USE INDEX (PRIMARY) IGNORE INDEX FOR ORDER BY (PRIMARY)",
        "SELECT a FROM t STRAIGHT_JOIN u ON t.id = u.id",
    };
    for (forms) |sql| try expectRoundTrips(.mysql, sql);
}

test "mysql-only forms reject in sqlite and postgres" {
    const forms = [_][]const u8{
        "SELECT SQL_CALC_FOUND_ROWS * FROM t",
        "INSERT INTO t SET a = 1 ON DUPLICATE KEY UPDATE a = 2",
        "SELECT a FROM t GROUP BY a WITH ROLLUP",
        "SELECT @x := 1",
    };
    for (forms) |sql| {
        try expectRejects(.sqlite, sql);
        try expectRejects(.postgres, sql);
    }
}

test "mysql rejects forms the oracle rejects" {
    // MySQL 9.7.4.1 oracle verdicts: ALL with
    // DISTINCT is an error, LIMIT takes an integer
    // literal only, REPLACE takes no IGNORE, and
    // there is no RETURNING clause. SQL_CACHE is
    // not a modifier in 9.7; it reads as a column
    // name, so it is not in this list.
    const forms = [_][]const u8{
        "SELECT ALL DISTINCT a FROM t",
        "SELECT a FROM t LIMIT 1 + 1",
        "REPLACE IGNORE INTO t VALUES (1)",
        "INSERT INTO t VALUES (1) RETURNING id",
        "SELECT a FROM t WHERE b > 0 INTO @v GROUP BY a",
        "SELECT INTERVAL 1 DAY",
        "SELECT a FROM t FOR UPDATE LIMIT 1",
        "SELECT DATE_ADD(NOW(), 1)",
    };
    for (forms) |sql| try expectRejects(.mysql, sql);
}
