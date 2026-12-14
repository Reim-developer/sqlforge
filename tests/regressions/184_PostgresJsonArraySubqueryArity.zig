//! Regression 184: schema checker panicked on a
//! JSON_ARRAY subquery with zero result columns.
//!
//! Bug: the JSON_ARRAY subquery completion in the
//! checker machine recorded the subquery-arity
//! diagnostic and then indexed outcome.cols[0]
//! unconditionally. A subquery over an unknown
//! relation yields zero result columns, so checking
//! panicked with an index-out-of-bounds instead of
//! returning a failed report. Found by exercising
//! the checker over the harvested PostgreSQL corpus
//! (tools/mutation_fuzz.zig --roundtrip-corpus).
//! Failing behavior: panic in check() on
//! SELECT JSON_ARRAY(SELECT * FROM nosuch).
//! Fix: the completion guards the empty-columns
//! case like its scalar-subquery and ARRAY-subquery
//! siblings and runs the JSON tail on an
//! unknown-typed operand; the arity diagnostic
//! already records the failure.

const std = @import("std");
const sqlforge = @import("sqlforge");
const schema = sqlforge.schema;
const testing = std.testing;

fn checkStatus(sql: []const u8) !schema.Status {
    var s = try schema.fromDdl(
        testing.allocator,
        "CREATE TABLE t (a INT, b INT);",
        schema.postgres,
    );
    defer s.deinit();
    var report = try schema.check(testing.allocator, &s, sql, .{});
    defer report.deinit();
    return report.status;
}

test "json_array subquery over unknown relation fails, not panics" {
    try testing.expectEqual(
        schema.Status.failed,
        try checkStatus("SELECT JSON_ARRAY(SELECT * FROM nosuch)"),
    );
    try testing.expectEqual(
        schema.Status.failed,
        try checkStatus("SELECT JSON_ARRAY(SELECT a FROM nosuch)"),
    );
}

test "json_array subquery arity cases return reports" {
    // Multi-column and well-formed forms exercise the
    // same completion without the empty-columns path.
    try testing.expectEqual(
        schema.Status.failed,
        try checkStatus("SELECT JSON_ARRAY(SELECT a, b FROM t)"),
    );
    const ok = try checkStatus("SELECT JSON_ARRAY(SELECT a FROM t)");
    try testing.expect(ok != .failed);
    const values = try checkStatus(
        "SELECT JSON_ARRAY(SELECT i FROM (VALUES (1), (2)) foo(i))",
    );
    try testing.expect(values != .failed);
}
