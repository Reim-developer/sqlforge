//! Parse throughput benchmarks (zbench).
//!
//! Workloads parse the test corpora embedded below. After the
//! timed runs, allocation counts for one corpus parse are
//! printed from a counting allocator so the small-buffer
//! optimization effect is measured, not asserted. Results are
//! for local comparison only; see docs/performance.md.

const std = @import("std");
const sqlforge = @import("sqlforge");
const zbench = @import("zbench");

const accept_corpus = @embedFile("accept_corpus");
const tcl_corpus = @embedFile("tcl_corpus");

const typical_query =
    "SELECT u.id, u.name, count(o.id) AS orders, sum(o.total) AS revenue " ++
    "FROM users u LEFT JOIN orders o ON o.user_id = u.id " ++
    "WHERE u.active = 1 AND o.created_at >= '2026-01-01' " ++
    "GROUP BY u.id, u.name HAVING count(o.id) > 2 " ++
    "ORDER BY revenue DESC LIMIT 50";

fn parseAcceptCorpus(allocator: std.mem.Allocator) void {
    var parsed = sqlforge.parse(allocator, accept_corpus, .sqlite) catch @panic("parse failed");
    parsed.deinit();
}

/// The TCL shard carries oracle-agreeing rejections;
/// parse statement by statement and skip failures.
fn parseTclCorpus(allocator: std.mem.Allocator) void {
    var chunks = std.mem.splitSequence(u8, tcl_corpus, "\n--#\n");
    while (chunks.next()) |chunk| {
        var parsed = sqlforge.parse(allocator, chunk, .sqlite) catch continue;
        parsed.deinit();
    }
}

fn parseTypicalQuery(allocator: std.mem.Allocator) void {
    var parsed = sqlforge.parse(allocator, typical_query, .sqlite) catch @panic("parse failed");
    parsed.deinit();
}

fn roundTripAcceptCorpus(allocator: std.mem.Allocator) void {
    var parsed = sqlforge.parse(allocator, accept_corpus, .sqlite) catch @panic("parse failed");
    defer parsed.deinit();
    const printed = parsed.printStatementsAlloc(allocator) catch @panic("oom");
    defer allocator.free(printed);
    var reparsed = sqlforge.parse(allocator, printed, .sqlite) catch @panic("reparse failed");
    reparsed.deinit();
}

/// Allocator wrapper counting allocation calls and bytes.
const CountingAllocator = struct {
    child: std.mem.Allocator,
    alloc_calls: usize = 0,
    alloc_bytes: usize = 0,

    fn allocator(self: *CountingAllocator) std.mem.Allocator {
        return .{ .ptr = self, .vtable = &vtable };
    }

    const vtable: std.mem.Allocator.VTable = .{
        .alloc = alloc,
        .resize = resize,
        .remap = remap,
        .free = free,
    };

    fn alloc(ctx: *anyopaque, len: usize, alignment: std.mem.Alignment, ra: usize) ?[*]u8 {
        const self: *CountingAllocator = @ptrCast(@alignCast(ctx));
        self.alloc_calls += 1;
        self.alloc_bytes += len;
        return self.child.rawAlloc(len, alignment, ra);
    }

    fn resize(ctx: *anyopaque, buf: []u8, alignment: std.mem.Alignment, new_len: usize, ra: usize) bool {
        const self: *CountingAllocator = @ptrCast(@alignCast(ctx));
        return self.child.rawResize(buf, alignment, new_len, ra);
    }

    fn remap(ctx: *anyopaque, buf: []u8, alignment: std.mem.Alignment, new_len: usize, ra: usize) ?[*]u8 {
        const self: *CountingAllocator = @ptrCast(@alignCast(ctx));
        return self.child.rawRemap(buf, alignment, new_len, ra);
    }

    fn free(ctx: *anyopaque, buf: []u8, alignment: std.mem.Alignment, ra: usize) void {
        const self: *CountingAllocator = @ptrCast(@alignCast(ctx));
        self.child.rawFree(buf, alignment, ra);
    }
};

fn reportAllocations(io: std.Io, child: std.mem.Allocator, label: []const u8, source: []const u8) !void {
    var counting: CountingAllocator = .{ .child = child };
    var parsed = try sqlforge.parse(counting.allocator(), source, .sqlite);
    const statements = parsed.statements.len;
    parsed.deinit();
    var out_buf: [1024]u8 = undefined;
    var out = std.Io.File.stdout().writer(io, &out_buf);
    try out.interface.print(
        "allocations [{s}]: {d} statements, {d} alloc calls, {d} bytes, {d:.1} calls/statement\n",
        .{
            label,
            statements,
            counting.alloc_calls,
            counting.alloc_bytes,
            @as(f64, @floatFromInt(counting.alloc_calls)) /
                @as(f64, @floatFromInt(@max(statements, 1))),
        },
    );
    try out.interface.flush();
}

pub fn main(init: std.process.Init) !void {
    var bench = zbench.Benchmark.init(init.gpa, .{});
    defer bench.deinit();

    try bench.add("parse accept corpus", parseAcceptCorpus, .{});
    try bench.add("parse tcl corpus", parseTclCorpus, .{});
    try bench.add("parse typical query", parseTypicalQuery, .{});
    try bench.add("round-trip accept corpus", roundTripAcceptCorpus, .{});
    try bench.run(init.io, std.Io.File.stdout());

    try reportAllocations(init.io, init.gpa, "accept corpus", accept_corpus);
    try reportAllocations(init.io, init.gpa, "typical query", typical_query);
}
