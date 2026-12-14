//! Regression 192: qualified typed literal did not
//! round-trip.
//!
//! Bug: s.a 'x' is a typed literal with the
//! schema-qualified type s.a. The printer joined
//! type name words with spaces, emitting s a 'x',
//! which does not re-parse: in typed-literal
//! position only multiword-type words continue a
//! type name. Found by the PostgreSQL mutation
//! fuzzer (seed 0x7067, shard 3, index 35404).
//! Fix: the type-name printer dot-joins a word
//! that cannot continue a multiword type name and
//! space-joins continuation words, so qualified
//! and multiword forms both re-parse.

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

test "qualified and multiword type names round-trip" {
    try roundTrip("SELECT s.a 'x'");
    try roundTrip(
        "INSERT INTO list_parted SELECT 'DISTINCT', " ++
            "s.a', s.a', s.a', s.a', s.a', s.a', s.a",
    );
    try roundTrip("SELECT CAST(x AS pg_catalog.int4)");
    try roundTrip("SELECT x::pg_catalog.int4");
    try roundTrip("SELECT CAST(x AS double precision)");
    try roundTrip("SELECT CAST(x AS timestamp with time zone)");
    try roundTrip("CREATE TABLE t (a pg_catalog.varchar(10))");
}
