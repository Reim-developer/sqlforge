//! sqlforge command-line interface.
//!
//! `sqlforge ast --type <dialect> [file]` parses SQL
//! (from `file`, or stdin when no file is given) and
//! writes the AST as one JSON document to stdout. The
//! dialect is explicit and required, mirroring the
//! library API: verdicts are dialect-relative, so the
//! CLI does not guess.
//!
//! Exit codes: 0 on success; 1 when the input does not
//! parse (the diagnostic document is still written to
//! stdout as JSON, so one stream carries one document
//! either way); 2 on usage errors (message and usage
//! on stderr).

const std = @import("std");
const clap = @import("clap");
const sqlforge = @import("sqlforge");

const json = sqlforge.json;

const Command = enum { ast };

const main_parsers = .{
    .command = clap.parsers.enumeration(Command),
};

const main_params = clap.parseParamsComptime(
    \\-h, --help     Display this help and exit.
    \\-v, --version  Output version information and exit.
    \\<command>
    \\
);

const ast_parsers = .{
    .TYPE = clap.parsers.enumeration(sqlforge.Dialect),
    .str = clap.parsers.string,
};

const ast_params = clap.parseParamsComptime(
    \\-h, --help          Display this help and exit.
    \\    --type <TYPE>   SQL dialect: sqlite or postgres. Required.
    \\<str>
    \\
);

pub fn main(init: std.process.Init) !void {
    const alloc = init.gpa;
    var iter = try init.minimal.args.iterateAllocator(alloc);
    defer iter.deinit();
    _ = iter.next();

    var diag = clap.Diagnostic{};
    var res = clap.parseEx(clap.Help, &main_params, main_parsers, &iter, .{
        .diagnostic = &diag,
        .allocator = alloc,
        .terminating_positional = 0,
    }) catch |err| {
        try diag.reportToFile(init.io, .stderr(), err);
        try usage(init.io, .stderr());
        std.process.exit(2);
    };
    defer res.deinit();

    var out_buf: [8192]u8 = undefined;
    var out = std.Io.File.stdout().writer(init.io, &out_buf);
    const w = &out.interface;

    if (res.args.help != 0) {
        try w.writeAll("Usage: sqlforge <command> [options]\n\nCommands:\n  ast  Parse SQL and write the AST as JSON.\n\nOptions:\n");
        try clap.help(w, clap.Help, &main_params, .{});
        try w.flush();
        return;
    }
    if (res.args.version != 0) {
        try w.print("sqlforge {s}\n", .{sqlforge.version});
        try w.flush();
        return;
    }
    const command = res.positionals[0] orelse {
        try usage(init.io, .stderr());
        std.process.exit(2);
    };
    switch (command) {
        .ast => try astMain(init, &iter, w),
    }
    try w.flush();
}

fn usage(io: std.Io, file: std.Io.File) !void {
    var buf: [1024]u8 = undefined;
    var writer = file.writer(io, &buf);
    try writer.interface.writeAll("Usage: sqlforge <command> [options]\nCommands: ast\nRun 'sqlforge --help' for details.\n");
    try writer.interface.flush();
}

fn astMain(init: std.process.Init, iter: *std.process.Args.Iterator, w: *std.Io.Writer) !void {
    const alloc = init.gpa;
    var diag = clap.Diagnostic{};
    var res = clap.parseEx(clap.Help, &ast_params, ast_parsers, iter, .{
        .diagnostic = &diag,
        .allocator = alloc,
    }) catch |err| {
        try diag.reportToFile(init.io, .stderr(), err);
        try astUsage(init.io);
        std.process.exit(2);
    };
    defer res.deinit();

    if (res.args.help != 0) {
        try w.writeAll("Usage: sqlforge ast --type <sqlite|postgres> [file]\n\nParse SQL from file (or stdin) and write the AST as one JSON\ndocument to stdout. Parse failures write a diagnostic JSON\ndocument to stdout and exit 1.\n\nOptions:\n");
        try clap.help(w, clap.Help, &ast_params, .{});
        return;
    }
    const dialect = res.args.type orelse {
        var err_buf: [512]u8 = undefined;
        var err_writer = std.Io.File.stderr().writer(init.io, &err_buf);
        try err_writer.interface.writeAll("error: --type is required (sqlite or postgres)\n");
        try err_writer.interface.flush();
        try astUsage(init.io);
        std.process.exit(2);
    };

    const source = if (res.positionals[0]) |path|
        std.Io.Dir.cwd().readFileAlloc(init.io, path, alloc, .unlimited) catch |err| {
            var err_buf: [512]u8 = undefined;
            var err_writer = std.Io.File.stderr().writer(init.io, &err_buf);
            try err_writer.interface.print("error: cannot read {s}: {s}\n", .{ path, @errorName(err) });
            try err_writer.interface.flush();
            std.process.exit(2);
        }
    else blk: {
        var stdin_buf: [8192]u8 = undefined;
        var stdin_reader = std.Io.File.stdin().reader(init.io, &stdin_buf);
        break :blk try stdin_reader.interface.allocRemaining(alloc, .unlimited);
    };
    defer alloc.free(source);

    var arena_state = std.heap.ArenaAllocator.init(alloc);
    defer arena_state.deinit();
    const arena = arena_state.allocator();

    var parse_diag: sqlforge.Diagnostic = undefined;
    var parsed = sqlforge.parseWithDiagnostic(alloc, source, dialect, &parse_diag) catch |err| switch (err) {
        error.ParseError, error.NotImplemented => {
            const model = try json.diagnosticFrom(arena, source, parse_diag);
            try json.writeFailure(w, .{ .dialect = dialect, .diagnostic = model });
            try w.writeByte('\n');
            try w.flush();
            std.process.exit(1);
        },
        error.OutOfMemory => return err,
    };
    defer parsed.deinit();

    const doc = try json.buildDocument(arena, dialect, &parsed.interner, parsed.statements);
    try json.writeDocument(w, doc);
    try w.writeByte('\n');
}

fn astUsage(io: std.Io) !void {
    var buf: [512]u8 = undefined;
    var writer = std.Io.File.stderr().writer(io, &buf);
    try writer.interface.writeAll("Usage: sqlforge ast --type <sqlite|postgres> [file]\n");
    try writer.interface.flush();
}
