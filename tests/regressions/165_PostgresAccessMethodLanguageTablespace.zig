//! Regression 165: PostgreSQL access method,
//! language, and tablespace kinds rejected or
//! unchecked.
//!
//! Bug: CREATE ACCESS METHOD, CREATE and ALTER
//! LANGUAGE, CREATE and ALTER TABLESPACE, and
//! their DROP forms rejected in PostgreSQL
//! mode; USING, LANGUAGE, and TABLESPACE
//! clauses resolved only against the built-in
//! sets, so a user access method, language, or
//! tablespace could never be named.
//! Failing behavior: PostgreSQL 19.0 accepts
//! each form and rejects the duplicate,
//! unknown-handler, wrong-kind, invalid-option,
//! and dependent-object variants as noted per
//! test.
//! Fix: each form parses, prints, round-trips,
//! registers in derivation, and checks with the
//! decidable verdicts; handler behavior, the
//! tablespace directory, and handler-less
//! language extension availability are reported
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

test "165: access method, language, tablespace forms round-trip" {
    try roundTrips("CREATE ACCESS METHOD am1 TYPE INDEX HANDLER bthandler");
    try roundTrips("CREATE ACCESS METHOD am1 TYPE TABLE HANDLER heap_tableam_handler");
    try roundTrips("CREATE OR REPLACE TRUSTED PROCEDURAL LANGUAGE l1 HANDLER plpgsql_call_handler INLINE plpgsql_inline_handler VALIDATOR plpgsql_validator");
    try roundTrips("CREATE LANGUAGE l1");
    try roundTrips("ALTER LANGUAGE l1 RENAME TO l2");
    try roundTrips("ALTER LANGUAGE l1 OWNER TO postgres");
    try roundTrips("CREATE TABLESPACE ts1 OWNER postgres LOCATION '/tmp/x' WITH (seq_page_cost = 1.5, effective_io_concurrency = 10)");
    try roundTrips("ALTER TABLESPACE ts1 SET (random_page_cost = 2)");
    try roundTrips("ALTER TABLESPACE ts1 RESET (seq_page_cost, random_page_cost)");
    try roundTrips("DROP ACCESS METHOD am1, am2 CASCADE");
    try roundTrips("DROP LANGUAGE l1 CASCADE");
    try roundTrips("DROP TABLESPACE IF EXISTS ts1");
    try rejectsSqlite("CREATE ACCESS METHOD am1 TYPE INDEX HANDLER bthandler");
    try rejectsSqlite("CREATE LANGUAGE l1 HANDLER plpgsql_call_handler");
    try rejectsSqlite("CREATE TABLESPACE ts1 LOCATION '/tmp/x'");
}

test "165: access method checking and registration" {
    try testing.expectEqual(.ok_with_unchecked, try status("", "CREATE ACCESS METHOD am1 TYPE INDEX HANDLER bthandler"));
    try testing.expectEqual(.failed, try status("CREATE ACCESS METHOD am1 TYPE INDEX HANDLER bthandler;", "CREATE ACCESS METHOD am1 TYPE INDEX HANDLER bthandler"));
    try testing.expectEqual(.failed, try status("", "CREATE ACCESS METHOD am1 TYPE TABLE HANDLER bthandler"));
    try testing.expectEqual(.failed, try status("", "CREATE ACCESS METHOD am1 TYPE INDEX HANDLER nosuchhandler"));
    try testing.expectEqual(.ok, try status("CREATE ACCESS METHOD am1 TYPE TABLE HANDLER heap_tableam_handler;", "CREATE TABLE t (i int) USING am1"));
    try testing.expectEqual(.failed, try status("CREATE ACCESS METHOD am1 TYPE INDEX HANDLER bthandler;", "CREATE TABLE t (i int) USING am1"));
    try testing.expectEqual(.failed, try status("CREATE TABLE t (i int);", "CREATE INDEX i1 ON t USING heap (i)"));
    try testing.expectEqual(.failed, try status("CREATE ACCESS METHOD am1 TYPE TABLE HANDLER heap_tableam_handler; CREATE TABLE t (i int) USING am1;", "DROP ACCESS METHOD am1"));
    try testing.expectEqual(.ok, try status("CREATE ACCESS METHOD am1 TYPE TABLE HANDLER heap_tableam_handler; CREATE TABLE t (i int) USING am1;", "DROP ACCESS METHOD am1 CASCADE"));
    try testing.expectEqual(.failed, try status("", "DROP ACCESS METHOD btree"));
}

test "165: language checking and registration" {
    try testing.expectEqual(.ok_with_unchecked, try status("", "CREATE LANGUAGE l1 HANDLER plpgsql_call_handler"));
    try testing.expectEqual(.failed, try status("CREATE LANGUAGE l1 HANDLER plpgsql_call_handler;", "CREATE LANGUAGE l1 HANDLER plpgsql_call_handler"));
    try testing.expectEqual(.ok_with_unchecked, try status("CREATE LANGUAGE l1 HANDLER plpgsql_call_handler;", "CREATE FUNCTION f() RETURNS int LANGUAGE l1 AS 'begin return 1; end'"));
    try testing.expectEqual(.failed, try status("", "CREATE FUNCTION f() RETURNS int LANGUAGE l1 AS 'x'"));
    try testing.expectEqual(.failed, try status("CREATE LANGUAGE l1 HANDLER plpgsql_call_handler; CREATE FUNCTION f() RETURNS int LANGUAGE l1 AS 'begin return 1; end';", "DROP LANGUAGE l1"));
    try testing.expectEqual(.failed, try status("CREATE LANGUAGE l1 HANDLER plpgsql_call_handler;", "GRANT USAGE ON LANGUAGE l1 TO PUBLIC"));
    try testing.expectEqual(.ok_with_unchecked, try status("CREATE TRUSTED LANGUAGE l1 HANDLER plpgsql_call_handler;", "GRANT USAGE ON LANGUAGE l1 TO PUBLIC"));
    try testing.expectEqual(.failed, try status("", "DROP LANGUAGE plpgsql"));
}

test "165: tablespace checking and registration" {
    try testing.expectEqual(.ok_with_unchecked, try status("", "CREATE TABLESPACE ts1 LOCATION '/tmp/x'"));
    try testing.expectEqual(.failed, try status("", "CREATE TABLESPACE ts1 LOCATION 'relative'"));
    try testing.expectEqual(.failed, try status("", "CREATE TABLESPACE ts1 LOCATION '/tmp/x' WITH (bogus = 1)"));
    try testing.expectEqual(.failed, try status("", "CREATE TABLESPACE ts1 LOCATION '/tmp/x' WITH (seq_page_cost = -1)"));
    try testing.expectEqual(.ok, try status("CREATE TABLESPACE ts1 LOCATION '/tmp/x';", "CREATE TABLE t (i int) TABLESPACE ts1"));
    try testing.expectEqual(.failed, try status("", "CREATE TABLE t (i int) TABLESPACE ts1"));
    try testing.expectEqual(.failed, try status("CREATE TABLESPACE ts1 LOCATION '/tmp/x'; CREATE TABLE t (i int) TABLESPACE ts1;", "DROP TABLESPACE ts1"));
    try testing.expectEqual(.failed, try status("", "CREATE TABLE t (i int) TABLESPACE pg_global"));
}
