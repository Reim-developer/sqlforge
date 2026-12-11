// Regression 113: expression-height boundaries at
// FROM subqueries must match SQLite's accounting.
//
// Bug: CI run 48767194693 reported a divergence on
// SELECT * FROM (SELECT <1000-term chain> AS a
// FROM t): the CI oracle rejected with "Expression
// tree is too large (maximum depth 1000)" while
// the checker accepted. Probing pinned the rule:
// a FROM subquery adds no height of its own, so a
// 1000-term chain inside it sits exactly at the
// limit and a 1001-term chain exceeds it, at any
// FROM nesting depth; a WHERE comparison adds one
// unit, so its chain boundary is 999 terms. The
// corpus cases at these boundaries now agree with
// the CI oracle (schema differential 542/542).
//
// Fix: the height accounting from the heap-frame
// round already implements this rule; this
// regression pins the boundaries so a future
// accounting change cannot drift from SQLite
// silently. Teeth: against master 496e99a (before
// SQLite height accounting, parser tree-depth
// bound only) the scalar-subquery 500-term case
// below parses clean, where SQLite rejects it:
// the old bound saw a depth-2 outer tree and
// never accumulated the subquery node's height
// into the inner chain.
const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

fn chain(alloc: std.mem.Allocator, ones: usize) ![]u8 {
    var buf: std.ArrayList(u8) = .empty;
    errdefer buf.deinit(alloc);
    for (0..ones) |i| {
        if (i > 0) try buf.append(alloc, '+');
        try buf.append(alloc, '1');
    }
    return buf.toOwnedSlice(alloc);
}

fn expectParse(alloc: std.mem.Allocator, sql: []const u8, ok: bool) !void {
    if (sqlforge.parse(alloc, sql, .sqlite)) |parsed| {
        var p = parsed;
        p.deinit();
        try testing.expect(ok);
    } else |_| {
        try testing.expect(!ok);
    }
}

fn expectParseFmt(alloc: std.mem.Allocator, comptime fmt: []const u8, args: anytype, ok: bool) !void {
    const sql = try std.fmt.allocPrint(alloc, fmt, args);
    defer alloc.free(sql);
    try expectParse(alloc, sql, ok);
}

test "regression 113: FROM-subquery height boundaries match SQLite" {
    const alloc = testing.allocator;
    const c999 = try chain(alloc, 999);
    defer alloc.free(c999);
    const c1000 = try chain(alloc, 1000);
    defer alloc.free(c1000);
    const c1001 = try chain(alloc, 1001);
    defer alloc.free(c1001);

    // Plain chain: height equals the term count.
    try expectParseFmt(alloc, "SELECT {s}", .{c1000}, true);
    try expectParseFmt(alloc, "SELECT {s}", .{c1001}, false);

    // FROM subquery adds no height of its own.
    try expectParseFmt(alloc, "SELECT * FROM (SELECT {s} AS a FROM t)", .{c1000}, true);
    try expectParseFmt(alloc, "SELECT * FROM (SELECT {s} AS a FROM t)", .{c1001}, false);
    try expectParseFmt(alloc, "SELECT * FROM (SELECT * FROM (SELECT {s} AS a FROM t))", .{c1000}, true);
    try expectParseFmt(alloc, "SELECT * FROM (SELECT * FROM (SELECT {s} AS a FROM t))", .{c1001}, false);

    // A WHERE comparison adds one height unit.
    try expectParseFmt(alloc, "SELECT * FROM t WHERE a={s}", .{c999}, true);
    try expectParseFmt(alloc, "SELECT * FROM t WHERE a={s}", .{c1000}, false);

    // A scalar subquery node accumulates: its own
    // height raises the base its inner expressions
    // are checked against, so the chain boundary
    // inside one subquery level is 499 terms.
    const c499 = try chain(alloc, 499);
    defer alloc.free(c499);
    const c500 = try chain(alloc, 500);
    defer alloc.free(c500);
    try expectParseFmt(alloc, "SELECT (SELECT {s} FROM t)", .{c499}, true);
    try expectParseFmt(alloc, "SELECT (SELECT {s} FROM t)", .{c500}, false);
}
