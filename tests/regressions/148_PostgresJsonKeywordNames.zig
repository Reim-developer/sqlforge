//! Regression 148: the SQL/JSON and MERGE_ACTION
//! names stood in function-name positions that
//! PostgreSQL 19.0 rejects.
//!
//! Bug: JSON, JSON_EXISTS, JSON_QUERY,
//! JSON_SCALAR, JSON_SERIALIZE, JSON_TABLE,
//! JSON_VALUE, and MERGE_ACTION are col-name
//! keywords in PostgreSQL 19.0
//! (`pg_get_keywords()`), so none of them names a
//! created function or a parameter; sqlforge
//! accepted every one there, because JSON,
//! JSON_SCALAR, JSON_SERIALIZE, and MERGE_ACTION
//! were ordinary identifiers and the rest were
//! keywords in no name class.
//! Failing behavior: CREATE FUNCTION json_table
//! (...) and CREATE FUNCTION f(json_table int)
//! parse; PostgreSQL 19.0 rejects both with a
//! syntax error, as it rejects the other seven
//! names in those positions. The same names
//! still name columns and tables, JSON still
//! names a type, and the call forms
//! (JSON_SCALAR(1), MERGE_ACTION(), JSON('{}'))
//! still parse.
//! Fix: the keyword table carries JSON,
//! JSON_SCALAR, JSON_SERIALIZE, and
//! MERGE_ACTION; all eight names join the
//! PostgreSQL col-name class, JSON joins the
//! type-name words, and the call forms parse as
//! special-form calls in expression and table
//! position.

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

test "148: sql/json keyword names follow the col-name class" {
    // Function and parameter names reject.
    try rejects("CREATE FUNCTION json(a int) RETURNS int LANGUAGE sql AS 'SELECT a';");
    try rejects("CREATE FUNCTION json_exists(a int) RETURNS int LANGUAGE sql AS 'SELECT a';");
    try rejects("CREATE FUNCTION json_query(a int) RETURNS int LANGUAGE sql AS 'SELECT a';");
    try rejects("CREATE FUNCTION json_scalar(a int) RETURNS int LANGUAGE sql AS 'SELECT a';");
    try rejects("CREATE FUNCTION json_serialize(a int) RETURNS int LANGUAGE sql AS 'SELECT a';");
    try rejects("CREATE FUNCTION json_table(a int) RETURNS int LANGUAGE sql AS 'SELECT a';");
    try rejects("CREATE FUNCTION json_value(a int) RETURNS int LANGUAGE sql AS 'SELECT a';");
    try rejects("CREATE FUNCTION merge_action(a int) RETURNS int LANGUAGE sql AS 'SELECT a';");
    try rejects("CREATE FUNCTION f(json_table int) RETURNS int LANGUAGE sql AS 'SELECT 1';");
    try rejects("DROP FUNCTION json_table(int);");
    // Column and table names parse, and JSON names
    // a type.
    try roundTrips("CREATE TABLE json (json int, json_table int, merge_action int, payload json);");
    try roundTrips("SELECT json, json_table, merge_action FROM json;");
    try roundTrips("SELECT CAST('{}' AS json);");
    // The call forms parse.
    try roundTrips("SELECT json_scalar(1);");
    try roundTrips("SELECT json_serialize('{}');");
    try roundTrips("SELECT merge_action();");
    try roundTrips("SELECT json('{}');");
    try roundTrips("SELECT * FROM json_scalar(1);");
}
