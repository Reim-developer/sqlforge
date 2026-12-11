// Regression 117: long names must not overflow
// fixed fold buffers, and the resolution log must
// grow only with its owner's allocator.
//
// Bug: three fold sites used fixed stack buffers
// with std.ascii.lowerString, which writes past
// the buffer when the input is longer: the
// function-name fold in the checker machine
// ([128]u8), the determinism check ([64]u8), and
// nameKey callers ([256]u8 in the schema Builder,
// [512]u8 in the checker). A >128-char function
// name panicked or wrote out of bounds, and a
// >256-char name folded differently in the Builder
// than in the checker, so modeled and checked
// schemas disagreed. Separately, the DDL
// resolution-log rewrite appended with the checker
// arena while the log's owner freed it with its
// own allocator.
//
// Fix: allocating folds with no length cap
// (Dialect.nameKeyAlloc, allocLowerString),
// allocation-free folded comparisons where no key
// is stored, a fallible determinism walk that
// propagates OOM instead of swallowing it, and an
// in-place rewriteResolutionLog compaction that
// never allocates. Teeth: the long-name cases
// panic on the old buffers; the log case trips
// the testing allocator's invalid-free detection
// on the old rewrite.
const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

const schema = sqlforge.schema;

fn repeat(alloc: std.mem.Allocator, unit: []const u8, count: usize) ![]u8 {
    var out: std.ArrayList(u8) = .empty;
    errdefer out.deinit(alloc);
    for (0..count) |_| try out.appendSlice(alloc, unit);
    return out.toOwnedSlice(alloc);
}

test "regression 117: function name longer than 128 chars" {
    const alloc = testing.allocator;
    var s = try schema.fromDdl(alloc, "CREATE TABLE t (a INT);", schema.sqlite);
    defer s.deinit();
    const fname = try repeat(alloc, "f", 200);
    defer alloc.free(fname);
    const sql = try std.fmt.allocPrint(alloc, "SELECT {s}(a) FROM t", .{fname});
    defer alloc.free(sql);
    var report = try schema.check(alloc, &s, sql, .{});
    defer report.deinit();
    // Unknown function: a verdict, not a panic.
    try testing.expect(report.status == .failed);
    try testing.expectEqual(schema.DiagnosticKind.unknown_function, report.diagnostics[0].kind);
}

test "regression 117: 600-char column name folds consistently" {
    const alloc = testing.allocator;
    const col = try repeat(alloc, "Ab", 300);
    defer alloc.free(col);
    const ddl = try std.fmt.allocPrint(alloc, "CREATE TABLE t (\"{s}\" INT);", .{col});
    defer alloc.free(ddl);
    var s = try schema.fromDdl(alloc, ddl, schema.sqlite);
    defer s.deinit();
    const sql = try std.fmt.allocPrint(alloc, "SELECT \"{s}\" FROM t", .{col});
    defer alloc.free(sql);
    var report = try schema.check(alloc, &s, sql, .{});
    defer report.deinit();
    try testing.expect(report.status == .ok);
    // Builder path: the same long name modeled
    // programmatically must match the checker fold.
    var builder = schema.Builder.init(alloc, schema.sqlite);
    defer builder.deinit();
    try builder.addTable("t", &.{.{ .name = col, .declared = "INT" }});
    var built = try builder.build();
    defer built.deinit();
    var report2 = try schema.check(alloc, &built, sql, .{});
    defer report2.deinit();
    try testing.expect(report2.status == .ok);
}

test "regression 117: resolution log rewrite stays on the log allocator" {
    const alloc = testing.allocator;
    var s = try schema.fromDdl(alloc, "CREATE TABLE t (a INT);", schema.sqlite);
    defer s.deinit();
    // A column reference in a DEFAULT expression
    // drives the DDL rewrite that drops the
    // unknown-column diagnostic and its resolution
    // records.
    const sql = "CREATE TABLE u (b INT DEFAULT (a + 1))";
    var parsed = try sqlforge.parse(alloc, sql, .sqlite);
    defer parsed.deinit();
    var log: sqlforge.mem.SmallVector(schema.Resolution, 8) = .{};
    defer log.deinit(alloc);
    var report = try schema.checkStatementWithResolutions(alloc, &s, &parsed.interner, sql, &parsed.statements[0], .{}, &log);
    defer report.deinit();
    try testing.expect(report.status == .failed);
}
