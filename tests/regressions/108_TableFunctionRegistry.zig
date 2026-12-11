// Regression 108: table-valued functions were unchecked.
//
// Bug: any name in table position passed as an
// unchecked table function, so FROM
// generate_series(1, 3) was accepted although
// SQLite reports no such table.
//
// Fix: the SQLite table-function registry (JSON
// and pragma functions, eponymous forms included)
// is modeled; other names fail as unknown
// tables.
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

test "regression 108: table-valued functions were unchecked" {
    var s = try schema.fromDdl(testing.allocator, people_ddl, schema.sqlite);
    defer s.deinit();
    try expectStatus(&s, "SELECT * FROM generate_series(1, 3)", .failed);
    try expectStatus(&s, "SELECT * FROM json_each('[1,2]')", .ok);
    try expectStatus(&s, "SELECT * FROM pragma_user_version", .ok);
    try expectStatus(&s, "SELECT * FROM pragma_table_info('people', 'x', 'y')", .failed);
}
