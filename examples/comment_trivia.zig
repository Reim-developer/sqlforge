//! Comment trivia: comments are recorded with their
//! token attachment, and printing can emit them.
//!
//! Expected output:
//!   -- people over 18
//!   /* display */
//!   SELECT id, name FROM people WHERE age > 18;
//!   comments: 2

const std = @import("std");
const sqlforge = @import("sqlforge");

pub fn main(init: std.process.Init) !void {
    const alloc = init.gpa;
    var out_buf: [4096]u8 = undefined;
    var out = std.Io.File.stdout().writer(init.io, &out_buf);
    const w = &out.interface;

    const source = "-- people over 18\nSELECT id, name /* display */ FROM people WHERE age > 18";
    var parsed = try sqlforge.parse(alloc, source, .sqlite);
    defer parsed.deinit();

    const printed = try parsed.printStatementsAllocWithComments(alloc);
    defer alloc.free(printed);
    try w.writeAll(printed);
    try w.print("comments: {d}\n", .{parsed.comments.len});
    try w.flush();
}
