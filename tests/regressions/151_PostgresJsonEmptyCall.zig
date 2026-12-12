//! Regression 151: the empty JSON, JSON_SCALAR,
//! and JSON_SERIALIZE calls parsed.
//!
//! Bug: the three special forms parsed through
//! the generic function-call path, which admits
//! an empty argument list, so SELECT JSON(),
//! SELECT JSON_SCALAR(), and SELECT
//! JSON_SERIALIZE() accepted although PostgreSQL
//! 19.0 rejects each with a syntax error at the
//! closing parenthesis.
//! Failing behavior: the PostgreSQL 19.0
//! regression harvest diverged on all three
//! statements (sqlforge accepts, PostgreSQL
//! rejects).
//! Fix: an unqualified JSON, JSON_SCALAR, or
//! JSON_SERIALIZE call with no argument rejects
//! at parse stage in PostgreSQL mode; the
//! one-argument forms still parse.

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

fn rejects(sql: []const u8) !void {
    try testing.expectError(error.ParseError, sqlforge.parse(
        testing.allocator,
        sql,
        .postgres,
    ));
}

test "151: empty json special-form calls reject" {
    try rejects("SELECT JSON();");
    try rejects("SELECT JSON_SCALAR();");
    try rejects("SELECT JSON_SERIALIZE();");
    try roundTrips("SELECT JSON('{}');");
    try roundTrips("SELECT JSON_SCALAR(1);");
    try roundTrips("SELECT JSON_SERIALIZE('{}');");
}
