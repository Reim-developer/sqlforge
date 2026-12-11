// Regression 103: HAVING on a non-aggregate query passed.
//
// Bug: SELECT age FROM people HAVING age > 1
// was accepted; SQLite prepare rejects HAVING on
// a non-aggregate query.
//
// Fix: HAVING requires GROUP BY or aggregates in
// the select list.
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

test "regression 103: HAVING on a non-aggregate query passed" {
    var s = try schema.fromDdl(testing.allocator, people_ddl, schema.sqlite);
    defer s.deinit();
    try expectStatus(&s, "SELECT age FROM people HAVING age > 1", .failed);
    try expectStatus(&s, "SELECT count(*) FROM people HAVING age > 1", .ok);
    try expectStatus(&s, "SELECT age, count(*) FROM people GROUP BY age HAVING age > 1", .ok);
}
