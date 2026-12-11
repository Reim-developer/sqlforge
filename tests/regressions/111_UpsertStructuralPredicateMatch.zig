// Regression 111: UPSERT partial-index predicates
// matched by normalized source text.
//
// Bug: an inference predicate that SQLite's
// sqlite3ExprCompare accepts - a qualified column
// (t.a > 0), redundant parentheses, == for =, an
// integer literal in another radix (0x0) - was
// rejected because the checker compared predicate
// source text. The same textual comparison also
// accepted target collations SQLite rejects.
//
// Fix: predicates and expression targets encode
// into structural comparison keys mirroring
// sqlite3ExprCompare (resolved column identity,
// i32 integer values, verbatim float and type
// tokens, case-insensitive function and collation
// names, no implication reasoning), and target
// columns match as a multiset under SQLite's
// collation rule.
const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;
const schema = sqlforge.schema;

const ddl =
    \\CREATE TABLE t (id INTEGER PRIMARY KEY, a INTEGER, b INTEGER, x TEXT);
    \\CREATE UNIQUE INDEX ux_a ON t(a) WHERE a > 0;
    \\CREATE UNIQUE INDEX ux_x ON t(x) WHERE x = 'k';
;

fn expectStatus(s: *const schema.Schema, sql: []const u8, status: schema.Status) !void {
    var report = try schema.check(testing.allocator, s, sql, .{});
    defer report.deinit();
    try testing.expectEqual(status, report.status);
}

test "regression 111: UPSERT partial-index predicates match structurally" {
    var s = try schema.fromDdl(testing.allocator, ddl, schema.sqlite);
    defer s.deinit();
    // Structurally identical under sqlite3ExprCompare,
    // textually different: SQLite accepts.
    try expectStatus(&s, "INSERT INTO t (a) VALUES (1) ON CONFLICT(a) WHERE t.a > 0 DO NOTHING", .ok);
    try expectStatus(&s, "INSERT INTO t (a) VALUES (1) ON CONFLICT(a) WHERE ((a > 0)) DO NOTHING", .ok);
    try expectStatus(&s, "INSERT INTO t (a) VALUES (1) ON CONFLICT(a) WHERE a > 0x0 DO NOTHING", .ok);
    try expectStatus(&s, "INSERT INTO t (a) VALUES (1) ON CONFLICT(a) WHERE a > 00 DO NOTHING", .ok);
    try expectStatus(&s, "INSERT INTO t (x) VALUES ('v') ON CONFLICT(x) WHERE x == 'k' DO NOTHING", .ok);
    // An INTEGER PRIMARY KEY column and rowid are
    // one column identity.
    var s2 = try schema.fromDdl(testing.allocator, ddl ++ "CREATE UNIQUE INDEX ux_b ON t(b) WHERE id > 0;", schema.sqlite);
    defer s2.deinit();
    try expectStatus(&s2, "INSERT INTO t (b) VALUES (1) ON CONFLICT(b) WHERE rowid > 0 DO NOTHING", .ok);
    try expectStatus(&s2, "INSERT INTO t (b) VALUES (1) ON CONFLICT(b) WHERE _rowid_ > 0 DO NOTHING", .ok);
    // Implication is not matching: SQLite rejects
    // stronger, reordered, and extended predicates.
    try expectStatus(&s, "INSERT INTO t (a) VALUES (1) ON CONFLICT(a) WHERE a > 1 DO NOTHING", .failed);
    try expectStatus(&s, "INSERT INTO t (a) VALUES (1) ON CONFLICT(a) WHERE a > 0 AND b > 0 DO NOTHING", .failed);
    try expectStatus(&s, "INSERT INTO t (a) VALUES (1) ON CONFLICT(a) WHERE a >= 1 DO NOTHING", .failed);
    try expectStatus(&s, "INSERT INTO t (a) VALUES (1) ON CONFLICT(a) WHERE a > 0.0 DO NOTHING", .failed);
    // Target collation must equal the effective
    // index collation when written.
    try expectStatus(&s, "INSERT INTO t (x) VALUES ('v') ON CONFLICT(x COLLATE nocase) WHERE x = 'k' DO NOTHING", .failed);
    try expectStatus(&s, "INSERT INTO t (x) VALUES ('v') ON CONFLICT(x COLLATE binary) WHERE x = 'k' DO NOTHING", .ok);
}
