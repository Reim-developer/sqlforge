// Regression 100: foreign-key targets were validated eagerly.
//
// Bug: REFERENCES people(missing) and arity
// mismatches against the target primary key were
// rejected at CREATE; SQLite defers target
// validation to use.
//
// Fix: target-column and target-arity failures
// report as unchecked; local-column errors, which
// SQLite rejects at CREATE, still fail.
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

test "regression 100: foreign-key targets were validated eagerly" {
    var s = try schema.fromDdl(testing.allocator, people_ddl, schema.sqlite);
    defer s.deinit();
    try expectStatus(&s, "CREATE TABLE t2 (a INTEGER REFERENCES people(missing))", .ok_with_unchecked);
    try expectStatus(&s, "CREATE TABLE t2 (a INTEGER, FOREIGN KEY (missing) REFERENCES people(id))", .failed);
}
