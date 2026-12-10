//! Runtime schema checking: build a schema from DDL text,
//! validate queries that are not compile-time literals, and
//! render structured diagnostics for the ones that fail.
//! Constructs the checker cannot verify are reported as
//! unchecked, never silently passed.
//!
//! Expected output:
//!   status: ok
//!   name: text
//!   status: failed
//!   1:8: no such column: nme
//!   1:30: cannot compare text with integer
//!   status: ok_with_unchecked
//!   my_fn(name): any
//!   unchecked: unknown function

const std = @import("std");
const sqlforge = @import("sqlforge");
const schema = sqlforge.schema;

pub fn main(init: std.process.Init) !void {
    const alloc = init.gpa;
    var out_buf: [8192]u8 = undefined;
    var out = std.Io.File.stdout().writer(init.io, &out_buf);
    const w = &out.interface;

    var s = try schema.fromDdl(alloc,
        \\CREATE TABLE people (
        \\    id INTEGER PRIMARY KEY,
        \\    name TEXT NOT NULL
        \\);
    , schema.sqlite);
    defer s.deinit();

    const queries = [_][]const u8{
        "SELECT name FROM people WHERE id = 1",
        "SELECT nme FROM people WHERE name = 42",
        "SELECT my_fn(name) FROM people",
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
            try d.render(sql, w);
            try w.writeAll("\n");
        }
        for (report.unchecked) |u| {
            try w.print("unchecked: {s}\n", .{u.construct});
        }
    }
    try w.flush();
}
