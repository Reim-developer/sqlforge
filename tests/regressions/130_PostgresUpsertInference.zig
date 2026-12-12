//! Regression 130: PostgreSQL ON CONFLICT targets
//! need unique-index inference, not SQLite structural
//! matching.
//!
//! Bug: with the schema layer unimplemented, no
//! verdict existed; a structural matcher would also
//! misjudge PostgreSQL, which matches a partial
//! unique index when the inference predicate implies
//! the index predicate and rejects a weaker one.
//! Failing behavior: the stronger-predicate target
//! below must accept and the weaker one must reject,
//! and a named constraint must resolve against the
//! table constraint registry.
//! Fix: inference over primary keys, unique
//! constraints, and unique indexes, with predicate
//! implication over simple bounds and named
//! constraint validation.

const std = @import("std");
const sqlforge = @import("sqlforge");
const schema = sqlforge.schema;
const testing = std.testing;

const ddl =
    \\CREATE TABLE pk (id int PRIMARY KEY, v text, w int, UNIQUE (v));
    \\CREATE UNIQUE INDEX uq_w ON pk (w) WHERE w > 0;
    \\CREATE UNIQUE INDEX uq_lower ON pk (lower(v));
;

fn status(s: *const schema.Schema, sql: []const u8) !schema.Status {
    var report = try schema.check(testing.allocator, s, sql, .{});
    defer report.deinit();
    return report.status;
}

test "130: postgres conflict target inference" {
    var s = try schema.fromDdl(testing.allocator, ddl, schema.postgres);
    defer s.deinit();
    try testing.expect(try status(&s, "INSERT INTO pk (id, v, w) VALUES (1, 'a', 2) ON CONFLICT (w) WHERE w > 10 DO UPDATE SET v = 'x'") != .failed);
    try testing.expectEqual(schema.Status.failed, try status(&s, "INSERT INTO pk (id, v, w) VALUES (1, 'a', 2) ON CONFLICT (w) WHERE w > -1 DO UPDATE SET v = 'x'"));
    try testing.expectEqual(schema.Status.failed, try status(&s, "INSERT INTO pk (id, v, w) VALUES (1, 'a', 2) ON CONFLICT (w) DO UPDATE SET v = 'x'"));
    try testing.expect(try status(&s, "INSERT INTO pk (id, v) VALUES (1, 'a') ON CONFLICT (lower(v)) DO UPDATE SET w = 1") != .failed);
    try testing.expect(try status(&s, "INSERT INTO pk (id, v) VALUES (1, 'a') ON CONFLICT ON CONSTRAINT pk_pkey DO UPDATE SET v = 'x'") != .failed);
    try testing.expectEqual(schema.Status.failed, try status(&s, "INSERT INTO pk (id, v) VALUES (1, 'a') ON CONFLICT ON CONSTRAINT nosuch DO UPDATE SET v = 'x'"));
    try testing.expectEqual(schema.Status.failed, try status(&s, "INSERT INTO pk (id, v) VALUES (1, 'a') ON CONFLICT DO UPDATE SET v = 'x'"));
}
