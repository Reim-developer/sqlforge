//! Error reporting: parse failures carry a positioned
//! diagnostic that renders against the source text.
//!
//! Expected output:
//!   1:41: expected expression, found ';'
//!   SELECT id, name FROM people WHERE age > ;
//!                                         ^

const std = @import("std");
const sqlforge = @import("sqlforge");

pub fn main(init: std.process.Init) !void {
    const alloc = init.gpa;
    var out_buf: [4096]u8 = undefined;
    var out = std.Io.File.stdout().writer(init.io, &out_buf);
    const w = &out.interface;

    const source = "SELECT id, name FROM people WHERE age > ;";
    var diag: sqlforge.Diagnostic = undefined;
    _ = sqlforge.parseWithDiagnostic(alloc, source, .sqlite, &diag) catch |err| switch (err) {
        error.ParseError => {
            try diag.render(source, w);
            try w.writeByte('\n');
            try w.writeAll(source);
            try w.writeByte('\n');
            const lc = sqlforge.span.lineCol(source, diag.span.start);
            for (1..lc.col) |_| try w.writeByte(' ');
            try w.writeAll("^\n");
        },
        error.OutOfMemory, error.NotImplemented => return err,
    };
    try w.flush();
}
