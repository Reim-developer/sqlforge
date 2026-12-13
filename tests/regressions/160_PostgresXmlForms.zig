//! Regression 160: PostgreSQL XML special forms
//! and JSON_TABLE behavior clauses rejected.
//!
//! Bug: XMLELEMENT, XMLFOREST, XMLPI, XMLROOT,
//! XMLPARSE, XMLSERIALIZE, XMLEXISTS PASSING,
//! and XMLTABLE rejected in PostgreSQL mode, and
//! JSON behavior clauses read ON EMPTY before
//! the behavior instead of after it.
//! Failing behavior: PostgreSQL 19.0 accepts each
//! form at prepare; a standalone XMLATTRIBUTES,
//! an unnamed XMLFOREST value, XMLSERIALIZE to
//! an integer, and a cast PASSING operand
//! without parentheses reject.
//! Fix: the XML forms parse, print, and check
//! with the decidable verdicts, and JSON
//! behaviors spell DEFAULT 0 ON EMPTY and
//! ERROR ON ERROR.

const std = @import("std");
const sqlforge = @import("sqlforge");
const schema = sqlforge.schema;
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

fn rejectsPostgres(sql: []const u8) !void {
    try testing.expectError(
        error.ParseError,
        sqlforge.parse(testing.allocator, sql, .postgres),
    );
}

fn status(ddl: []const u8, sql: []const u8) !schema.Status {
    var s = try schema.fromDdl(testing.allocator, ddl, schema.postgres);
    defer s.deinit();
    var report = try schema.check(testing.allocator, &s, sql, .{});
    defer report.deinit();
    return report.status;
}

const setup_ddl =
    \\CREATE TABLE t (id int, a int, b text, x xml);
    \\
;

test "160: XML special forms parse, print, and check" {
    try roundTrips("SELECT xmlelement(name foo, xmlattributes('a' AS bar, 1 AS baz), 'content')");
    try roundTrips("SELECT xmlelement(name foo)");
    try roundTrips("SELECT xmlforest('a' AS foo, 1 AS bar)");
    try roundTrips("SELECT xmlconcat('<a/>'::xml, '<b/>'::xml)");
    try roundTrips("SELECT xmlpi(name foo, 'bar')");
    try roundTrips("SELECT xmlroot('<a/>'::xml, version '1.0', standalone yes)");
    try roundTrips("SELECT xmlroot('<a/>'::xml, version no value)");
    try roundTrips("SELECT xmlparse(document '<a/>')");
    try roundTrips("SELECT xmlserialize(content '<a/>'::xml AS varchar(10))");
    try roundTrips("SELECT xmlagg(xmlelement(name a, id) ORDER BY id) FROM t");
    try roundTrips("SELECT xmlexists('//a' PASSING BY VALUE x) FROM t");
    try rejectsPostgres("SELECT xmlattributes('a' AS bar)");
    try rejectsPostgres("SELECT xmlexists('//a' PASSING '<a/>'::xml)");

    try testing.expectEqual(schema.Status.ok, try status(setup_ddl, "SELECT xmlelement(name foo, xmlattributes(b AS bar)) FROM t"));
    try testing.expectEqual(schema.Status.ok, try status(setup_ddl, "SELECT xmlforest(a, b) FROM t"));
    try testing.expectEqual(schema.Status.failed, try status(setup_ddl, "SELECT xmlforest('a')"));
    try testing.expectEqual(schema.Status.failed, try status(setup_ddl, "SELECT xmlserialize(document '<a/>'::xml AS int)"));
    try testing.expectEqual(schema.Status.ok, try status(setup_ddl, "SELECT xmlexists('//a' PASSING x) FROM t"));
}

test "160: XMLTABLE parses, prints, and checks" {
    try roundTrips("SELECT * FROM xmltable('/a' PASSING x COLUMNS ord FOR ORDINALITY, b int PATH 'b', c text DEFAULT 'x', d int NOT NULL DEFAULT 0) AS xt, t");
    try roundTrips("SELECT * FROM xmltable(XMLNAMESPACES('urn:x' AS x), '/a' PASSING x COLUMNS b int) AS xt, t");
    try rejectsPostgres("SELECT * FROM xmltable('/a' COLUMNS b int)");

    try testing.expectEqual(schema.Status.ok, try status(setup_ddl, "SELECT ord, xt.b FROM t, xmltable('/a' PASSING x COLUMNS ord FOR ORDINALITY, b int PATH 'b') AS xt"));
    try testing.expectEqual(schema.Status.failed, try status(setup_ddl, "SELECT * FROM t, xmltable('/a' PASSING x COLUMNS b int, b text) AS xt"));
}

test "160: JSON_TABLE behavior clauses" {
    try roundTrips("SELECT * FROM JSON_TABLE('{\"a\":1}', '$' COLUMNS (a int PATH '$.a' DEFAULT 0 ON EMPTY ERROR ON ERROR))");
    try roundTrips("SELECT JSON_VALUE('{\"a\":1}', '$.a' RETURNING int DEFAULT 0 ON EMPTY NULL ON ERROR)");
    try rejectsPostgres("SELECT JSON_VALUE('{\"a\":1}', '$.a' ON EMPTY DEFAULT 0)");
    try testing.expectEqual(schema.Status.ok_with_unchecked, try status(setup_ddl, "SELECT * FROM JSON_TABLE('{\"a\":1}', '$' COLUMNS (a int PATH '$.a' DEFAULT 0 ON EMPTY ERROR ON ERROR))"));
}
