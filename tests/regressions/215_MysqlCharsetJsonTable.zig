//! Regression 215: MySQL JSON_TABLE did not parse,
//! and character set and collation names were not
//! validated against the server catalog. The oracle
//! rejects unknown names at prepare time (errors
//! 1115, 1273, 1253).

const std = @import("std");
const sqlforge = @import("sqlforge");
const schema = sqlforge.schema;
const testing = std.testing;
const alloc = testing.allocator;

fn roundTrip(sql: []const u8) !void {
    var parsed = try sqlforge.parse(alloc, sql, .mysql);
    defer parsed.deinit();
    const printed = try parsed.printStatementsAlloc(alloc);
    defer alloc.free(printed);
    var reparsed = try sqlforge.parse(alloc, printed, .mysql);
    defer reparsed.deinit();
    try testing.expect(parsed.eqlStatement(
        &parsed.statements[0],
        &reparsed,
        &reparsed.statements[0],
    ));
}

fn checkFails(s: *const schema.Schema, sql: []const u8) !void {
    var report = try schema.check(alloc, s, sql, .{});
    defer report.deinit();
    try testing.expectEqual(schema.Status.failed, report.status);
}

fn checkOk(s: *const schema.Schema, sql: []const u8) !void {
    var report = try schema.check(alloc, s, sql, .{});
    defer report.deinit();
    try testing.expect(report.status != .failed);
}

test "mysql JSON_TABLE round-trips" {
    try roundTrip("SELECT * FROM JSON_TABLE('[1,2]', '$[*]' COLUMNS (n INT PATH '$')) AS jt");
    try roundTrip("SELECT * FROM JSON_TABLE('[{\"a\":[1]}]', '$[*]' COLUMNS (NESTED PATH '$.a[*]' COLUMNS (n INT PATH '$'))) jt");
    try roundTrip("SELECT * FROM JSON_TABLE('[1]', '$[*]' COLUMNS (ord FOR ORDINALITY, n VARCHAR(10) PATH '$' NULL ON ERROR)) jt");
}

test "mysql charset and collation names validate" {
    var s = try schema.fromDdl(alloc,
        \\CREATE TABLE t (a VARCHAR(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin);
    , schema.mysql);
    defer s.deinit();
    try checkOk(&s, "SELECT a FROM t WHERE a = 'x' COLLATE utf8mb4_bin");
    try checkOk(&s, "SET NAMES utf8mb4 COLLATE utf8mb4_bin");
    try checkFails(&s, "SELECT a FROM t WHERE a = 'x' COLLATE nosuchcollation");
    try checkFails(&s, "SET NAMES nosuchcharset");
    try checkFails(&s, "CREATE DATABASE d CHARACTER SET nosuchcharset");
    try checkFails(&s, "CREATE TABLE u (a VARCHAR(10) CHARACTER SET nosuchcharset)");
    try checkFails(&s, "CREATE TABLE u (a VARCHAR(10) COLLATE nosuchcollation)");
    try checkFails(&s, "CREATE TABLE u (a VARCHAR(10) CHARACTER SET utf8mb4 COLLATE latin1_bin)");
    try checkFails(&s, "CREATE TABLE u (a VARCHAR(10)) DEFAULT CHARSET = nosuchcharset");
}
