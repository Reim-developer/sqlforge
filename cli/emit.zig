//! Output emission for CLI commands. JSON format:
//! one document per run, success or diagnostic, each
//! terminated by a newline. Text format: the
//! canonical print on success, the rendered
//! diagnostic on failure.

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

/// A diagnostic document for a dialect the CLI does
/// not support. The dialect name travels as given on
/// the command line, so this model is CLI-local: the
/// library failure document names a library dialect.
const UnsupportedDocument = struct {
    version: u32,
    dialect: []const u8,
    ok: bool,
    diagnostic: json.Diagnostic,
};

/// Write the diagnostic document for an unsupported
/// dialect name. The message names the supported
/// surface; allocations come from `arena`.
pub fn unsupported(
    arena: std.mem.Allocator,
    w: *std.Io.Writer,
    dialect_name: []const u8,
) !void {
    const message = try std.fmt.allocPrint(
        arena,
        "unsupported dialect '{s}': this CLI release supports sqlite only",
        .{dialect_name},
    );
    try std.json.Stringify.value(UnsupportedDocument{
        .version = json.schema_version,
        .dialect = dialect_name,
        .ok = false,
        .diagnostic = .{
            .kind = .unsupported,
            .message = message,
            .span = .{ .start = 0, .len = 0 },
            .line = 1,
            .col = 1,
        },
    }, .{}, w);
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

/// Write the canonical print of a parse in text
/// format, terminated by a newline. An empty parse
/// writes nothing. Allocations come from `arena`.
pub fn successText(
    arena: std.mem.Allocator,
    w: *std.Io.Writer,
    parsed: *const sqlforge.Parsed,
) !void {
    const printed = try parsed.printStatementsAlloc(arena);
    try w.writeAll(printed);
    if (printed.len > 0 and !std.mem.endsWith(u8, printed, "\n")) {
        try w.writeByte('\n');
    }
}

/// Write the rendered diagnostic of a failed parse
/// in text format. The caller directs `w` at stderr.
pub fn failureText(
    w: *std.Io.Writer,
    source: []const u8,
    diag: sqlforge.Diagnostic,
) !void {
    try sqlforge.diagnostic.renderParse(w, source, diag);
}

/// Write the rendered unsupported-dialect diagnostic
/// in text format. The caller directs `w` at stderr;
/// allocations come from `alloc`.
pub fn unsupportedText(
    alloc: std.mem.Allocator,
    w: *std.Io.Writer,
    dialect_name: []const u8,
) !void {
    const message = try std.fmt.allocPrint(
        alloc,
        "unsupported dialect '{s}': this CLI release supports sqlite only",
        .{dialect_name},
    );
    defer alloc.free(message);
    try sqlforge.diagnostic.render(
        w,
        "",
        .{ .start = 0, .len = 0 },
        message,
        "unsupported dialect",
    );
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

test "unsupported writes one newline-terminated document" {
    const alloc = std.testing.allocator;
    var arena_state = std.heap.ArenaAllocator.init(alloc);
    defer arena_state.deinit();

    var aw: std.Io.Writer.Allocating = .init(alloc);
    defer aw.deinit();
    try unsupported(arena_state.allocator(), &aw.writer, "postgres");

    const out = aw.writer.buffered();
    try std.testing.expect(std.mem.startsWith(u8, out, "{\"version\":1,\"dialect\":\"postgres\",\"ok\":false"));
    try std.testing.expect(std.mem.indexOf(u8, out, "\"kind\":\"unsupported\"") != null);
    try std.testing.expect(std.mem.endsWith(u8, out, "}\n"));
}

test "failureText renders the diagnostic with carets" {
    const alloc = std.testing.allocator;
    var diag: sqlforge.Diagnostic = undefined;
    try std.testing.expectError(
        error.ParseError,
        sqlforge.parseWithDiagnostic(alloc, "SELECT * FORM people;", .sqlite, &diag),
    );

    var aw: std.Io.Writer.Allocating = .init(alloc);
    defer aw.deinit();
    try failureText(&aw.writer, "SELECT * FORM people;", diag);

    const out = aw.writer.buffered();
    try std.testing.expect(std.mem.startsWith(u8, out, "error: unexpected identifier"));
    try std.testing.expect(std.mem.indexOf(u8, out, "1  | SELECT * FORM people;") != null);
    try std.testing.expect(std.mem.indexOf(u8, out, "^^^^") != null);
}

test "successText writes the canonical print" {
    const alloc = std.testing.allocator;
    var parsed = try sqlforge.parse(alloc, "select id from people", .sqlite);
    defer parsed.deinit();

    var arena_state = std.heap.ArenaAllocator.init(alloc);
    defer arena_state.deinit();

    var aw: std.Io.Writer.Allocating = .init(alloc);
    defer aw.deinit();
    try successText(arena_state.allocator(), &aw.writer, &parsed);
    try std.testing.expectEqualStrings("SELECT id FROM people;\n", aw.writer.buffered());
}
