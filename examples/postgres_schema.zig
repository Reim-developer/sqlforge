//! PostgreSQL schema checking: derive a schema from
//! PostgreSQL DDL (identity, jsonb, arrays, partitioning)
//! and check queries against it under PostgreSQL
//! prepare-stage typing, at runtime and at compile time.
//!
//! Expected output:
//!   status: ok
//!   id: integer
//!   length: integer
//!   status: failed
//!   cannot compare text with integer
//!   comptime columns: 2

const std = @import("std");
const sqlforge = @import("sqlforge");
const schema = sqlforge.schema;

const ddl =
    \\CREATE TABLE accounts (
    \\    id int GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    \\    name text NOT NULL,
    \\    tags text[],
    \\    profile jsonb
    \\);
    \\CREATE TABLE events (id int, region text)
    \\    PARTITION BY LIST (region);
    \\CREATE TABLE events_eu PARTITION OF events
    \\    FOR VALUES IN ('eu');
;

const Accounts = schema.comptimeSchemaWith(ddl, .{
    .dialect = schema.postgres,
});

pub fn main(init: std.process.Init) !void {
    const alloc = init.gpa;
    var out_buf: [8192]u8 = undefined;
    var out = std.Io.File.stdout().writer(init.io, &out_buf);
    const w = &out.interface;

    var s = try schema.fromDdl(alloc, ddl, schema.postgres);
    defer s.deinit();

    // PostgreSQL decides types at prepare: length(name)
    // is an integer, and comparing text with an integer
    // literal is a type error before execution.
    const queries = [_][]const u8{
        "SELECT id, length(name) FROM accounts WHERE profile @> '{}'",
        "SELECT id FROM accounts WHERE name = 42",
    };
    for (queries) |sql| {
        var report = try schema.check(alloc, &s, sql, .{});
        defer report.deinit();
        try w.print("status: {s}\n", .{@tagName(report.status)});
        if (report.status != .failed) {
            for (report.result_columns) |col| {
                try w.print("{s}: {s}\n", .{ col.name, @tagName(col.class) });
            }
        }
        for (report.diagnostics) |d| {
            try w.print("{s}\n", .{d.message});
        }
    }

    const Q = Accounts.check(
        "SELECT id, region FROM events_eu WHERE region = 'eu'",
    );
    try w.print("comptime columns: {d}\n", .{Q.result_columns.len});
    try w.flush();
}
