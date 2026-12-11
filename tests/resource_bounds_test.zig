//! Resource-bounds suite: hostile-scale inputs must
//! complete within deterministic work budgets. All
//! bounds are allocation counts, allocated bytes, or
//! output sizes measured through a counting
//! allocator - never wall-clock time. Scaling
//! assertions compare two input sizes: linear work
//! grows with the input ratio, quadratic work grows
//! with its square, and the bounds sit between.

const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

/// An allocator wrapper counting calls and bytes.
/// Wraps the test allocator so leaks still fail.
const Counting = struct {
    inner: std.mem.Allocator,
    calls: usize = 0,
    bytes: usize = 0,

    fn allocator(self: *Counting) std.mem.Allocator {
        return .{ .ptr = self, .vtable = &.{
            .alloc = alloc,
            .resize = resize,
            .remap = remap,
            .free = free,
        } };
    }

    fn alloc(ctx: *anyopaque, len: usize, alignment: std.mem.Alignment, ret_addr: usize) ?[*]u8 {
        const self: *Counting = @ptrCast(@alignCast(ctx));
        const result = self.inner.rawAlloc(len, alignment, ret_addr);
        if (result != null) {
            self.calls += 1;
            self.bytes += len;
        }
        return result;
    }

    fn resize(ctx: *anyopaque, memory: []u8, alignment: std.mem.Alignment, new_len: usize, ret_addr: usize) bool {
        const self: *Counting = @ptrCast(@alignCast(ctx));
        const ok = self.inner.rawResize(memory, alignment, new_len, ret_addr);
        if (ok and new_len > memory.len) self.bytes += new_len - memory.len;
        return ok;
    }

    fn remap(ctx: *anyopaque, memory: []u8, alignment: std.mem.Alignment, new_len: usize, ret_addr: usize) ?[*]u8 {
        const self: *Counting = @ptrCast(@alignCast(ctx));
        const result = self.inner.rawRemap(memory, alignment, new_len, ret_addr);
        if (result != null) {
            self.calls += 1;
            if (new_len > memory.len) self.bytes += new_len - memory.len;
        }
        return result;
    }

    fn free(ctx: *anyopaque, memory: []u8, alignment: std.mem.Alignment, ret_addr: usize) void {
        const self: *Counting = @ptrCast(@alignCast(ctx));
        self.inner.rawFree(memory, alignment, ret_addr);
    }
};

/// A statement of roughly `target` bytes: a SELECT
/// with a long comma list of literals.
fn bigStatement(target: usize) ![]u8 {
    var buf: std.ArrayList(u8) = .empty;
    errdefer buf.deinit(testing.allocator);
    try buf.appendSlice(testing.allocator, "SELECT ");
    while (buf.items.len < target) {
        try buf.appendSlice(testing.allocator, "12345, ");
    }
    try buf.appendSlice(testing.allocator, "1");
    return buf.toOwnedSlice(testing.allocator);
}

test "bounds: 10MB statement parses with linear allocation" {
    const small = try bigStatement(1_000_000);
    defer testing.allocator.free(small);
    const big = try bigStatement(10_000_000);
    defer testing.allocator.free(big);

    var count_small: Counting = .{ .inner = testing.allocator };
    var parsed_small = try sqlforge.parse(count_small.allocator(), small, .sqlite);
    parsed_small.deinit();

    var count_big: Counting = .{ .inner = testing.allocator };
    var parsed_big = try sqlforge.parse(count_big.allocator(), big, .sqlite);
    parsed_big.deinit();

    // Ten times the input: allocation bytes must stay
    // well under the quadratic ratio (100x). Arena
    // growth makes the linear ratio approximate, so
    // the bound is 20x.
    try testing.expect(count_big.bytes <= count_small.bytes * 20);
    try testing.expect(count_big.calls <= count_small.calls * 20);
    // Allocation calls stay in the dozens: the arena
    // absorbs per-node allocation, so call count must
    // not grow with statement size.
    try testing.expect(count_big.calls <= 100);
}

