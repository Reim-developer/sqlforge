//! Regression 154: the JSON constructor,
//! JSON_SERIALIZE, and JSON_SCALAR clause
//! forms rejected or misjudged.
//!
//! Bug: JSON(expr FORMAT JSON ... WITH UNIQUE
//! KEYS), JSON_SERIALIZE with FORMAT and
//! RETURNING clauses, and a JSON_ARRAY query
//! element with FORMAT JSON rejected at parse
//! stage; the plain JSON, JSON_SCALAR, and
//! JSON_SERIALIZE calls parsed as ordinary
//! function calls and rejected in schema
//! checking as unknown functions.
//! Failing behavior: the PostgreSQL 19.0
//! regression harvest diverged on the JSON
//! clause-form statements (sqlforge rejects,
//! PostgreSQL accepts).
//! Fix: the three forms parse as SQL/JSON
//! special forms on the shared JSON frame
//! machine, with the shared FORMAT, UNIQUE,
//! and RETURNING clause parsers and printers;
//! the checker applies the PostgreSQL input
//! and RETURNING type rules, and a FORMAT
//! JSON pair is never a bare alias, so it can
//! close a JSON_ARRAY query element.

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

fn rejectsSqlite(sql: []const u8) !void {
    try testing.expectError(
        error.ParseError,
        sqlforge.parse(testing.allocator, sql, .sqlite),
    );
}

const ddl =
    \\CREATE TABLE t (a INT, b TEXT, j JSONB, raw BYTEA);
;

fn status(sql: []const u8) !schema.Status {
    var s = try schema.fromDdl(testing.allocator, ddl, schema.postgres);
    defer s.deinit();
    var report = try schema.check(testing.allocator, &s, sql, .{});
    defer report.deinit();
    return report.status;
}

test "154: JSON clause forms parse and round-trip" {
    try roundTrips("SELECT JSON('{\"a\": 1}' FORMAT JSON WITH UNIQUE KEYS)");
    try roundTrips("SELECT JSON('1' WITHOUT UNIQUE)");
    try roundTrips("SELECT JSON(raw FORMAT JSON ENCODING UTF8) FROM t");
    try roundTrips("SELECT JSON_SERIALIZE('{\"a\": 1}' FORMAT JSON RETURNING bytea FORMAT JSON ENCODING UTF8)");
    try roundTrips("SELECT JSON_SERIALIZE(j RETURNING varchar) FROM t");
    try roundTrips("SELECT JSON_SCALAR(a) FROM t");
    try roundTrips("SELECT JSON_ARRAY(SELECT b FROM t FORMAT JSON)");
    try roundTrips("SELECT JSON_ARRAY(SELECT b FROM t FORMAT JSON RETURNING jsonb)");
    try roundTrips("SELECT 1 format");
    try roundTrips("SELECT JSON('1'::json WITHOUT UNIQUE KEYS)");
    try roundTrips("INSERT INTO t SELECT RETURNING old.*, new.*, *");
    try rejectsPostgres("SELECT JSON()");
    try rejectsPostgres("SELECT JSON('1', '2')");
    try rejectsPostgres("SELECT JSON('1' RETURNING json)");
    try rejectsPostgres("SELECT JSON('1' WITH UNIQUE KEYS FORMAT JSON)");
    try rejectsPostgres("SELECT pg_catalog.json('1' FORMAT JSON)");
    try rejectsPostgres("SELECT JSON_SERIALIZE()");
    try rejectsPostgres("SELECT JSON_SERIALIZE('1' WITH UNIQUE KEYS)");
    try rejectsPostgres("SELECT JSON_SCALAR(1 FORMAT JSON)");
    try rejectsPostgres("SELECT JSON_SCALAR(1 RETURNING json)");
    try rejectsPostgres("SELECT 1 format json");
    try rejectsSqlite("SELECT JSON('1' FORMAT JSON)");
    try rejectsSqlite("SELECT JSON_SERIALIZE('1' RETURNING bytea)");
}

test "154: JSON constructor checking" {
    try testing.expectEqual(.ok, try status("SELECT JSON(b WITH UNIQUE KEYS) FROM t"));
    try testing.expectEqual(.ok, try status("SELECT JSON(j) FROM t"));
    try testing.expectEqual(.ok, try status("SELECT JSON(j WITHOUT UNIQUE KEYS) FROM t"));
    try testing.expectEqual(.ok, try status("SELECT JSON(raw FORMAT JSON ENCODING UTF8) FROM t"));
    try testing.expectEqual(.failed, try status("SELECT JSON(a) FROM t"));
    try testing.expectEqual(.failed, try status("SELECT JSON(a FORMAT JSON) FROM t"));
    try testing.expectEqual(.failed, try status("SELECT JSON(j WITH UNIQUE KEYS) FROM t"));
    try testing.expectEqual(.failed, try status("SELECT JSON(b FORMAT JSON ENCODING UTF8) FROM t"));
    try testing.expectEqual(.failed, try status("SELECT JSON(raw FORMAT JSON ENCODING bogus) FROM t"));
}

test "154: JSON_SERIALIZE and JSON_SCALAR checking" {
    try testing.expectEqual(.ok, try status("SELECT JSON_SERIALIZE(j) FROM t"));
    try testing.expectEqual(.ok, try status("SELECT JSON_SERIALIZE(b RETURNING bytea) FROM t"));
    try testing.expectEqual(.ok, try status("SELECT JSON_SERIALIZE(raw FORMAT JSON ENCODING UTF16 RETURNING bytea FORMAT JSON ENCODING UTF8) FROM t"));
    try testing.expectEqual(.failed, try status("SELECT JSON_SERIALIZE(a) FROM t"));
    try testing.expectEqual(.failed, try status("SELECT JSON_SERIALIZE(b RETURNING int) FROM t"));
    try testing.expectEqual(.failed, try status("SELECT JSON_SERIALIZE(b RETURNING json) FROM t"));
    try testing.expectEqual(.failed, try status("SELECT JSON_SERIALIZE(b RETURNING text FORMAT JSON ENCODING UTF8) FROM t"));
    try testing.expectEqual(.ok, try status("SELECT JSON_SCALAR(a), JSON_SCALAR(b), JSON_SCALAR(j) FROM t"));
    try testing.expectEqual(.failed, try status("SELECT JSON_ARRAY(SELECT a FROM t FORMAT JSON)"));
    try testing.expectEqual(.ok, try status("SELECT JSON_ARRAY(SELECT b FROM t FORMAT JSON)"));
}
