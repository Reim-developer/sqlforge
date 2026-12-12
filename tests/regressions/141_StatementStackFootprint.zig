//! Regression 141: Statement stack footprint.
//!
//! Bug: `Statement.Kind.create_table` carried the
//! `CreateTable` payload inline. That payload is
//! 9,704 bytes (eight inline column definitions at
//! 832 bytes each, two inline table constraints),
//! so `Statement` was 9,720 bytes and every
//! `Error!Statement` return in the parser call
//! chain copied it through a stack temporary. In
//! Debug builds the chain from `schema.fromDdl`
//! through `parseCreateTable` overflowed a 1 MiB
//! thread stack on macOS arm64 (bus error in the
//! qualified-name copy, before any nesting was
//! involved), failing regression 112 there while
//! x86_64 Linux and Windows fit.
//!
//! Fix: the payload is boxed (`*CreateTable`),
//! matching the other large statement forms, and
//! `parseCreateTable` appends columns, constraints,
//! and LIKE sources directly into the payload
//! instead of duplicating their inline vectors as
//! locals. Teeth: the size bound below fails on
//! the unfixed tree (9,720 > 4,096), and the
//! 1 MiB-stack pipeline bus-errors on macOS arm64.
const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

test "141: Statement stays small enough for parser stack chains" {
    // Statement values travel by copy through the
    // parser, printer, and checker call chains; a
    // payload an order of magnitude larger than the
    // other forms must be boxed, not inline.
    try testing.expect(@sizeOf(sqlforge.ast.Statement) <= 4096);
}

const Ctx = struct {
    err: ?anyerror = null,
};

fn runDdl(ctx: *Ctx) void {
    const alloc = std.heap.page_allocator;
    runDdlInner(alloc) catch |err| {
        ctx.err = err;
    };
}

fn runDdlInner(alloc: std.mem.Allocator) !void {
    var s = try sqlforge.schema.fromDdl(
        alloc,
        "CREATE TABLE t (a INTEGER, b TEXT, c REAL, d BLOB, " ++
            "e INTEGER, f TEXT, g REAL, h BLOB, CHECK (a > 0));",
        sqlforge.schema.sqlite,
    );
    defer s.deinit();
    var report = try sqlforge.schema.check(alloc, &s, "SELECT a, b FROM t WHERE a > 1", .{});
    defer report.deinit();
    if (report.status == .failed) return error.CheckFailed;
}

test "141: CREATE TABLE pipeline on a 1 MiB stack" {
    var ctx: Ctx = .{};
    const thread = try std.Thread.spawn(.{ .stack_size = 1 << 20 }, runDdl, .{&ctx});
    thread.join();
    if (ctx.err) |err| return err;
}

const TwoTables = sqlforge.schema.comptimeSchema(
    "CREATE TABLE alpha (ax INTEGER PRIMARY KEY, ay TEXT);" ++
        "CREATE TABLE beta (bx INTEGER PRIMARY KEY, by TEXT);",
);

test "141: comptime schema with two CREATE TABLE statements" {
    const verdicts = comptime blk: {
        @setEvalBranchQuota(10_000_000);
        const a_ok = TwoTables.tryCheck("SELECT ax, ay FROM alpha WHERE ax > 1");
        const b_ok = TwoTables.tryCheck("SELECT bx, by FROM beta WHERE bx > 1");
        const cross = TwoTables.tryCheck("SELECT bx FROM alpha");
        break :blk .{
            .a = a_ok.diagnostics.len,
            .b = b_ok.diagnostics.len,
            .cross = cross.diagnostics.len,
        };
    };
    try testing.expectEqual(@as(usize, 0), verdicts.a);
    try testing.expectEqual(@as(usize, 0), verdicts.b);
    try testing.expect(verdicts.cross > 0);
}
