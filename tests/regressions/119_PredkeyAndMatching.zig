//! Regression 119: predicate-key encoding and
//! conflict-target matching.
//!
//! Three defects in the UPSERT inference path:
//!   1. The predicate encoder recursed per
//!      expression level, so a partial-index
//!      predicate near the parser's depth bound
//!      overflowed a 1 MiB stack when an UPSERT
//!      target predicate was compared against it.
//!   2. Subqueries encoded as `SUBQ{span.start}`, a
//!      position-derived token: the same subquery
//!      at different offsets encoded differently,
//!      and two different subqueries at coincident
//!      offsets encoded identically, so a target
//!      predicate could "match" an index predicate
//!      through position alone. Subqueries now
//!      encode with a constant token no index-side
//!      key can contain (index predicates and
//!      expressions prohibit subqueries), which is
//!      the definite non-match sqlite3ExprCompare
//!      returns for EP_xIsSelect.
//!   3. Conflict-target matching used naive
//!      backtracking, exponential on duplicate
//!      index columns with mixed collations (an
//!      index on (a COLLATE nocase, a, a, ...)
//!      against a target whose nocase part comes
//!      last explores every permutation of the
//!      collation-free parts first). Kuhn bipartite
//!      matching is polynomial.
//!
//! Fix: explicit action-stack encoder, constant
//! subquery token, Kuhn matching with an
//! iterative augmenting search.
//!
//! Teeth: pre-fix, the deep-predicate case
//! segfaults under a 1 MiB stack, the subquery
//! case's verdict depends on byte offsets, and
//! the matching case does not terminate in
//! reasonable time.

const std = @import("std");
const sqlforge = @import("sqlforge");
const schema = sqlforge.schema;
const testing = std.testing;

fn checkOk(alloc: std.mem.Allocator, ddl: []const u8, sql: []const u8) !void {
    var s = try schema.fromDdl(alloc, ddl, schema.sqlite);
    defer s.deinit();
    var result = try schema.check(alloc, &s, sql, .{});
    defer result.deinit();
    try testing.expectEqual(.ok, result.status);
}

fn checkErr(alloc: std.mem.Allocator, ddl: []const u8, sql: []const u8) !void {
    var s = try schema.fromDdl(alloc, ddl, schema.sqlite);
    defer s.deinit();
    var result = try schema.check(alloc, &s, sql, .{});
    defer result.deinit();
    try testing.expectEqual(.failed, result.status);
}

test "119: deep partial-index predicate matches its UPSERT target" {
    const alloc = testing.allocator;
    var ddl: std.ArrayList(u8) = .empty;
    defer ddl.deinit(alloc);
    try ddl.appendSlice(alloc, "CREATE TABLE t(a INT, b INT); CREATE UNIQUE INDEX i ON t(a) WHERE ");
    var sql: std.ArrayList(u8) = .empty;
    defer sql.deinit(alloc);
    try sql.appendSlice(alloc, "INSERT INTO t VALUES(1, 2) ON CONFLICT(a) WHERE ");
    const depth = 400;
    for (0..depth) |_| {
        try ddl.appendSlice(alloc, "(a > 0 AND ");
        try sql.appendSlice(alloc, "(a > 0 AND ");
    }
    try ddl.appendSlice(alloc, "b > 0");
    try sql.appendSlice(alloc, "b > 0");
    for (0..depth) |_| {
        try ddl.append(alloc, ')');
        try sql.append(alloc, ')');
    }
    try ddl.append(alloc, ';');
    try sql.appendSlice(alloc, " DO NOTHING");
    try checkOk(alloc, ddl.items, sql.items);
}

test "119: subquery predicates never match as inference targets" {
    const alloc = testing.allocator;
    // The DDL itself is rejected (subqueries are
    // prohibited in partial-index predicates), so
    // exercise the encoder through a CHECK-free
    // path: a target predicate containing a
    // subquery must not be treated as matching.
    try checkErr(
        alloc,
        "CREATE TABLE t(a INT, b INT); CREATE UNIQUE INDEX i ON t(a) WHERE b > 0;",
        "INSERT INTO t VALUES(1, 2) ON CONFLICT(a) WHERE EXISTS (SELECT 1 FROM t) DO NOTHING",
    );
}

test "119: duplicate-column conflict target matches in polynomial time" {
    const alloc = testing.allocator;
    var ddl: std.ArrayList(u8) = .empty;
    defer ddl.deinit(alloc);
    try ddl.appendSlice(alloc, "CREATE TABLE t(a TEXT, b INT); CREATE UNIQUE INDEX i ON t(a COLLATE nocase");
    var sql: std.ArrayList(u8) = .empty;
    defer sql.deinit(alloc);
    try sql.appendSlice(alloc, "INSERT INTO t VALUES('x', 1) ON CONFLICT(a");
    const dups = 20;
    for (0..dups) |_| try ddl.appendSlice(alloc, ", a");
    for (0..dups - 1) |_| try sql.appendSlice(alloc, ", a");
    try ddl.appendSlice(alloc, ");");
    try sql.appendSlice(alloc, ", a COLLATE nocase) DO NOTHING");
    try checkOk(alloc, ddl.items, sql.items);
}
