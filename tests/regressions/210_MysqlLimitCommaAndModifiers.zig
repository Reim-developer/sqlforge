//! Regression 210: MySQL SELECT modifiers and the
//! LIMIT offset, count form did not parse at all
//! before the MySQL dialect existed; the first
//! MySQL build rejected "LIMIT 1,1" at the comma
//! because the comma form was gated to SQLite.
//! The comma form and the modifier set now parse
//! under the MySQL descriptor and round-trip.

const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

fn roundTrip(sql: []const u8) !void {
    var parsed = try sqlforge.parse(testing.allocator, sql, .mysql);
    defer parsed.deinit();
    const printed = try parsed.printStatementsAlloc(testing.allocator);
    defer testing.allocator.free(printed);
    var reparsed = try sqlforge.parse(testing.allocator, printed, .mysql);
    defer reparsed.deinit();
    try testing.expect(parsed.eqlStatement(
        &parsed.statements[0],
        &reparsed,
        &reparsed.statements[0],
    ));
}

test "mysql limit comma and modifiers round-trip" {
    try roundTrip("SELECT SQL_CALC_FOUND_ROWS * FROM t LIMIT 1, 1");
    try roundTrip("SELECT HIGH_PRIORITY DISTINCTROW a FROM t LIMIT 10 OFFSET 5");
    try roundTrip("INSERT INTO t VALUES (1) ON DUPLICATE KEY UPDATE a = VALUES(a)");
}
