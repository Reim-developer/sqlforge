//! Regression 191: parenthesized partition bound
//! keyword did not round-trip.
//!
//! Bug: FROM ((MINVALUE)) parsed the bound as a
//! column-reference expression; the printer emitted
//! FROM (MINVALUE), which re-parsed as the
//! MINVALUE bound item, a different AST node.
//! PostgreSQL treats the parenthesized form as the
//! bound keyword (oracle: CREATE TABLE ... FOR
//! VALUES FROM ((MINVALUE)) TO (1) succeeds).
//! Found by the PostgreSQL mutation fuzzer
//! (seed 0x7067, shard 2, index 20801).
//! Fix: the bound parser normalizes parenthesized
//! MINVALUE/MAXVALUE to the bound item, and the
//! printer quotes a genuine column of that name.

const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

fn roundTrip(sql: []const u8) !void {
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
    const reprinted = try reparsed.printStatementsAlloc(testing.allocator);
    defer testing.allocator.free(reprinted);
    try testing.expectEqualStrings(printed, reprinted);
}

test "parenthesized partition bounds round-trip" {
    try roundTrip(
        "CREATE TABLE part_gg1 PARTITION OF part_gg " ++
            "FOR VALUES FROM ((MINVALUE)) TO (1)",
    );
    try roundTrip(
        "CREATE TABLE p1 PARTITION OF p " ++
            "FOR VALUES FROM (MINVALUE) TO ((MAXVALUE))",
    );
    try roundTrip(
        "CREATE TABLE p1 PARTITION OF p " ++
            "FOR VALUES FROM ((1)) TO (2)",
    );
    try roundTrip(
        "CREATE TABLE p1 PARTITION OF p " ++
            "FOR VALUES FROM (\"minvalue\") TO (2)",
    );
}
