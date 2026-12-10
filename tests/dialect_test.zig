//! Dialect-mode tests: plugin isolation differentials.
//!
//! PostgreSQL-only constructs must be rejected in
//! explicit SQLite mode and round-trip in PostgreSQL
//! mode; SQLite-only constructs must be rejected in
//! PostgreSQL mode; unified mode keeps the historical
//! grammar. Operator precedence is dialect-resolved.

const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

const pg_only = @embedFile("corpus/pg_only/basic.sql");
const pg_new = @embedFile("corpus/pg_new/basic.sql");
const pg_corpus = @embedFile("corpus/pg/basic.sql");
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
    var parsed = try sqlforge.parseOneWithDialect(testing.allocator, sql, mode);
    defer parsed.deinit();
}

fn expectRejects(mode: sqlforge.DialectMode, sql: []const u8) !void {
    try testing.expectError(
        error.ParseError,
        sqlforge.parseOneWithDialect(testing.allocator, sql, mode),
    );
}

fn expectRoundTrips(mode: sqlforge.DialectMode, sql: []const u8) !void {
    var parsed = try sqlforge.parseOneWithDialect(testing.allocator, sql, mode);
    defer parsed.deinit();
    const printed = try parsed.printStatementsAlloc(testing.allocator);
    defer testing.allocator.free(printed);
    var reparsed = try sqlforge.parseOneWithDialect(testing.allocator, printed, mode);
    defer reparsed.deinit();
    try testing.expect(parsed.eqlStatement(
        &parsed.statements[0],
        &reparsed,
        &reparsed.statements[0],
    ));
}

test "pg-only constructs reject in sqlite mode and round-trip in pg mode" {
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
        expectRoundTrips(.postgres, sql) catch |err| {
            std.debug.print("pg mode failed pg-only: {s}\n", .{sql});
            return err;
        };
        try expectAccepts(.unified, sql);
    }
}

test "hook constructs (SELECT INTO, DML CTEs) are pg-mode only" {
    const stmts = try statements(testing.allocator, pg_new);
    defer {
        for (stmts) |s| testing.allocator.free(s);
        testing.allocator.free(stmts);
    }
    try testing.expect(stmts.len > 5);
    for (stmts) |sql| {
        try expectRoundTrips(.postgres, sql);
        try expectRejects(.sqlite, sql);
        try expectRejects(.unified, sql);
    }
}

test "pg corpus round-trips in pg mode" {
    var parsed = try sqlforge.parseWithDialect(testing.allocator, pg_corpus, .postgres);
    defer parsed.deinit();
    const printed = try parsed.printStatementsAlloc(testing.allocator);
    defer testing.allocator.free(printed);
    var reparsed = try sqlforge.parseWithDialect(testing.allocator, printed, .postgres);
    defer reparsed.deinit();
    try testing.expectEqual(parsed.statements.len, reparsed.statements.len);
    for (parsed.statements, reparsed.statements) |*a, *b| {
        try testing.expect(parsed.eqlStatement(a, &reparsed, b));
    }
}

test "accept corpus round-trips in sqlite mode" {
    // The accept corpus is the unified-grammar corpus;
    // it contains three PostgreSQL-only statements
    // (CTAS column list, two alias column lists) that
    // SQLite mode must reject. Every other statement
    // round-trips in SQLite mode. The full SQLite-mode
    // proof is the differential run
    // (tools/differential.py --dialect sqlite).
    const stmts = try statements(testing.allocator, accept_corpus);
    defer {
        for (stmts) |s| testing.allocator.free(s);
        testing.allocator.free(stmts);
    }
    var rejected: usize = 0;
    for (stmts) |sql| {
        var parsed = sqlforge.parseOneWithDialect(testing.allocator, sql, .sqlite) catch |err| {
            if (err != error.ParseError) return err;
            rejected += 1;
            const known_pg = std.mem.indexOf(u8, sql, "ctas2") != null or
                std.mem.indexOf(u8, sql, "AS sub (uid)") != null or
                std.mem.indexOf(u8, sql, "AS v (n, s)") != null;
            if (!known_pg) {
                std.debug.print("unexpected sqlite-mode reject: {s}\n", .{sql});
                return error.UnexpectedReject;
            }
            continue;
        };
        defer parsed.deinit();
        const printed = try parsed.printStatementsAlloc(testing.allocator);
        defer testing.allocator.free(printed);
        var reparsed = try sqlforge.parseOneWithDialect(testing.allocator, printed, .sqlite);
        defer reparsed.deinit();
        try testing.expect(parsed.eqlStatement(
            &parsed.statements[0],
            &reparsed,
            &reparsed.statements[0],
        ));
    }
    try testing.expectEqual(@as(usize, 3), rejected);
}

