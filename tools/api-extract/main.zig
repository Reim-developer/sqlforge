//! The API reference extractor: reads the public
//! declarations of the library modules with the
//! compiler's own parser and writes the page models
//! as one JSON document on stdout.
//!
//! Usage:
//!   api-extract --root <repo> \
//!     --module <id>|<title>|<entry> ... \
//!     --named <name>=<root> ...
//!
//! The documentation site build runs this tool and
//! renders the document; see model.zig for the
//! schema.

const std = @import("std");
const extract = @import("extract.zig");
const model = @import("model.zig");

pub fn main(init: std.process.Init) !void {
    var arena_state = std.heap.ArenaAllocator.init(std.heap.page_allocator);
    defer arena_state.deinit();
    const arena = arena_state.allocator();

    var args: std.ArrayList([]const u8) = .empty;
    var iter = try init.minimal.args.iterateAllocator(arena);
    defer iter.deinit();
    while (iter.next()) |arg| try args.append(arena, arg);
    var root: []const u8 = ".";
    var modules: std.ArrayList(model.ModuleSpec) = .empty;
    var named: std.ArrayList(model.NamedModule) = .empty;

    var index: usize = 1;
    while (index < args.items.len) : (index += 1) {
        const arg = args.items[index];
        if (std.mem.eql(u8, arg, "--root")) {
            index += 1;
            if (index >= args.items.len) return error.MissingRoot;
            root = args.items[index];
        } else if (std.mem.eql(u8, arg, "--module")) {
            index += 1;
            if (index >= args.items.len) return error.MissingModule;
            var parts = std.mem.splitScalar(u8, args.items[index], '|');
            const id = parts.next() orelse return error.InvalidModule;
            const title = parts.next() orelse return error.InvalidModule;
            const entry = parts.next() orelse return error.InvalidModule;
            if (parts.next() != null) return error.InvalidModule;
            try modules.append(arena, .{
                .id = id,
                .title = title,
                .entry = entry,
            });
        } else if (std.mem.eql(u8, arg, "--named")) {
            index += 1;
            if (index >= args.items.len) return error.MissingNamed;
            const eq = std.mem.indexOfScalar(u8, args.items[index], '=') orelse
                return error.InvalidNamed;
            try named.append(arena, .{
                .name = args.items[index][0..eq],
                .root = args.items[index][eq + 1 ..],
            });
        } else {
            std.debug.print("api-extract: unknown argument {s}\n", .{arg});
            return error.UnknownArgument;
        }
    }
    if (modules.items.len == 0) return error.NoModules;

    const document = try extract.extractAll(
        init.io,
        arena,
        root,
        modules.items,
        named.items,
    );
    const json = try std.json.Stringify.valueAlloc(arena, document, .{});
    var out_buf: [8192]u8 = undefined;
    var out = std.Io.File.stdout().writer(init.io, &out_buf);
    try out.interface.writeAll(json);
    try out.interface.writeAll("\n");
    try out.interface.flush();
}
