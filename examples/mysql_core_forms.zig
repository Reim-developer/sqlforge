//! MySQL core forms: parse with the MySQL dialect,
//! print the canonical form, and reparse.
//!
//! Expected output:
//!   SELECT SQL_CALC_FOUND_ROWS id, name FROM people ORDER BY name LIMIT 5, 10;
//!   INSERT INTO people (id, name) VALUES (1, 'Ada') ON DUPLICATE KEY UPDATE name = VALUES(name);
//!   round-trip equal: true

const std = @import("std");
const sqlforge = @import("sqlforge");

pub fn main(init: std.process.Init) !void {
    const alloc = init.gpa;
    var out_buf: [4096]u8 = undefined;
    var out = std.Io.File.stdout().writer(init.io, &out_buf);
    const w = &out.interface;

    const source =
        \\select sql_calc_found_rows id, name from people
        \\order by name limit 5, 10;
        \\insert into people (id, name) values (1, 'Ada')
        \\on duplicate key update name = values(name)
    ;
    var parsed = try sqlforge.parse(alloc, source, .mysql);
    defer parsed.deinit();

    const printed = try parsed.printStatementsAlloc(alloc);
    defer alloc.free(printed);
    try w.writeAll(printed);

    var reparsed = try sqlforge.parse(alloc, printed, .mysql);
    defer reparsed.deinit();
    var equal = parsed.statements.len == reparsed.statements.len;
    for (parsed.statements, reparsed.statements) |*a, *b| {
        equal = equal and parsed.eqlStatement(a, &reparsed, b);
    }
    try w.print("round-trip equal: {}\n", .{equal});
    try w.flush();
}