test "sqlite-only constructs reject in pg mode" {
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
        expectRejects(.postgres, sql) catch |err| {
            std.debug.print("pg mode accepted sqlite-only: {s}\n", .{sql});
            return err;
        };
        try expectAccepts(.sqlite, sql);
        try expectAccepts(.unified, sql);
    }
}

fn expectSameTree(mode: sqlforge.DialectMode, a_sql: []const u8, b_sql: []const u8) !void {
    var a = try sqlforge.parseOneWithDialect(testing.allocator, a_sql, mode);
    defer a.deinit();
    var b = try sqlforge.parseOneWithDialect(testing.allocator, b_sql, mode);
    defer b.deinit();
    try testing.expect(a.eqlStatement(&a.statements[0], &b, &b.statements[0]));
}

test "concat precedence is dialect-resolved" {
    // SQLite: || binds tighter than +.
    try expectSameTree(.sqlite, "SELECT a || b + c", "SELECT (a || b) + c");
    try expectSameTree(.unified, "SELECT a || b + c", "SELECT (a || b) + c");
    // PostgreSQL: || binds looser than +.
    try expectSameTree(.postgres, "SELECT a || b + c", "SELECT a || (b + c)");
    try expectRoundTrips(.sqlite, "SELECT a || b + c");
    try expectRoundTrips(.postgres, "SELECT a || b + c");
    try expectRoundTrips(.postgres, "SELECT (a || b) + c");
    try expectRoundTrips(.sqlite, "SELECT a || (b + c)");
}

test "power precedence and associativity are dialect-resolved" {
    // PostgreSQL: ^ binds tighter than unary minus and
    // is left-associative.
    try expectSameTree(.postgres, "SELECT -2 ^ 2", "SELECT -(2 ^ 2)");
    try expectSameTree(.postgres, "SELECT 2 ^ 3 ^ 2", "SELECT (2 ^ 3) ^ 2");
    // SQLite/unified: unary minus binds tighter, ^ is
    // right-associative.
    try expectSameTree(.unified, "SELECT -2 ^ 2", "SELECT (-2) ^ 2");
    try expectSameTree(.unified, "SELECT 2 ^ 3 ^ 2", "SELECT 2 ^ (3 ^ 2)");
    try expectRoundTrips(.postgres, "SELECT -2 ^ 2");
    try expectRoundTrips(.postgres, "SELECT 2 ^ 3 ^ 2");
    try expectRoundTrips(.unified, "SELECT -2 ^ 2");
}

test "hostile inputs fail cleanly in both modes" {
    // Unterminated dollar quote in PG mode.
    try expectRejects(.postgres, "SELECT $$unterminated");
    try expectRejects(.postgres, "SELECT $tag$unterminated");
    // Operator soup in both modes. (Adjacent operator
    // characters form PostgreSQL custom operators, so
    // the soup cases separate the tokens.)
    try expectRejects(.sqlite, "SELECT a + * b");
    try expectRejects(.postgres, "SELECT a + * b");
    try expectRejects(.sqlite, "SELECT a || | b");
    try expectRejects(.postgres, "SELECT a || | b");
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
    try expectRejects(.postgres, deep.items);
}
