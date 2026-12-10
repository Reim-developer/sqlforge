// Regression 047: EXPLAIN ANALYZE swallowed the
// ANALYZE statement.
//
// Bug: parseExplain always consumed ANALYZE as the
// PostgreSQL option flag, then required a statement.
// Failing behavior: "EXPLAIN ANALYZE" and "EXPLAIN
// ANALYZE t" failed to parse; in SQLite these explain
// the ANALYZE statement. Found by the SQLite
// statement-form audit.
// Fix: ANALYZE is the option only when a statement
// follows it; otherwise the inner statement is the
// ANALYZE statement.

const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

test "regression 047: EXPLAIN of the ANALYZE statement" {
    const cases = [_][]const u8{
        "EXPLAIN ANALYZE",
        "EXPLAIN ANALYZE t",
        "EXPLAIN QUERY PLAN ANALYZE t",
        "EXPLAIN ANALYZE main.t",
    };
    for (cases) |sql| {
        var parsed = try sqlforge.parseOne(testing.allocator, sql, .unified);
        defer parsed.deinit();
        const stmt = parsed.statements[0];
        try testing.expect(stmt.kind == .explain);
        try testing.expect(!stmt.kind.explain.analyze);
        try testing.expect(stmt.kind.explain.statement.kind == .analyze);
    }
}

test "regression 047: EXPLAIN ANALYZE option still parses" {
    var parsed = try sqlforge.parseOne(testing.allocator, "EXPLAIN ANALYZE SELECT 1", .unified);
    defer parsed.deinit();
    const stmt = parsed.statements[0];
    try testing.expect(stmt.kind == .explain);
    try testing.expect(stmt.kind.explain.analyze);
    try testing.expect(stmt.kind.explain.statement.kind == .query);
}
