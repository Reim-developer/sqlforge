//! Regression 175: PostgreSQL operators containing '?'
//! rejected as parameters.
//!
//! Bug: the PostgreSQL operator-run lexer stopped
//! before '?', so "@?" lexed as '@' followed by a
//! parameter token and "x @? y" rejected; "@@?", "??",
//! and "=?" rejected the same way. Found by the
//! PostgreSQL SQLsmith differential (seed 777).
//! Failing behavior: PostgreSQL 19.0 lexes operator
//! runs by maximal munch with '?' as an ordinary
//! operator character, so each form is one operator
//! (a semantic "operator does not exist" verdict for
//! most operand types, never a syntax error).
//! Fix: '?' continues a PostgreSQL operator run, and a
//! leading '?' followed by an operator character
//! starts one; a bare '?' remains the key-exists
//! operator or a rejected parameter.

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

test "175: question operators round-trip in PostgreSQL mode" {
    try roundTrips("SELECT meta @? '$.a' FROM people");
    try roundTrips("SELECT meta @@? '$.a' FROM people");
    try roundTrips("SELECT a ?? b FROM t");
    try roundTrips("SELECT a =? b FROM t");
    try roundTrips("SELECT a #? b FROM t");
    try roundTrips("SELECT meta ? 'a' FROM people");
    try roundTrips("SELECT meta ?| ARRAY['a'] FROM people");
}
