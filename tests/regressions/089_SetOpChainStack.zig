// Regression 089: schema checking a long
// set-operation chain overflowed the stack (found by
// the utils hostile tests, same class as 088).
//
// Bug: `checkQueryBody` recursed on the left arm of
// every set operation, and `checkQueryBodyFirstBranch`
// recursed likewise. Set-operation chains build
// left-deep trees of unbounded length, so checking a
// statement with a few thousand UNION arms segfaulted
// the checker.
//
// Fix: both functions walk the set-operation spine
// iteratively. `checkQueryBody` folds arms
// innermost-first with the same diagnostic order as
// the recursive formulation; the first-branch walk is
// a plain loop to the leftmost arm.
const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

test "regression 089: checker survives a 50000-arm UNION chain" {
    const alloc = testing.allocator;
    var s = try sqlforge.schema.fromDdl(alloc,
        \\CREATE TABLE people (id INTEGER PRIMARY KEY, name TEXT);
    , sqlforge.schema.sqlite);
    defer s.deinit();

    // SQLite bounds a compound at 500 arms
    // (SQLITE_MAX_COMPOUND_SELECT): the longest
    // accepted chain checks cleanly, and a
    // 50,000-arm chain fails at the bound without
    // overflowing the stack.
    {
        var buf: std.ArrayList(u8) = .empty;
        defer buf.deinit(alloc);
        try buf.appendSlice(alloc, "SELECT id FROM people");
        for (0..499) |_| try buf.appendSlice(alloc, " UNION ALL SELECT id FROM people");

        var report = try sqlforge.schema.check(alloc, &s, buf.items, .{});
        defer report.deinit();
        try testing.expectEqual(sqlforge.schema.Status.ok, report.status);
        try testing.expectEqual(@as(usize, 1), report.result_columns.len);
    }
    {
        var buf: std.ArrayList(u8) = .empty;
        defer buf.deinit(alloc);
        try buf.appendSlice(alloc, "SELECT id FROM people");
        for (0..50_000) |_| try buf.appendSlice(alloc, " UNION ALL SELECT id FROM people");

        var report = try sqlforge.schema.check(alloc, &s, buf.items, .{});
        defer report.deinit();
        try testing.expectEqual(sqlforge.schema.Status.failed, report.status);
    }
}
