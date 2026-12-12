//! JSON AST document tests: the library model over a
//! real parse, including internal-field omission.

const std = @import("std");
const sqlforge = @import("sqlforge");
const json = sqlforge.json;

test "parsed statement serializes to a versioned document" {
    var arena_state = std.heap.ArenaAllocator.init(std.testing.allocator);
    defer arena_state.deinit();
    const arena = arena_state.allocator();

    var parsed = try sqlforge.parse(std.testing.allocator, "SELECT 18, id FROM people WHERE age > 18;", .sqlite);
    defer parsed.deinit();

    const doc = try json.buildDocument(arena, .sqlite, &parsed.interner, parsed.statements);
    var aw: std.Io.Writer.Allocating = .init(std.testing.allocator);
    defer aw.deinit();
    try json.writeDocument(&aw.writer, doc);
    const out = aw.writer.buffered();

    try std.testing.expect(std.mem.startsWith(u8, out, "{\"version\":1,\"dialect\":\"sqlite\",\"ok\":true,\"statements\":[{\"kind\":\"Statement\""));
    try std.testing.expect(std.mem.indexOf(u8, out, "\"text\":\"people\"") != null);
    try std.testing.expect(std.mem.indexOf(u8, out, "\"text\":\"id\"") != null);
    try std.testing.expect(std.mem.indexOf(u8, out, "\"kind\":\"number\",\"value\":\"18\"") != null);
    // The document is valid JSON.
    const reparsed = try std.json.parseFromSlice(std.json.Value, std.testing.allocator, out, .{});
    defer reparsed.deinit();
    try std.testing.expectEqual(@as(i64, 1), reparsed.value.object.get("version").?.integer);
    // Height-accounting fields are parser bookkeeping,
    // not grammar structure; the model omits them.
    try std.testing.expect(std.mem.indexOf(u8, out, "\"qheight\"") == null);
    try std.testing.expect(std.mem.indexOf(u8, out, "\"wheight\"") == null);
    try std.testing.expect(std.mem.indexOf(u8, out, "\"side_height\"") == null);
    try std.testing.expect(std.mem.indexOf(u8, out, "\"depth\"") == null);
}

test "diagnostic serializes to a failure document" {
    var arena_state = std.heap.ArenaAllocator.init(std.testing.allocator);
    defer arena_state.deinit();
    const arena = arena_state.allocator();

    const source = "SELECT * FORM t";
    var diag: sqlforge.Diagnostic = undefined;
    try std.testing.expectError(
        error.ParseError,
        sqlforge.parseWithDiagnostic(std.testing.allocator, source, .sqlite, &diag),
    );
    const model = try json.diagnosticFrom(arena, source, diag);
    var aw: std.Io.Writer.Allocating = .init(std.testing.allocator);
    defer aw.deinit();
    try json.writeFailure(&aw.writer, .{ .dialect = .sqlite, .diagnostic = model });
    const out = aw.writer.buffered();
    try std.testing.expect(std.mem.startsWith(u8, out, "{\"version\":1,\"dialect\":\"sqlite\",\"ok\":false,\"diagnostic\":{\"kind\":\"unexpected_token\""));
    try std.testing.expect(std.mem.indexOf(u8, out, "\"line\":1,\"col\":10") != null);
}
