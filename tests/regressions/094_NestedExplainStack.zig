// Regression 094: a long EXPLAIN chain overflowed
// the stack instead of returning a parse error
// (found by the utils hostile tests on Windows,
// 1 MiB thread stack).
//
// Bug: parseExplain parsed the inner statement
// first and rejected a nested EXPLAIN only after
// it returned. Statement recursion carries no depth
// budget and each level holds fat by-value frames,
// so 200 EXPLAINs segfaulted the parser (even on an
// 8 MiB stack) before the rejection could unwind.
//
// Fix: parseExplain rejects an EXPLAIN keyword in
// inner-statement position before recursing, with
// the same diagnostic. A chain of any length now
// fails at depth two.
const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

test "regression 094: long EXPLAIN chain rejects without deep recursion" {
    const alloc = testing.allocator;
    var buf: std.ArrayList(u8) = .empty;
    defer buf.deinit(alloc);
    for (0..200) |_| try buf.appendSlice(alloc, "EXPLAIN ");
    try buf.appendSlice(alloc, "SELECT id FROM people");
    try testing.expectError(
        error.ParseError,
        sqlforge.parse(alloc, buf.items, .sqlite),
    );
}

test "regression 094: nested EXPLAIN forms still reject, single EXPLAIN parses" {
    const alloc = testing.allocator;
    try testing.expectError(
        error.ParseError,
        sqlforge.parseOne(alloc, "EXPLAIN QUERY PLAN EXPLAIN SELECT 1", .sqlite),
    );
    var parsed = try sqlforge.parseOne(alloc, "EXPLAIN QUERY PLAN SELECT 1", .sqlite);
    defer parsed.deinit();
}
