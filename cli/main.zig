//! sqlforge command-line interface: the composition
//! root. Argument setup, subcommand dispatch, and
//! exit codes live here; each command's logic lives
//! in its own module.
//!
//! Exit codes: 0 on success; 1 when the input does not
//! parse (in JSON format the diagnostic document is
//! still written to stdout, so one stream carries one
//! document either way; in text format the rendered
//! diagnostic goes to stderr); 2 on usage errors
//! (message and usage on stderr).

const std = @import("std");
const clap = @import("clap");
const ast = @import("ast.zig");
const cli_version = @import("version.zig");

const Command = enum { ast };

const parsers = .{
    .command = clap.parsers.enumeration(Command),
};

const params = clap.parseParamsComptime(
    \\-h, --help     Display this help and exit.
    \\-v, --version  Output version information and exit.
    \\<command>
    \\
);

pub fn main(init: std.process.Init) !void {
    const alloc = init.gpa;
    var iter = try init.minimal.args.iterateAllocator(alloc);
    defer iter.deinit();
    _ = iter.next();

    var diag = clap.Diagnostic{};
    var res = clap.parseEx(clap.Help, &params, parsers, &iter, .{
        .diagnostic = &diag,
        .allocator = alloc,
        .terminating_positional = 0,
    }) catch |err| {
        try diag.reportToFile(init.io, .stderr(), err);
        try usage(init.io);
        std.process.exit(2);
    };
    defer res.deinit();

    var out_buf: [8192]u8 = undefined;
    var out = std.Io.File.stdout().writer(init.io, &out_buf);
    const w = &out.interface;

    if (res.args.help != 0) {
        try w.writeAll("Usage: sqlforge <command> [options]\n\nCommands:\n  ast  Parse SQL and write the AST as JSON.\n\nOptions:\n");
        try clap.help(w, clap.Help, &params, .{});
        try w.flush();
        return;
    }
    if (res.args.version != 0) {
        try w.print("sqlforge {s}\n", .{cli_version.version});
        try w.flush();
        return;
    }
    const command = res.positionals[0] orelse {
        try usage(init.io);
        std.process.exit(2);
    };
    const outcome = switch (command) {
        .ast => try ast.run(init.io, alloc, &iter, w),
    };
    try w.flush();
    if (outcome.exitCode() != 0) std.process.exit(outcome.exitCode());
}

fn usage(io: std.Io) !void {
    var buf: [1024]u8 = undefined;
    var writer = std.Io.File.stderr().writer(io, &buf);
    try writer.interface.writeAll("Usage: sqlforge <command> [options]\nCommands: ast\nRun 'sqlforge --help' for details.\n");
    try writer.interface.flush();
}

test {
    _ = cli_version;
    _ = ast;
    _ = @import("input.zig");
    _ = @import("emit.zig");
}
