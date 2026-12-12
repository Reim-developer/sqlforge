//! PostgreSQL DDL objects: parse CREATE FUNCTION,
//! CREATE TYPE, CREATE EXTENSION, and DROP forms in
//! PostgreSQL mode, inspect the AST, and print the
//! canonical form.
//!
//! Expected output:
//!   function language: plpgsql, args: 2
//!   enum labels: 3
//!   CREATE OR REPLACE FUNCTION bump(amount INT, step INT DEFAULT 1) RETURNS INT LANGUAGE plpgsql AS $$ BEGIN RETURN amount + step; END $$ IMMUTABLE STRICT;
//!   CREATE TYPE mood AS ENUM ('sad', 'ok', 'happy');
//!   CREATE EXTENSION IF NOT EXISTS hstore WITH SCHEMA public CASCADE;
//!   DROP FUNCTION IF EXISTS bump(INT, INT) CASCADE;

const std = @import("std");
const sqlforge = @import("sqlforge");

pub fn main(init: std.process.Init) !void {
    const alloc = init.gpa;
    var out_buf: [4096]u8 = undefined;
    var out = std.Io.File.stdout().writer(init.io, &out_buf);
    const w = &out.interface;

    const source =
        "CREATE OR REPLACE FUNCTION bump(amount INT, step INT DEFAULT 1) " ++
        "RETURNS INT LANGUAGE plpgsql " ++
        "AS $$ BEGIN RETURN amount + step; END $$ IMMUTABLE STRICT;" ++
        "CREATE TYPE mood AS ENUM ('sad', 'ok', 'happy');" ++
        "CREATE EXTENSION IF NOT EXISTS hstore WITH SCHEMA public CASCADE;" ++
        "DROP FUNCTION IF EXISTS bump(INT, INT) CASCADE;";
    var parsed = try sqlforge.parse(alloc, source, .postgres);
    defer parsed.deinit();

    const cf = parsed.statements[0].kind.create_function;
    const language = parsed.nameText(cf.options.language.?);
    try w.print("function language: {s}, args: {d}\n", .{
        language,
        cf.args.len,
    });
    const ct = parsed.statements[1].kind.create_type;
    try w.print("enum labels: {d}\n", .{ct.kind.enum_.len});

    const printed = try parsed.printStatementsAlloc(alloc);
    defer alloc.free(printed);
    try w.writeAll(printed);
    try w.flush();
}
