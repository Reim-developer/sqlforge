//! Differential check tool: reads SQL from stdin, exits 0 when
//! sqlforge parses it, 1 with a rendered diagnostic when it does
//! not. With --multi, parses all statements instead of exactly
//! one. Used by tools/differential.py.

const std = @import("std");
const sqlforge = @import("sqlforge");

pub fn main(init: std.process.Init) !void {
    const alloc = init.gpa;
    var stdin_buf: [8192]u8 = undefined;
    var stdin_reader = std.Io.File.stdin().reader(init.io, &stdin_buf);
    const source = try stdin_reader.interface.allocRemaining(alloc, .unlimited);
    defer alloc.free(source);

    var multi = false;
    var args = init.minimal.args.iterate();
    _ = args.next();
    while (args.next()) |arg| {
        if (std.mem.eql(u8, arg, "--multi")) multi = true;
    }

    var diag: sqlforge.Diagnostic = undefined;
    var parsed = (if (multi)
        sqlforge.parseWithDiagnostic(alloc, source, &diag)
    else
        sqlforge.parseOneWithDiagnostic(alloc, source, &diag)) catch |err| switch (err) {
        error.ParseError => {
            var out_buf: [4096]u8 = undefined;
            var out = std.Io.File.stdout().writer(init.io, &out_buf);
            try diag.render(source, &out.interface);
            try out.interface.writeByte('\n');
            try out.interface.flush();
            std.process.exit(1);
        },
        error.OutOfMemory => return err,
    };
    defer parsed.deinit();

    var out_buf: [64]u8 = undefined;
    var out = std.Io.File.stdout().writer(init.io, &out_buf);
    try out.interface.writeAll("OK\n");
    try out.interface.flush();
}
