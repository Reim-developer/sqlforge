//! Regression 131: PostgreSQL catalog functions,
//! partitioning derivation, and auto-updatable views
//! had no schema verdicts.
//!
//! Bug: schema.postgres returned
//! error.NotImplemented, so catalog signature
//! checking (argument classes, ordered-set and
//! hypothetical-set aggregates), partitioned table
//! derivation, and simple-view DML were unchecked.
//! Failing behavior: length(integer) and a
//! hypothetical-set call with no direct argument
//! must reject, a partition must derive with the
//! parent columns, and DML on a simple view must
//! accept while DML on an aggregate view rejects.
//! Fix: the pg_catalog 16.2 function, type, and
//! collation tables are generated from the server
//! catalogs and matched by signature; partitioning
//! and view updatability are modeled in derivation.

const std = @import("std");
const sqlforge = @import("sqlforge");
const schema = sqlforge.schema;
const testing = std.testing;

const ddl =
    \\CREATE TABLE t (i int, s text);
    \\CREATE TABLE parent (id int, region text) PARTITION BY LIST (region);
    \\CREATE TABLE parent_eu PARTITION OF parent FOR VALUES IN ('eu');
    \\CREATE VIEW vw AS SELECT id, region FROM parent;
    \\CREATE VIEW vagg AS SELECT count(*) AS c FROM parent;
;

fn status(s: *const schema.Schema, sql: []const u8) !schema.Status {
    var report = try schema.check(testing.allocator, s, sql, .{});
    defer report.deinit();
    return report.status;
}

test "131: catalog signatures, partitions, views" {
    var s = try schema.fromDdl(testing.allocator, ddl, schema.postgres);
    defer s.deinit();
    try testing.expect(s.table("parent_eu") != null);
    try testing.expect(try status(&s, "SELECT length(s) FROM t") != .failed);
    try testing.expectEqual(schema.Status.failed, try status(&s, "SELECT length(i) FROM t"));
    try testing.expect(try status(&s, "SELECT percentile_cont(0.5) WITHIN GROUP (ORDER BY i) FROM t") != .failed);
    try testing.expectEqual(schema.Status.failed, try status(&s, "SELECT rank() WITHIN GROUP (ORDER BY i) FROM t"));
    try testing.expect(try status(&s, "SELECT id, region FROM parent_eu") != .failed);
    try testing.expect(try status(&s, "INSERT INTO vw (id, region) VALUES (1, 'eu')") != .failed);
    try testing.expectEqual(schema.Status.failed, try status(&s, "INSERT INTO vagg (c) VALUES (1)"));
    try testing.expect(try status(&s, "SELECT id INTO new_table FROM parent") != .failed);
    try testing.expectEqual(schema.Status.failed, try status(&s, "SELECT id INTO parent FROM parent"));
}
