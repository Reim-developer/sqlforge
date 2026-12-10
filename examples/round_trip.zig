//! Round-trip guarantee: parse, print canonical SQL, parse
//! again, and require structurally equal ASTs.
//!
//! Expected output:
//!   SELECT id, name FROM people WHERE age > 18 ORDER BY name LIMIT 10;
//!   round-trip equal: true

const std = @import("std");
const sqlforge = @import("sqlforge");

pub fn main(init: std.process.Init) !void {
    const alloc = init.gpa;
    var out_buf: [4096]u8 = undefined;
    var out = std.Io.File.stdout().writer(init.io, &out_buf);
    const w = &out.interface;

    const source = "select id,name from people where age>18 order by name limit 10";
    var parsed = try sqlforge.parse(alloc, source, .sqlite);
    defer parsed.deinit();

    const printed = try parsed.printStatementsAlloc(alloc);
    defer alloc.free(printed);
    try w.writeAll(printed);

    var reparsed = try sqlforge.parse(alloc, printed, .sqlite);
    defer reparsed.deinit();
    const equal = parsed.eqlStatement(
        &parsed.statements[0],
        &reparsed,
        &reparsed.statements[0],
    );
    try w.print("round-trip equal: {}\n", .{equal});
    try w.flush();
}
