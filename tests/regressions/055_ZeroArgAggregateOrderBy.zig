// Regression 055: an aggregate ORDER BY with no
// arguments was rejected.
//
// Bug: the function-call parser tried to parse an
// argument list before checking for ORDER BY, so
// count(ORDER BY a) failed.
// Failing behavior: "SELECT count(ORDER BY a) FROM
// t1" rejected; SQLite accepts it (SQLite TCL test
// corpus).
// Fix: ORDER BY is recognized before the argument
// list when no argument precedes it.

const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

test "regression 055: zero-argument aggregate ORDER BY" {
    var parsed = try sqlforge.parseOne(testing.allocator, "SELECT count(ORDER BY a) FROM t1", .sqlite);
    defer parsed.deinit();
    const printed = try parsed.printStatementsAlloc(testing.allocator);
    defer testing.allocator.free(printed);
    var reparsed = try sqlforge.parseOne(testing.allocator, printed, .sqlite);
    defer reparsed.deinit();
}
