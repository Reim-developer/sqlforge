// Regression 112: query nesting beyond 32 levels
// was rejected, and deep query trees overflowed
// small stacks.
//
// Bug: the parser carried a query-nesting budget
// (64 depth units, 32 nested subqueries) sized from
// stack arithmetic after a Windows 1 MiB stack
// incident. SQLite has no such bound: its limits
// are expression height 1000 (with subquery height
// accounting) and 500 compound arms, so input with
// 33 or more nested subqueries is valid SQLite
// that sqlforge rejected. The printer, checker,
// AST equality, and utils walks also recursed per
// nesting level, so raising the budget alone would
// have traded rejection for a stack overflow.
//
// Fix: query parsing, printing, checking, and AST
// comparison run on explicit heap frame stacks
// (inline buffers for ordinary depth, arena chunks
// beyond), making call-stack use constant in
// nesting depth. Budgets now mirror SQLite's
// documented bounds. Teeth: on master 496e99a the
// 100-level statement below fails to parse.
const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

const Ctx = struct {
    sql: []const u8,
    err: ?anyerror = null,
    column_refs: usize = 0,
    table_refs: usize = 0,
};

fn runPipeline(ctx: *Ctx) void {
    const alloc = std.heap.page_allocator;
    runPipelineInner(alloc, ctx) catch |err| {
        ctx.err = err;
    };
}

fn runPipelineInner(alloc: std.mem.Allocator, ctx: *Ctx) !void {
    var parsed = try sqlforge.parse(alloc, ctx.sql, .sqlite);
    defer parsed.deinit();
    if (parsed.statements.len != 1) return error.BadStatementCount;

    const printed = try parsed.printStatementsAlloc(alloc);
    defer alloc.free(printed);
    var reparsed = try sqlforge.parse(alloc, printed, .sqlite);
    defer reparsed.deinit();
    const reprinted = try reparsed.printStatementsAlloc(alloc);
    defer alloc.free(reprinted);
    if (!std.mem.eql(u8, printed, reprinted)) return error.RoundtripMismatch;

    var s = try sqlforge.schema.fromDdl(alloc, "CREATE TABLE t (a INTEGER);", sqlforge.schema.sqlite);
    defer s.deinit();
    var report = try sqlforge.schema.check(alloc, &s, ctx.sql, .{});
    defer report.deinit();
    if (report.status == .failed) return error.CheckFailed;

    var analysis = try sqlforge.utils.analyze(
        alloc,
        &s,
        &parsed.interner,
        ctx.sql,
        &parsed.statements[0],
        .{},
    );
    defer analysis.deinit();
    if (analysis.report.status == .failed) return error.AnalyzeFailed;
    for (analysis.refs) |ref| {
        switch (ref.role) {
            .column_reference => ctx.column_refs += 1,
            .table_reference => ctx.table_refs += 1,
            else => {},
        }
    }
}

fn fromNest(alloc: std.mem.Allocator, levels: usize) ![]u8 {
    var sql = try alloc.dupe(u8, "SELECT a FROM t");
    for (0..levels) |_| {
        const next = try std.fmt.allocPrint(alloc, "SELECT a FROM ({s}) AS x", .{sql});
        alloc.free(sql);
        sql = next;
    }
    return sql;
}

test "regression 112: 100-level subquery nesting on a 1 MiB stack" {
    const sql = try fromNest(testing.allocator, 100);
    defer testing.allocator.free(sql);

    var ctx: Ctx = .{ .sql = sql };
    const thread = try std.Thread.spawn(.{ .stack_size = 1 << 20 }, runPipeline, .{&ctx});
    thread.join();
    if (ctx.err) |err| return err;
    // One column reference per nesting level plus
    // the innermost table scan.
    try testing.expectEqual(@as(usize, 101), ctx.column_refs);
    try testing.expect(ctx.table_refs >= 1);
}

test "regression 112: 500-level subquery nesting on a 1 MiB stack" {
    const sql = try fromNest(testing.allocator, 500);
    defer testing.allocator.free(sql);

    var ctx: Ctx = .{ .sql = sql };
    const thread = try std.Thread.spawn(.{ .stack_size = 1 << 20 }, runPipeline, .{&ctx});
    thread.join();
    if (ctx.err) |err| return err;
    try testing.expectEqual(@as(usize, 501), ctx.column_refs);
}
