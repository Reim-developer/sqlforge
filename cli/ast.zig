//! The `ast` command: parse SQL and write the AST
//! as one JSON document to stdout. The dialect is
//! explicit and required, mirroring the library API:
//! verdicts are dialect-relative, so the CLI does
//! not guess. This CLI release supports SQLite only;
//! any other dialect name fails with an unsupported
//! diagnostic document.

const std = @import("std");
const clap = @import("clap");
const sqlforge = @import("sqlforge");
const input = @import("input.zig");
const emit = @import("emit.zig");

/// How an `ast` run ended, mapped to the process
/// exit code by the entry point.
pub const Outcome = enum {
    success,
    diagnostic,
    usage,

    pub fn exitCode(self: Outcome) u8 {
        return switch (self) {
            .success => 0,
            .diagnostic => 1,
            .usage => 2,
        };
    }
};

/// Parsed `ast` options.
pub const Options = struct {
    dialect: sqlforge.Dialect,
    path: ?[]const u8,
};

const parsers = .{
    .TYPE = clap.parsers.string,
    .str = clap.parsers.string,
};

const params = clap.parseParamsComptime(
    \\-h, --help          Display this help and exit.
    \\    --type <TYPE>   SQL dialect: sqlite. Required.
    \\<str>
    \\
);

/// Run the command over the remaining arguments,
/// writing the JSON document (or help) to `w`.
/// Usage errors report on stderr. The caller flushes
/// `w` and exits with the outcome's exit code.
pub fn run(
    io: std.Io,
    alloc: std.mem.Allocator,
    iter: *std.process.Args.Iterator,
    w: *std.Io.Writer,
) !Outcome {
    var diag = clap.Diagnostic{};
    var res = clap.parseEx(clap.Help, &params, parsers, iter, .{
        .diagnostic = &diag,
        .allocator = alloc,
    }) catch |err| {
        try diag.reportToFile(io, .stderr(), err);
        try usage(io);
        return .usage;
    };
    defer res.deinit();

    if (res.args.help != 0) {
        try w.writeAll("Usage: sqlforge ast --type sqlite [file]\n\nParse SQL from file (or stdin) and write the AST as one JSON\ndocument to stdout. Parse failures write a diagnostic JSON\ndocument to stdout and exit 1.\n\nOptions:\n");
        try clap.help(w, clap.Help, &params, .{});
        return .success;
    }
    const dialect_name = res.args.type orelse {
        try reportError(io, "error: --type is required (sqlite)\n", .{});
        try usage(io);
        return .usage;
    };
    if (!std.mem.eql(u8, dialect_name, "sqlite")) {
        var arena_state = std.heap.ArenaAllocator.init(alloc);
        defer arena_state.deinit();
        try emit.unsupported(arena_state.allocator(), w, dialect_name);
        return .diagnostic;
    }

    return execute(io, alloc, .{
        .dialect = .sqlite,
        .path = res.positionals[0],
    }, w);
}

/// Execute the command for explicit options: read the
/// input, parse it, and emit the JSON document.
pub fn execute(
    io: std.Io,
    alloc: std.mem.Allocator,
    options: Options,
    w: *std.Io.Writer,
) !Outcome {
    const source = input.read(io, alloc, input.select(options.path)) catch |err| {
        if (options.path) |path| {
            try reportError(io, "error: cannot read {s}: {s}\n", .{ path, @errorName(err) });
            return .usage;
        }
        return err;
    };
    defer alloc.free(source);

    var arena_state = std.heap.ArenaAllocator.init(alloc);
    defer arena_state.deinit();
    const arena = arena_state.allocator();

    var parse_diag: sqlforge.Diagnostic = undefined;
    var parsed = sqlforge.parseWithDiagnostic(alloc, source, options.dialect, &parse_diag) catch |err| switch (err) {
        error.ParseError, error.NotImplemented => {
            try emit.failure(arena, w, options.dialect, source, parse_diag);
            return .diagnostic;
        },
        error.OutOfMemory => return err,
    };
    defer parsed.deinit();

    try emit.success(arena, w, options.dialect, &parsed);
    return .success;
}

fn usage(io: std.Io) !void {
    var buf: [512]u8 = undefined;
    var writer = std.Io.File.stderr().writer(io, &buf);
    try writer.interface.writeAll("Usage: sqlforge ast --type sqlite [file]\n");
    try writer.interface.flush();
}

fn reportError(io: std.Io, comptime fmt: []const u8, args: anytype) !void {
    var buf: [512]u8 = undefined;
    var writer = std.Io.File.stderr().writer(io, &buf);
    try writer.interface.print(fmt, args);
    try writer.interface.flush();
}

test "outcome exit codes" {
    try std.testing.expectEqual(@as(u8, 0), Outcome.success.exitCode());
    try std.testing.expectEqual(@as(u8, 1), Outcome.diagnostic.exitCode());
    try std.testing.expectEqual(@as(u8, 2), Outcome.usage.exitCode());
}
