// Regression 102: unknown functions passed by default.
//
// Bug: unknown function names reported as
// unchecked by default, although a vanilla SQLite
// prepare rejects them; the divergence was
// classified instead of fixed.
//
// Fix: unknown functions fail by default; modeling
// a connection with user functions opts into
// unchecked explicitly. The built-in table covers
// the full pragma_function_list surface.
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

test "regression 102: unknown functions passed by default" {
    var s = try schema.fromDdl(testing.allocator, people_ddl, schema.sqlite);
    defer s.deinit();
    try expectStatus(&s, "SELECT nosuchfn(age) FROM people", .failed);
    try expectStatus(&s, "SELECT * FROM people WHERE name REGEXP 'x'", .failed);
    try expectStatus(&s, "SELECT * FROM people WHERE age MATCH 'x'", .ok);
    try expectStatus(&s, "SELECT json_extract('{\"a\":1}', '$.a') FROM people", .ok);
}
