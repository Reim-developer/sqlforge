//! Typed model of the playground wire format.
//!
//! One JSON document crosses the WebAssembly boundary per
//! run. The types below mirror that document exactly, and
//! `std.json.Stringify` serializes them: field names,
//! ordering, and omission rules live in the `jsonStringify`
//! methods, never in hand-written JSON text. The
//! TypeScript side (`@sqlforge/wasm-bridge`) declares the
//! same shapes and validates every value it receives.

const std = @import("std");
const sqlforge = @import("sqlforge");

const Stringify = std.json.Stringify;

/// Source span in the SQL text: byte offset and length.
pub const Span = struct {
    start: usize,
    len: usize,

    pub fn fromAst(span: sqlforge.ast.Span) Span {
        return .{ .start = span.start, .len = span.len };
    }
};

/// Diagnostic classification on the wire. The parse kinds
/// mirror `sqlforge.Diagnostic.Kind`; `out_of_memory` is
/// produced by the bridge itself when a run cannot
/// allocate its result.
pub const DiagnosticKind = enum {
    not_implemented,
    unexpected_token,
    unexpected_eof,
    unterminated_string,
    unterminated_quoted_ident,
    unterminated_comment,
    unterminated_dollar_string,
    invalid_number,
    invalid_character,
    invalid_escape,
    invalid_blob,
    expected_expression,
    expected_identifier,
    expected_statement,
    too_deep,
    trailing_input,
    invalid_parameter,
    empty_input,
    unsupported,
    out_of_memory,

    pub fn fromParseKind(kind: sqlforge.errors.Kind) DiagnosticKind {
        return switch (kind) {
            inline else => |tag| @field(DiagnosticKind, @tagName(tag)),
        };
    }
};

/// A positioned parse diagnostic.
pub const Diagnostic = struct {
    kind: DiagnosticKind,
    message: []const u8,
    span: Span,
    line: usize,
    col: usize,
};

/// One serialized AST value: a node, a union variant, a
/// collection, or a scalar leaf.
pub const Value = union(enum) {
    null,
    boolean: bool,
    integer: i128,
    float: f64,
    string: []const u8,
    span: Span,
    array: []const Value,
    node: Node,
    variant: Variant,

    pub fn jsonStringify(self: Value, jw: *Stringify) !void {
        switch (self) {
            .null => try jw.write(null),
            .boolean => |b| try jw.write(b),
            .integer => |i| try jw.write(i),
            .float => |f| try jw.write(f),
            .string => |s| try jw.write(s),
            .span => |s| try jw.write(s),
            .array => |items| {
                try jw.beginArray();
                for (items) |item| try jw.write(item);
                try jw.endArray();
            },
            .node => |n| try jw.write(n),
            .variant => |v| try jw.write(v),
        }
    }
};

/// A serialized AST struct: its type name, its span when
/// the struct carries one, and its remaining fields in
/// declaration order.
pub const Node = struct {
    kind: []const u8,
    span: ?Span,
    fields: []const Field,

    pub fn jsonStringify(self: Node, jw: *Stringify) !void {
        try jw.beginObject();
        try jw.objectField("kind");
        try jw.write(self.kind);
        if (self.span) |span| {
            try jw.objectField("span");
            try jw.write(span);
        }
        try jw.objectField("fields");
        try jw.beginObject();
        for (self.fields) |field| {
            try jw.objectField(field.name);
            try jw.write(field.value);
        }
        try jw.endObject();
        try jw.endObject();
    }
};

/// One named field of a `Node`.
pub const Field = struct {
    name: []const u8,
    value: Value,
};

/// A serialized tagged-union value: the variant name and,
/// for non-void payloads, the payload.
pub const Variant = struct {
    kind: []const u8,
    value: ?*const Value,

    pub fn jsonStringify(self: Variant, jw: *Stringify) !void {
        try jw.beginObject();
        try jw.objectField("kind");
        try jw.write(self.kind);
        if (self.value) |value| {
            try jw.objectField("value");
            try jw.write(value.*);
        }
        try jw.endObject();
    }
};

/// A successful run: canonical print, round-trip verdict,
/// and the serialized statements.
pub const Success = struct {
    printed: []const u8,
    round_trip: bool,
    statements: []const Node,

    pub fn jsonStringify(self: Success, jw: *Stringify) !void {
        try jw.beginObject();
        try jw.objectField("ok");
        try jw.write(true);
        try jw.objectField("printed");
        try jw.write(self.printed);
        try jw.objectField("roundTrip");
        try jw.write(self.round_trip);
        try jw.objectField("statements");
        try jw.write(self.statements);
        try jw.endObject();
    }
};

/// A failed run: the positioned diagnostic.
pub const Failure = struct {
    diagnostic: Diagnostic,

    pub fn jsonStringify(self: Failure, jw: *Stringify) !void {
        try jw.beginObject();
        try jw.objectField("ok");
        try jw.write(false);
        try jw.objectField("diagnostic");
        try jw.write(self.diagnostic);
        try jw.endObject();
    }
};

