//! JSON document emission for CLI commands: one
//! document per run, success or diagnostic, each
//! terminated by a newline.

const std = @import("std");
const sqlforge = @import("sqlforge");

const json = sqlforge.json;

/// Write the success document for a parse. Model
/// allocations come from `arena`; the parse must
/// outlive the call.
pub fn success(
    arena: std.mem.Allocator,
    w: *std.Io.Writer,
    dialect: sqlforge.Dialect,
    parsed: *const sqlforge.Parsed,
) !void {
    const doc = try json.buildDocument(arena, dialect, &parsed.interner, parsed.statements);
    try json.writeDocument(w, doc);
    try w.writeByte('\n');
}

/// Write the diagnostic document for a failed parse.
/// Model allocations come from `arena`.
pub fn failure(
    arena: std.mem.Allocator,
    w: *std.Io.Writer,
    dialect: sqlforge.Dialect,
    source: []const u8,
    diag: sqlforge.Diagnostic,
) !void {
    const model = try json.diagnosticFrom(arena, source, diag);
    try json.writeFailure(w, .{ .dialect = dialect, .diagnostic = model });
    try w.writeByte('\n');
}

test "success writes one newline-terminated document" {
    const alloc = std.testing.allocator;
    var parsed = try sqlforge.parse(alloc, "SELECT 1;", .sqlite);
    defer parsed.deinit();

    var arena_state = std.heap.ArenaAllocator.init(alloc);
    defer arena_state.deinit();

    var aw: std.Io.Writer.Allocating = .init(alloc);
    defer aw.deinit();
    try success(arena_state.allocator(), &aw.writer, .sqlite, &parsed);

    const out = aw.writer.buffered();
    try std.testing.expect(std.mem.startsWith(u8, out, "{\"version\":1,\"dialect\":\"sqlite\",\"ok\":true"));
    try std.testing.expect(std.mem.endsWith(u8, out, "}\n"));
}

test "failure writes one newline-terminated document" {
    const alloc = std.testing.allocator;
    var diag: sqlforge.Diagnostic = undefined;
    try std.testing.expectError(
        error.ParseError,
        sqlforge.parseWithDiagnostic(alloc, "SELECT * FORM people;", .sqlite, &diag),
    );

    var arena_state = std.heap.ArenaAllocator.init(alloc);
    defer arena_state.deinit();

    var aw: std.Io.Writer.Allocating = .init(alloc);
    defer aw.deinit();
    try failure(arena_state.allocator(), &aw.writer, .sqlite, "SELECT * FORM people;", diag);

    const out = aw.writer.buffered();
    try std.testing.expect(std.mem.startsWith(u8, out, "{\"version\":1,\"dialect\":\"sqlite\",\"ok\":false"));
    try std.testing.expect(std.mem.endsWith(u8, out, "}\n"));
}
