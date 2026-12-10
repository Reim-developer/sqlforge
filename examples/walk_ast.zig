//! Walking the AST: collect every column reference and
//! function call with the comptime traversal helpers.
//!
//! Expected output:
//!   columns: id, name, age, salary
//!   functions: upper
//!   expressions: 12

const std = @import("std");
const sqlforge = @import("sqlforge");
const ast = sqlforge.ast;

const Collector = struct {
    parsed: *const sqlforge.Parsed,
    columns: std.ArrayList([]const u8) = .empty,
    functions: std.ArrayList([]const u8) = .empty,
    alloc: std.mem.Allocator,

    fn visit(self: *Collector, e: *const ast.Expr) void {
        switch (e.kind) {
            .column => |qn| {
                const parts = qn.parts.constItems();
                const name = self.parsed.nameText(parts[parts.len - 1]);
                self.columns.append(self.alloc, name) catch {};
            },
            .function_call => |call| {
                const parts = call.name.parts.constItems();
                const name = self.parsed.nameText(parts[parts.len - 1]);
                self.functions.append(self.alloc, name) catch {};
            },
            else => {},
        }
    }
};

pub fn main(init: std.process.Init) !void {
    const alloc = init.gpa;
    var out_buf: [4096]u8 = undefined;
    var out = std.Io.File.stdout().writer(init.io, &out_buf);
    const w = &out.interface;

    const source =
        "SELECT id, upper(name) FROM people " ++
        "WHERE age > 18 AND salary * 12 > 60000";
    var parsed = try sqlforge.parse(alloc, source, .sqlite);
    defer parsed.deinit();

    var collector: Collector = .{ .parsed = &parsed, .alloc = alloc };
    defer collector.columns.deinit(alloc);
    defer collector.functions.deinit(alloc);
    sqlforge.walk.walkExprs(&parsed.statements[0], &collector, Collector.visit);

    try w.writeAll("columns: ");
    for (collector.columns.items, 0..) |name, i| {
        if (i > 0) try w.writeAll(", ");
        try w.writeAll(name);
    }
    try w.writeAll("\nfunctions: ");
    for (collector.functions.items, 0..) |name, i| {
        if (i > 0) try w.writeAll(", ");
        try w.writeAll(name);
    }
    try w.print("\nexpressions: {d}\n", .{
        sqlforge.walk.countExprs(&parsed.statements[0]),
    });
    try w.flush();
}