/// The one document a run returns.
pub const RunResult = union(enum) {
    success: Success,
    failure: Failure,

    pub fn jsonStringify(self: RunResult, jw: *Stringify) !void {
        switch (self) {
            .success => |s| try jw.write(s),
            .failure => |f| try jw.write(f),
        }
    }
};

/// The fixed result emitted when a run cannot allocate.
/// It is serialized through the same `std.json` path as
/// every other result; the entry module writes it into a
/// static buffer, so the fallback itself never allocates.
pub const oom_result: RunResult = .{ .failure = .{ .diagnostic = .{
    .kind = .out_of_memory,
    .message = "out of memory",
    .span = .{ .start = 0, .len = 0 },
    .line = 1,
    .col = 1,
} } };

/// Serialize one result document to `writer`.
pub fn writeResult(writer: *std.Io.Writer, result: RunResult) std.Io.Writer.Error!void {
    try Stringify.value(result, .{}, writer);
}

test "success document shape" {
    var buf: [1024]u8 = undefined;
    var writer: std.Io.Writer = .fixed(&buf);
    const fields = [_]Field{
        .{ .name = "text", .value = .{ .string = "people" } },
        .{ .name = "count", .value = .{ .integer = 3 } },
        .{ .name = "flag", .value = .{ .boolean = true } },
        .{ .name = "missing", .value = .null },
    };
    const payload: Value = .{ .array = &.{ .{ .integer = 1 }, .{ .string = "x" } } };
    const statements = [_]Node{.{
        .kind = "Statement",
        .span = .{ .start = 0, .len = 9 },
        .fields = &.{
            .{ .name = "name", .value = .{ .node = .{
                .kind = "Name",
                .span = .{ .start = 7, .len = 6 },
                .fields = &fields,
            } } },
            .{ .name = "kind", .value = .{ .variant = .{
                .kind = "query",
                .value = &payload,
            } } },
            .{ .name = "bare", .value = .{ .variant = .{
                .kind = "truncated",
                .value = null,
            } } },
            .{ .name = "bare_node", .value = .{ .node = .{
                .kind = "Bare",
                .span = null,
                .fields = &.{},
            } } },
        },
    }};
    try writeResult(&writer, .{ .success = .{
        .printed = "SELECT 1;",
        .round_trip = true,
        .statements = &statements,
    } });
    try std.testing.expectEqualStrings(
        "{\"ok\":true,\"printed\":\"SELECT 1;\",\"roundTrip\":true,\"statements\":[" ++
            "{\"kind\":\"Statement\",\"span\":{\"start\":0,\"len\":9},\"fields\":{" ++
            "\"name\":{\"kind\":\"Name\",\"span\":{\"start\":7,\"len\":6},\"fields\":{" ++
            "\"text\":\"people\",\"count\":3,\"flag\":true,\"missing\":null}}," ++
            "\"kind\":{\"kind\":\"query\",\"value\":[1,\"x\"]}," ++
            "\"bare\":{\"kind\":\"truncated\"}," ++
            "\"bare_node\":{\"kind\":\"Bare\",\"fields\":{}}}}]}",
        writer.buffered(),
    );
}

test "failure document shape" {
    var buf: [512]u8 = undefined;
    var writer: std.Io.Writer = .fixed(&buf);
    try writeResult(&writer, .{ .failure = .{ .diagnostic = .{
        .kind = .unexpected_token,
        .message = "unexpected token \"FORM\"",
        .span = .{ .start = 9, .len = 4 },
        .line = 1,
        .col = 10,
    } } });
    try std.testing.expectEqualStrings(
        "{\"ok\":false,\"diagnostic\":{\"kind\":\"unexpected_token\"," ++
            "\"message\":\"unexpected token \\\"FORM\\\"\",\"span\":{\"start\":9,\"len\":4},\"line\":1,\"col\":10}}",
        writer.buffered(),
    );
}

test "out-of-memory document is serializer output" {
    var buf: [256]u8 = undefined;
    var writer: std.Io.Writer = .fixed(&buf);
    try writeResult(&writer, oom_result);
    try std.testing.expectEqualStrings(
        "{\"ok\":false,\"diagnostic\":{\"kind\":\"out_of_memory\",\"message\":\"out of memory\"," ++
            "\"span\":{\"start\":0,\"len\":0},\"line\":1,\"col\":1}}",
        writer.buffered(),
    );
}

test "parse kinds map onto wire kinds" {
    try std.testing.expectEqual(
        DiagnosticKind.unexpected_token,
        DiagnosticKind.fromParseKind(.unexpected_token),
    );
    try std.testing.expectEqual(
        DiagnosticKind.not_implemented,
        DiagnosticKind.fromParseKind(.not_implemented),
    );
}
