// Regression 043: subquery nesting overflowed small stacks.
//
// Bug: max_depth 256 let roughly 128 nested subqueries
// recurse through about nine parser frames each; on
// Windows (1 MiB thread stack) the hostile deep-nesting
// test crashed with a stack overflow before the depth
// limit fired, while Linux (8 MiB) passed.
// Failing behavior: 500 nested "SELECT * FROM (" levels
// abort the process on Windows instead of returning
// too_deep (PR #6 CI, windows-latest).
// Fix: query nesting gets its own budget
// (max_query_depth 64, two units per subquery level)
// sized for the smallest common thread stack, while
// the expression budget stays at 256 for deep real
// expressions. Teeth verified under a 1 MiB stack
// limit: the reverted budget aborts, the fix returns
// too_deep.

const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

test "regression 043: deep subquery nesting returns too_deep" {
    const allocator = testing.allocator;
    var source: std.ArrayList(u8) = .empty;
    defer source.deinit(allocator);
    for (0..500) |_| try source.appendSlice(allocator, "SELECT * FROM (");
    try source.appendSlice(allocator, "SELECT 1");
    for (0..500) |_| try source.append(allocator, ')');
    var diag: sqlforge.Diagnostic = undefined;
    try testing.expectError(
        error.ParseError,
        sqlforge.parseWithDiagnostic(allocator, source.items, .unified, &diag),
    );
    try testing.expectEqual(sqlforge.errors.Kind.too_deep, diag.kind);
}
