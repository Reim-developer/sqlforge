//! Regression 173: PostgreSQL ALTER DEFAULT
//! PRIVILEGES and ALTER LARGE OBJECT rejected,
//! and ALTER TABLESPACE RESET rejected unknown
//! parameters.
//!
//! Bug: ALTER DEFAULT PRIVILEGES and ALTER
//! LARGE OBJECT rejected in PostgreSQL mode,
//! and ALTER TABLESPACE RESET rejected an
//! unknown parameter PostgreSQL accepts.
//! Failing behavior: PostgreSQL 19.0 accepts
//! each form, validates the roles, schemas,
//! and privilege types for the object kind,
//! rejects column default privileges, and
//! accepts an unknown RESET parameter.
//! Fix: each form parses, prints, round-trips,
//! and checks with the decidable verdicts;
//! default privileges and large object
//! existence are reported unchecked, and RESET
//! parameter names are not validated.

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

fn status(ddl: []const u8, sql: []const u8) !schema.Status {
    var s = try schema.fromDdl(testing.allocator, ddl, schema.postgres);
    defer s.deinit();
    var report = try schema.check(testing.allocator, &s, sql, .{});
    defer report.deinit();
    return report.status;
}

test "173: default privileges and large object round-trip" {
    try roundTrips("ALTER DEFAULT PRIVILEGES FOR ROLE app_user IN SCHEMA public GRANT SELECT, INSERT ON TABLES TO PUBLIC WITH GRANT OPTION");
    try roundTrips("ALTER DEFAULT PRIVILEGES REVOKE GRANT OPTION FOR EXECUTE ON ROUTINES FROM PUBLIC CASCADE");
    try roundTrips("ALTER DEFAULT PRIVILEGES GRANT SELECT ON LARGE OBJECTS TO app_user");
    try roundTrips("ALTER LARGE OBJECT 12345 OWNER TO app_user");
    try roundTrips("ALTER TABLESPACE ts1 RESET (bogus_option)");
}

test "173: default privileges checker verdicts" {
    const ddl = "CREATE ROLE app_user; CREATE SCHEMA s1;";
    try testing.expectEqual(.ok_with_unchecked, try status(ddl, "ALTER DEFAULT PRIVILEGES FOR ROLE app_user IN SCHEMA s1 GRANT SELECT ON TABLES TO app_user"));
    try testing.expectEqual(.failed, try status(ddl, "ALTER DEFAULT PRIVILEGES GRANT USAGE ON TABLES TO app_user"));
    try testing.expectEqual(.failed, try status(ddl, "ALTER DEFAULT PRIVILEGES GRANT SELECT (a) ON TABLES TO app_user"));
    try testing.expectEqual(.failed, try status(ddl, "ALTER DEFAULT PRIVILEGES GRANT SELECT ON TABLES TO nosuchrole"));
    try testing.expectEqual(.ok_with_unchecked, try status(ddl, "ALTER LARGE OBJECT 12345 OWNER TO app_user"));
    try testing.expectEqual(.failed, try status(ddl, "ALTER LARGE OBJECT 12345 OWNER TO nosuchrole"));
}
