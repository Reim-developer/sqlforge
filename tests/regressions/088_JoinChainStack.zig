// Regression 088: schema checking a long join chain
// overflowed the stack (found by the utils hostile
// tests).
//
// Bug: `addTableExpr` recursed on the left operand of
// every join. Join chains build left-deep trees of
// unbounded length (the parser loops), so checking a
// statement with a few thousand joins segfaulted the
// checker instead of returning a report.
//
// Fix: `addTableExpr` walks the join spine
// iteratively: the leftmost operand binds first, then
// each join from innermost to outermost binds its
// right operand and applies nullable marking and
// constraint checks over the bindings in scope, in
// the same order as the recursive formulation.
const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

test "regression 088: checker survives a 5000-join chain" {
    const alloc = testing.allocator;
    var s = try sqlforge.schema.fromDdl(alloc,
        \\CREATE TABLE people (id INTEGER PRIMARY KEY, name TEXT);
        \\CREATE TABLE posts (id INTEGER PRIMARY KEY, author_id INTEGER);
    , sqlforge.schema.sqlite);
    defer s.deinit();

    var buf: std.ArrayList(u8) = .empty;
    defer buf.deinit(alloc);
    // Distinct aliases: unaliased repeats would be
    // ambiguous under SQLite prepare, which is a
    // verdict question, not the stack question this
    // regression pins.
    try buf.appendSlice(alloc, "SELECT people.id FROM people");
    for (0..5_000) |i| try buf.print(alloc, " JOIN posts AS p{d} ON p{d}.author_id = people.id", .{ i, i });

    var report = try sqlforge.schema.check(alloc, &s, buf.items, .{});
    defer report.deinit();
    try testing.expectEqual(sqlforge.schema.Status.ok, report.status);
}
