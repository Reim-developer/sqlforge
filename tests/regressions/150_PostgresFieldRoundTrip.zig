//! Regression 150: parenthesized composite field
//! access did not round-trip.
//!
//! Bug: (t).f parsed as field access on the
//! composite value t, but printed as t.f, which
//! reparses as a qualified column reference, so
//! the printed form was a different AST.
//! Failing behavior: SELECT (value).if2[1] FROM t
//! and DELETE FROM foo RETURNING (old).f4, the
//! PostgreSQL 19.0 regression forms, reported a
//! round-trip AST mismatch.
//! Fix: the printer parenthesizes every field
//! base, so (t).f prints as (t).f.

const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

fn roundTrips(sql: []const u8) !void {
    var parsed = try sqlforge.parse(testing.allocator, sql, .postgres);
    defer parsed.deinit();
    const printed = try parsed.printStatementsAlloc(testing.allocator);
    defer testing.allocator.free(printed);
    var reparsed = try sqlforge.parse(testing.allocator, printed, .postgres);
    defer reparsed.deinit();
    try testing.expectEqual(parsed.statements.len, reparsed.statements.len);
    for (parsed.statements, reparsed.statements) |*a, *b| {
        try testing.expect(parsed.eqlStatement(a, &reparsed, b));
    }
}

test "150: composite field access round-trips" {
    try roundTrips("SELECT (t).f FROM t;");
    try roundTrips("SELECT (value).if2[1] FROM t;");
    try roundTrips("DELETE FROM foo WHERE f1 = 6 RETURNING old, (old).f4, (old).*, new, (new).f4, (new).*;");
    try roundTrips("CREATE DOMAIN d AS t CHECK ((value).if2[1] IS NOT NULL);");
}
