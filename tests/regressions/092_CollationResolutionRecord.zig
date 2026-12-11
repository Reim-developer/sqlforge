// Regression 092: two collation checks recorded no
// resolution (found by the utils agreement property).
//
// Bug: the resolution log had no record for a
// collation checked on the expression-spine path
// (`name COLLATE wibble = 'x'` reaches the frame
// walker, whose collate arm failed the check without
// recording), nor for a column-constraint collation
// in CREATE TABLE. The checker reported the failure
// while the log stayed silent, so resolved extraction
// called the occurrence unchecked.
//
// Fix: both arms record the collation verdict
// (resolved, unresolved, or unchecked) at the
// collation name's span, mirroring the recursive
// expression path.
const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

fn collationState(s: *const sqlforge.schema.Schema, sql: []const u8) !sqlforge.utils.State {
    const alloc = testing.allocator;
    var parsed = try sqlforge.parse(alloc, sql, .sqlite);
    defer parsed.deinit();
    var analysis = try sqlforge.utils.analyze(alloc, s, &parsed.interner, sql, &parsed.statements[0], .{});
    defer analysis.deinit();
    for (analysis.refs) |ref| {
        if (ref.role == .collation_reference) return ref.state;
    }
    return error.TestUnexpectedResult;
}

test "regression 092: collation verdicts are recorded on every path" {
    const alloc = testing.allocator;
    var s = try sqlforge.schema.fromDdl(alloc,
        \\CREATE TABLE people (id INTEGER PRIMARY KEY, name TEXT);
    , sqlforge.schema.sqlite);
    defer s.deinit();

    try testing.expectEqual(
        sqlforge.utils.State.unresolved,
        try collationState(&s, "SELECT name FROM people WHERE name COLLATE wibble = 'x'"),
    );
    try testing.expectEqual(
        sqlforge.utils.State.resolved,
        try collationState(&s, "SELECT name FROM people WHERE name COLLATE nocase = 'x'"),
    );
    try testing.expectEqual(
        sqlforge.utils.State.unresolved,
        try collationState(&s, "CREATE TABLE t (x TEXT COLLATE wibble)"),
    );
    try testing.expectEqual(
        sqlforge.utils.State.resolved,
        try collationState(&s, "CREATE TABLE t (x TEXT COLLATE nocase)"),
    );
}
