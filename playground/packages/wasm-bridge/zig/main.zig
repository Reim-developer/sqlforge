//! WebAssembly entry point for the sqlforge playground.
//!
//! The host writes SQL text into memory obtained from
//! `alloc`, calls `run`, and reads one JSON document from
//! `resultPtr`/`resultLen`. The document is either a
//! success object (serialized statements, canonical print,
//! round-trip verdict) or a failure object carrying the
//! positioned diagnostic. All allocation goes through
//! `std.heap.wasm_allocator`; each run releases its parse
//! before returning, and the result buffer is reused across
//! runs.

const std = @import("std");
const sqlforge = @import("sqlforge");
const serialize = @import("serialize.zig");

const allocator = std.heap.wasm_allocator;

var result: std.ArrayList(u8) = .empty;

/// Dialect selector values accepted by `run`.
pub const DialectId = enum(u32) {
    sqlite = 0,
    postgres = 1,
};

export fn alloc(len: usize) ?[*]u8 {
    // A zero-length request still returns a usable
    // pointer: the empty-input diagnostic is a valid
    // playground result.
    const buf = allocator.alloc(u8, @max(len, 1)) catch return null;
    return buf.ptr;
}

export fn dealloc(ptr: [*]u8, len: usize) void {
    allocator.free(ptr[0..@max(len, 1)]);
}

export fn resultPtr() [*]const u8 {
    return result.items.ptr;
}

export fn resultLen() usize {
    return result.items.len;
}

/// Run one playground request. `dialect_id` is a
/// `DialectId` value. The JSON result is available through
/// `resultPtr`/`resultLen` until the next call.
export fn run(sql_ptr: [*]const u8, sql_len: usize, dialect_id: u32) void {
    result.clearRetainingCapacity();
    var aw: std.Io.Writer.Allocating = .fromArrayList(allocator, &result);
    const writer = &aw.writer;
    runInner(writer, sql_ptr[0..sql_len], dialect_id) catch {
        // The result buffer itself failed to grow; emit a
        // fixed failure document from a stack buffer.
        result.clearRetainingCapacity();
        result.appendSlice(allocator, "{\"ok\":false,\"diagnostic\":{\"kind\":\"out_of_memory\",\"message\":\"out of memory\",\"span\":{\"start\":0,\"len\":0},\"line\":1,\"col\":1}}") catch {};
        return;
    };
    result = aw.toArrayList();
}

fn runInner(writer: *std.Io.Writer, source: []const u8, dialect_id: u32) !void {
    const dialect: sqlforge.Dialect = switch (dialect_id) {
        @backingInt(DialectId.sqlite) => .sqlite,
        @backingInt(DialectId.postgres) => .postgres,
        else => {
            try writeDiagnostic(writer, source, .{
                .span = .{ .start = 0, .len = 0 },
                .kind = .not_implemented,
            });
            return;
        },
    };

    var diag: sqlforge.Diagnostic = undefined;
    var parsed = sqlforge.parseWithDiagnostic(allocator, source, dialect, &diag) catch |err| switch (err) {
        error.ParseError, error.NotImplemented => {
            try writeDiagnostic(writer, source, diag);
            return;
        },
        error.OutOfMemory => return err,
    };
    defer parsed.deinit();

    const printed = try parsed.printStatementsAlloc(allocator);
    defer allocator.free(printed);

    // Round-trip verdict: reparse the canonical print and
    // require structural equality statement by statement.
    var round_trip = false;
    if (sqlforge.parse(allocator, printed, dialect)) |reparsed_const| {
        var reparsed = reparsed_const;
        defer reparsed.deinit();
        if (reparsed.statements.len == parsed.statements.len) {
            round_trip = true;
            for (parsed.statements, reparsed.statements) |*a, *b| {
                if (!parsed.eqlStatement(a, &reparsed, b)) {
                    round_trip = false;
                    break;
                }
            }
        }
    } else |_| {}

    try writer.writeAll("{\"ok\":true,\"printed\":");
    try serialize.writeJsonString(writer, printed);
    try writer.print(",\"roundTrip\":{},\"statements\":[", .{round_trip});
    for (parsed.statements, 0..) |*stmt, i| {
        if (i > 0) try writer.writeAll(",");
        try serialize.writeValue(writer, &parsed.interner, stmt.*);
    }
    try writer.writeAll("]}");
}

fn writeDiagnostic(writer: *std.Io.Writer, source: []const u8, diag: sqlforge.Diagnostic) !void {
    var msg_buf: [512]u8 = undefined;
    var msg_writer: std.Io.Writer = .fixed(&msg_buf);
    diag.render(source, &msg_writer) catch {};
    const rendered = msg_writer.buffered();
    // The render prefix is "line:col: "; the message is the
    // remainder. Line and column travel as numbers.
    const lc = sqlforge.span.lineCol(source, diag.span.start);
    const prefix_len = std.fmt.count("{d}:{d}: ", .{ lc.line, lc.col });
    const message = if (rendered.len >= prefix_len) rendered[prefix_len..] else rendered;

    try writer.writeAll("{\"ok\":false,\"diagnostic\":{\"kind\":");
    try serialize.writeJsonString(writer, @tagName(diag.kind));
    try writer.writeAll(",\"message\":");
    try serialize.writeJsonString(writer, message);
    try writer.print(
        ",\"span\":{{\"start\":{d},\"len\":{d}}},\"line\":{d},\"col\":{d}}}}}",
        .{ diag.span.start, diag.span.len, lc.line, lc.col },
    );
}
