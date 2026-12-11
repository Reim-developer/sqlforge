//! WebAssembly entry point for the sqlforge playground.
//!
//! The host writes SQL text into memory obtained from
//! `alloc`, calls `run`, and reads one JSON document from
//! `resultPtr`/`resultLen`. The document is a
//! `model.RunResult`: a success object (serialized
//! statements, canonical print, round-trip verdict) or a
//! failure object carrying the positioned diagnostic,
//! serialized by `std.json` from the typed model in
//! model.zig. All allocation goes through
//! `std.heap.wasm_allocator`; each run releases its parse
//! and its model arena before returning, and the result
//! buffer is reused across runs.

const std = @import("std");
const sqlforge = @import("sqlforge");
const model = @import("model.zig");
const serialize = @import("serialize.zig");

const Allocator = std.mem.Allocator;
const allocator = std.heap.wasm_allocator;

var result: std.ArrayList(u8) = .empty;

/// Static storage for the out-of-memory fallback document,
/// serialized from `model.oom_result` without allocating.
/// While `fallback_active` holds, `resultPtr`/`resultLen`
/// serve this buffer instead of `result`.
var fallback_buf: [256]u8 = undefined;
var fallback_len: usize = 0;
var fallback_active: bool = false;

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
    if (fallback_active) return &fallback_buf;
    return result.items.ptr;
}

export fn resultLen() usize {
    if (fallback_active) return fallback_len;
    return result.items.len;
}

/// Run one playground request. `dialect_id` is a
/// `DialectId` value. The JSON result is available through
/// `resultPtr`/`resultLen` until the next call.
export fn run(sql_ptr: [*]const u8, sql_len: usize, dialect_id: u32) void {
    fallback_active = false;
    var arena_state = std.heap.ArenaAllocator.init(allocator);
    defer arena_state.deinit();
    runInner(arena_state.allocator(), sql_ptr[0..sql_len], dialect_id) catch {
        emitOomFallback();
    };
}

fn runInner(arena: Allocator, source: []const u8, dialect_id: u32) !void {
    // The parse stays alive until serialization completes:
    // model strings borrow from the interner and the AST.
    var parsed: ?sqlforge.Parsed = null;
    defer if (parsed) |*p| p.deinit();
    const result_model = try buildResult(arena, source, dialect_id, &parsed);
    result.clearRetainingCapacity();
    var aw: std.Io.Writer.Allocating = .fromArrayList(allocator, &result);
    model.writeResult(&aw.writer, result_model) catch |err| {
        aw.deinit();
        return err;
    };
    result = aw.toArrayList();
}

/// Build the result model for one request. The only
/// error is allocation failure; parse failures are
/// failure models. On success the returned model borrows
/// from `parsed_out`, which the caller releases after
/// serialization.
fn buildResult(
    arena: Allocator,
    source: []const u8,
    dialect_id: u32,
    parsed_out: *?sqlforge.Parsed,
) !model.RunResult {
    const dialect: sqlforge.Dialect = switch (dialect_id) {
        @backingInt(DialectId.sqlite) => .sqlite,
        @backingInt(DialectId.postgres) => .postgres,
        else => return .{ .failure = .{ .diagnostic = try diagnosticModel(arena, source, .{
            .span = .{ .start = 0, .len = 0 },
            .kind = .not_implemented,
        }) } },
    };

    var diag: sqlforge.Diagnostic = undefined;
    parsed_out.* = sqlforge.parseWithDiagnostic(allocator, source, dialect, &diag) catch |err| switch (err) {
        error.ParseError, error.NotImplemented => {
            return .{ .failure = .{ .diagnostic = try diagnosticModel(arena, source, diag) } };
        },
        error.OutOfMemory => return err,
    };
    var parsed = &parsed_out.*.?;

    const printed = try parsed.printStatementsAlloc(arena);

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

    const statements = try arena.alloc(model.Node, parsed.statements.len);
    for (parsed.statements, statements) |stmt, *slot| {
        slot.* = try serialize.buildStatement(arena, &parsed.interner, stmt);
    }

    return .{ .success = .{
        .printed = try serialize.modelString(arena, printed),
        .round_trip = round_trip,
        .statements = statements,
    } };
}

fn diagnosticModel(
    arena: Allocator,
    source: []const u8,
    diag: sqlforge.Diagnostic,
) !model.Diagnostic {
    var msg_buf: [512]u8 = undefined;
    var msg_writer: std.Io.Writer = .fixed(&msg_buf);
    diag.render(source, &msg_writer) catch {};
    const rendered = msg_writer.buffered();
    // The render prefix is "line:col: "; the message is the
    // remainder. Line and column travel as numbers.
    const lc = sqlforge.span.lineCol(source, diag.span.start);
    const prefix_len = std.fmt.count("{d}:{d}: ", .{ lc.line, lc.col });
    const message = if (rendered.len >= prefix_len) rendered[prefix_len..] else rendered;

    return .{
        .kind = model.DiagnosticKind.fromParseKind(diag.kind),
        .message = try serialize.modelString(arena, try arena.dupe(u8, message)),
        .span = model.Span.fromAst(diag.span),
        .line = lc.line,
        .col = lc.col,
    };
}

/// Emit the fixed out-of-memory document. Serialization
/// targets a static buffer through a fixed writer, so
/// the fallback allocates nothing.
fn emitOomFallback() void {
    var writer: std.Io.Writer = .fixed(&fallback_buf);
    model.writeResult(&writer, model.oom_result) catch {
        // The fixed document fits the buffer by
        // construction (pinned by the model tests); this
        // path is unreachable.
        fallback_len = 0;
        fallback_active = true;
        return;
    };
    fallback_len = writer.buffered().len;
    fallback_active = true;
}
