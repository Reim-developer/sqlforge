//! Regression 169: PostgreSQL ALTER EXTENSION,
//! OPERATOR CLASS and FAMILY, ROUTINE, and
//! SCHEMA forms rejected or unchecked.
//!
//! Bug: ALTER EXTENSION, ALTER OPERATOR CLASS
//! and FAMILY, ALTER and DROP ROUTINE, and
//! ALTER SCHEMA rejected in PostgreSQL mode.
//! Failing behavior: PostgreSQL 19.0 accepts
//! each form and rejects the unknown-object,
//! wrong-method, invalid-strategy, and
//! duplicate-member variants as noted per
//! test.
//! Fix: each form parses, prints, round-trips,
//! registers in derivation, and checks with the
//! decidable verdicts; extension version
//! availability is reported unchecked.

const std = @import("std");
const sqlforge = @import("sqlforge");
const schema = sqlforge.schema;
const testing = std.testing;

fn roundTrips(sql: []const u8) !void {
    var parsed = try sqlforge.parse(testing.allocator, sql, .postgres);
    defer parsed.deinit();
    const printed = try parsed.printStatementsAlloc(testing.allocator);
    defer testing.allocator.free(printed);
    var reparsed = try sqlforge.parse(testing.allocator, printed, .postgres);
    defer reparsed.deinit();
    try testing.expectEqual(parsed.statements.len, reparsed.statements.len);
    for (parsed.statements, reparsed.statements) |*a, *b| {
        try testing.expect(parsed.eqlStatement(a, &reparsed, b));
    }
}

fn rejectsSqlite(sql: []const u8) !void {
    try testing.expectError(
        error.ParseError,
        sqlforge.parse(testing.allocator, sql, .sqlite),
    );
}

fn status(ddl: []const u8, sql: []const u8) !schema.Status {
    var s = try schema.fromDdl(testing.allocator, ddl, schema.postgres);
    defer s.deinit();
    var report = try schema.check(testing.allocator, &s, sql, .{});
    defer report.deinit();
    return report.status;
}

test "169: alter forms round-trip" {
    try roundTrips("ALTER EXTENSION plpgsql UPDATE TO '1.0'");
    try roundTrips("ALTER EXTENSION plpgsql ADD TABLE t");
    try roundTrips("ALTER EXTENSION plpgsql DROP OPERATOR + (int, int)");
    try roundTrips("ALTER OPERATOR FAMILY of1 USING btree ADD OPERATOR 1 < (int, int)");
    try roundTrips("ALTER OPERATOR FAMILY of1 USING btree DROP FUNCTION 1 (int, int)");
    try roundTrips("ALTER ROUTINE rf(int) DEPENDS ON EXTENSION plpgsql");
    try roundTrips("DROP ROUTINE rf(int), rp()");
    try roundTrips("ALTER SCHEMA s1 RENAME TO s2");
    try rejectsSqlite("ALTER EXTENSION plpgsql UPDATE");
    try rejectsSqlite("ALTER SCHEMA s1 RENAME TO s2");
}

test "169: alter checking" {
    try testing.expectEqual(.ok_with_unchecked, try status("", "ALTER EXTENSION plpgsql UPDATE"));
    try testing.expectEqual(.failed, try status("", "ALTER EXTENSION nosuchext UPDATE"));
    try testing.expectEqual(.failed, try status("CREATE TABLE t (i int); ALTER EXTENSION plpgsql ADD TABLE t;", "ALTER EXTENSION plpgsql ADD TABLE t"));
    try testing.expectEqual(.failed, try status("CREATE OPERATOR FAMILY of1 USING btree;", "ALTER OPERATOR FAMILY of1 USING btree ADD OPERATOR 99 < (int, int)"));
    try testing.expectEqual(.ok, try status("CREATE FUNCTION rf(int) RETURNS int LANGUAGE sql AS 'SELECT $1';", "ALTER ROUTINE rf(int) RENAME TO rf2"));
    try testing.expectEqual(.failed, try status("", "ALTER ROUTINE nosuchroutine() RENAME TO x"));
    try testing.expectEqual(.ok, try status("CREATE SCHEMA s1; CREATE TABLE s1.t (i int);", "ALTER SCHEMA s1 RENAME TO s2"));
    try testing.expectEqual(.failed, try status("CREATE SCHEMA s1;", "ALTER SCHEMA s1 RENAME TO pg_bogus"));
}
