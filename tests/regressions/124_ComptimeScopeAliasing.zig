//! Regression 124: comptime scope aliasing.
//!
//! The checker's comptime allocation path
//! (`Ctx.create`) returns the address of a
//! function-local comptime cell. If that cell were
//! shared across calls, two scopes (or two schemas)
//! alive in one comptime evaluation would alias:
//! the second allocation would overwrite the first,
//! and name resolution would read the wrong schema.
//!
//! This test pins the behavior with two sibling
//! comptime scopes: two schemas with disjoint table
//! and column names, checked interleaved inside one
//! comptime block, including correlated subqueries
//! that keep several scopes alive at once. Each
//! schema must accept its own queries and reject
//! the other's names.

const std = @import("std");
const sqlforge = @import("sqlforge");
const schema = sqlforge.schema;

const A = schema.comptimeSchema("CREATE TABLE alpha (ax INTEGER PRIMARY KEY, ay TEXT);");
const B = schema.comptimeSchema("CREATE TABLE beta (bx INTEGER PRIMARY KEY, by TEXT);");

test "124: sibling comptime schemas do not alias" {
    const verdicts = comptime blk: {
        @setEvalBranchQuota(10_000_000);
        const a_ok = A.tryCheck("SELECT ax, ay FROM alpha WHERE ax > 1");
        const b_ok = B.tryCheck("SELECT bx, by FROM beta WHERE bx > 1");
        const a_cross = A.tryCheck("SELECT bx FROM alpha");
        const b_cross = B.tryCheck("SELECT ax FROM beta");
        const a_table_cross = A.tryCheck("SELECT * FROM beta");
        const b_table_cross = B.tryCheck("SELECT * FROM alpha");
        break :blk .{
            .a_ok = a_ok.diagnostics.len,
            .b_ok = b_ok.diagnostics.len,
            .a_cross = a_cross.diagnostics.len,
            .b_cross = b_cross.diagnostics.len,
            .a_table_cross = a_table_cross.diagnostics.len,
            .b_table_cross = b_table_cross.diagnostics.len,
            .a_cols = a_ok.result_columns.len,
            .b_cols = b_ok.result_columns.len,
        };
    };
    try std.testing.expectEqual(@as(usize, 0), verdicts.a_ok);
    try std.testing.expectEqual(@as(usize, 0), verdicts.b_ok);
    try std.testing.expect(verdicts.a_cross > 0);
    try std.testing.expect(verdicts.b_cross > 0);
    try std.testing.expect(verdicts.a_table_cross > 0);
    try std.testing.expect(verdicts.b_table_cross > 0);
    try std.testing.expectEqual(@as(usize, 2), verdicts.a_cols);
    try std.testing.expectEqual(@as(usize, 2), verdicts.b_cols);
}

test "124: correlated comptime subqueries keep scopes distinct" {
    const verdicts = comptime blk: {
        @setEvalBranchQuota(10_000_000);
        // Correlated references resolve through the
        // outer scope; aliased scope storage would
        // resolve them against the wrong table.
        const a_corr = A.tryCheck("SELECT ax FROM alpha AS o WHERE EXISTS (SELECT 1 FROM alpha AS i WHERE i.ax = o.ax AND i.ay = o.ay)");
        const b_corr = B.tryCheck("SELECT bx FROM beta AS o WHERE EXISTS (SELECT 1 FROM beta AS i WHERE i.bx = o.bx AND i.by = o.by)");
        const a_bad = A.tryCheck("SELECT ax FROM alpha AS o WHERE EXISTS (SELECT 1 FROM alpha AS i WHERE i.bx = o.ax)");
        const b_bad = B.tryCheck("SELECT bx FROM beta AS o WHERE EXISTS (SELECT 1 FROM beta AS i WHERE i.ax = o.bx)");
        break :blk .{
            .a_corr = a_corr.diagnostics.len,
            .b_corr = b_corr.diagnostics.len,
            .a_bad = a_bad.diagnostics.len,
            .b_bad = b_bad.diagnostics.len,
        };
    };
    try std.testing.expectEqual(@as(usize, 0), verdicts.a_corr);
    try std.testing.expectEqual(@as(usize, 0), verdicts.b_corr);
    try std.testing.expect(verdicts.a_bad > 0);
    try std.testing.expect(verdicts.b_bad > 0);
}

test "124: deeply nested comptime scopes resolve independently" {
    const verdicts = comptime blk: {
        @setEvalBranchQuota(10_000_000);
        // Four scope levels alive at once, each
        // resolving a correlated reference to its
        // parent alias.
        const a_deep = A.tryCheck(
            "SELECT ax FROM alpha AS l1 WHERE EXISTS (SELECT 1 FROM alpha AS l2 WHERE l2.ax = l1.ax AND EXISTS (SELECT 1 FROM alpha AS l3 WHERE l3.ax = l2.ax AND EXISTS (SELECT 1 FROM alpha AS l4 WHERE l4.ay = l3.ay AND l4.ax = l1.ax)))",
        );
        const b_deep = B.tryCheck(
            "SELECT bx FROM beta AS l1 WHERE EXISTS (SELECT 1 FROM beta AS l2 WHERE l2.bx = l1.bx AND EXISTS (SELECT 1 FROM beta AS l3 WHERE l3.bx = l2.bx AND EXISTS (SELECT 1 FROM beta AS l4 WHERE l4.by = l3.by AND l4.bx = l1.bx)))",
        );
        break :blk .{ .a_deep = a_deep.diagnostics.len, .b_deep = b_deep.diagnostics.len };
    };
    try std.testing.expectEqual(@as(usize, 0), verdicts.a_deep);
    try std.testing.expectEqual(@as(usize, 0), verdicts.b_deep);
}
