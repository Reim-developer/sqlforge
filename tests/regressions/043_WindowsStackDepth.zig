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
// First fix: query nesting got its own budget
// (max_query_depth 64, two units per subquery level)
// sized for the smallest common thread stack. That
// budget rejected input SQLite accepts, so the
// query-depth heap round replaced it: query parsing
// runs on an explicit frame stack (inline buffer,
// arena spill), and nesting is bounded by SQLite's
// documented limits. Deep nesting now parses.
// Teeth: on master 496e99a this input returns
// too_deep; with the frame machine it parses.

const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

test "regression 043: deep subquery nesting parses" {
    const allocator = testing.allocator;
    var source: std.ArrayList(u8) = .empty;
    defer source.deinit(allocator);
    for (0..500) |_| try source.appendSlice(allocator, "SELECT * FROM (");
    try source.appendSlice(allocator, "SELECT 1");
    for (0..500) |_| try source.append(allocator, ')');
    var parsed = try sqlforge.parse(allocator, source.items, .sqlite);
    defer parsed.deinit();
    try testing.expectEqual(@as(usize, 1), parsed.statements.len);
}
