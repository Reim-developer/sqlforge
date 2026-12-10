//! Regression 003: aggregates inside scalar-function
//! arguments were rejected.
//!
//! Bug: checkFunctionCall checked every function's
//! arguments with aggregates forbidden, so legal queries
//! such as `SELECT coalesce(max(x), 0) FROM t` failed with
//! "aggregate function not allowed here" plus a spurious
//! "nested aggregate function" for the scalar call. Window
//! calls had the same defect: `lag(sum(x)) OVER ()` and
//! `sum(sum(x)) OVER ()` were rejected, although window
//! arguments are evaluated after grouping.
//!
//! Fix: argument contexts follow SQL evaluation order.
//! Plain aggregate arguments forbid aggregates and window
//! functions; window-call arguments permit aggregates;
//! scalar-call arguments inherit the surrounding context.
//! FILTER and WITHIN GROUP keep row-level contexts.

const std = @import("std");
const sqlforge = @import("sqlforge");
const schema = sqlforge.schema;

fn expectStatus(sql: []const u8, want: schema.Status) !void {
    const alloc = std.testing.allocator;
    var s = try schema.fromDdl(alloc, "CREATE TABLE t (x INTEGER, y INTEGER);", schema.sqlite);
    defer s.deinit();
    var report = try schema.check(alloc, &s, sql, .{});
    defer report.deinit();
    try std.testing.expectEqual(want, report.status);
}

test "aggregate inside scalar argument is accepted" {
    try expectStatus("SELECT coalesce(max(x), 0) FROM t", .ok);
    try expectStatus("SELECT abs(sum(x)) FROM t", .ok);
    try expectStatus("SELECT coalesce(sum(x), 0) FROM t GROUP BY y", .ok);
}

test "window call arguments permit aggregates" {
    try expectStatus("SELECT lag(sum(x)) OVER () FROM t", .ok);
    try expectStatus("SELECT sum(sum(x)) OVER () FROM t", .ok);
    try expectStatus("SELECT abs(row_number() OVER ()) FROM t", .ok);
    try expectStatus("SELECT lag(x) OVER (PARTITION BY sum(y)) FROM t", .ok);
}

test "nested aggregates and window misuse still fail" {
    try expectStatus("SELECT sum(abs(sum(x))) FROM t", .failed);
    try expectStatus("SELECT sum(row_number() OVER ()) FROM t", .failed);
    try expectStatus("SELECT lag(lag(x) OVER ()) OVER () FROM t", .failed);
    try expectStatus("SELECT sum(x) FILTER (WHERE max(x) > 0) FROM t", .failed);
    try expectStatus("SELECT abs(sum(x)) FROM t WHERE abs(sum(x)) > 0", .failed);
}
