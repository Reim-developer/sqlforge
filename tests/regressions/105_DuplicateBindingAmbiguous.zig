// Regression 105: duplicate binding names resolved silently.
//
// Bug: SELECT p.id FROM people p, posts p and
// SELECT * FROM people, people were accepted;
// SQLite prepare reports the qualified name as
// ambiguous.
//
// Fix: qualified lookups and star expansion over
// duplicate binding names are ambiguous.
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

test "regression 105: duplicate binding names resolved silently" {
    var s = try schema.fromDdl(testing.allocator, people_ddl, schema.sqlite);
    defer s.deinit();
    try expectStatus(&s, "SELECT p.id FROM people p, posts p", .failed);
    try expectStatus(&s, "SELECT * FROM people, people", .failed);
    try expectStatus(&s, "SELECT 1 FROM people p, posts p", .ok);
}
