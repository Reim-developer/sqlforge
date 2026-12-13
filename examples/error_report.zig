//! Error reporting: parse and schema failures carry
//! positioned diagnostics that render against the
//! source text with a caret label at the failing
//! span.
//!
//! Expected output:
//!   error: expected expression, found ';'
//!     --> 1:41
//!      |
//!   1  | SELECT id, name FROM people WHERE age > ;
//!      |                                         ^ expected expression
//!   error: no such column: nme
//!     --> 1:8
//!      |
//!   1  | SELECT nme FROM people
//!      |        ^^^ no such column

const std = @import("std");
const sqlforge = @import("sqlforge");
const schema = sqlforge.schema;

pub fn main(init: std.process.Init) !void {
    const alloc = init.gpa;
    var out_buf: [4096]u8 = undefined;
    var out = std.Io.File.stdout().writer(init.io, &out_buf);
    const w = &out.interface;

    const source = "SELECT id, name FROM people WHERE age > ;";
    var diag: sqlforge.Diagnostic = undefined;
    _ = sqlforge.parseWithDiagnostic(alloc, source, .sqlite, &diag) catch |err| switch (err) {
        error.ParseError => try sqlforge.diagnostic.renderParse(w, source, diag),
        error.OutOfMemory, error.NotImplemented => return err,
    };

    var people = try schema.fromDdl(
        alloc,
        "CREATE TABLE people (id INTEGER PRIMARY KEY, name TEXT);",
        schema.sqlite,
    );
    defer people.deinit();
    const query = "SELECT nme FROM people";
    var report = try schema.check(alloc, &people, query, .{});
    defer report.deinit();
    for (report.diagnostics) |d| {
        try sqlforge.diagnostic.renderSchema(w, query, d);
    }
    try w.flush();
}
