//! JSON serialization of the AST.
//!
//! The typed model below is the wire format: one JSON
//! document per parse, serialized by `std.json` from
//! model values, never hand-written JSON text. Field
//! names, ordering, and omission rules live in the
//! `jsonStringify` methods. The document carries
//! `schema_version`; the format is public surface (see
//! docs/stability.md).
//!
//! Model construction is one reflective walk over the
//! AST: structs become `Node` values carrying their
//! type name and span, tagged unions become `Variant`
//! values carrying the variant name, collections become
//! arrays, and leaves become scalars. Names resolve
//! through the parse interner, so the model carries
//! identifier text, never interned ids. Parser
//! height-accounting fields are omitted: they record
//! expression-height bookkeeping, not grammar
//! structure.

const std = @import("std");
const span_mod = @import("span");
const ast = @import("ast");
const interner_mod = @import("interner");
const diag_mod = @import("diag");
const dialect_mod = @import("dialect");

const Stringify = std.json.Stringify;
const Allocator = std.mem.Allocator;

/// Version of the JSON document schema. Incremented
/// when the document shape changes incompatibly;
/// consumers branch on this value, not on the library
/// version.
pub const schema_version = 1;

/// Source span in the SQL text: byte offset and length.
pub const Span = struct {
    start: usize,
    len: usize,

    pub fn fromAst(span: ast.Span) Span {
        return .{ .start = span.start, .len = span.len };
    }
};

/// Diagnostic classification on the wire. The parse
/// kinds mirror `diag.Kind`; `out_of_memory` is
/// produced by callers that cannot allocate a result.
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

    pub fn fromParseKind(kind: diag_mod.Kind) DiagnosticKind {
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

/// Build the diagnostic model for a parse failure.
/// The message is the rendered diagnostic without its
/// `line:col:` prefix; line and column travel as
/// numbers. Allocations come from `arena`.
pub fn diagnosticFrom(
    arena: Allocator,
    source: []const u8,
    diag: diag_mod.Diagnostic,
) Allocator.Error!Diagnostic {
    var msg_buf: [512]u8 = undefined;
    var msg_writer: std.Io.Writer = .fixed(&msg_buf);
    diag.render(source, &msg_writer) catch {};
    const rendered = msg_writer.buffered();
    const lc = span_mod.lineCol(source, diag.span.start);
    const prefix_len = std.fmt.count("{d}:{d}: ", .{ lc.line, lc.col });
    const message = if (rendered.len >= prefix_len) rendered[prefix_len..] else rendered;
    return .{
        .kind = DiagnosticKind.fromParseKind(diag.kind),
        .message = try modelString(arena, try arena.dupe(u8, message)),
        .span = Span.fromAst(diag.span),
        .line = lc.line,
        .col = lc.col,
    };
}

/// One serialized AST value: a node, a union variant,
/// a collection, or a scalar leaf.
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

/// A serialized AST struct: its type name, its span
/// when the struct carries one, and its remaining
/// fields in declaration order.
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

/// A serialized tagged-union value: the variant name
/// and, for non-void payloads, the payload.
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

/// A successful parse as one JSON document:
/// `{"version":1,"dialect":"sqlite","ok":true,
/// "statements":[...]}`.
pub const Document = struct {
    dialect: dialect_mod.Mode,
    statements: []const Node,

    pub fn jsonStringify(self: Document, jw: *Stringify) !void {
        try jw.beginObject();
        try jw.objectField("version");
        try jw.write(schema_version);
        try jw.objectField("dialect");
        try jw.write(@tagName(self.dialect));
        try jw.objectField("ok");
        try jw.write(true);
        try jw.objectField("statements");
        try jw.write(self.statements);
        try jw.endObject();
    }
};

/// A failed parse as one JSON document:
/// `{"version":1,"dialect":"sqlite","ok":false,
/// "diagnostic":{...}}`.
pub const FailureDocument = struct {
    dialect: dialect_mod.Mode,
    diagnostic: Diagnostic,

    pub fn jsonStringify(self: FailureDocument, jw: *Stringify) !void {
        try jw.beginObject();
        try jw.objectField("version");
        try jw.write(schema_version);
        try jw.objectField("dialect");
        try jw.write(@tagName(self.dialect));
        try jw.objectField("ok");
        try jw.write(false);
        try jw.objectField("diagnostic");
        try jw.write(self.diagnostic);
        try jw.endObject();
    }
};

/// Serialize a success document to `writer`.
pub fn writeDocument(writer: *std.Io.Writer, doc: Document) std.Io.Writer.Error!void {
    try Stringify.value(doc, .{}, writer);
}

/// Serialize a failure document to `writer`.
pub fn writeFailure(writer: *std.Io.Writer, doc: FailureDocument) std.Io.Writer.Error!void {
    try Stringify.value(doc, .{}, writer);
}

/// Recursion cap for model construction. AST nesting
/// is bounded by the dialect limits (expression
/// height 1000, compound arms 500), so the cap is a
/// safety net, not a limit users meet: past it, a
/// `truncated` variant replaces the subtree.
pub const max_depth = 8192;

pub const BuildError = Allocator.Error;

/// Build the document model for a parse. Allocations
/// come from `arena`, which the caller releases after
/// serialization; string leaves borrow from the parse,
/// so the parse must outlive serialization.
pub fn buildDocument(
    arena: Allocator,
    dialect: dialect_mod.Mode,
    interner: *const interner_mod.Interner,
    statements: []const ast.Statement,
) BuildError!Document {
    const nodes = try arena.alloc(Node, statements.len);
    for (statements, nodes) |stmt, *slot| {
        slot.* = try buildStatement(arena, interner, stmt);
    }
    return .{ .dialect = dialect, .statements = nodes };
}

/// Build the model node for one statement.
pub fn buildStatement(
    arena: Allocator,
    interner: *const interner_mod.Interner,
    stmt: ast.Statement,
) BuildError!Node {
    const value = try buildValue(arena, interner, stmt);
    return value.node;
}

/// Build the model value for one AST value.
pub fn buildValue(
    arena: Allocator,
    interner: *const interner_mod.Interner,
    value: anytype,
) BuildError!Value {
    return buildInner(arena, interner, value, 0);
}

fn buildInner(
    arena: Allocator,
    interner: *const interner_mod.Interner,
    value: anytype,
    depth: usize,
) BuildError!Value {
    const T = @TypeOf(value);
    if (depth > max_depth) {
        return .{ .variant = .{ .kind = "truncated", .value = null } };
    }
    if (T == ast.Span) {
        return .{ .span = Span.fromAst(value) };
    }
    if (T == ast.Name) {
        const fields = try arena.alloc(Field, 1);
        fields[0] = .{
            .name = "text",
            .value = .{ .string = try modelString(arena, interner.str(value.id)) },
        };
        return .{ .node = .{
            .kind = "Name",
            .span = Span.fromAst(value.span),
            .fields = fields,
        } };
    }
    switch (@typeInfo(T)) {
        .@"struct" => |info| {
            if (@hasDecl(T, "is_small_vector")) {
                const items = value.constItems();
                const values = try arena.alloc(Value, items.len);
                for (items, values) |item, *slot| {
                    slot.* = try buildInner(arena, interner, item, depth + 1);
                }
                return .{ .array = values };
            }
            const field_count = comptime countModelFields(T);
            const fields = try arena.alloc(Field, field_count);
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
                .span = if (@hasField(T, "span")) Span.fromAst(value.span) else null,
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
                    const slot = try arena.create(Value);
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
                const values = try arena.alloc(Value, value.len);
                for (value, values) |item, *slot| {
                    slot.* = try buildInner(arena, interner, item, depth + 1);
                }
                return .{ .array = values };
            }
            return buildInner(arena, interner, value.*, depth + 1);
        },
        .array => {
            const values = try arena.alloc(Value, value.len);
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

/// Whether a struct field stays out of the model. Two
/// classes: `span`, which the node carries as its
/// span member instead of a field, and the parser's
/// height-accounting fields (`Expr.depth`,
/// `Expr.wheight`, and the `qheight`/`wheight`/
/// `side_height` triples on `Query` and
/// `QueryBody`). The rule keys on (type, field)
/// pairs, so a grammar field that happens to share a
/// name on another type still serializes.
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

test "document shape" {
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
        },
    }};
    try writeDocument(&writer, .{ .dialect = .sqlite, .statements = &statements });
    try std.testing.expectEqualStrings(
        "{\"version\":1,\"dialect\":\"sqlite\",\"ok\":true,\"statements\":[" ++
            "{\"kind\":\"Statement\",\"span\":{\"start\":0,\"len\":9},\"fields\":{" ++
            "\"name\":{\"kind\":\"Name\",\"span\":{\"start\":7,\"len\":6},\"fields\":{" ++
            "\"text\":\"people\",\"count\":3,\"flag\":true,\"missing\":null}}," ++
            "\"kind\":{\"kind\":\"query\",\"value\":[1,\"x\"]}," ++
            "\"bare\":{\"kind\":\"truncated\"}}}]}",
        writer.buffered(),
    );
}

