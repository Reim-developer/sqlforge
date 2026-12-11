// Regression 098: DEFAULT expressions were type-checked.
//
// Bug: DEFAULT 'abc' on an integer column was
// rejected although SQLite stores the converted
// value at execution.
//
// Fix: DEFAULT expressions are checked for name
// resolution only, without assignment typing.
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

test "regression 098: DEFAULT expressions were type-checked" {
    var s = try schema.fromDdl(testing.allocator, people_ddl, schema.sqlite);
    defer s.deinit();
    try expectStatus(&s, "CREATE TABLE t2 (a INTEGER DEFAULT 'abc')", .ok);
    try expectStatus(&s, "CREATE TABLE t2 (a INTEGER DEFAULT (missing + 1))", .failed);
}
