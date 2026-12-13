//! Regression 168: PostgreSQL event trigger
//! and statistics kinds rejected or unchecked.
//!
//! Bug: CREATE and ALTER EVENT TRIGGER,
//! CREATE and ALTER STATISTICS, and their DROP
//! forms rejected in PostgreSQL mode; COMMENT
//! ON EVENT TRIGGER and STATISTICS reported
//! the modeled kinds unchecked.
//! Failing behavior: PostgreSQL 19.0 accepts
//! each form and rejects the duplicate,
//! unknown-event, unknown-tag, wrong-return,
//! and single-column variants as noted per
//! test.
//! Fix: each form parses, prints, round-trips,
//! registers in derivation, and checks with the
//! decidable verdicts; event trigger function
//! behavior is reported unchecked.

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

const etf = "CREATE FUNCTION etf() RETURNS event_trigger LANGUAGE plpgsql AS $$ BEGIN END $$;";

test "168: event trigger and statistics forms round-trip" {
    try roundTrips("CREATE EVENT TRIGGER et1 ON sql_drop WHEN TAG IN ('DROP TABLE') EXECUTE FUNCTION etf()");
    try roundTrips("ALTER EVENT TRIGGER et1 ENABLE REPLICA");
    try roundTrips("CREATE STATISTICS stat1 (ndistinct, mcv) ON (a + b), c FROM st");
    try roundTrips("CREATE STATISTICS ON a, b FROM st");
    try roundTrips("ALTER STATISTICS stat1 SET STATISTICS -1");
    try roundTrips("DROP EVENT TRIGGER et1, et2 CASCADE");
    try roundTrips("DROP STATISTICS IF EXISTS stat1");
    try rejectsSqlite("CREATE EVENT TRIGGER et1 ON ddl_command_end EXECUTE FUNCTION etf()");
    try rejectsSqlite("CREATE STATISTICS stat1 ON a, b FROM st");
}

test "168: event trigger checking and registration" {
    try testing.expectEqual(.ok_with_unchecked, try status(etf, "CREATE EVENT TRIGGER et1 ON ddl_command_end EXECUTE FUNCTION etf()"));
    try testing.expectEqual(.failed, try status(etf ++ " CREATE EVENT TRIGGER et1 ON ddl_command_end EXECUTE FUNCTION etf();", "CREATE EVENT TRIGGER et1 ON ddl_command_end EXECUTE FUNCTION etf()"));
    try testing.expectEqual(.failed, try status(etf, "CREATE EVENT TRIGGER et1 ON bogus_event EXECUTE FUNCTION etf()"));
    try testing.expectEqual(.failed, try status(etf, "CREATE EVENT TRIGGER et1 ON ddl_command_end WHEN TAG IN ('BOGUS TAG') EXECUTE FUNCTION etf()"));
    try testing.expectEqual(.failed, try status("CREATE FUNCTION trgf() RETURNS trigger LANGUAGE plpgsql AS $$ BEGIN RETURN NEW; END $$;", "CREATE EVENT TRIGGER et1 ON ddl_command_end EXECUTE FUNCTION trgf()"));
    try testing.expectEqual(.failed, try status(etf ++ " CREATE EVENT TRIGGER et1 ON ddl_command_end EXECUTE FUNCTION etf(); CREATE ROLE role1;", "ALTER EVENT TRIGGER et1 OWNER TO role1"));
    try testing.expectEqual(.failed, try status(etf ++ " CREATE EVENT TRIGGER et1 ON ddl_command_end EXECUTE FUNCTION etf();", "DROP FUNCTION etf()"));
}

test "168: statistics checking and registration" {
    try testing.expectEqual(.ok, try status("CREATE TABLE st (a int, b int);", "CREATE STATISTICS stat1 ON a, b FROM st"));
    try testing.expectEqual(.failed, try status("CREATE TABLE st (a int, b int);", "CREATE STATISTICS stat1 ON a FROM st"));
    try testing.expectEqual(.failed, try status("CREATE TABLE st (a int, b int);", "CREATE STATISTICS stat1 (bogus) ON a, b FROM st"));
    try testing.expectEqual(.failed, try status("CREATE TABLE st (a int, b int);", "CREATE STATISTICS stat1 ON a, a FROM st"));
    try testing.expectEqual(.failed, try status("CREATE TABLE st (a int, b int); CREATE STATISTICS stat1 ON a, b FROM st;", "ALTER STATISTICS stat1 SET STATISTICS -2"));
    try testing.expectEqual(.ok, try status("CREATE TABLE st (a int, b int); CREATE STATISTICS stat1 ON a, b FROM st;", "DROP STATISTICS stat1"));
}
