//! Regression 123: a FROM clause past the term bound
//! reports exactly one `too_many_from_terms`
//! diagnostic.
//!
//! The bound check used two independent `if`s, so a
//! 201-term FROM clause (past both the 200-term
//! bound and the 64-table join bound) emitted two
//! diagnostics for one clause. SQLite reports one
//! prepare error per clause. Fix (Round 3, D7): the
//! join bound is an `else if` under the term bound,
//! and both messages format from the named bound
//! constants (`max_from_terms`, `max_join_tables`).
//!
//! Teeth: restoring the second `if` makes the
//! 201-term case report two diagnostics and fails
//! this test.

const std = @import("std");
const sqlforge = @import("sqlforge");
const schema = sqlforge.schema;

fn fromClause(alloc: std.mem.Allocator, terms: usize) ![]u8 {
    var out: std.ArrayList(u8) = .empty;
    errdefer out.deinit(alloc);
    try out.appendSlice(alloc, "SELECT * FROM ");
    for (0..terms) |i| {
        if (i > 0) try out.appendSlice(alloc, ", ");
        try out.print(alloc, "t{d}", .{i});
    }
    return out.toOwnedSlice(alloc);
}

fn countKind(alloc: std.mem.Allocator, sql: []const u8) !usize {
    var s = try schema.fromDdl(alloc, "CREATE TABLE t0 (a INTEGER);", schema.sqlite);
    defer s.deinit();
    var report = try schema.check(alloc, &s, sql, .{});
    defer report.deinit();
    var n: usize = 0;
    for (report.diagnostics) |d| {
        if (d.kind == .too_many_from_terms) n += 1;
    }
    return n;
}

test "123: 201 FROM terms report one diagnostic" {
    const alloc = std.testing.allocator;
    const sql = try fromClause(alloc, 201);
    defer alloc.free(sql);
    try std.testing.expectEqual(@as(usize, 1), try countKind(alloc, sql));
}

test "123: 65 FROM terms report one diagnostic" {
    const alloc = std.testing.allocator;
    const sql = try fromClause(alloc, 65);
    defer alloc.free(sql);
    try std.testing.expectEqual(@as(usize, 1), try countKind(alloc, sql));
}

test "123: 64 FROM terms report none" {
    const alloc = std.testing.allocator;
    const sql = try fromClause(alloc, 64);
    defer alloc.free(sql);
    try std.testing.expectEqual(@as(usize, 0), try countKind(alloc, sql));
}
