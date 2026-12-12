//! Input source selection and reading for CLI
//! commands: a named file, or stdin when no file is
//! given.

const std = @import("std");

/// Where a command reads its SQL from.
pub const Source = union(enum) {
    stdin,
    file: []const u8,
};

/// Select the input source for an optional path
/// argument.
pub fn select(path: ?[]const u8) Source {
    return if (path) |p| .{ .file = p } else .stdin;
}

/// Read the whole input. The caller owns the returned
/// bytes. File errors propagate for the caller to
/// report against the path.
pub fn read(io: std.Io, alloc: std.mem.Allocator, source: Source) ![]u8 {
    return switch (source) {
        .file => |path| try std.Io.Dir.cwd().readFileAlloc(io, path, alloc, .unlimited),
        .stdin => blk: {
            var stdin_buf: [8192]u8 = undefined;
            var stdin_reader = std.Io.File.stdin().reader(io, &stdin_buf);
            break :blk try stdin_reader.interface.allocRemaining(alloc, .unlimited);
        },
    };
}

test "select maps a path to a file source" {
    try std.testing.expectEqual(Source.stdin, select(null));
    const source = select("query.sql");
    try std.testing.expectEqualStrings("query.sql", source.file);
}
