const std = @import("std");
const sqlforge = @import("sqlforge");

const Tracking = struct {
    child: std.mem.Allocator,
    live: usize = 0,
    peak: usize = 0,

    fn allocator(self: *Tracking) std.mem.Allocator {
        return .{ .ptr = self, .vtable = &.{
            .alloc = alloc,
            .resize = resize,
            .remap = remap,
            .free = free,
        } };
    }
    fn alloc(ctx: *anyopaque, len: usize, alignment: std.mem.Alignment, ra: usize) ?[*]u8 {
        const self: *Tracking = @ptrCast(@alignCast(ctx));
        const p = self.child.vtable.alloc(self.child.ptr, len, alignment, ra) orelse return null;
        self.live += len;
        if (self.live > self.peak) self.peak = self.live;
        return p;
    }
    fn resize(ctx: *anyopaque, memory: []u8, alignment: std.mem.Alignment, new_len: usize, ra: usize) bool {
        const self: *Tracking = @ptrCast(@alignCast(ctx));
        if (!self.child.vtable.resize(self.child.ptr, memory, alignment, new_len, ra)) return false;
        self.live = self.live - memory.len + new_len;
        return true;
    }
    fn remap(ctx: *anyopaque, memory: []u8, alignment: std.mem.Alignment, new_len: usize, ra: usize) ?[*]u8 {
        const self: *Tracking = @ptrCast(@alignCast(ctx));
        const p = self.child.vtable.remap(self.child.ptr, memory, alignment, new_len, ra) orelse return null;
        self.live = self.live - memory.len + new_len;
        return p;
    }
    fn free(ctx: *anyopaque, memory: []u8, alignment: std.mem.Alignment, ra: usize) void {
        const self: *Tracking = @ptrCast(@alignCast(ctx));
        self.live -= memory.len;
        self.child.vtable.free(self.child.ptr, memory, alignment, ra);
    }
};

fn runOne(allocator: std.mem.Allocator, input: []const u8) void {
    var parsed = sqlforge.parse(allocator, input, .sqlite) catch return;
    defer parsed.deinit();
    const printed = parsed.printStatementsAlloc(allocator) catch return;
    defer allocator.free(printed);
    var reparsed = sqlforge.parse(allocator, printed, .sqlite) catch return;
    defer reparsed.deinit();
    for (parsed.statements, reparsed.statements) |*a, *b| {
        _ = parsed.eqlStatement(a, &reparsed, b);
    }
    const pc = parsed.printStatementsAllocWithComments(allocator) catch return;
    defer allocator.free(pc);
    var rc = sqlforge.parse(allocator, pc, .sqlite) catch return;
    defer rc.deinit();
    for (parsed.statements, rc.statements) |*a, *b| {
        _ = parsed.eqlStatement(a, &rc, b);
    }
}

test "harness sequence retains no memory" {
    var tracking: Tracking = .{ .child = std.heap.page_allocator };
    const allocator = tracking.allocator();
    const inputs = [_][]const u8{
        "SELECT * FROM (SELECT 1+1 AS a FROM t) WHERE a>0",
        "SELECT a, b FROM t JOIN u ON t.id=u.id WHERE a IN (SELECT x FROM v)",
        "WITH c AS (SELECT 1 AS n) SELECT n FROM c UNION ALL SELECT 2",
        "CREATE TABLE t (a INTEGER PRIMARY KEY, b TEXT DEFAULT 'x')",
        "garbage !!! not sql",
        "SELECT -- comment\n 1 /* block */ + 2",
        "SELECT * FROM (SELECT * FROM (SELECT * FROM (SELECT * FROM t)))",
        "SELECT (SELECT (SELECT (SELECT (SELECT 1))))",
    };
    for (inputs) |input| {
        for (0..2000) |_| runOne(allocator, input);
        try std.testing.expectEqual(@as(usize, 0), tracking.live);
    }
    // Mutate seeds byte-wise like libFuzzer does and
    // watch for retention the fixed inputs miss.
    var prng = std.Random.DefaultPrng.init(0x5eed);
    const rand = prng.random();
    var buf: [8192]u8 = undefined;
    for (0..60000) |_| {
        const seed = inputs[rand.uintLessThan(usize, inputs.len)];
        var len = seed.len;
        @memcpy(buf[0..len], seed);
        const mutations = 1 + rand.uintLessThan(usize, 8);
        for (0..mutations) |_| {
            switch (rand.uintLessThan(u8, 4)) {
                0 => if (len > 0) {
                    buf[rand.uintLessThan(usize, len)] = rand.int(u8);
                },
                1 => if (len > 1) {
                    const at = rand.uintLessThan(usize, len);
                    std.mem.copyForwards(u8, buf[at .. len - 1], buf[at + 1 .. len]);
                    len -= 1;
                },
                2 => if (len < buf.len) {
                    const at = rand.uintLessThan(usize, len + 1);
                    std.mem.copyBackwards(u8, buf[at + 1 .. len + 1], buf[at..len]);
                    buf[at] = rand.int(u8);
                    len += 1;
                },
                else => if (len > 0) {
                    const at = rand.uintLessThan(usize, len);
                    buf[at] ^= @as(u8, 1) << @intCast(rand.uintLessThan(u8, 8));
                },
            }
        }
        const before = tracking.live;
        runOne(allocator, buf[0..len]);
        try std.testing.expectEqual(before, tracking.live);
    }
}
