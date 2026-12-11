//! Compile-time schema checking: derive a schema type from
//! DDL at comptime, validate a query literal against it
//! (unknown tables, columns, arity errors, and aggregate
//! misuse are compile errors), and read the result-column
//! metadata that is known at comptime. The checked query still parses at
//! runtime for execution.
//!
//! Expected output:
//!   id: integer not null
//!   name: text not null
//!   salary: numeric nullable
//!   SELECT id, name, salary FROM people WHERE salary > 1000;

const std = @import("std");
const sqlforge = @import("sqlforge");
const schema = sqlforge.schema;

const People = schema.comptimeSchema(
    \\CREATE TABLE people (
    \\    id INTEGER PRIMARY KEY,
    \\    name TEXT NOT NULL,
    \\    salary NUMERIC
    \\);
);

const HighEarners = People.check(
    "SELECT id, name, salary FROM people WHERE salary > 1000",
);

pub fn main(init: std.process.Init) !void {
    const alloc = init.gpa;
    var out_buf: [4096]u8 = undefined;
    var out = std.Io.File.stdout().writer(init.io, &out_buf);
    const w = &out.interface;

    inline for (HighEarners.result_columns) |col| {
        try w.print("{s}: {s} {s}\n", .{
            col.name,
            @tagName(col.class),
            if (col.nullable) "nullable" else "not null",
        });
    }

    var parsed = try HighEarners.parse(alloc);
    defer parsed.deinit();
    const printed = try parsed.printStatementsAlloc(alloc);
    defer alloc.free(printed);
    try w.writeAll(printed);
    try w.flush();
}
