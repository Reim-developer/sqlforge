// Regression 118: SQLite prepare-time caps and
// closed namespaces must reject what SQLite rejects.
//
// Bug: the checker accepted index expressions with
// nondeterministic functions and subqueries
// (CREATE INDEX i ON t(random())), function calls
// past SQLITE_MAX_FUNCTION_ARG (127), tables past
// SQLITE_MAX_COLUMN (2000), duplicate WITH table
// names, CREATE VIEW with an unknown schema
// qualifier, and virtual tables on unknown modules
// (classified unchecked instead of rejected). A
// namespace-blind duplicate check also rejected
// temp virtual tables shadowing main tables, and
// modeled-module arguments (fts5 duplicate
// columns and unknown options, rtree arity) went
// unvalidated.
//
// Fix: index-expression determinism and subquery
// checks in checkIndexedColumn; the 127-argument
// cap in the function-call tail (before the
// unknown-function verdict, as SQLite reports it);
// the 2000-column caps on CREATE TABLE, ALTER ADD
// COLUMN, and every result set; duplicate-CTE
// rejection at registration; the view schema
// qualifier check; namespace-aware virtual-table
// duplicates; unknown-module rejection with
// modeled-module argument validation. Every case
// below is oracle-verified and mirrored in the
// schema corpus. Teeth: each reject case is
// accepted (or the temp case rejected) before
// this fix.
const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

const schema = sqlforge.schema;

fn expectStatus(alloc: std.mem.Allocator, s: *const schema.Schema, sql: []const u8, ok: bool) !void {
    var report = try schema.check(alloc, s, sql, .{});
    defer report.deinit();
    if (ok) {
        try testing.expect(report.status != .failed);
    } else {
        try testing.expect(report.status == .failed);
    }
}

test "regression 118: index expressions reject nondeterminism and subqueries" {
    const alloc = testing.allocator;
    var s = try schema.fromDdl(alloc, "CREATE TABLE t (a INT);", schema.sqlite);
    defer s.deinit();
    try expectStatus(alloc, &s, "CREATE INDEX i ON t(random())", false);
    try expectStatus(alloc, &s, "CREATE INDEX i ON t(sqlite_version())", false);
    try expectStatus(alloc, &s, "CREATE INDEX i ON t((SELECT max(a) FROM t))", false);
    try expectStatus(alloc, &s, "CREATE INDEX i ON t(abs(a))", true);
    try expectStatus(alloc, &s, "CREATE INDEX i ON t(date('now'))", true);
}

test "regression 118: function argument cap 127" {
    const alloc = testing.allocator;
    var s = try schema.fromDdl(alloc, "CREATE TABLE t (a INT);", schema.sqlite);
    defer s.deinit();
    for ([_]usize{ 127, 128 }) |n| {
        var sql: std.ArrayList(u8) = .empty;
        defer sql.deinit(alloc);
        try sql.appendSlice(alloc, "SELECT coalesce(");
        for (0..n) |i| {
            if (i > 0) try sql.append(alloc, ',');
            try sql.append(alloc, '1');
        }
        try sql.append(alloc, ')');
        try expectStatus(alloc, &s, sql.items, n == 127);
    }
}

test "regression 118: duplicate CTE names rejected" {
    const alloc = testing.allocator;
    var s = try schema.fromDdl(alloc, "CREATE TABLE t (a INT);", schema.sqlite);
    defer s.deinit();
    try expectStatus(alloc, &s, "WITH x AS (SELECT 1), x AS (SELECT 2) SELECT * FROM x", false);
    try expectStatus(alloc, &s, "WITH X AS (SELECT 1), x AS (SELECT 2) SELECT * FROM x", false);
    try expectStatus(alloc, &s, "WITH x AS (SELECT 1) SELECT * FROM (WITH x AS (SELECT 2) SELECT * FROM x)", true);
}

test "regression 118: view qualifier and virtual-table namespaces" {
    const alloc = testing.allocator;
    var s = try schema.fromDdl(alloc, "CREATE TABLE t (a INT);", schema.sqlite);
    defer s.deinit();
    try expectStatus(alloc, &s, "CREATE VIEW nosuch.v AS SELECT 1", false);
    try expectStatus(alloc, &s, "CREATE VIEW temp.v AS SELECT 1", true);
    try expectStatus(alloc, &s, "CREATE VIRTUAL TABLE temp.t USING fts5(x)", true);
    try expectStatus(alloc, &s, "CREATE VIRTUAL TABLE v USING nosuchmodule(x)", false);
    try expectStatus(alloc, &s, "CREATE VIRTUAL TABLE v USING fts5(a, a)", false);
    try expectStatus(alloc, &s, "CREATE VIRTUAL TABLE v USING fts5(a, nosuchopt='x')", false);
    try expectStatus(alloc, &s, "CREATE VIRTUAL TABLE v USING rtree(id, x0)", false);
    try expectStatus(alloc, &s, "CREATE VIRTUAL TABLE v USING rtree(id, x0, x1)", true);
    try expectStatus(alloc, &s, "CREATE VIRTUAL TABLE v USING fts5(a)", true);
}

test "regression 118: column cap 2000" {
    const alloc = testing.allocator;
    for ([_]usize{ 2000, 2001 }) |n| {
        var ddl: std.ArrayList(u8) = .empty;
        defer ddl.deinit(alloc);
        try ddl.appendSlice(alloc, "CREATE TABLE big (");
        for (0..n) |i| {
            if (i > 0) try ddl.append(alloc, ',');
            try ddl.print(alloc, "c{d} INT", .{i});
        }
        try ddl.append(alloc, ')');
        var empty = try schema.fromDdl(alloc, "", schema.sqlite);
        defer empty.deinit();
        try expectStatus(alloc, &empty, ddl.items, n == 2000);
    }
}
