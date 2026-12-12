//! Regression 152: the MAINTAIN table privilege
//! rejected in schema checking.
//!
//! Bug: the privilege name table mirrored
//! PostgreSQL 16.2, which has no MAINTAIN
//! privilege, so GRANT MAINTAIN ON TABLE t TO
//! PUBLIC rejected as an unrecognized privilege
//! type although PostgreSQL 19.0 accepts it.
//! Failing behavior: the checker verdict
//! disagreed with the PostgreSQL 19.0 oracle on
//! the GRANT and REVOKE forms.
//! Fix: MAINTAIN joins the privilege names and
//! the table privilege set; it still rejects on
//! targets PostgreSQL does not admit it for.

const std = @import("std");
const sqlforge = @import("sqlforge");
const schema = sqlforge.schema;
const testing = std.testing;

const ddl =
    \\CREATE TABLE t (a int);
    \\CREATE SEQUENCE s;
;

fn expectOk(s: *const schema.Schema, sql: []const u8) !void {
    var report = try schema.check(testing.allocator, s, sql, .{});
    defer report.deinit();
    try testing.expect(report.status != .failed);
}

fn expectFail(s: *const schema.Schema, sql: []const u8) !void {
    var report = try schema.check(testing.allocator, s, sql, .{});
    defer report.deinit();
    try testing.expectEqual(schema.Status.failed, report.status);
}

test "152: maintain privilege follows PostgreSQL 19.0" {
    var s = try schema.fromDdl(testing.allocator, ddl, schema.postgres);
    defer s.deinit();
    try expectOk(&s, "GRANT MAINTAIN ON TABLE t TO PUBLIC");
    try expectOk(&s, "REVOKE MAINTAIN ON TABLE t FROM PUBLIC");
    try expectOk(&s, "GRANT MAINTAIN ON ALL TABLES IN SCHEMA public TO PUBLIC");
    try expectFail(&s, "GRANT MAINTAIN ON SEQUENCE s TO PUBLIC");
}
