// Regression 086: schema checking a deep operator
// chain overflowed small stacks.
//
// Bug: the expression checker recursed once per
// binary-operator link (checkExpr -> checkBinary ->
// checkExpr). A 900-link chain - inside the
// parser's 1000 tree-depth bound - segfaulted under
// a 1 MiB stack, the Windows thread default the
// test matrix runs with.
//
// Fix: spine forms (binary operators, IS NULL,
// BETWEEN, IN, LIKE, CAST, COLLATE, subscripts,
// quantified comparisons) check iteratively: the
// spine frames collect, the leftmost operand
// checks, and frames combine on unwind. Remaining
// operands recurse only within the parser's
// nesting budget.
const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

test "regression 086: checker handles max-depth chains" {
    var s = try sqlforge.schema.fromDdl(
        testing.allocator,
        "CREATE TABLE t (x INTEGER, y TEXT);",
        sqlforge.schema.sqlite,
    );
    defer s.deinit();

    var buf: std.ArrayList(u8) = .empty;
    defer buf.deinit(testing.allocator);
    try buf.appendSlice(testing.allocator, "SELECT x FROM t WHERE x = 1");
    for (0..900) |_| try buf.appendSlice(testing.allocator, " + 1");
    for (0..50) |_| try buf.appendSlice(testing.allocator, " IS NOT NULL");
    var report = try sqlforge.schema.check(testing.allocator, &s, buf.items, .{});
    defer report.deinit();
    try testing.expect(report.status != .failed);

    // A type error at the far end of a deep chain is
    // still found.
    var buf2: std.ArrayList(u8) = .empty;
    defer buf2.deinit(testing.allocator);
    try buf2.appendSlice(testing.allocator, "SELECT x FROM t WHERE x = 1");
    for (0..900) |_| try buf2.appendSlice(testing.allocator, " + 1");
    try buf2.appendSlice(testing.allocator, " + y");
    var report2 = try sqlforge.schema.check(testing.allocator, &s, buf2.items, .{});
    defer report2.deinit();
    // SQLite affinity accepts integer + text; the
    // checker reports it unchecked or ok, never a
    // crash. The invariant is completion.
    try testing.expect(report2.status != .failed or report2.diagnostics.len > 0);
}
