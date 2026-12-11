// Regression 096: NOT NULL was enforced at prepare time.
//
// Bug: omitted NOT NULL columns and NULL
// assignments were rejected statically, although
// SQLite enforces NOT NULL at execution and
// prepare accepts both.
//
// Fix: the NOT NULL rejection paths are removed.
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

test "regression 096: NOT NULL was enforced at prepare time" {
    var s = try schema.fromDdl(testing.allocator, people_ddl, schema.sqlite);
    defer s.deinit();
    try expectStatus(&s, "INSERT INTO people (age) VALUES (3)", .ok);
    try expectStatus(&s, "INSERT INTO people (name) VALUES (NULL)", .ok);
    try expectStatus(&s, "UPDATE people SET name = NULL", .ok);
}
