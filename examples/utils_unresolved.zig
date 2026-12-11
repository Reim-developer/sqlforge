//! Unresolved-name report: analyze a statement
//! against a schema and list the names the schema
//! checker could not resolve, with the identity each
//! resolved name bound to. `utils.analyze` runs the
//! checker's own resolution core, so the report and
//! the checker verdicts always agree.
//!
//! Expected output:
//!   resolved: p.name -> p.name
//!   unresolved: missing_col
//!   resolved: people -> people
//!   unresolved: nope
//!   unresolved: nope.id
//!   resolved: p.id -> p.id

const std = @import("std");
const sqlforge = @import("sqlforge");
const schema = sqlforge.schema;
const utils = sqlforge.utils;

pub fn main(init: std.process.Init) !void {
    const alloc = init.gpa;
    var out_buf: [4096]u8 = undefined;
    var out = std.Io.File.stdout().writer(init.io, &out_buf);
    const w = &out.interface;

    var s = try schema.fromDdl(alloc,
        \\CREATE TABLE people (id INTEGER PRIMARY KEY, name TEXT);
    , schema.sqlite);
    defer s.deinit();

    const sql = "SELECT p.name, missing_col FROM people p JOIN nope ON nope.id = p.id";
    var parsed = try sqlforge.parse(alloc, sql, .sqlite);
    defer parsed.deinit();

    var analysis = try utils.analyze(alloc, &s, &parsed.interner, sql, &parsed.statements[0], .{});
    defer analysis.deinit();

    for (analysis.refs) |ref| {
        switch (ref.state) {
            .resolved => {
                const target = ref.target.?;
                if (target.column_display.len > 0) {
                    try w.print("resolved: {s} -> {s}.{s}\n", .{
                        ref.span.slice(sql),
                        target.binding_display,
                        target.column_display,
                    });
                } else {
                    try w.print("resolved: {s} -> {s}\n", .{
                        ref.span.slice(sql),
                        target.binding_display,
                    });
                }
            },
            .unresolved, .ambiguous => try w.print("{s}: {s}\n", .{
                @tagName(ref.state),
                ref.span.slice(sql),
            }),
            .syntactic, .definition, .unchecked => {},
        }
    }
    try w.flush();
}
