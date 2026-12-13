//! Regression 190: whole-row select item did not
//! round-trip.
//!
//! Bug: (new.*) in a select or RETURNING list is a
//! whole-row expression item, distinct from the
//! new.* qualified-star expansion item. The printer
//! emitted the bare form, which re-parsed as the
//! expansion item, so print/reparse changed the
//! AST. Found by the PostgreSQL mutation fuzzer
//! (seed 0x7067, shard 0, index 9054).
//! Failing behavior: DELETE FROM foo WHERE f1 = 4
//! RETURNING old.*, (new.*), * did not round-trip.
//! Fix: a whole-row expression item with no alias
//! prints parenthesized; with an alias the bare
//! form re-parses as the expression, as before.

const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

fn roundTrip(sql: []const u8) !void {
    var parsed = try sqlforge.parse(testing.allocator, sql, .postgres);
    defer parsed.deinit();
    const printed = try parsed.printStatementsAlloc(testing.allocator);
    defer testing.allocator.free(printed);
    var reparsed = try sqlforge.parse(testing.allocator, printed, .postgres);
    defer reparsed.deinit();
    try testing.expect(parsed.eqlStatement(
        &parsed.statements[0],
        &reparsed,
        &reparsed.statements[0],
    ));
    const reprinted = try reparsed.printStatementsAlloc(testing.allocator);
    defer testing.allocator.free(reprinted);
    try testing.expectEqualStrings(printed, reprinted);
}

test "whole-row and expansion items round-trip" {
    try roundTrip(
        "DELETE FROM foo WHERE f1 = 4 RETURNING old.*, (new.*), *",
    );
    try roundTrip("SELECT (t.*) FROM t");
    try roundTrip("SELECT t.* FROM t");
    try roundTrip("SELECT (t.*) AS whole_row FROM t");
    try roundTrip("SELECT t.* AS whole_row FROM t");
}
