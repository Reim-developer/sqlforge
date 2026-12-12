//! PostgreSQL SQL/JSON forms in schema checking:
//! derive a table from DDL, then check JSON
//! constructors, JSON_TABLE, and INSERT
//! indirection targets against it.
//!
//! Expected output:
//!   ok: SELECT JSON_OBJECT('id': id, 'tags' VALUE tags ABSENT ON NULL RETURNING jsonb) FROM accounts
//!   ok: SELECT jt.a FROM accounts, JSON_TABLE(accounts.meta, '$' COLUMNS (a int)) jt
//!   ok: SELECT JSON_SERIALIZE(meta RETURNING bytea), JSON_SCALAR(id) FROM accounts
//!   ok: INSERT INTO accounts (tags[1]) VALUES ('x')
//!   failed: SELECT JSON_OBJECT('a': 1 RETURNING int) FROM accounts
//!   failed: SELECT a FROM JSON_TABLE('{}'::jsonb, '$' COLUMNS (a int, a text)) jt

const std = @import("std");
const sqlforge = @import("sqlforge");
const schema = sqlforge.schema;

const ddl =
    \\CREATE TABLE accounts (id int PRIMARY KEY, tags text[], meta jsonb);
;

pub fn main(init: std.process.Init) !void {
    const alloc = init.gpa;
    var out_buf: [4096]u8 = undefined;
    var out = std.Io.File.stdout().writer(init.io, &out_buf);
    const w = &out.interface;

    var s = try schema.fromDdl(alloc, ddl, schema.postgres);
    defer s.deinit();

    const statements = [_][]const u8{
        "SELECT JSON_OBJECT('id': id, 'tags' VALUE tags ABSENT ON NULL RETURNING jsonb) FROM accounts",
        "SELECT jt.a FROM accounts, JSON_TABLE(accounts.meta, '$' COLUMNS (a int)) jt",
        "SELECT JSON_SERIALIZE(meta RETURNING bytea), JSON_SCALAR(id) FROM accounts",
        "INSERT INTO accounts (tags[1]) VALUES ('x')",
        "SELECT JSON_OBJECT('a': 1 RETURNING int) FROM accounts",
        "SELECT a FROM JSON_TABLE('{}'::jsonb, '$' COLUMNS (a int, a text)) jt",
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
