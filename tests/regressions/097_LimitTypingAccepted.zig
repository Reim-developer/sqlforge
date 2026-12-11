// Regression 097: LIMIT expressions were type-checked.
//
// Bug: LIMIT 'x' and LIMIT 1.5 were rejected by
// an invented integer-class rule; SQLite coerces
// and truncates at runtime.
//
// Fix: LIMIT keeps only its column-reference
// rejection, which prepare also makes.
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

test "regression 097: LIMIT expressions were type-checked" {
    var s = try schema.fromDdl(testing.allocator, people_ddl, schema.sqlite);
    defer s.deinit();
    try expectStatus(&s, "SELECT * FROM people LIMIT 'x'", .ok);
    try expectStatus(&s, "SELECT * FROM people LIMIT 1.5", .ok);
    try expectStatus(&s, "SELECT * FROM people LIMIT age", .failed);
}
