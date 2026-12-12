//! PostgreSQL object kinds in schema checking:
//! derive functions, an enum type, a sequence, and
//! a user schema from DDL, then check statements
//! against them under PostgreSQL prepare-stage
//! verdicts.
//!
//! Expected output:
//!   ok: SELECT add1(1)
//!   ok: INSERT INTO app.m VALUES ('happy')
//!   failed: INSERT INTO app.m VALUES ('blue')
//!   ok: SELECT nextval('app.s1')
//!   failed: SELECT add1('x')

const std = @import("std");
const sqlforge = @import("sqlforge");
const schema = sqlforge.schema;

const ddl =
    \\CREATE SCHEMA app;
    \\CREATE TYPE app.mood AS ENUM ('sad', 'ok', 'happy');
    \\CREATE TABLE app.m (v app.mood);
    \\CREATE SEQUENCE app.s1;
    \\CREATE FUNCTION add1(a int) RETURNS int
    \\    LANGUAGE sql AS 'SELECT $1 + 1';
;

pub fn main(init: std.process.Init) !void {
    const alloc = init.gpa;
    var out_buf: [4096]u8 = undefined;
    var out = std.Io.File.stdout().writer(init.io, &out_buf);
    const w = &out.interface;

    var s = try schema.fromDdl(alloc, ddl, schema.postgres);
    defer s.deinit();

    const statements = [_][]const u8{
        "SELECT add1(1)",
        "INSERT INTO app.m VALUES ('happy')",
        "INSERT INTO app.m VALUES ('blue')",
        "SELECT nextval('app.s1')",
        "SELECT add1('x')",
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
