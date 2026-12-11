//! Identifier listing: extract every identifier
//! occurrence of a statement with its syntactic role
//! and source span, without a schema. This is the
//! syntactic layer of `sqlforge.utils`: occurrences
//! are classified, never resolved.
//!
//! Expected output:
//!   cte_definition recent [5..11]
//!   column_reference author_id [23..32]
//!   table_reference posts [38..43]
//!   column_reference likes [50..55]
//!   parameter :min_likes [58..68]
//!   column_reference p.name [77..83]
//!   alias_definition author [87..93]
//!   table_reference people [99..105]
//!   alias_definition p [109..110]
//!   table_reference recent [116..122]
//!   alias_definition r [123..124]
//!   column_reference r.author_id [128..139]
//!   column_reference p.id [142..146]

const std = @import("std");
const sqlforge = @import("sqlforge");
const utils = sqlforge.utils;

pub fn main(init: std.process.Init) !void {
    const alloc = init.gpa;
    var out_buf: [4096]u8 = undefined;
    var out = std.Io.File.stdout().writer(init.io, &out_buf);
    const w = &out.interface;

    const sql = "WITH recent AS (SELECT author_id FROM posts WHERE likes > :min_likes) " ++
        "SELECT p.name AS author FROM people AS p JOIN recent r ON r.author_id = p.id";
    var parsed = try sqlforge.parse(alloc, sql, .sqlite);
    defer parsed.deinit();

    const refs = try utils.allNames(alloc, &parsed.statements[0]);
    defer alloc.free(refs);
    for (refs) |ref| {
        try w.print("{s} {s} [{d}..{d}]\n", .{
            @tagName(ref.role),
            ref.span.slice(sql),
            ref.span.start,
            ref.span.end(),
        });
    }
    try w.flush();
}
