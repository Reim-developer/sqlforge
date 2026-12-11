//! Regression 122: the compound-arm bound is a
//! prepare-stage (schema-check) rejection, not a
//! parse-stage one.
//!
//! Oracle evidence (SQLite 3.46, Python sqlite3):
//! a 501-arm compound fails EXPLAIN and execution
//! with "too many terms in compound SELECT". The
//! message carries no syntax marker: the grammar
//! accepts the statement and the bound fires while
//! preparing (SQLITE_MAX_COMPOUND_SELECT is checked
//! in select preparation, not by the parser). The
//! parser differential therefore classifies the
//! statement as parsed, and sqlforge matches by
//! accepting it in `parse` and rejecting it in
//! schema checking with `too_many_compound_terms`.
//! A 500-arm compound prepares cleanly on both.
//!
//! Fix (Round 3, D1): docs/grammar.md states the
//! bound is checker-enforced; no parser counter was
//! added. This test pins the stage split so a
//! future parser counter cannot silently move the
//! rejection earlier than SQLite's.

const std = @import("std");
const sqlforge = @import("sqlforge");
const schema = sqlforge.schema;

fn compound(alloc: std.mem.Allocator, arms: usize) ![]u8 {
    var out: std.ArrayList(u8) = .empty;
    errdefer out.deinit(alloc);
    for (0..arms) |i| {
        if (i > 0) try out.appendSlice(alloc, " UNION ALL ");
        try out.appendSlice(alloc, "SELECT 1");
    }
    return out.toOwnedSlice(alloc);
}

test "122: 501-arm compound parses but fails schema checking" {
    const alloc = std.testing.allocator;
    const sql = try compound(alloc, 501);
    defer alloc.free(sql);

    var parsed = try sqlforge.parse(alloc, sql, .sqlite);
    defer parsed.deinit();
    try std.testing.expectEqual(@as(usize, 1), parsed.statements.len);

    var s = try schema.fromDdl(alloc, "CREATE TABLE t (a INTEGER);", schema.sqlite);
    defer s.deinit();
    var report = try schema.check(alloc, &s, sql, .{});
    defer report.deinit();
    try std.testing.expectEqual(.failed, report.status);
    var found = false;
    for (report.diagnostics) |d| {
        if (d.kind == .too_many_compound_terms) found = true;
    }
    try std.testing.expect(found);
}

test "122: 500-arm compound parses and checks clean" {
    const alloc = std.testing.allocator;
    const sql = try compound(alloc, 500);
    defer alloc.free(sql);

    var s = try schema.fromDdl(alloc, "CREATE TABLE t (a INTEGER);", schema.sqlite);
    defer s.deinit();
    var report = try schema.check(alloc, &s, sql, .{});
    defer report.deinit();
    try std.testing.expect(report.status != .failed);
}
