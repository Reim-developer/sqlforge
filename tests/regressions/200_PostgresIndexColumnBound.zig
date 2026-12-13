//! Regression 200: indexes past 32 columns derived
//! in PostgreSQL mode.
//!
//! Bug: CREATE INDEX with 33 columns, an INCLUDE
//! list pushing the total past 32, and a 33-column
//! primary key all derived. PostgreSQL caps an
//! index at 32 columns with INCLUDE counted
//! (INDEX_MAX_KEYS) and rejects each form. Fix: a
//! max_index_columns dialect bound enforced for
//! CREATE INDEX, table primary-key and unique
//! constraints, and ALTER TABLE ADD CONSTRAINT.

const std = @import("std");
const sqlforge = @import("sqlforge");
const schema = sqlforge.schema;
const testing = std.testing;

fn columns(buf: *std.ArrayList(u8), count: usize) !void {
    for (0..count) |i| {
        if (i > 0) try buf.appendSlice(testing.allocator, ", ");
        try buf.appendSlice(testing.allocator, "a");
    }
}

test "200: index column bound" {
    var buf: std.ArrayList(u8) = .empty;
    defer buf.deinit(testing.allocator);

    try buf.appendSlice(testing.allocator, "CREATE TABLE t (a int); CREATE INDEX i ON t (");
    try columns(&buf, 33);
    try buf.appendSlice(testing.allocator, ");");
    try testing.expectError(
        error.DeriveFailed,
        schema.fromDdl(testing.allocator, buf.items, schema.postgres),
    );

    buf.clearRetainingCapacity();
    try buf.appendSlice(testing.allocator, "CREATE TABLE t (a int); CREATE INDEX i ON t (a) INCLUDE (");
    try columns(&buf, 32);
    try buf.appendSlice(testing.allocator, ");");
    try testing.expectError(
        error.DeriveFailed,
        schema.fromDdl(testing.allocator, buf.items, schema.postgres),
    );

    buf.clearRetainingCapacity();
    try buf.appendSlice(testing.allocator, "CREATE TABLE t (a int, PRIMARY KEY (");
    try columns(&buf, 33);
    try buf.appendSlice(testing.allocator, "));");
    try testing.expectError(
        error.DeriveFailed,
        schema.fromDdl(testing.allocator, buf.items, schema.postgres),
    );

    // 32 columns derive.
    buf.clearRetainingCapacity();
    try buf.appendSlice(testing.allocator, "CREATE TABLE t (a int); CREATE INDEX i ON t (");
    try columns(&buf, 32);
    try buf.appendSlice(testing.allocator, ");");
    var s = try schema.fromDdl(testing.allocator, buf.items, schema.postgres);
    s.deinit();
}
