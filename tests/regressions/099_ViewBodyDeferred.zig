// Regression 099: view bodies were validated eagerly.
//
// Bug: CREATE VIEW with an unresolvable body was
// rejected at creation; SQLite defers body
// resolution to use, so creation succeeds and
// uses of the view fail.
//
// Fix: view derivation defers body diagnostics,
// records the deferred failure, and reports it at
// use; column lists truncate, extend, and rename
// duplicates as SQLite does.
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

test "regression 099: view bodies were validated eagerly" {
    var s = try schema.fromDdl(testing.allocator, people_ddl, schema.sqlite);
    defer s.deinit();
    try expectStatus(&s, "CREATE VIEW v2 AS SELECT missing FROM people", .ok);
    try expectStatus(&s, "CREATE VIEW v3 (x) AS SELECT id, name FROM people", .ok);
    var s2 = try schema.fromDdl(testing.allocator, people_ddl ++ "CREATE VIEW vbad AS SELECT missing FROM people;", schema.sqlite);
    defer s2.deinit();
    try expectStatus(&s2, "SELECT * FROM vbad", .failed);
}
