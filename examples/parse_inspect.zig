//! Parse a query and inspect the typed AST: statement kind,
//! select items, table names, and the WHERE expression shape.
//!
//! Expected output:
//!   statements: 1
//!   kind: query
//!   select items: 3
//!   from: people
//!   where: binary gt
//!   limit: 10

const std = @import("std");
const sqlforge = @import("sqlforge");
const ast = sqlforge.ast;

pub fn main(init: std.process.Init) !void {
    const alloc = init.gpa;
    var out_buf: [4096]u8 = undefined;
    var out = std.Io.File.stdout().writer(init.io, &out_buf);
    const w = &out.interface;

    const source =
        "SELECT id, name, age + 1 AS next_age FROM people " ++
        "WHERE age > 18 ORDER BY name LIMIT 10";
    var parsed = try sqlforge.parse(alloc, source, .sqlite);
    defer parsed.deinit();

    try w.print("statements: {d}\n", .{parsed.statements.len});
    const stmt = &parsed.statements[0];
    try w.print("kind: {s}\n", .{@tagName(stmt.kind)});

    const query = stmt.kind.query;
    const core = query.body.kind.select;
    try w.print("select items: {d}\n", .{core.items.len});

    const table = core.from.constItems()[0].kind.table;
    try w.print("from: {s}\n", .{parsed.nameText(table.name.parts.constItems()[0])});

    const where = core.where.?;
    try w.print("where: {s} {s}\n", .{
        @tagName(where.kind),
        @tagName(std.meta.activeTag(where.kind.binary.op)),
    });

    try w.print("limit: {s}\n", .{query.limit.?.count.?.kind.literal.number});
    try w.flush();
}
