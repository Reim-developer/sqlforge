// Regression 095: invented type checks rejected runtime typing.
//
// Bug: the checker rejected comparisons and
// assignments whose type classes differed (text
// against integer, blob against real), inventing a
// stricter language than SQLite, whose affinity
// conversion accepts them at prepare.
//
// Fix: comparison and assignment compatibility
// accept every pairing under SQLite; runtime
// conversion is SQLite's domain.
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

test "regression 095: invented type checks rejected runtime typing" {
    var s = try schema.fromDdl(testing.allocator, people_ddl, schema.sqlite);
    defer s.deinit();
    try expectStatus(&s, "SELECT * FROM people WHERE age = 'abc'", .ok);
    try expectStatus(&s, "SELECT * FROM people WHERE name = 42", .ok);
    try expectStatus(&s, "INSERT INTO people (name, age) VALUES ('x', 'abc')", .ok);
    try expectStatus(&s, "UPDATE people SET salary = data", .ok);
}
