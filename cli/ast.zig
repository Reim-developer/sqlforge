//! The `ast` command: parse SQL and write the AST
//! as one JSON document to stdout, or with
//! `--format text` write the canonical print to
//! stdout and any diagnostic, rendered against the
//! source, to stderr. The dialect is explicit and
//! required, mirroring the library API: verdicts are
//! dialect-relative, so the CLI does not guess. This
//! CLI release supports SQLite only; any other
//! dialect name fails with an unsupported
//! diagnostic.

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

/// Output format of the `ast` command. `json` is
/// the default: one document on stdout either way.
/// `text` writes the canonical print to stdout on
/// success and the rendered diagnostic to stderr on
/// failure.
pub const Format = enum { json, text };

/// Parsed `ast` options.
pub const Options = struct {
    dialect: sqlforge.Dialect,
    format: Format = .json,
    path: ?[]const u8,
};

const parsers = .{
    .TYPE = clap.parsers.string,
    .FORMAT = clap.parsers.string,
    .str = clap.parsers.string,
};

const params = clap.parseParamsComptime(
    \\-h, --help            Display this help and exit.
    \\    --type <TYPE>     SQL dialect: sqlite. Required.
    \\    --format <FORMAT> Output format: json (default) or text.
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
        try w.writeAll("Usage: sqlforge ast --type sqlite [--format json|text] [file]\n\nParse SQL from file (or stdin) and write the AST as one JSON\ndocument to stdout. Parse failures write a diagnostic JSON\ndocument to stdout and exit 1. With --format text, success\nwrites the canonical print to stdout and a parse failure\nwrites the rendered diagnostic to stderr.\n\nOptions:\n");
        try clap.help(w, clap.Help, &params, .{});
        return .success;
    }
    const dialect_name = res.args.type orelse {
        try reportError(io, "error: --type is required (sqlite)\n", .{});
        try usage(io);
        return .usage;
    };
    const format: Format = if (res.args.format) |name| blk: {
        if (std.mem.eql(u8, name, "json")) break :blk .json;
        if (std.mem.eql(u8, name, "text")) break :blk .text;
        try reportError(io, "error: --format must be json or text\n", .{});
        try usage(io);
        return .usage;
    } else .json;
    if (!std.mem.eql(u8, dialect_name, "sqlite")) {
        switch (format) {
            .json => {
                var arena_state = std.heap.ArenaAllocator.init(alloc);
                defer arena_state.deinit();
                try emit.unsupported(arena_state.allocator(), w, dialect_name);
            },
            .text => {
                var buf: [1024]u8 = undefined;
                var stderr = std.Io.File.stderr().writer(io, &buf);
                try emit.unsupportedText(alloc, &stderr.interface, dialect_name);
                try stderr.interface.flush();
            },
        }
        return .diagnostic;
    }

    return execute(io, alloc, .{
        .dialect = .sqlite,
        .format = format,
        .path = res.positionals[0],
    }, w);
}

/// Execute the command for explicit options: read the
/// input, parse it, and emit in the chosen format.
/// In text format a parse failure writes the rendered
/// diagnostic to stderr and nothing to `w`.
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
            switch (options.format) {
                .json => try emit.failure(arena, w, options.dialect, source, parse_diag),
                .text => {
                    var buf: [4096]u8 = undefined;
                    var stderr = std.Io.File.stderr().writer(io, &buf);
                    try emit.failureText(&stderr.interface, source, parse_diag);
                    try stderr.interface.flush();
                },
            }
            return .diagnostic;
        },
        error.OutOfMemory => return err,
    };
    defer parsed.deinit();

    switch (options.format) {
        .json => try emit.success(arena, w, options.dialect, &parsed),
        .text => try emit.successText(arena, w, &parsed),
    }
    return .success;
}

fn usage(io: std.Io) !void {
    var buf: [512]u8 = undefined;
    var writer = std.Io.File.stderr().writer(io, &buf);
    try writer.interface.writeAll("Usage: sqlforge ast --type sqlite [--format json|text] [file]\n");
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
