//! Regression 129: the PostgreSQL schema dialect was
//! parked behind error.NotImplemented.
//!
//! Bug: schema.fromDdl and schema.check with
//! schema.postgres returned error.NotImplemented, and
//! the compile-time layer rejected the dialect, so no
//! PostgreSQL prepare-stage verdict was available.
//! Failing behavior: derivation of the DDL below
//! failed before any checking, and prepare-time type
//! errors (text compared with integer, an invalid
//! integer literal, an unknown function) had no
//! verdict at all.
//! Fix: per-behavior Dialect fields replace the
//! strict_types god-flag; derivation and checking run
//! for schema.postgres at runtime and compile time,
//! mirroring PostgreSQL 16.2 prepare verdicts. NOT
//! NULL omission stays accepted, as prepare accepts
//! it.

const std = @import("std");
const sqlforge = @import("sqlforge");
const schema = sqlforge.schema;
const testing = std.testing;

const ddl =
    \\CREATE TABLE people (
    \\    id int GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    \\    name text NOT NULL,
    \\    age int,
    \\    active bool NOT NULL DEFAULT true,
    \\    profile jsonb,
    \\    tags text[]
    \\);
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

test "129: postgres derivation and prepare typing" {
    var s = try schema.fromDdl(testing.allocator, ddl, schema.postgres);
    defer s.deinit();
    try expectOk(&s, "SELECT id, length(name) FROM people WHERE active");
    try expectOk(&s, "INSERT INTO people (age) VALUES (36)");
    try expectFail(&s, "SELECT id FROM people WHERE name = 42", .type_mismatch);
    try expectFail(&s, "INSERT INTO people (age) VALUES ('abc')", .invalid_literal);
    try expectFail(&s, "SELECT nosuchfn(name) FROM people", .unknown_function);
    try expectFail(&s, "SELECT id, count(*) FROM people", .ungrouped_column);
}

const People = schema.comptimeSchemaWith(ddl, .{ .dialect = schema.postgres });

test "129: postgres comptime derivation and checking" {
    const Q = People.check("SELECT id, name FROM people WHERE active");
    try testing.expectEqual(@as(usize, 2), Q.result_columns.len);
    const outcome = People.tryCheck("SELECT name = 42 FROM people");
    try testing.expect(outcome.diagnostics.len > 0);
    try testing.expectEqual(schema.DiagnosticKind.type_mismatch, outcome.diagnostics[0].kind);
}
