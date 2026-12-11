// Regression 107: virtual-table columns were unchecked.
//
// Bug: every reference into a virtual table
// passed unchecked, so SELECT nosuch FROM docs
// was accepted although prepare rejects it.
//
// Fix: FTS3/FTS4/FTS5, RTREE, and dbstat columns
// are modeled from module arguments, including
// hidden columns; unmodeled modules stay
// unchecked.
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

test "regression 107: virtual-table columns were unchecked" {
    var s = try schema.fromDdl(testing.allocator, people_ddl, schema.sqlite);
    defer s.deinit();
    var s2 = try schema.fromDdl(testing.allocator, "CREATE VIRTUAL TABLE docs USING fts5(title, body);", schema.sqlite);
    defer s2.deinit();
    try expectStatus(&s2, "SELECT nosuch FROM docs", .failed);
    try expectStatus(&s2, "SELECT rank FROM docs", .ok);
    try expectStatus(&s2, "SELECT docid FROM docs", .failed);
}
