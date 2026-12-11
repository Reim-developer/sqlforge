//! Reflective construction of the wire model from sqlforge
//! AST values.
//!
//! One generic walk covers every AST type: structs become
//! `model.Node` values carrying their type name and span,
//! tagged unions become `model.Variant` values carrying
//! the variant name, collections become arrays, and leaves
//! become scalars. Names resolve through the parse
//! interner so the model carries identifier text, never
//! interned ids. The model is serialized by `std.json`
//! (see model.zig); this module builds values only and
//! writes no JSON text.

const std = @import("std");
const sqlforge = @import("sqlforge");
const model = @import("model.zig");

const Allocator = std.mem.Allocator;
const ast = sqlforge.ast;
const Span = ast.Span;
const Name = ast.Name;

/// Recursion cap for model construction. AST nesting is
/// bounded by the dialect limits (expression height 1000,
/// compound arms 500), so the cap is a safety net, not a
/// limit users meet: past it, a `truncated` variant
/// replaces the subtree.
pub const max_depth = 8192;

pub const BuildError = Allocator.Error;

/// Build the model value for one AST value. Allocations
/// come from `arena`, which the caller releases after
/// serialization; string leaves borrow from the parse.
pub fn buildValue(
    arena: Allocator,
    interner: *const sqlforge.Interner,
    value: anytype,
) BuildError!model.Value {
    return buildInner(arena, interner, value, 0);
}

/// Build the model node for one statement.
pub fn buildStatement(
    arena: Allocator,
    interner: *const sqlforge.Interner,
    stmt: ast.Statement,
) BuildError!model.Node {
    const value = try buildValue(arena, interner, stmt);
    return value.node;
}

fn buildInner(
    arena: Allocator,
    interner: *const sqlforge.Interner,
    value: anytype,
    depth: usize,
) BuildError!model.Value {
    const T = @TypeOf(value);
    if (depth > max_depth) {
        return .{ .variant = .{ .kind = "truncated", .value = null } };
    }
    if (T == Span) {
        return .{ .span = model.Span.fromAst(value) };
    }
    if (T == Name) {
        const fields = try arena.alloc(model.Field, 1);
        fields[0] = .{
            .name = "text",
            .value = .{ .string = try modelString(arena, interner.str(value.id)) },
        };
        return .{ .node = .{
            .kind = "Name",
            .span = model.Span.fromAst(value.span),
            .fields = fields,
        } };
    }
    switch (@typeInfo(T)) {
        .@"struct" => |info| {
            if (@hasDecl(T, "is_small_vector")) {
                const items = value.constItems();
                const values = try arena.alloc(model.Value, items.len);
                for (items, values) |item, *slot| {
                    slot.* = try buildInner(arena, interner, item, depth + 1);
                }
                return .{ .array = values };
            }
            const field_count = comptime countModelFields(T);
            const fields = try arena.alloc(model.Field, field_count);
            var i: usize = 0;
            inline for (info.field_names) |field_name| {
                if (!comptime isModelOmittedField(T, field_name)) {
                    fields[i] = .{
                        .name = field_name,
                        .value = try buildInner(arena, interner, @field(value, field_name), depth + 1),
                    };
                    i += 1;
                }
            }
            return .{ .node = .{
                .kind = shortTypeName(T),
                .span = if (@hasField(T, "span")) model.Span.fromAst(value.span) else null,
                .fields = fields,
            } };
        },
        .@"union" => |info| {
            if (info.tag_type == null) {
                return .{ .variant = .{ .kind = "untagged", .value = null } };
            }
            switch (value) {
                inline else => |payload| {
                    if (@TypeOf(payload) == void) {
                        return .{ .variant = .{ .kind = @tagName(value), .value = null } };
                    }
                    const slot = try arena.create(model.Value);
                    slot.* = try buildInner(arena, interner, payload, depth + 1);
                    return .{ .variant = .{ .kind = @tagName(value), .value = slot } };
                },
            }
        },
        .optional => {
            if (value) |v| {
                return buildInner(arena, interner, v, depth + 1);
            }
            return .null;
        },
        .pointer => |info| {
            if (info.size == .slice) {
                if (info.child == u8) {
                    return .{ .string = try modelString(arena, value) };
                }
                const values = try arena.alloc(model.Value, value.len);
                for (value, values) |item, *slot| {
                    slot.* = try buildInner(arena, interner, item, depth + 1);
                }
                return .{ .array = values };
            }
            return buildInner(arena, interner, value.*, depth + 1);
        },
        .array => {
            const values = try arena.alloc(model.Value, value.len);
            for (value, values) |item, *slot| {
                slot.* = try buildInner(arena, interner, item, depth + 1);
            }
            return .{ .array = values };
        },
        .@"enum" => return .{ .string = @tagName(value) },
        .bool => return .{ .boolean = value },
        .int => return .{ .integer = @as(i128, @intCast(value)) },
        .float => return .{ .float = @as(f64, @floatCast(value)) },
        else => return .null,
    }
}

