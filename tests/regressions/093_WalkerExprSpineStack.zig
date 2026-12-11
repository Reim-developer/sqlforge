// Regression 093: identifier extraction over a
// 999-link operator chain overflowed the stack on
// Windows (PR #12 CI, 1 MiB thread stack).
//
// Bug: the reflective walker recursed through four
// generic frames per expression level (Expr, Kind,
// variant struct, pointer), each frame several KiB
// in Debug builds. Expression trees may legitimately
// reach the parser's depth bound of 1000 through
// iteratively built spine forms, so walking a
// 999-link chain segfaulted instead of returning
// occurrences. The same recursion overflowed on
// nested subqueries (about 96 KiB of stack per
// query level).
//
// Fix: the walker core is a resumable-frame
// trampoline: one small frame per ancestor value in
// a fixed array, call-stack use constant. Spine
// shapes (expression, join, set-operation) iterate
// through chunk buffers: heads outermost to
// innermost, the innermost subtree, tails innermost
// to outermost, preserving exact reflective
// pre-order and skip semantics.
const std = @import("std");
const sqlforge = @import("sqlforge");
const utils = sqlforge.utils;
const testing = std.testing;

test "regression 093: utils survives a 999-link operator chain" {
    const alloc = testing.allocator;
    var s = try sqlforge.schema.fromDdl(alloc,
        \\CREATE TABLE people (id INTEGER PRIMARY KEY, age INTEGER);
    , sqlforge.schema.sqlite);
    defer s.deinit();

    var buf: std.ArrayList(u8) = .empty;
    defer buf.deinit(alloc);
    try buf.appendSlice(alloc, "SELECT age");
    for (0..998) |_| try buf.appendSlice(alloc, " + age");
    try buf.appendSlice(alloc, " FROM people");

    var parsed = try sqlforge.parse(alloc, buf.items, .sqlite);
    defer parsed.deinit();
    var analysis = try utils.analyze(alloc, &s, &parsed.interner, buf.items, &parsed.statements[0], .{});
    defer analysis.deinit();

    var columns: usize = 0;
    for (analysis.refs) |ref| {
        if (ref.role == .column_reference) {
            columns += 1;
            try testing.expectEqual(utils.State.resolved, ref.state);
        }
    }
    try testing.expectEqual(@as(usize, 999), columns);
}

test "regression 093: utils survives a mixed collate/binary spine" {
    const alloc = testing.allocator;
    var s = try sqlforge.schema.fromDdl(alloc,
        \\CREATE TABLE people (id INTEGER PRIMARY KEY, name TEXT);
    , sqlforge.schema.sqlite);
    defer s.deinit();

    // Each operand adds a collate level over the
    // binary spine: depth accumulates through two
    // spine forms at once.
    var buf: std.ArrayList(u8) = .empty;
    defer buf.deinit(alloc);
    try buf.appendSlice(alloc, "SELECT name COLLATE nocase");
    for (0..600) |_| try buf.appendSlice(alloc, " + name COLLATE nocase");
    try buf.appendSlice(alloc, " FROM people");

    var parsed = try sqlforge.parse(alloc, buf.items, .sqlite);
    defer parsed.deinit();
    const refs = try utils.allNames(alloc, &parsed.statements[0]);
    defer alloc.free(refs);

    var columns: usize = 0;
    var collations: usize = 0;
    for (refs) |ref| {
        switch (ref.role) {
            .column_reference => columns += 1,
            .collation_reference => collations += 1,
            else => {},
        }
    }
    try testing.expectEqual(@as(usize, 601), columns);
    try testing.expectEqual(@as(usize, 601), collations);
}
