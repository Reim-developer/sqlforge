// Regression 101: bare collations were rejected.
//
// Bug: an unknown collation name was rejected
// wherever it appeared; SQLite resolves collation
// names only where the collation is used
// (comparisons, ORDER BY, GROUP BY, DISTINCT,
// min/max, indexed columns).
//
// Fix: collations propagate structurally and
// validate at use sites only.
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

test "regression 101: bare collations were rejected" {
    var s = try schema.fromDdl(testing.allocator, people_ddl, schema.sqlite);
    defer s.deinit();
    try expectStatus(&s, "SELECT name COLLATE nosuch FROM people", .ok);
    try expectStatus(&s, "SELECT * FROM people WHERE name COLLATE nosuch = 'x'", .failed);
    try expectStatus(&s, "SELECT group_concat(name COLLATE nosuch) FROM people", .ok);
    try expectStatus(&s, "SELECT max(name COLLATE nosuch) FROM people", .failed);
}
