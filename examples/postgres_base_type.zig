//! PostgreSQL base types: derive a shell type,
//! its I/O functions, and the base-type
//! definition that completes it, then check
//! statements against the completed type.
//!
//! Expected output:
//!   ok: INSERT INTO points VALUES ('(1,2)')
//!   ok: SELECT p FROM points
//!   failed: CREATE TYPE point (INPUT = point_in, OUTPUT = point_out)
//!   failed: CREATE TYPE other (INPUT = point_in, OUTPUT = point_out)

const std = @import("std");
const sqlforge = @import("sqlforge");
const schema = sqlforge.schema;

const ddl =
    \\CREATE TYPE point;
    \\CREATE FUNCTION point_in(cstring) RETURNS point
    \\    LANGUAGE internal AS 'int4in' IMMUTABLE STRICT;
    \\CREATE FUNCTION point_out(point) RETURNS cstring
    \\    LANGUAGE internal AS 'int4out' IMMUTABLE STRICT;
    \\CREATE TYPE point (
    \\    INPUT = point_in,
    \\    OUTPUT = point_out,
    \\    INTERNALLENGTH = 16,
    \\    ALIGNMENT = double
    \\);
    \\CREATE TABLE points (p point);
;

pub fn main(init: std.process.Init) !void {
    const alloc = init.gpa;
    var out_buf: [4096]u8 = undefined;
    var out = std.Io.File.stdout().writer(init.io, &out_buf);
    const w = &out.interface;

    var s = try schema.fromDdl(alloc, ddl, schema.postgres);
    defer s.deinit();

    const statements = [_][]const u8{
        "INSERT INTO points VALUES ('(1,2)')",
        "SELECT p FROM points",
        "CREATE TYPE point (INPUT = point_in, OUTPUT = point_out)",
        "CREATE TYPE other (INPUT = point_in, OUTPUT = point_out)",
    };
    for (statements) |sql| {
        var report = try schema.check(alloc, &s, sql, .{});
        defer report.deinit();
        const verdict: []const u8 = if (report.status == .failed)
            "failed"
        else
            "ok";
        try w.print("{s}: {s}\n", .{ verdict, sql });
    }
    try w.flush();
}
