//! PostgreSQL index and ALTER forms: parse CREATE
//! INDEX CONCURRENTLY, ALTER TABLE VALIDATE
//! CONSTRAINT, ALTER SEQUENCE RESTART, and ALTER
//! TYPE ADD VALUE in PostgreSQL mode, inspect the
//! AST, and print the canonical form.
//!
//! Expected output:
//!   concurrently: true, nulls not distinct: true
//!   CREATE UNIQUE INDEX CONCURRENTLY idx ON accounts (owner) NULLS NOT DISTINCT WITH (fillfactor = 70);
//!   ALTER TABLE accounts VALIDATE CONSTRAINT accounts_balance_check;
//!   ALTER SEQUENCE seq1 RESTART WITH 100;
//!   ALTER TYPE mood ADD VALUE IF NOT EXISTS 'meh' AFTER 'ok';

const std = @import("std");
const sqlforge = @import("sqlforge");

pub fn main(init: std.process.Init) !void {
    const alloc = init.gpa;
    var out_buf: [4096]u8 = undefined;
    var out = std.Io.File.stdout().writer(init.io, &out_buf);
    const w = &out.interface;

    const source =
        "CREATE UNIQUE INDEX CONCURRENTLY idx ON accounts (owner) " ++
        "NULLS NOT DISTINCT WITH (fillfactor = 70);" ++
        "ALTER TABLE accounts VALIDATE CONSTRAINT accounts_balance_check;" ++
        "ALTER SEQUENCE seq1 RESTART WITH 100;" ++
        "ALTER TYPE mood ADD VALUE IF NOT EXISTS 'meh' AFTER 'ok';";
    var parsed = try sqlforge.parse(alloc, source, .postgres);
    defer parsed.deinit();

    const ci = parsed.statements[0].kind.create_index;
    try w.print("concurrently: {}, nulls not distinct: {}\n", .{
        ci.concurrently,
        ci.nulls_not_distinct.?,
    });

    const printed = try parsed.printStatementsAlloc(alloc);
    defer alloc.free(printed);
    try w.writeAll(printed);
    try w.flush();
}
