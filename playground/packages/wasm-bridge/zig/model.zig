//! Typed model of the playground wire format.
//!
//! The AST model itself lives in the library
//! (`sqlforge.json`): one JSON model serves the CLI,
//! the library API, and this bridge. This module adds
//! only the playground run envelope - canonical print
//! and round-trip verdict on success, the positioned
//! diagnostic on failure - serialized by `std.json`
//! from typed values, never hand-written JSON text.
//! The TypeScript side (`@sqlforge/wasm-bridge`)
//! declares the same shapes and validates every value
//! it receives.

const std = @import("std");
const sqlforge = @import("sqlforge");

const Stringify = std.json.Stringify;
const json = sqlforge.json;

pub const Span = json.Span;
pub const DiagnosticKind = json.DiagnosticKind;

/// A positioned parse diagnostic: the library JSON
/// diagnostic fields plus `rendered`, the plain-text
/// rendering of the same diagnostic against the
/// source (message, position, source line, caret
/// label) from `sqlforge.diagnostic`. The rendered
/// text is bridge-only; the library JSON document
/// schema is unchanged.
pub const Diagnostic = struct {
    kind: DiagnosticKind,
    message: []const u8,
    span: Span,
    line: usize,
    col: usize,
    rendered: []const u8,

    pub fn jsonStringify(self: Diagnostic, jw: *Stringify) !void {
        try jw.beginObject();
        try jw.objectField("kind");
        try jw.write(self.kind);
        try jw.objectField("message");
        try jw.write(self.message);
        try jw.objectField("span");
        try jw.write(self.span);
        try jw.objectField("line");
        try jw.write(self.line);
        try jw.objectField("col");
        try jw.write(self.col);
        try jw.objectField("rendered");
        try jw.write(self.rendered);
        try jw.endObject();
    }
};
pub const Value = json.Value;
pub const Node = json.Node;
pub const Field = json.Field;
pub const Variant = json.Variant;

/// A successful run: canonical print, round-trip
/// verdict, and the serialized statements.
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

/// The fixed result emitted when a run cannot
/// allocate. It is serialized through the same
/// `std.json` path as every other result; the entry
/// module writes it into a static buffer, so the
/// fallback itself never allocates.
pub const oom_result: RunResult = .{
    .failure = .{
        .diagnostic = .{
            .kind = .out_of_memory,
            .message = "out of memory",
            .span = .{ .start = 0, .len = 0 },
            .line = 1,
            .col = 1,
            // The rendering of this diagnostic against an
            // empty source, as `sqlforge.diagnostic` emits
            // it; the fallback cannot allocate to render.
            .rendered = "error: out of memory\n  --> 1:1\n   |\n1  | \n   | ^\n",
        },
    },
};

/// Serialize one result document to `writer`.
pub fn writeResult(writer: *std.Io.Writer, result: RunResult) std.Io.Writer.Error!void {
    try Stringify.value(result, .{}, writer);
}

test "success document shape" {
    var buf: [1024]u8 = undefined;
    var writer: std.Io.Writer = .fixed(&buf);
    const fields = [_]Field{
        .{ .name = "text", .value = .{ .string = "people" } },
    };
    const statements = [_]Node{.{
        .kind = "Statement",
        .span = .{ .start = 0, .len = 9 },
        .fields = &.{
            .{ .name = "name", .value = .{ .node = .{
                .kind = "Name",
                .span = .{ .start = 7, .len = 6 },
                .fields = &fields,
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
            "\"text\":\"people\"}}}}]}",
        writer.buffered(),
    );
}

test "out-of-memory document is serializer output" {
    var buf: [512]u8 = undefined;
    var writer: std.Io.Writer = .fixed(&buf);
    try writeResult(&writer, oom_result);
    try std.testing.expectEqualStrings(
        "{\"ok\":false,\"diagnostic\":{\"kind\":\"out_of_memory\",\"message\":\"out of memory\"," ++
            "\"span\":{\"start\":0,\"len\":0},\"line\":1,\"col\":1," ++
            "\"rendered\":\"error: out of memory\\n  --> 1:1\\n   |\\n1  | \\n   | ^\\n\"}}",
        writer.buffered(),
    );
}
