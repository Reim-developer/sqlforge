//! Regression 135: PostgreSQL DROP forms for
//! functions, types, and the remaining object
//! kinds did not parse.
//!
//! Bug: DROP accepted only TABLE, INDEX, VIEW,
//! and TRIGGER, so DROP FUNCTION with a signature
//! and the other object kinds rejected; the
//! harvested corpus carries 18 DROP FUNCTION
//! statements.
//! Failing behavior: every DROP kind with IF
//! EXISTS, name lists, signatures, and CASCADE /
//! RESTRICT must parse and round-trip in
//! PostgreSQL mode and reject in SQLite mode.
//! Fix: DROP dispatch covers function, procedure,
//! type, domain, schema, sequence, extension,
//! cast, operator, aggregate, and operator class
//! and family behind the PostgreSQL fragment gate.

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

test "135: drop object forms parse and round-trip" {
    try roundTrips("DROP FUNCTION f(int, text);");
    try roundTrips("DROP FUNCTION IF EXISTS f(int), g CASCADE;");
    try roundTrips("DROP FUNCTION f(a int, VARIADIC b int[]);");
    try roundTrips("DROP PROCEDURE IF EXISTS p(int) RESTRICT;");
    try roundTrips("DROP TYPE t1, t2 CASCADE;");
    try roundTrips("DROP DOMAIN IF EXISTS d1 CASCADE;");
    try roundTrips("DROP SCHEMA s1, s2 CASCADE;");
    try roundTrips("DROP SEQUENCE IF EXISTS s1 CASCADE;");
    try roundTrips("DROP EXTENSION IF EXISTS hstore CASCADE;");
    try roundTrips("DROP CAST (int AS text);");
    try roundTrips("DROP CAST IF EXISTS (int AS text) CASCADE;");
    try roundTrips("DROP OPERATOR + (int, int);");
    try roundTrips("DROP OPERATOR IF EXISTS pg_catalog.+ (int, int) CASCADE;");
    try roundTrips("DROP OPERATOR === (NONE, int);");
    try roundTrips("DROP AGGREGATE agg(int);");
    try roundTrips("DROP AGGREGATE IF EXISTS agg(int, text), agg2(*) CASCADE;");
    try roundTrips("DROP AGGREGATE agg(int ORDER BY text);");
    try roundTrips("DROP AGGREGATE agg(ORDER BY int);");
    try roundTrips("DROP OPERATOR CLASS oc1 USING btree;");
    try roundTrips("DROP OPERATOR CLASS IF EXISTS oc1 USING btree CASCADE;");
    try roundTrips("DROP OPERATOR FAMILY of1 USING btree CASCADE;");
    try testing.expectError(error.ParseError, sqlforge.parse(
        testing.allocator,
        "DROP FUNCTION f(int);",
        .sqlite,
    ));
    try testing.expectError(error.ParseError, sqlforge.parse(
        testing.allocator,
        "DROP FUNCTION f(int DEFAULT 1);",
        .postgres,
    ));
    try testing.expectError(error.ParseError, sqlforge.parse(
        testing.allocator,
        "DROP OPERATOR === (int, NONE);",
        .postgres,
    ));
}