test "failure document shape" {
    var buf: [512]u8 = undefined;
    var writer: std.Io.Writer = .fixed(&buf);
    try writeFailure(&writer, .{ .dialect = .postgres, .diagnostic = .{
        .kind = .unexpected_token,
        .message = "unexpected token \"FORM\"",
        .span = .{ .start = 9, .len = 4 },
        .line = 1,
        .col = 10,
    } });
    try std.testing.expectEqualStrings(
        "{\"version\":1,\"dialect\":\"postgres\",\"ok\":false,\"diagnostic\":" ++
            "{\"kind\":\"unexpected_token\"," ++
            "\"message\":\"unexpected token \\\"FORM\\\"\",\"span\":{\"start\":9,\"len\":4},\"line\":1,\"col\":10}}",
        writer.buffered(),
    );
}

test "invalid utf-8 becomes replacement characters" {
    var arena_state = std.heap.ArenaAllocator.init(std.testing.allocator);
    defer arena_state.deinit();
    const arena = arena_state.allocator();

    var interner = interner_mod.Interner.init(std.testing.allocator);
    defer interner.deinit();

    const value = try buildValue(arena, &interner, @as([]const u8, "a\xffb"));
    var buf: [64]u8 = undefined;
    var writer: std.Io.Writer = .fixed(&buf);
    try Stringify.value(value, .{}, &writer);
    try std.testing.expectEqualStrings("\"a\u{fffd}b\"", writer.buffered());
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
