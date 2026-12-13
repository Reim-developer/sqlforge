//! Regression 205: an empty SET ROLE name printed
//! as an empty quoted identifier, which does not
//! re-parse. Found by the PostgreSQL mutation
//! rerun after the master merge (seed 0x5eed,
//! shard 2, index 592751). PostgreSQL admits the
//! string-literal role form syntactically; the
//! empty name is a semantic error there, not a
//! syntax error.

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

test "empty role name round-trips" {
    try roundTrip("SET ROLE ''");
    try roundTrip("SET SESSION AUTHORIZATION ''");
    try roundTrip("SET LOCAL ROLE ''");
    try roundTrip("SET ROLE 'a b'");
    // The same empty-name class in a function
    // LANGUAGE clause (shard 2, index 1894042).
    try roundTrip(
        "CREATE FUNCTION base_recv(internal) RETURNS base_t " ++
            "LANGUAGE '' AS $$int4recv$$ IMMUTABLE STRICT",
    );
}
