// Regression 106: the temp namespace was unknown.
//
// Bug: CREATE TABLE temp.t2 was rejected as an
// unknown schema, and temp relations could not
// shadow main relations; SQLite models temp as a
// first-class namespace.
//
// Fix: temp is a known schema with shadowing;
// qualified names resolve within their namespace,
// and qualified temporary names fail as SQLite
// requires.
const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;
const schema = sqlforge.schema;

const people_ddl =
    \\CREATE TABLE people (id INTEGER PRIMARY KEY, name TEXT NOT NULL, age INTEGER, salary REAL, data BLOB);
    \\CREATE TABLE posts (id INTEGER PRIMARY KEY, author_id INTEGER REFERENCES people(id), title TEXT);
;

fn expectStatus(s: *const schema.Schema, sql: []const u8, status: schema.Status) !void {
    var report = try schema.check(testing.allocator, s, sql, .{});
    defer report.deinit();
    try testing.expectEqual(status, report.status);
}

test "regression 106: the temp namespace was unknown" {
    var s = try schema.fromDdl(testing.allocator, people_ddl, schema.sqlite);
    defer s.deinit();
    try expectStatus(&s, "CREATE TABLE temp.t2 (a INT)", .ok);
    try expectStatus(&s, "SELECT * FROM temp.people", .failed);
    try expectStatus(&s, "CREATE TEMP TABLE main.t3 (a INT)", .failed);
}
