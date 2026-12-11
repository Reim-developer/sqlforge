// Regression 104: UPSERT conflict targets were not matched.
//
// Bug: ON CONFLICT(age) DO NOTHING was accepted
// without a matching primary key or unique
// constraint; SQLite prepare rejects it.
//
// Fix: conflict targets match against primary
// keys, unique constraints, and unique indexes,
// including partial-index predicates and
// expression targets.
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

test "regression 104: UPSERT conflict targets were not matched" {
    var s = try schema.fromDdl(testing.allocator, people_ddl, schema.sqlite);
    defer s.deinit();
    var s2 = try schema.fromDdl(testing.allocator, people_ddl ++ "CREATE UNIQUE INDEX ux_name ON people(name);", schema.sqlite);
    defer s2.deinit();
    try expectStatus(&s2, "INSERT INTO people (id, name) VALUES (1, 'x') ON CONFLICT(age) DO NOTHING", .failed);
    try expectStatus(&s2, "INSERT INTO people (id, name) VALUES (1, 'x') ON CONFLICT(name) DO NOTHING", .ok);
    try expectStatus(&s2, "INSERT INTO people (id, name) VALUES (1, 'x') ON CONFLICT(id) DO NOTHING", .ok);
}