test "bounds: max-depth tree prints within output budget" {
    var buf: std.ArrayList(u8) = .empty;
    defer buf.deinit(testing.allocator);
    try buf.appendSlice(testing.allocator, "SELECT 1");
    for (0..999) |_| try buf.appendSlice(testing.allocator, " + 1");
    const sql = buf.items;

    var counting: Counting = .{ .inner = testing.allocator };
    var parsed = try sqlforge.parse(counting.allocator(), sql, .sqlite);
    defer parsed.deinit();
    const printed = try parsed.printStatementsAlloc(counting.allocator());
    defer counting.allocator().free(printed);
    // Canonical printing of a 999-link chain stays
    // within a small factor of the source size.
    try testing.expect(printed.len <= sql.len * 2);
    try testing.expect(counting.calls <= 100);
}

fn bigSchema(tables: usize, columns: usize) ![]u8 {
    var buf: std.ArrayList(u8) = .empty;
    errdefer buf.deinit(testing.allocator);
    for (0..tables) |t| {
        try buf.print(testing.allocator, "CREATE TABLE t{d} (", .{t});
        for (0..columns) |c| {
            if (c > 0) try buf.appendSlice(testing.allocator, ", ");
            try buf.print(testing.allocator, "c{d} INTEGER", .{c});
        }
        try buf.appendSlice(testing.allocator, ");\n");
    }
    return buf.toOwnedSlice(testing.allocator);
}

test "bounds: schema derivation and checking scale linearly" {
    const ddl_small = try bigSchema(250, 20);
    defer testing.allocator.free(ddl_small);
    const ddl_big = try bigSchema(2000, 20);
    defer testing.allocator.free(ddl_big);

    var count_small: Counting = .{ .inner = testing.allocator };
    var s_small = try sqlforge.schema.fromDdl(count_small.allocator(), ddl_small, sqlforge.schema.sqlite);
    s_small.deinit();

    var count_big: Counting = .{ .inner = testing.allocator };
    var s_big = try sqlforge.schema.fromDdl(count_big.allocator(), ddl_big, sqlforge.schema.sqlite);
    defer s_big.deinit();

    // Eight times the tables: derivation bytes must
    // stay well under the quadratic ratio (64x).
    try testing.expect(count_big.bytes <= count_small.bytes * 16);

    // Checking a query against the last table of the
    // large schema: name resolution must not scan
    // quadratically. Compare against the small
    // schema's last table.
    var s_small2 = try sqlforge.schema.fromDdl(testing.allocator, ddl_small, sqlforge.schema.sqlite);
    defer s_small2.deinit();
    var check_small: Counting = .{ .inner = testing.allocator };
    var report_small = try sqlforge.schema.check(check_small.allocator(), &s_small2, "SELECT c19 FROM t249 WHERE c0 > 1", .{});
    report_small.deinit();

    var check_big: Counting = .{ .inner = testing.allocator };
    var report_big = try sqlforge.schema.check(check_big.allocator(), &s_big, "SELECT c19 FROM t1999 WHERE c0 > 1", .{});
    report_big.deinit();

    try testing.expect(check_big.bytes <= check_small.bytes * 16 + 65536);
}

test "bounds: huge IN-list checking scales linearly" {
    var s = try sqlforge.schema.fromDdl(testing.allocator, "CREATE TABLE t (x INTEGER);", sqlforge.schema.sqlite);
    defer s.deinit();

    const makeQuery = struct {
        fn make(n: usize) ![]u8 {
            var buf: std.ArrayList(u8) = .empty;
            errdefer buf.deinit(testing.allocator);
            try buf.appendSlice(testing.allocator, "SELECT x FROM t WHERE x IN (");
            for (0..n) |i| {
                if (i > 0) try buf.appendSlice(testing.allocator, ", ");
                try buf.appendSlice(testing.allocator, "1");
            }
            try buf.appendSlice(testing.allocator, ")");
            return buf.toOwnedSlice(testing.allocator);
        }
    }.make;

    const q_small = try makeQuery(1_000);
    defer testing.allocator.free(q_small);
    const q_big = try makeQuery(10_000);
    defer testing.allocator.free(q_big);

    var count_small: Counting = .{ .inner = testing.allocator };
    var report_small = try sqlforge.schema.check(count_small.allocator(), &s, q_small, .{});
    report_small.deinit();

    var count_big: Counting = .{ .inner = testing.allocator };
    var report_big = try sqlforge.schema.check(count_big.allocator(), &s, q_big, .{});
    report_big.deinit();

    // Ten times the elements: checking bytes must
    // stay well under the quadratic ratio (100x).
    try testing.expect(count_big.bytes <= count_small.bytes * 20 + 65536);
}

