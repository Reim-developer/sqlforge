// Regression 109: generated-column loops were misjudged.
//
// Bug: generated-column reference loops were
// accepted at CREATE in every form; SQLite
// rejects virtual-only loops at CREATE and
// stored loops at INSERT/UPDATE prepare, while
// nondeterministic generated expressions fail at
// CREATE.
//
// Fix: loop detection follows the storage kind,
// and generated expressions must be
// deterministic.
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

test "regression 109: generated-column loops were misjudged" {
    var s = try schema.fromDdl(testing.allocator, people_ddl, schema.sqlite);
    defer s.deinit();
    try expectStatus(&s, "CREATE TABLE t2 (a INT, b INT GENERATED ALWAYS AS (b + 1))", .failed);
    try expectStatus(&s, "CREATE TABLE t2 (a INT, b INT GENERATED ALWAYS AS (b + 1) STORED)", .ok);
    try expectStatus(&s, "CREATE TABLE t2 (a INT, b INT GENERATED ALWAYS AS (random()))", .failed);
    var s2 = try schema.fromDdl(testing.allocator, "CREATE TABLE gl (a INT, b INT GENERATED ALWAYS AS (b + 1) STORED);", schema.sqlite);
    defer s2.deinit();
    try expectStatus(&s2, "INSERT INTO gl (a) VALUES (1)", .failed);
}
