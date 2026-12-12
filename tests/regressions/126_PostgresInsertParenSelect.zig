//! Regression 126: PostgreSQL INSERT with a
//! parenthesized query source was rejected.
//!
//! Bug: INSERT INTO t (SELECT ...) read the
//! parenthesized query as a target column list and
//! failed on SELECT. The PostgreSQL 16.2 oracle
//! accepts the form (regression insert.sql); SQLite
//! rejects it, so the column-list reading is
//! dialect-relative.
//! Failing behavior: "INSERT INTO t (SELECT 1)"
//! rejected in PostgreSQL mode.
//! Fix: in PostgreSQL mode a parenthesized query
//! after the target table is the insert source.

const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

test "126: postgres insert parenthesized query source" {
    const cases = [_][]const u8{
        "INSERT INTO t (SELECT 1, NULL)",
        "INSERT INTO t (VALUES (1), (2))",
        "INSERT INTO t (TABLE u)",
    };
    for (cases) |sql| {
        var parsed = try sqlforge.parseOne(testing.allocator, sql, .postgres);
        defer parsed.deinit();
        const printed = try parsed.printStatementsAlloc(testing.allocator);
        defer testing.allocator.free(printed);
        var reparsed = try sqlforge.parseOne(testing.allocator, printed, .postgres);
        defer reparsed.deinit();
        try testing.expect(parsed.eqlStatement(
            &parsed.statements[0],
            &reparsed,
            &reparsed.statements[0],
        ));
    }
    // SQLite rejects the parenthesized source form.
    try testing.expectError(
        error.ParseError,
        sqlforge.parseOne(testing.allocator, "INSERT INTO t (SELECT 1)", .sqlite),
    );
    // A real column list still parses in both modes.
    var pg = try sqlforge.parseOne(testing.allocator, "INSERT INTO t (a, b) VALUES (1, 2)", .postgres);
    defer pg.deinit();
}
