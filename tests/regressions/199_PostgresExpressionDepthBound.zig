//! Regression 199: the PostgreSQL expression depth
//! bound rejected oracle-accepted nesting.
//!
//! Bug: PostgreSQL mode carried SQLite's height
//! bound of 1000, so 3000 nested abs calls, a
//! 5000-link operator chain, and 1500 nested CASE
//! forms rejected with too_deep. PostgreSQL 19.0
//! with default max_stack_depth prepares all of
//! them; its bound is a stack resource limit, not
//! a grammar bound. Fix: the PostgreSQL guard is
//! calibrated above the measured default-stack
//! acceptances. Traversal stack use is constant
//! in depth, so the guard bounds memory.

const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

fn nest(open: []const u8, core: []const u8, close: []const u8, levels: usize) ![]u8 {
    var buf: std.ArrayList(u8) = .empty;
    errdefer buf.deinit(testing.allocator);
    try buf.appendSlice(testing.allocator, "SELECT ");
    for (0..levels) |_| try buf.appendSlice(testing.allocator, open);
    try buf.appendSlice(testing.allocator, core);
    for (0..levels) |_| try buf.appendSlice(testing.allocator, close);
    return buf.toOwnedSlice(testing.allocator);
}

test "199: oracle-accepted depth parses and round-trips" {
    const cases = [_]struct { open: []const u8, core: []const u8, close: []const u8, levels: usize }{
        .{ .open = "abs(", .core = "1", .close = ")", .levels = 3000 },
        .{ .open = "CASE WHEN true THEN ", .core = "1", .close = " END", .levels = 1500 },
        .{ .open = "-", .core = "1", .close = "", .levels = 5000 },
    };
    for (cases) |case| {
        const sql = try nest(case.open, case.core, case.close, case.levels);
        defer testing.allocator.free(sql);
        var parsed = try sqlforge.parse(testing.allocator, sql, .postgres);
        defer parsed.deinit();
        const printed = try parsed.printStatementsAlloc(testing.allocator);
        defer testing.allocator.free(printed);
        var reparsed = try sqlforge.parse(testing.allocator, printed, .postgres);
        defer reparsed.deinit();
        try testing.expect(parsed.eqlStatement(
            &parsed.statements[0],
            &reparsed,
            &reparsed.statements[0],
        ));
    }
    // Past the guard the rejection is a positioned
    // too_deep diagnostic, never a crash.
    const deep = try nest("abs(", "1", ")", 9000);
    defer testing.allocator.free(deep);
    var diag: sqlforge.Diagnostic = undefined;
    try testing.expectError(
        error.ParseError,
        sqlforge.parseWithDiagnostic(testing.allocator, deep, .postgres, &diag),
    );
    try testing.expectEqual(sqlforge.diag.Kind.too_deep, diag.kind);
}
