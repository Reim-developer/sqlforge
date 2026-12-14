//! Regression 185: schema checker panicked on an
//! unnamed SQLite trigger.
//!
//! Bug: SQLite accepts CREATE TRIGGER with no name;
//! the parser leaves name.parts empty. The checker
//! indexed parts[parts.len - 1] for the collision
//! check, underflowing to a garbage name whose
//! interned id overflowed the interner. Found by the
//! seeded mutation fuzzer once it exercised the
//! schema checker on accepted mutations (sqlite
//! seed 0x5eed, shard 0, index 343).
//! Failing behavior: panic in check() on
//! CREATE TRIGGER BEFORE INSERT ON t BEGIN
//! SELECT 1; END.
//! Fix: checkCreateTrigger skips the name collision
//! and resolution block when name.parts is empty;
//! the table and body checks still run. The other
//! empty-name forms (ALTER TABLE ALL IN TABLESPACE,
//! ALTER MATERIALIZED VIEW ALL IN TABLESPACE)
//! already guard before touching the name.

const std = @import("std");
const sqlforge = @import("sqlforge");
const schema = sqlforge.schema;
const testing = std.testing;

fn checkStatus(sql: []const u8) !schema.Status {
    var s = try schema.fromDdl(
        testing.allocator,
        "CREATE TABLE t (a INT, b INT);",
        schema.sqlite,
    );
    defer s.deinit();
    var report = try schema.check(testing.allocator, &s, sql, .{});
    defer report.deinit();
    return report.status;
}

test "unnamed sqlite trigger checks without panicking" {
    const status = try checkStatus(
        "CREATE TRIGGER BEFORE INSERT ON t BEGIN SELECT 1; END",
    );
    try testing.expect(status != .failed);
    const after = try checkStatus(
        "CREATE TRIGGER AFTER UPDATE OF a ON t BEGIN SELECT NEW.a; END",
    );
    try testing.expect(after != .failed);
    const instead = try checkStatus(
        "CREATE TRIGGER INSTEAD OF DELETE ON t BEGIN SELECT 1; END",
    );
    _ = instead;
}

test "unnamed trigger on unknown table fails, not panics" {
    try testing.expectEqual(
        schema.Status.failed,
        try checkStatus(
            "CREATE TRIGGER BEFORE INSERT ON nosuch BEGIN SELECT 1; END",
        ),
    );
}

test "named trigger collision behavior unchanged" {
    var s = try schema.fromDdl(
        testing.allocator,
        "CREATE TABLE t (a INT); CREATE TRIGGER trg BEFORE INSERT ON t BEGIN SELECT 1; END;",
        schema.sqlite,
    );
    defer s.deinit();
    var report = try schema.check(
        testing.allocator,
        &s,
        "CREATE TRIGGER trg BEFORE INSERT ON t BEGIN SELECT 1; END",
        .{},
    );
    defer report.deinit();
    try testing.expectEqual(schema.Status.failed, report.status);
}
