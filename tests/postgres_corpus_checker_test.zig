//! Schema checker over the harvested PostgreSQL
//! corpus: every accepted corpus statement checks
//! without a crash and with diagnostic spans inside
//! the statement text. Verdicts themselves are the
//! schema differential's surface; this suite pins
//! that the checker answers every harvested shape.

const std = @import("std");
const sqlforge = @import("sqlforge");
const schema = sqlforge.schema;
const testing = std.testing;

const checker_ddl =
    \\CREATE TABLE accounts (id BIGINT PRIMARY KEY, owner TEXT NOT NULL,
    \\  balance NUMERIC(12, 2) NOT NULL DEFAULT 0, tags TEXT[], meta JSONB,
    \\  created_at TIMESTAMPTZ NOT NULL DEFAULT now());
    \\CREATE TABLE people (id INT PRIMARY KEY, name TEXT, age INT,
    \\  email TEXT, a INT, b INT, c INT, x INT, y INT, z INT, n INT,
    \\  s TEXT, v INT);
    \\CREATE TABLE t (a INT, b INT, c INT, id INT, x INT, y INT, z INT,
    \\  n INT, s TEXT, v INT, name TEXT, title TEXT, body TEXT,
    \\  owner TEXT, balance NUMERIC, meta JSONB, tags TEXT[]);
    \\CREATE TABLE u (a INT, b INT, c INT, id INT, x INT, y INT, z INT,
    \\  n INT, s TEXT, v INT);
    \\CREATE TABLE t1 (a INT, b INT, c INT, id INT, x INT, y INT, z INT,
    \\  n INT, s TEXT, v INT);
    \\CREATE TABLE t2 (a INT, b INT, c INT, id INT, x INT, y INT, z INT,
    \\  n INT, s TEXT, v INT);
    \\CREATE TABLE posts (id INT PRIMARY KEY, user_id INT, title TEXT,
    \\  body TEXT);
    \\CREATE TABLE onek (unique1 INT, unique2 INT, two INT, four INT,
    \\  ten INT, twenty INT, hundred INT, thousand INT, twothousand INT,
    \\  fivethous INT, tenthous INT, odd INT, even INT, stringu1 TEXT,
    \\  stringu2 TEXT, string4 TEXT);
;

const corpora = [_][]const u8{
    @embedFile("corpus/pg/basic.sql"),
    @embedFile("corpus/pg_only/basic.sql"),
    @embedFile("corpus/pg/setup.sql"),
    @embedFile("corpus/pg/statements-00.sql"),
    @embedFile("corpus/pg/statements-01.sql"),
    @embedFile("corpus/pg/statements-02.sql"),
    @embedFile("corpus/pg/statements-03.sql"),
};

test "checker answers every harvested postgres statement" {
    var s = try schema.fromDdl(testing.allocator, checker_ddl, schema.postgres);
    defer s.deinit();
    var arena_state = std.heap.ArenaAllocator.init(testing.allocator);
    defer arena_state.deinit();
    const arena = arena_state.allocator();
    var checked: usize = 0;
    var rejected: usize = 0;
    for (corpora) |corpus| {
        var chunks = std.mem.splitSequence(u8, corpus, "\n--#\n");
        while (chunks.next()) |chunk| {
            const trimmed = std.mem.trim(u8, chunk, " \t\r\n");
            if (trimmed.len == 0) continue;
            var parsed = sqlforge.parse(arena, trimmed, .postgres) catch {
                rejected += 1;
                _ = arena_state.reset(.retain_capacity);
                continue;
            };
            for (parsed.statements) |*stmt| {
                var out: std.Io.Writer.Allocating = .init(arena);
                try parsed.printStatement(&out.writer, stmt);
                const sql = out.writer.buffered();
                var report = schema.check(arena, &s, sql, .{}) catch |err| {
                    std.debug.print("checker failed on:\n{s}\n", .{sql});
                    return err;
                };
                for (report.diagnostics) |d| {
                    try testing.expect(d.span.start <= sql.len);
                    try testing.expect(d.span.start + d.span.len <= sql.len);
                }
                for (report.unchecked) |u| {
                    try testing.expect(u.span.start <= sql.len);
                    try testing.expect(u.span.start + u.span.len <= sql.len);
                }
                report.deinit();
                checked += 1;
            }
            parsed.deinit();
            _ = arena_state.reset(.retain_capacity);
        }
    }
    try testing.expect(checked >= 2400);
    try testing.expect(rejected > 0);
}
