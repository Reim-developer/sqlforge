//! Regression 167: PostgreSQL database and
//! ALTER SYSTEM forms rejected or unchecked.
//!
//! Bug: CREATE and ALTER DATABASE, DROP
//! DATABASE, and ALTER SYSTEM rejected in
//! PostgreSQL mode; GRANT and COMMENT ON
//! DATABASE reported the modeled kind
//! unchecked.
//! Failing behavior: PostgreSQL 19.0 accepts
//! each form and rejects the duplicate,
//! unknown-option, invalid-limit, and
//! parameter-context variants as noted per
//! test.
//! Fix: each form parses, prints, round-trips,
//! registers in derivation, and checks with the
//! decidable verdicts; template contents and
//! locale compatibility are reported
//! unchecked.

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

test "167: database and system forms round-trip" {
    try roundTrips("CREATE DATABASE db1 WITH OWNER = postgres CONNECTION LIMIT = 5");
    try roundTrips("CREATE DATABASE db1 TEMPLATE template0 ENCODING 'UTF8' LOCALE_PROVIDER icu ICU_LOCALE 'en' STRATEGY file_copy");
    try roundTrips("ALTER DATABASE db1 SET search_path TO public, pg_catalog");
    try roundTrips("ALTER DATABASE db1 WITH CONNECTION LIMIT 10 ALLOW_CONNECTIONS false");
    try roundTrips("ALTER DATABASE db1 REFRESH COLLATION VERSION");
    try roundTrips("DROP DATABASE IF EXISTS db1 WITH (FORCE)");
    try roundTrips("ALTER SYSTEM SET statement_timeout = '2s'");
    try roundTrips("ALTER SYSTEM RESET ALL");
    try rejectsSqlite("CREATE DATABASE db1");
    try rejectsSqlite("ALTER SYSTEM RESET ALL");
}

test "167: database checking and registration" {
    try testing.expectEqual(.ok_with_unchecked, try status("", "CREATE DATABASE db1"));
    try testing.expectEqual(.failed, try status("CREATE DATABASE db1;", "CREATE DATABASE db1"));
    try testing.expectEqual(.failed, try status("", "CREATE DATABASE db1 CONNECTION LIMIT -2"));
    try testing.expectEqual(.failed, try status("", "CREATE DATABASE db1 BOGUSOPT 1"));
    try testing.expectEqual(.failed, try status("", "CREATE DATABASE db1 TEMPLATE nosuchdb"));
    try testing.expectEqual(.failed, try status("", "DROP DATABASE postgres"));
    try testing.expectEqual(.failed, try status("", "DROP DATABASE template1"));
    try testing.expectEqual(.ok, try status("CREATE DATABASE db1;", "DROP DATABASE db1 WITH (FORCE)"));
    try testing.expectEqual(.failed, try status("", "ALTER DATABASE postgres SET shared_buffers = '128MB'"));
    try testing.expectEqual(.failed, try status("", "ALTER DATABASE postgres SET bogus_guc = 1"));
    try testing.expectEqual(.ok_with_unchecked, try status("", "ALTER DATABASE postgres SET myapp.custom = 'x'"));
}

test "167: alter system checking" {
    try testing.expectEqual(.ok_with_unchecked, try status("", "ALTER SYSTEM SET shared_buffers = '64MB'"));
    try testing.expectEqual(.failed, try status("", "ALTER SYSTEM SET bogus_guc = 1"));
    try testing.expectEqual(.failed, try status("", "ALTER SYSTEM SET server_version = 'x'"));
    try testing.expectEqual(.ok, try status("", "ALTER SYSTEM RESET ALL"));
}
