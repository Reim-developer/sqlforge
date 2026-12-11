//! Reflective JSON serialization of sqlforge AST values for
//! the playground boundary.
//!
//! One generic walk covers every AST type: structs become
//! objects carrying their type name and span, tagged unions
//! become objects carrying the variant name, collections
//! become arrays, and leaves become JSON scalars. Names
//! resolve through the parse interner so the output carries
//! identifier text, never interned ids.

const std = @import("std");
const sqlforge = @import("sqlforge");

const ast = sqlforge.ast;
const Span = ast.Span;
const Name = ast.Name;

/// Recursion cap for serialization. AST nesting is bounded
/// by the dialect limits (expression height 1000, compound
/// arms 500), so the cap is a safety net, not a limit users
/// meet: past it, a `truncated` marker replaces the subtree.
pub const max_depth = 8192;

const Error = std.Io.Writer.Error;

/// Serialize one AST value as JSON.
pub fn writeValue(
    writer: *std.Io.Writer,
    interner: *const sqlforge.Interner,
    value: anytype,
) Error!void {
    try writeInner(writer, interner, value, 0);
}

fn writeInner(
    writer: *std.Io.Writer,
    interner: *const sqlforge.Interner,
    value: anytype,
    depth: usize,
) Error!void {
    const T = @TypeOf(value);
    if (depth > max_depth) {
        try writer.writeAll("{\"kind\":\"truncated\"}");
        return;
    }
    if (T == Span) {
        try writer.print("{{\"start\":{d},\"len\":{d}}}", .{ value.start, value.len });
        return;
    }
    if (T == Name) {
        try writer.writeAll("{\"kind\":\"Name\",\"span\":");
        try writeInner(writer, interner, value.span, depth + 1);
        try writer.writeAll(",\"fields\":{\"text\":");
        try writeJsonString(writer, interner.str(value.id));
        try writer.writeAll("}}");
        return;
    }
    switch (@typeInfo(T)) {
        .@"struct" => |info| {
            if (@hasDecl(T, "is_small_vector")) {
                try writer.writeAll("[");
                for (value.constItems(), 0..) |item, i| {
                    if (i > 0) try writer.writeAll(",");
                    try writeInner(writer, interner, item, depth + 1);
                }
                try writer.writeAll("]");
                return;
            }
            try writer.writeAll("{\"kind\":");
            try writeJsonString(writer, shortTypeName(T));
            if (@hasField(T, "span")) {
                try writer.writeAll(",\"span\":");
                try writeInner(writer, interner, value.span, depth + 1);
            }
            try writer.writeAll(",\"fields\":{");
            var first = true;
            inline for (info.field_names) |field_name| {
                if (!comptime std.mem.eql(u8, field_name, "span")) {
                    if (!first) try writer.writeAll(",");
                    first = false;
                    try writeJsonString(writer, field_name);
                    try writer.writeAll(":");
                    try writeInner(writer, interner, @field(value, field_name), depth + 1);
                }
            }
            try writer.writeAll("}}");
        },
        .@"union" => |info| {
            if (info.tag_type == null) {
                try writer.writeAll("{\"kind\":\"untagged\"}");
                return;
            }
            try writer.writeAll("{\"kind\":");
            try writeJsonString(writer, @tagName(value));
            switch (value) {
                inline else => |payload| {
                    if (@TypeOf(payload) != void) {
                        try writer.writeAll(",\"value\":");
                        try writeInner(writer, interner, payload, depth + 1);
                    }
                },
            }
            try writer.writeAll("}");
        },
        .optional => {
            if (value) |v| {
                try writeInner(writer, interner, v, depth + 1);
            } else {
                try writer.writeAll("null");
            }
        },
        .pointer => |info| {
            if (info.size == .slice) {
                if (info.child == u8) {
                    try writeJsonString(writer, value);
                    return;
                }
                try writer.writeAll("[");
                for (value, 0..) |item, i| {
                    if (i > 0) try writer.writeAll(",");
                    try writeInner(writer, interner, item, depth + 1);
                }
                try writer.writeAll("]");
                return;
            }
            try writeInner(writer, interner, value.*, depth + 1);
        },
        .array => {
            try writer.writeAll("[");
            for (value, 0..) |item, i| {
                if (i > 0) try writer.writeAll(",");
                try writeInner(writer, interner, item, depth + 1);
            }
            try writer.writeAll("]");
        },
        .@"enum" => try writeJsonString(writer, @tagName(value)),
        .bool => try writer.writeAll(if (value) "true" else "false"),
        .int => try writer.print("{d}", .{value}),
        .float => try writer.print("{d}", .{value}),
        .void => try writer.writeAll("null"),
        else => try writer.writeAll("null"),
    }
}

fn shortTypeName(comptime T: type) []const u8 {
    const full = @typeName(T);
    if (std.mem.lastIndexOfScalar(u8, full, '.')) |i| return full[i + 1 ..];
    return full;
}

/// Write a JSON string literal. Bytes outside printable
/// ASCII are escaped; invalid UTF-8 sequences become
/// U+FFFD so the output is always valid JSON text.
pub fn writeJsonString(writer: *std.Io.Writer, s: []const u8) Error!void {
    try writer.writeAll("\"");
    var i: usize = 0;
    while (i < s.len) {
        const c = s[i];
        switch (c) {
            '"' => {
                try writer.writeAll("\\\"");
                i += 1;
            },
            '\\' => {
                try writer.writeAll("\\\\");
                i += 1;
            },
            '\n' => {
                try writer.writeAll("\\n");
                i += 1;
            },
            '\r' => {
                try writer.writeAll("\\r");
                i += 1;
            },
            '\t' => {
                try writer.writeAll("\\t");
                i += 1;
            },
            0x08 => {
                try writer.writeAll("\\b");
                i += 1;
            },
            0x0c => {
                try writer.writeAll("\\f");
                i += 1;
            },
            0...0x07, 0x0b, 0x0e...0x1f => {
                try writer.print("\\u{d:0>4}", .{c});
                i += 1;
            },
            else => {
                if (c < 0x80) {
                    try writer.writeByte(c);
                    i += 1;
                } else {
                    const n = std.unicode.utf8ByteSequenceLength(c) catch {
                        try writer.writeAll("\\ufffd");
                        i += 1;
                        continue;
                    };
                    if (i + n > s.len or !std.unicode.utf8ValidateSlice(s[i .. i + n])) {
                        try writer.writeAll("\\ufffd");
                        i += 1;
                        continue;
                    }
                    try writer.writeAll(s[i .. i + n]);
                    i += n;
                }
            },
        }
    }
    try writer.writeAll("\"");
}