/// Whether a struct field stays out of the wire model.
/// Two classes: `span`, which the node carries as its
/// span member instead of a field, and the parser's
/// height-accounting fields (`Expr.depth`,
/// `Expr.wheight`, and the `qheight`/`wheight`/
/// `side_height` triples on `Query` and `QueryBody`).
/// The accounting fields record SQLite expression-height
/// bookkeeping computed at construction; they are not
/// grammar structure, so the public AST surface omits
/// them. The rule keys on (type, field) pairs, so a
/// grammar field that happens to share a name on
/// another type still serializes.
fn isModelOmittedField(comptime T: type, comptime field_name: []const u8) bool {
    if (std.mem.eql(u8, field_name, "span")) return true;
    if (T == ast.Expr) {
        return std.mem.eql(u8, field_name, "depth") or
            std.mem.eql(u8, field_name, "wheight");
    }
    if (T == ast.Query or T == ast.QueryBody) {
        return std.mem.eql(u8, field_name, "qheight") or
            std.mem.eql(u8, field_name, "wheight") or
            std.mem.eql(u8, field_name, "side_height");
    }
    return false;
}

fn countModelFields(comptime T: type) usize {
    var count: usize = 0;
    for (@typeInfo(T).@"struct".field_names) |field_name| {
        if (!isModelOmittedField(T, field_name)) count += 1;
    }
    return count;
}

fn shortTypeName(comptime T: type) []const u8 {
    const full = @typeName(T);
    if (std.mem.lastIndexOfScalar(u8, full, '.')) |i| return full[i + 1 ..];
    return full;
}

/// A model string: `s` itself when it is valid UTF-8,
/// otherwise an arena copy with each invalid sequence
/// replaced by U+FFFD, so serialization always emits
/// valid JSON text.
pub fn modelString(arena: Allocator, s: []const u8) BuildError![]const u8 {
    if (std.unicode.utf8ValidateSlice(s)) return s;
    var list: std.ArrayList(u8) = .empty;
    var i: usize = 0;
    while (i < s.len) {
        const n = std.unicode.utf8ByteSequenceLength(s[i]) catch {
            try list.appendSlice(arena, "\u{fffd}");
            i += 1;
            continue;
        };
        if (i + n > s.len or !std.unicode.utf8ValidateSlice(s[i .. i + n])) {
            try list.appendSlice(arena, "\u{fffd}");
            i += 1;
            continue;
        }
        try list.appendSlice(arena, s[i .. i + n]);
        i += n;
    }
    return list.items;
}

test "parsed statement builds a serializable model" {
    var arena_state = std.heap.ArenaAllocator.init(std.testing.allocator);
    defer arena_state.deinit();
    const arena = arena_state.allocator();

    var parsed = try sqlforge.parse(std.testing.allocator, "SELECT 18, id FROM people;", .sqlite);
    defer parsed.deinit();

    const node = try buildStatement(arena, &parsed.interner, parsed.statements[0]);
    var buf: [4096]u8 = undefined;
    var writer: std.Io.Writer = .fixed(&buf);
    try model.writeResult(&writer, .{ .success = .{
        .printed = "SELECT 18, id FROM people;",
        .round_trip = true,
        .statements = &.{node},
    } });
    const out = writer.buffered();
    try std.testing.expect(std.mem.startsWith(u8, out, "{\"ok\":true,\"printed\":\"SELECT 18, id FROM people;\",\"roundTrip\":true,\"statements\":[{\"kind\":\"Statement\""));
    try std.testing.expect(std.mem.indexOf(u8, out, "\"text\":\"people\"") != null);
    try std.testing.expect(std.mem.indexOf(u8, out, "\"text\":\"id\"") != null);
    // Literal text borrows from the parse; it must reach
    // the document intact.
    try std.testing.expect(std.mem.indexOf(u8, out, "\"kind\":\"number\",\"value\":\"18\"") != null);
    // Height-accounting fields are parser bookkeeping,
    // not grammar structure; the wire model omits them.
    try std.testing.expect(std.mem.indexOf(u8, out, "\"qheight\"") == null);
    try std.testing.expect(std.mem.indexOf(u8, out, "\"wheight\"") == null);
    try std.testing.expect(std.mem.indexOf(u8, out, "\"side_height\"") == null);
    try std.testing.expect(std.mem.indexOf(u8, out, "\"depth\"") == null);
}

test "invalid utf-8 becomes replacement characters" {
    var arena_state = std.heap.ArenaAllocator.init(std.testing.allocator);
    defer arena_state.deinit();
    const arena = arena_state.allocator();

    var interner = sqlforge.Interner.init(std.testing.allocator);
    defer interner.deinit();

    const value = try buildValue(arena, &interner, @as([]const u8, "a\xffb"));
    var buf: [64]u8 = undefined;
    var writer: std.Io.Writer = .fixed(&buf);
    try std.json.Stringify.value(value, .{}, &writer);
    try std.testing.expectEqualStrings("\"a\u{fffd}b\"", writer.buffered());
}

test "scalars and collections build leaf values" {
    var arena_state = std.heap.ArenaAllocator.init(std.testing.allocator);
    defer arena_state.deinit();
    const arena = arena_state.allocator();

    var interner = sqlforge.Interner.init(std.testing.allocator);
    defer interner.deinit();

    const ints = [_]u32{ 1, 2 };
    const value = try buildValue(arena, &interner, ints);
    var buf: [64]u8 = undefined;
    var writer: std.Io.Writer = .fixed(&buf);
    try std.json.Stringify.value(value, .{}, &writer);
    try std.testing.expectEqualStrings("[1,2]", writer.buffered());
}
