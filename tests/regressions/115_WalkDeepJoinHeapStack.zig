// Regression 115: walking a deep join spine must
// not depend on a fixed frame array or the call
// stack.
//
// Bug: walkCtx kept frames in a fixed [2048]Frame
// array with an [8][1024] spine-pointer pool. A
// join spine deeper than the pool fell back to
// generic descent, whose frames overflowed the
// array and recursed through sub-walkers, each
// allocating another fixed array on the call
// stack; under a 1 MiB stack (the bounds suite's
// ulimit -s 1024) a 100k-deep cross join walked
// through utils.allNames segfaulted.
//
// Fix: frames live in heap chunks allocated on
// demand and spine buffers grow to the spine's
// full length, so walk depth is heap-bounded and
// call-stack use is constant. Teeth: against the
// fixed-array walker this test crashes the bounds
// suite with a stack overflow; it passes on the
// heap-chunk walker.
const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

test "regression 115: allNames over 100k cross joins" {
    const alloc = testing.allocator;
    var sql: std.ArrayList(u8) = .empty;
    defer sql.deinit(alloc);
    try sql.appendSlice(alloc, "SELECT * FROM t0");
    for (1..100_000) |i| {
        try sql.print(alloc, " CROSS JOIN t{d}", .{i});
    }
    var parsed = try sqlforge.parse(alloc, sql.items, .sqlite);
    defer parsed.deinit();
    const refs = try sqlforge.utils.allNames(alloc, &parsed.statements[0]);
    defer alloc.free(refs);
    try testing.expectEqual(@as(usize, 100_000), refs.len);
}
