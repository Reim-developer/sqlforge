//! Regression 134: PostgreSQL CREATE SCHEMA,
//! CREATE SEQUENCE, CREATE EXTENSION, and CREATE
//! OPERATOR CLASS did not parse.
//!
//! Bug: the CREATE dispatch had no schema,
//! sequence, extension, or operator-class form;
//! the harvested corpus carries two CREATE
//! OPERATOR CLASS statements that rejected.
//! Failing behavior: schema authorization and
//! embedded elements, sequence options, extension
//! options, and operator-class elements must
//! parse and round-trip in PostgreSQL mode and
//! reject in SQLite mode; a repeated extension
//! option must reject as PostgreSQL rejects it
//! (42601).
//! Fix: the four forms parse behind the
//! PostgreSQL fragment gate with structured
//! options; CREATE OR REPLACE VIEW and TRIGGER
//! parse as schema elements require them.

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

test "134: create schema, sequence, extension, operator class" {
    try roundTrips("CREATE SCHEMA app;");
    try roundTrips("CREATE SCHEMA IF NOT EXISTS app AUTHORIZATION postgres;");
    try roundTrips("CREATE SCHEMA AUTHORIZATION CURRENT_USER;");
    try roundTrips(
        "CREATE SCHEMA app CREATE TABLE t (a int) CREATE VIEW v AS SELECT a FROM t " ++
            "CREATE SEQUENCE s CREATE INDEX i ON t (a);",
    );
    try roundTrips("CREATE SEQUENCE s1;");
    try roundTrips(
        "CREATE TEMP SEQUENCE IF NOT EXISTS s2 AS bigint START WITH 10 " ++
            "INCREMENT BY 5 MINVALUE 1 MAXVALUE 100 CACHE 2 CYCLE OWNED BY NONE;",
    );
    try roundTrips("CREATE UNLOGGED SEQUENCE s3 NO MINVALUE NO MAXVALUE NO CYCLE;");
    try roundTrips("CREATE EXTENSION hstore;");
    try roundTrips(
        "CREATE EXTENSION IF NOT EXISTS \"uuid-ossp\" WITH SCHEMA public " ++
            "VERSION '1.1' CASCADE;",
    );
    try roundTrips(
        "CREATE OPERATOR CLASS int4_ops2 FOR TYPE int4 USING btree AS " ++
            "OPERATOR 1 < (int4, int4), OPERATOR 3 = (int4, int4), " ++
            "FUNCTION 1 int4lt(int4, int4);",
    );
    try roundTrips(
        "CREATE OPERATOR CLASS text_ops2 DEFAULT FOR TYPE text USING btree AS " ++
            "OPERATOR 1 < FOR SEARCH, OPERATOR 2 <= FOR ORDER BY int4_ops, " ++
            "FUNCTION 1 textlt(text, text), STORAGE text;",
    );
    try roundTrips("CREATE OPERATOR FAMILY fam1 USING btree;");
    try roundTrips("CREATE OR REPLACE VIEW v2 AS SELECT 1 AS a;");
    try testing.expectError(error.ParseError, sqlforge.parse(
        testing.allocator,
        "CREATE SCHEMA app;",
        .sqlite,
    ));
    try testing.expectError(error.ParseError, sqlforge.parse(
        testing.allocator,
        "CREATE EXTENSION e VERSION '1' VERSION '2';",
        .postgres,
    ));
    try testing.expectError(error.ParseError, sqlforge.parse(
        testing.allocator,
        "CREATE SEQUENCE s SEQUENCE NAME other;",
        .postgres,
    ));
}
