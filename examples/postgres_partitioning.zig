//! PostgreSQL partitioning and IDENTITY: parse the
//! declarative partitioning DDL and structured
//! sequence options in PostgreSQL mode, inspect the
//! AST, and print the canonical form.
//!
//! Expected output:
//!   strategy: range, keys: 1
//!   identity start: 10
//!   CREATE TABLE events (id BIGINT GENERATED ALWAYS AS IDENTITY (INCREMENT BY 2 START WITH 10), day DATE) PARTITION BY RANGE (day);
//!   CREATE TABLE events_2026 PARTITION OF events FOR VALUES FROM ('2026-01-01') TO ('2027-01-01');

const std = @import("std");
const sqlforge = @import("sqlforge");

pub fn main(init: std.process.Init) !void {
    const alloc = init.gpa;
    var out_buf: [4096]u8 = undefined;
    var out = std.Io.File.stdout().writer(init.io, &out_buf);
    const w = &out.interface;

    const source =
        "CREATE TABLE events (" ++
        "id BIGINT GENERATED ALWAYS AS IDENTITY (START WITH 10 INCREMENT BY 2), " ++
        "day DATE) PARTITION BY RANGE (day);" ++
        "CREATE TABLE events_2026 PARTITION OF events " ++
        "FOR VALUES FROM ('2026-01-01') TO ('2027-01-01');";
    var parsed = try sqlforge.parse(alloc, source, .postgres);
    defer parsed.deinit();

    const ct = parsed.statements[0].kind.create_table;
    const spec = ct.partition_by.?;
    try w.print("strategy: {s}, keys: {d}\n", .{
        @tagName(spec.strategy),
        spec.keys.len,
    });
    const constraint = ct.columns.constItems()[0].constraints.constItems()[0];
    const opts = constraint.kind.generated.identity_always.?;
    try w.print("identity start: {d}\n", .{opts.start.?});

    const printed = try parsed.printStatementsAlloc(alloc);
    defer alloc.free(printed);
    try w.writeAll(printed);
    try w.flush();
}
