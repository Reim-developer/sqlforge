// Regression 090: printing, comparing, and walking
// long join and set-operation chains overflowed the
// stack (found alongside 088/089).
//
// Bug: the printer recursed on join left operands and
// set-operation left arms, the reflective AST
// comparator recursed through TableExpr and QueryBody
// fields, and the reflective walker recursed the same
// way. All three spines are unbounded (the parser
// loops), so round-tripping a statement with a few
// thousand joins or UNION arms segfaulted.
//
// Fix: each consumer walks the spines in chunks of 64
// with recursion only between chunks. Printer output
// (including set-operation parenthesization),
// comparator verdicts, and walker pre-order are
// unchanged.
const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

fn roundTrip(sql: []const u8) !void {
    const alloc = testing.allocator;
    var parsed = try sqlforge.parse(alloc, sql, .sqlite);
    defer parsed.deinit();
    const printed = try parsed.printStatementsAlloc(alloc);
    defer alloc.free(printed);
    var reparsed = try sqlforge.parse(alloc, printed, .sqlite);
    defer reparsed.deinit();
    try testing.expect(parsed.eqlStatement(
        &parsed.statements[0],
        &reparsed,
        &reparsed.statements[0],
    ));
    try testing.expect(sqlforge.walk.countExprs(&parsed.statements[0]) > 0);
}

test "regression 090: join and set-op chains round-trip" {
    const alloc = testing.allocator;
    {
        // 500 joins: the longest chain whose ON
        // expressions stay within SQLite's
        // expression-height accounting (each join
        // level accumulates), still far beyond any
        // recursive consumer's stack.
        var buf: std.ArrayList(u8) = .empty;
        defer buf.deinit(alloc);
        try buf.appendSlice(alloc, "SELECT people.id FROM people");
        for (0..500) |_| try buf.appendSlice(alloc, " JOIN posts ON posts.author_id = people.id");
        try roundTrip(buf.items);
    }
    {
        var buf: std.ArrayList(u8) = .empty;
        defer buf.deinit(alloc);
        try buf.appendSlice(alloc, "SELECT id FROM people");
        for (0..5_000) |_| try buf.appendSlice(alloc, " UNION ALL SELECT id FROM people");
        try roundTrip(buf.items);
    }
    {
        // Mixed precedences exercise the printer's
        // parenthesization along the spine.
        var buf: std.ArrayList(u8) = .empty;
        defer buf.deinit(alloc);
        try buf.appendSlice(alloc, "SELECT id FROM people");
        for (0..1_000) |_| try buf.appendSlice(alloc, " INTERSECT SELECT id FROM people UNION SELECT id FROM people");
        try roundTrip(buf.items);
    }
}
