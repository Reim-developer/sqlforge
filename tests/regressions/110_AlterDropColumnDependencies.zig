// Regression 110: DROP COLUMN ignored dependents.
//
// Bug: ALTER TABLE DROP COLUMN accepted drops
// that SQLite rejects because indexes, generated
// columns, checks, views, or foreign keys
// reference the column; ALTER on a view also
// passed.
//
// Fix: DROP COLUMN validates dependent objects
// and the non-generated remainder; views may not
// be altered.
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

test "regression 110: DROP COLUMN ignored dependents" {
    var s = try schema.fromDdl(testing.allocator, people_ddl, schema.sqlite);
    defer s.deinit();
    var s2 = try schema.fromDdl(testing.allocator, people_ddl ++ "CREATE INDEX idx_age ON people(age);", schema.sqlite);
    defer s2.deinit();
    try expectStatus(&s2, "ALTER TABLE people DROP COLUMN age", .failed);
    try expectStatus(&s2, "ALTER TABLE people DROP COLUMN salary", .ok);
    var s3 = try schema.fromDdl(testing.allocator, people_ddl ++ "CREATE VIEW pv AS SELECT id, name FROM people;", schema.sqlite);
    defer s3.deinit();
    try expectStatus(&s3, "ALTER TABLE pv RENAME TO pv2", .failed);
}
