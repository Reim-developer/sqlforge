//! PostgreSQL query extensions in schema checking:
//! derive a table from DDL, then check locking,
//! recursive SEARCH and CYCLE, TABLESAMPLE,
//! AT TIME ZONE, OVERLAPS, and ORDER BY USING
//! statements against it.
//!
//! Expected output:
//!   ok: SELECT * FROM accounts FOR UPDATE OF accounts NOWAIT
//!   ok: WITH RECURSIVE walk(n) AS (SELECT 1 UNION ALL SELECT n + 1 FROM walk WHERE n < 5) SEARCH DEPTH FIRST BY n SET seq SELECT n, seq FROM walk
//!   ok: SELECT * FROM accounts TABLESAMPLE bernoulli (10) REPEATABLE (42)
//!   ok: SELECT created_at AT TIME ZONE 'UTC' FROM accounts ORDER BY id USING >
//!   failed: SELECT * FROM accounts FOR UPDATE OF nope
//!   failed: SELECT * FROM accounts TABLESAMPLE nosuchmethod (10)

const std = @import("std");
const sqlforge = @import("sqlforge");
const schema = sqlforge.schema;

const ddl =
    \\CREATE TABLE accounts (id int PRIMARY KEY, created_at timestamptz NOT NULL);
;

pub fn main(init: std.process.Init) !void {
    const alloc = init.gpa;
    var out_buf: [4096]u8 = undefined;
    var out = std.Io.File.stdout().writer(init.io, &out_buf);
    const w = &out.interface;

    var s = try schema.fromDdl(alloc, ddl, schema.postgres);
    defer s.deinit();

    const statements = [_][]const u8{
        "SELECT * FROM accounts FOR UPDATE OF accounts NOWAIT",
        "WITH RECURSIVE walk(n) AS (SELECT 1 UNION ALL SELECT n + 1 FROM walk WHERE n < 5) SEARCH DEPTH FIRST BY n SET seq SELECT n, seq FROM walk",
        "SELECT * FROM accounts TABLESAMPLE bernoulli (10) REPEATABLE (42)",
        "SELECT created_at AT TIME ZONE 'UTC' FROM accounts ORDER BY id USING >",
        "SELECT * FROM accounts FOR UPDATE OF nope",
        "SELECT * FROM accounts TABLESAMPLE nosuchmethod (10)",
    };
    for (statements) |sql| {
        var report = try schema.check(alloc, &s, sql, .{});
        defer report.deinit();
        const verdict: []const u8 = if (report.status == .failed)
            "failed"
        else
            "ok";
        try w.print("{s}: {s}\n", .{ verdict, sql });
    }
    try w.flush();
}