test "bounds: schema checking a max-depth expression" {
    var s = try sqlforge.schema.fromDdl(testing.allocator, "CREATE TABLE t (x INTEGER);", sqlforge.schema.sqlite);
    defer s.deinit();
    var buf: std.ArrayList(u8) = .empty;
    defer buf.deinit(testing.allocator);
    try buf.appendSlice(testing.allocator, "SELECT x FROM t WHERE x = 1");
    for (0..900) |_| try buf.appendSlice(testing.allocator, " + 1");
    var counting: Counting = .{ .inner = testing.allocator };
    var report = try sqlforge.schema.check(counting.allocator(), &s, buf.items, .{});
    defer report.deinit();
    try testing.expect(report.status != .failed);
    try testing.expect(counting.calls <= 1000);
}

test "bounds: many statements in one input" {
    var buf: std.ArrayList(u8) = .empty;
    defer buf.deinit(testing.allocator);
    for (0..20_000) |_| try buf.appendSlice(testing.allocator, "SELECT 1;\n");
    var counting: Counting = .{ .inner = testing.allocator };
    var parsed = try sqlforge.parse(counting.allocator(), buf.items, .sqlite);
    defer parsed.deinit();
    try testing.expectEqual(@as(usize, 20_000), parsed.statements.len);
    try testing.expect(counting.calls <= 100);
}

fn fromNestAlloc(levels: usize) ![]u8 {
    var sql = try testing.allocator.dupe(u8, "SELECT a FROM t");
    for (0..levels) |_| {
        const next = try std.fmt.allocPrint(testing.allocator, "SELECT a FROM ({s}) AS x", .{sql});
        testing.allocator.free(sql);
        sql = next;
    }
    return sql;
}

test "bounds: parse allocation calls do not grow per nesting level" {
    // The parser frame stack has an inline buffer
    // for ordinary nesting and spills into fixed
    // chunks carved from the parse arena. Allocator
    // calls therefore come from arena block growth,
    // not from nesting depth: a 30-level and a
    // 500-level statement cost a handful more calls
    // than a 3-level one, never one per level.
    const sql3 = try fromNestAlloc(3);
    defer testing.allocator.free(sql3);
    const sql30 = try fromNestAlloc(30);
    defer testing.allocator.free(sql30);
    const sql500 = try fromNestAlloc(500);
    defer testing.allocator.free(sql500);

    var c3: Counting = .{ .inner = testing.allocator };
    var p3 = try sqlforge.parse(c3.allocator(), sql3, .sqlite);
    p3.deinit();

    var c30: Counting = .{ .inner = testing.allocator };
    var p30 = try sqlforge.parse(c30.allocator(), sql30, .sqlite);
    p30.deinit();

    var c500: Counting = .{ .inner = testing.allocator };
    var p500 = try sqlforge.parse(c500.allocator(), sql500, .sqlite);
    p500.deinit();

    try testing.expect(c30.calls <= c3.calls + 8);
    try testing.expect(c500.calls <= c3.calls + 32);
}

test "bounds: check allocation calls do not grow per nesting level" {
    var s = try sqlforge.schema.fromDdl(testing.allocator, "CREATE TABLE t (a INTEGER);", sqlforge.schema.sqlite);
    defer s.deinit();

    const sql3 = try fromNestAlloc(3);
    defer testing.allocator.free(sql3);
    const sql100 = try fromNestAlloc(100);
    defer testing.allocator.free(sql100);

    var c3: Counting = .{ .inner = testing.allocator };
    var r3 = try sqlforge.schema.check(c3.allocator(), &s, sql3, .{});
    r3.deinit();

    var c100: Counting = .{ .inner = testing.allocator };
    var r100 = try sqlforge.schema.check(c100.allocator(), &s, sql100, .{});
    r100.deinit();

    try testing.expect(c100.calls <= c3.calls + 32);
}
