//! Regression 149: integer and uuid casts to and
//! from bytea rejected in schema checking.
//!
//! Bug: the explicit-cast class matrix kept bytea
//! (blob) casts closed to text, so SELECT i::bytea
//! and SELECT by::int rejected with type_mismatch
//! although PostgreSQL 19.0 provides explicit
//! casts between bytea and smallint, integer,
//! bigint, and uuid in both directions (pg_cast).
//! Failing behavior: the schema differential
//! against PostgreSQL 19.0 diverged on
//! SELECT i::bytea FROM t and SELECT by::int
//! FROM t (oracle accepts, checker rejects).
//! Fix: the cast matrix admits integer to blob,
//! blob to integer, uuid to blob, and blob to
//! uuid; real to bytea and bytea to boolean
//! still reject, as PostgreSQL 19.0 rejects them.

const std = @import("std");
const sqlforge = @import("sqlforge");
const schema = sqlforge.schema;
const testing = std.testing;

const ddl =
    \\CREATE TABLE t (i int, by bytea, u uuid, f double precision, b bool);
;

fn expectOk(s: *const schema.Schema, sql: []const u8) !void {
    var report = try schema.check(testing.allocator, s, sql, .{});
    defer report.deinit();
    try testing.expect(report.status != .failed);
}

fn expectFail(s: *const schema.Schema, sql: []const u8, kind: schema.DiagnosticKind) !void {
    var report = try schema.check(testing.allocator, s, sql, .{});
    defer report.deinit();
    try testing.expectEqual(schema.Status.failed, report.status);
    for (report.diagnostics) |d| {
        if (d.kind == kind) return;
    }
    return error.TestUnexpectedResult;
}

test "149: bytea casts follow the PostgreSQL 19.0 cast set" {
    var s = try schema.fromDdl(testing.allocator, ddl, schema.postgres);
    defer s.deinit();
    try expectOk(&s, "SELECT i::bytea FROM t");
    try expectOk(&s, "SELECT by::int FROM t");
    try expectOk(&s, "SELECT u::bytea FROM t");
    try expectOk(&s, "SELECT by::uuid FROM t");
    try expectFail(&s, "SELECT f::bytea FROM t", .type_mismatch);
    try expectFail(&s, "SELECT by::bool FROM t", .type_mismatch);
}
