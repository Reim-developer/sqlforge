//! Regression 163: PostgreSQL replication and
//! foreign-data object kinds rejected or
//! unchecked.
//!
//! Bug: CREATE, ALTER, and DROP PUBLICATION,
//! SUBSCRIPTION, FOREIGN DATA WRAPPER, SERVER,
//! FOREIGN TABLE, and USER MAPPING rejected in
//! PostgreSQL mode, and COMMENT ON, GRANT, and
//! IMPORT FOREIGN SCHEMA reported the modeled
//! kinds unchecked.
//! Failing behavior: PostgreSQL 19.0 accepts
//! each form and rejects the duplicate,
//! unknown-member, invalid-option, and
//! dependent-object variants as noted per test.
//! Fix: each form parses, prints, round-trips,
//! registers in derivation, and checks with the
//! decidable verdicts; remote properties are
//! reported unchecked.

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

fn rejectsPostgres(sql: []const u8) !void {
    try testing.expectError(
        error.ParseError,
        sqlforge.parse(testing.allocator, sql, .postgres),
    );
}

fn rejectsSqlite(sql: []const u8) !void {
    try testing.expectError(
        error.ParseError,
        sqlforge.parse(testing.allocator, sql, .sqlite),
    );
}

fn status(ddl: []const u8, sql: []const u8) !schema.Status {
    var derive_report: schema.Report = undefined;
    var s = schema.fromDdlWithDiagnostic(
        testing.allocator,
        ddl,
        schema.postgres,
        &derive_report,
    ) catch |err| {
        for (derive_report.diagnostics) |diag| {
            std.debug.print("derive diag: {s}\n", .{diag.message});
        }
        derive_report.deinit();
        return err;
    };
    defer s.deinit();
    var report = try schema.check(testing.allocator, &s, sql, .{});
    defer report.deinit();
    return report.status;
}

const base_ddl =
    \\CREATE TABLE t (a int, b text);
    \\CREATE TABLE u (a int);
    \\CREATE SCHEMA s1;
    \\CREATE TABLE s1.v (a int);
    \\CREATE SEQUENCE seq;
    \\CREATE VIEW vw AS SELECT a FROM t;
    \\CREATE ROLE app_user;
    \\CREATE PUBLICATION pub FOR TABLE t;
    \\CREATE SUBSCRIPTION sub CONNECTION 'dbname=x'
    \\  PUBLICATION remote_pub WITH (connect = false);
    \\
;

test "publication forms parse and round-trip" {
    try roundTrips("CREATE PUBLICATION p");
    try roundTrips("CREATE PUBLICATION p FOR TABLE t");
    try roundTrips("CREATE PUBLICATION p FOR TABLE ONLY t (a, b) WHERE (a > 0), u");
    try roundTrips("CREATE PUBLICATION p FOR TABLE t *, TABLES IN SCHEMA s1, public");
    try roundTrips("CREATE PUBLICATION p FOR TABLES IN SCHEMA CURRENT_SCHEMA");
    try roundTrips("CREATE PUBLICATION p FOR ALL TABLES");
    try roundTrips("CREATE PUBLICATION p FOR ALL TABLES EXCEPT (TABLE u, ONLY t)");
    try roundTrips("CREATE PUBLICATION p FOR ALL TABLES, ALL SEQUENCES");
    try roundTrips("CREATE PUBLICATION p FOR TABLE t WITH (publish = 'insert,update', publish_via_partition_root = true, publish_generated_columns = 'stored')");
    try roundTrips("ALTER PUBLICATION p ADD TABLE u, TABLES IN SCHEMA s1");
    try roundTrips("ALTER PUBLICATION p DROP TABLE ONLY u, TABLES IN SCHEMA s1");
    try roundTrips("ALTER PUBLICATION p SET TABLE t (a) WHERE (a > 0)");
    try roundTrips("ALTER PUBLICATION p SET ALL TABLES EXCEPT (TABLE u)");
    try roundTrips("ALTER PUBLICATION p SET (publish = 'delete')");
    try roundTrips("ALTER PUBLICATION p RENAME TO q");
    try roundTrips("ALTER PUBLICATION p OWNER TO app_user");
    try roundTrips("DROP PUBLICATION p, q CASCADE");
    try roundTrips("DROP PUBLICATION IF EXISTS p");
    try rejectsPostgres("CREATE PUBLICATION p FOR ALL TABLES, TABLE t");
    try rejectsPostgres("CREATE PUBLICATION p FOR TABLE t, ALL SEQUENCES");
    try rejectsPostgres("ALTER PUBLICATION p ADD ALL TABLES");
    try rejectsPostgres("ALTER PUBLICATION p DROP TABLE t (a)");
    try rejectsSqlite("CREATE PUBLICATION p FOR TABLE t");
}

test "publication checker verdicts" {
    try testing.expectEqual(schema.Status.ok, try status(base_ddl, "CREATE PUBLICATION p2 FOR TABLE u (a) WHERE (a > 0)"));
    try testing.expectEqual(schema.Status.ok, try status(base_ddl, "CREATE PUBLICATION p2 FOR ALL TABLES EXCEPT (TABLE u), ALL SEQUENCES"));
    try testing.expectEqual(schema.Status.failed, try status(base_ddl, "CREATE PUBLICATION pub FOR TABLE u"));
    try testing.expectEqual(schema.Status.failed, try status(base_ddl, "CREATE PUBLICATION p2 FOR TABLE nosuch"));
    try testing.expectEqual(schema.Status.failed, try status(base_ddl, "CREATE PUBLICATION p2 FOR TABLE t (nosuch)"));
    try testing.expectEqual(schema.Status.failed, try status(base_ddl, "CREATE PUBLICATION p2 FOR TABLE t (a, a)"));
    try testing.expectEqual(schema.Status.failed, try status(base_ddl, "CREATE PUBLICATION p2 FOR TABLE t WHERE (nosuch > 0)"));
    try testing.expectEqual(schema.Status.failed, try status(base_ddl, "CREATE PUBLICATION p2 FOR TABLE t WHERE (b)"));
    try testing.expectEqual(schema.Status.failed, try status(base_ddl, "CREATE PUBLICATION p2 FOR TABLE t WHERE (EXISTS (SELECT 1))"));
    try testing.expectEqual(schema.Status.failed, try status(base_ddl, "CREATE PUBLICATION p2 FOR TABLE vw"));
    try testing.expectEqual(schema.Status.failed, try status(base_ddl, "CREATE PUBLICATION p2 FOR TABLE seq"));
    try testing.expectEqual(schema.Status.failed, try status(base_ddl, "CREATE PUBLICATION p2 FOR TABLES IN SCHEMA nosuch"));
    try testing.expectEqual(schema.Status.failed, try status(base_ddl, "CREATE PUBLICATION p2 FOR TABLE t (a), TABLES IN SCHEMA s1"));
    try testing.expectEqual(schema.Status.failed, try status(base_ddl, "CREATE PUBLICATION p2 WITH (publish = 'bogus')"));
    try testing.expectEqual(schema.Status.failed, try status(base_ddl, "CREATE PUBLICATION p2 WITH (bogus = true)"));
    try testing.expectEqual(schema.Status.failed, try status(base_ddl, "CREATE PUBLICATION p2 WITH (publish = 'insert', publish = 'update')"));
    try testing.expectEqual(schema.Status.ok, try status(base_ddl, "ALTER PUBLICATION pub ADD TABLE u"));
    try testing.expectEqual(schema.Status.failed, try status(base_ddl, "ALTER PUBLICATION pub ADD TABLE t"));
    try testing.expectEqual(schema.Status.failed, try status(base_ddl, "ALTER PUBLICATION pub DROP TABLE u"));
    try testing.expectEqual(schema.Status.ok, try status(base_ddl, "ALTER PUBLICATION pub DROP TABLE t"));
    try testing.expectEqual(schema.Status.failed, try status(base_ddl, "ALTER PUBLICATION nosuch RENAME TO q"));
    try testing.expectEqual(schema.Status.failed, try status(base_ddl, "ALTER PUBLICATION pub RENAME TO pub"));
    try testing.expectEqual(schema.Status.failed, try status(base_ddl, "ALTER PUBLICATION pub OWNER TO nosuchrole"));
    try testing.expectEqual(schema.Status.ok, try status(base_ddl, "DROP PUBLICATION pub"));
    try testing.expectEqual(schema.Status.failed, try status(base_ddl, "DROP PUBLICATION nosuch"));
    try testing.expectEqual(schema.Status.ok, try status(base_ddl, "DROP PUBLICATION IF EXISTS nosuch"));
    try testing.expectEqual(schema.Status.ok, try status(base_ddl, "COMMENT ON PUBLICATION pub IS 'x'"));
    try testing.expectEqual(schema.Status.failed, try status(base_ddl, "COMMENT ON PUBLICATION nosuch IS 'x'"));
    const all_ddl = base_ddl ++ "CREATE PUBLICATION allpub FOR ALL TABLES;\n";
    try testing.expectEqual(schema.Status.failed, try status(all_ddl, "ALTER PUBLICATION allpub ADD TABLE u"));
    try testing.expectEqual(schema.Status.failed, try status(all_ddl, "ALTER PUBLICATION allpub SET TABLE u"));
    try testing.expectEqual(schema.Status.ok, try status(all_ddl, "ALTER PUBLICATION allpub SET ALL TABLES"));
    const cols_ddl = base_ddl ++ "CREATE PUBLICATION colpub FOR TABLE u (a);\n";
    try testing.expectEqual(schema.Status.failed, try status(cols_ddl, "ALTER TABLE u DROP COLUMN a"));
}

test "subscription forms parse and round-trip" {
    try roundTrips("CREATE SUBSCRIPTION s CONNECTION 'host=h dbname=x' PUBLICATION p1, p2");
    try roundTrips("CREATE SUBSCRIPTION s SERVER srv PUBLICATION p1 WITH (connect = false, slot_name = none, streaming = parallel, origin = none)");
    try roundTrips("ALTER SUBSCRIPTION s CONNECTION 'dbname=y'");
    try roundTrips("ALTER SUBSCRIPTION s SERVER srv");
    try roundTrips("ALTER SUBSCRIPTION s SET PUBLICATION p2 WITH (refresh = false)");
    try roundTrips("ALTER SUBSCRIPTION s ADD PUBLICATION p2");
    try roundTrips("ALTER SUBSCRIPTION s DROP PUBLICATION p2 WITH (refresh = false, copy_data = true)");
    try roundTrips("ALTER SUBSCRIPTION s REFRESH PUBLICATION WITH (copy_data = false)");
    try roundTrips("ALTER SUBSCRIPTION s REFRESH SEQUENCES");
    try roundTrips("ALTER SUBSCRIPTION s ENABLE");
    try roundTrips("ALTER SUBSCRIPTION s DISABLE");
    try roundTrips("ALTER SUBSCRIPTION s SET (slot_name = 'slot1', binary = true)");
    try roundTrips("ALTER SUBSCRIPTION s SKIP (lsn = '0/16B3748')");
    try roundTrips("ALTER SUBSCRIPTION s RENAME TO s2");
    try roundTrips("ALTER SUBSCRIPTION s OWNER TO app_user");
    try roundTrips("DROP SUBSCRIPTION s CASCADE");
    try rejectsPostgres("DROP SUBSCRIPTION s, s2");
    try rejectsPostgres("ALTER SUBSCRIPTION s SKIP (lsn '0/1')");
    try rejectsSqlite("CREATE SUBSCRIPTION s CONNECTION 'dbname=x' PUBLICATION p");
}

test "subscription checker verdicts" {
    try testing.expectEqual(schema.Status.ok_with_unchecked, try status(base_ddl, "CREATE SUBSCRIPTION s2 CONNECTION 'dbname=x' PUBLICATION p WITH (connect = false)"));
    try testing.expectEqual(schema.Status.failed, try status(base_ddl, "CREATE SUBSCRIPTION sub CONNECTION 'dbname=x' PUBLICATION p WITH (connect = false)"));
    try testing.expectEqual(schema.Status.failed, try status(base_ddl, "CREATE SUBSCRIPTION s2 CONNECTION 'bogus conninfo' PUBLICATION p WITH (connect = false)"));
    try testing.expectEqual(schema.Status.failed, try status(base_ddl, "CREATE SUBSCRIPTION s2 CONNECTION 'unknownkey=x' PUBLICATION p WITH (connect = false)"));
    try testing.expectEqual(schema.Status.failed, try status(base_ddl, "CREATE SUBSCRIPTION s2 CONNECTION 'postgresql://h/db?bogus=1' PUBLICATION p WITH (connect = false)"));
    try testing.expectEqual(schema.Status.ok_with_unchecked, try status(base_ddl, "CREATE SUBSCRIPTION s2 CONNECTION 'postgresql://u@h/db?sslmode=require' PUBLICATION p WITH (connect = false)"));
    try testing.expectEqual(schema.Status.failed, try status(base_ddl, "CREATE SUBSCRIPTION s2 CONNECTION 'dbname=x' PUBLICATION p WITH (connect = false, bogus = true)"));
    try testing.expectEqual(schema.Status.failed, try status(base_ddl, "CREATE SUBSCRIPTION s2 CONNECTION 'dbname=x' PUBLICATION p WITH (connect = false, enabled = true)"));
    try testing.expectEqual(schema.Status.failed, try status(base_ddl, "CREATE SUBSCRIPTION s2 CONNECTION 'dbname=x' PUBLICATION p WITH (connect = false, copy_data = true)"));
    try testing.expectEqual(schema.Status.failed, try status(base_ddl, "CREATE SUBSCRIPTION s2 CONNECTION 'dbname=x' PUBLICATION p WITH (connect = false, streaming = bogus)"));
    try testing.expectEqual(schema.Status.failed, try status(base_ddl, "CREATE SUBSCRIPTION s2 CONNECTION 'dbname=x' PUBLICATION p WITH (connect = false, slot_name = 'Bad Slot')"));
    try testing.expectEqual(schema.Status.failed, try status(base_ddl, "CREATE SUBSCRIPTION s2 CONNECTION 'dbname=x' PUBLICATION p WITH (connect = false, max_retention_duration = -1)"));
    try testing.expectEqual(schema.Status.failed, try status(base_ddl, "ALTER SUBSCRIPTION nosuch ENABLE"));
    try testing.expectEqual(schema.Status.failed, try status(base_ddl, "ALTER SUBSCRIPTION sub REFRESH PUBLICATION"));
    try testing.expectEqual(schema.Status.failed, try status(base_ddl, "ALTER SUBSCRIPTION sub SET PUBLICATION p2"));
    try testing.expectEqual(schema.Status.ok_with_unchecked, try status(base_ddl, "ALTER SUBSCRIPTION sub SET PUBLICATION p2 WITH (refresh = false)"));
    try testing.expectEqual(schema.Status.failed, try status(base_ddl, "ALTER SUBSCRIPTION sub ADD PUBLICATION remote_pub WITH (refresh = false)"));
    try testing.expectEqual(schema.Status.failed, try status(base_ddl, "ALTER SUBSCRIPTION sub DROP PUBLICATION remote_pub WITH (refresh = false)"));
    try testing.expectEqual(schema.Status.failed, try status(base_ddl, "ALTER SUBSCRIPTION sub SET (connect = false)"));
    try testing.expectEqual(schema.Status.failed, try status(base_ddl, "ALTER SUBSCRIPTION sub SKIP (lsn = 'bogus')"));
    try testing.expectEqual(schema.Status.failed, try status(base_ddl, "ALTER SUBSCRIPTION sub SKIP (lsn = '0/0')"));
    try testing.expectEqual(schema.Status.ok, try status(base_ddl, "ALTER SUBSCRIPTION sub SKIP (lsn = '0/16B3748')"));
    try testing.expectEqual(schema.Status.ok, try status(base_ddl, "DROP SUBSCRIPTION sub"));
    try testing.expectEqual(schema.Status.failed, try status(base_ddl, "DROP SUBSCRIPTION nosuch"));
    try testing.expectEqual(schema.Status.ok, try status(base_ddl, "COMMENT ON SUBSCRIPTION sub IS 'x'"));
    const noslot_ddl = base_ddl ++
        "CREATE SUBSCRIPTION noslot CONNECTION 'dbname=x' PUBLICATION p WITH (connect = false, slot_name = none);\n";
    try testing.expectEqual(schema.Status.failed, try status(noslot_ddl, "ALTER SUBSCRIPTION noslot ENABLE"));
}

const foreign_ddl =
    \\CREATE ROLE app_user;
    \\CREATE FUNCTION val(text[], oid) RETURNS boolean
    \\  LANGUAGE sql AS $$ SELECT true $$;
    \\CREATE FOREIGN DATA WRAPPER fdw1 VALIDATOR val
    \\  OPTIONS (a '1');
    \\CREATE SERVER srv1 TYPE 't' VERSION '1'
    \\  FOREIGN DATA WRAPPER fdw1 OPTIONS (host 'h');
    \\CREATE USER MAPPING FOR PUBLIC SERVER srv1
    \\  OPTIONS (user 'u');
    \\
;

test "foreign data wrapper, server, and user mapping forms" {
    try roundTrips("CREATE FOREIGN DATA WRAPPER f");
    try roundTrips("CREATE FOREIGN DATA WRAPPER f NO HANDLER NO VALIDATOR NO CONNECTION OPTIONS (a '1')");
    try roundTrips("CREATE FOREIGN DATA WRAPPER f HANDLER h VALIDATOR v CONNECTION c");
    try roundTrips("ALTER FOREIGN DATA WRAPPER f HANDLER h OPTIONS (ADD a '1', SET b '2', DROP c, d '3')");
    try roundTrips("ALTER FOREIGN DATA WRAPPER f RENAME TO g");
    try roundTrips("ALTER FOREIGN DATA WRAPPER f OWNER TO app_user");
    try roundTrips("DROP FOREIGN DATA WRAPPER f, g CASCADE");
    try roundTrips("CREATE SERVER s FOREIGN DATA WRAPPER f");
    try roundTrips("CREATE SERVER IF NOT EXISTS s TYPE 't' VERSION '1' FOREIGN DATA WRAPPER f OPTIONS (host 'h')");
    try roundTrips("ALTER SERVER s VERSION '2' OPTIONS (SET host 'x')");
    try roundTrips("ALTER SERVER s RENAME TO s2");
    try roundTrips("ALTER SERVER s OWNER TO app_user");
    try roundTrips("DROP SERVER s CASCADE");
    try roundTrips("CREATE USER MAPPING FOR app_user SERVER s OPTIONS (user 'u')");
    try roundTrips("CREATE USER MAPPING IF NOT EXISTS FOR PUBLIC SERVER s");
    try roundTrips("CREATE USER MAPPING FOR CURRENT_ROLE SERVER s");
    try roundTrips("CREATE USER MAPPING FOR CURRENT_USER SERVER s");
    try roundTrips("CREATE USER MAPPING FOR SESSION_USER SERVER s");
    try roundTrips("CREATE USER MAPPING FOR USER SERVER s");
    try roundTrips("ALTER USER MAPPING FOR PUBLIC SERVER s OPTIONS (ADD password 'p', DROP user)");
    try roundTrips("DROP USER MAPPING IF EXISTS FOR PUBLIC SERVER s");
    try rejectsPostgres("ALTER FOREIGN DATA WRAPPER f");
    try rejectsPostgres("ALTER SERVER s");
    try rejectsPostgres("CREATE FOREIGN DATA WRAPPER f OPTIONS ()");
    try rejectsPostgres("CREATE FOREIGN DATA WRAPPER f NO HANDLER NO HANDLER");
    try rejectsPostgres("CREATE SERVER s OPTIONS (a '1') FOREIGN DATA WRAPPER f");
    try rejectsSqlite("CREATE FOREIGN DATA WRAPPER f");
    try rejectsSqlite("CREATE SERVER s FOREIGN DATA WRAPPER f");
    try rejectsSqlite("CREATE USER MAPPING FOR PUBLIC SERVER s");
}

test "foreign data wrapper, server, and user mapping verdicts" {
    try testing.expectEqual(schema.Status.failed, try status(foreign_ddl, "CREATE FOREIGN DATA WRAPPER fdw1"));
    try testing.expectEqual(schema.Status.failed, try status(foreign_ddl, "CREATE FOREIGN DATA WRAPPER f2 OPTIONS (a '1', a '2')"));
    try testing.expectEqual(schema.Status.failed, try status(foreign_ddl, "CREATE FOREIGN DATA WRAPPER f2 HANDLER nosuch"));
    try testing.expectEqual(schema.Status.failed, try status(foreign_ddl, "CREATE FOREIGN DATA WRAPPER f2 HANDLER val"));
    try testing.expectEqual(schema.Status.ok_with_unchecked, try status(foreign_ddl, "CREATE FOREIGN DATA WRAPPER f2 VALIDATOR val"));
    try testing.expectEqual(schema.Status.failed, try status(foreign_ddl, "CREATE FOREIGN DATA WRAPPER f2 VALIDATOR nosuch"));
    try testing.expectEqual(schema.Status.failed, try status(foreign_ddl, "ALTER FOREIGN DATA WRAPPER fdw1 OPTIONS (ADD a '2')"));
    try testing.expectEqual(schema.Status.ok, try status(foreign_ddl, "ALTER FOREIGN DATA WRAPPER fdw1 OPTIONS (SET a '2', b '3')"));
    try testing.expectEqual(schema.Status.failed, try status(foreign_ddl, "ALTER FOREIGN DATA WRAPPER fdw1 OPTIONS (DROP nosuch)"));
    try testing.expectEqual(schema.Status.failed, try status(foreign_ddl, "ALTER FOREIGN DATA WRAPPER fdw1 OWNER TO app_user"));
    try testing.expectEqual(schema.Status.failed, try status(foreign_ddl, "ALTER FOREIGN DATA WRAPPER fdw1 RENAME TO fdw1"));
    try testing.expectEqual(schema.Status.failed, try status(foreign_ddl, "ALTER FOREIGN DATA WRAPPER nosuch NO HANDLER"));
    try testing.expectEqual(schema.Status.failed, try status(foreign_ddl, "DROP FOREIGN DATA WRAPPER fdw1"));
    try testing.expectEqual(schema.Status.ok, try status(foreign_ddl, "DROP FOREIGN DATA WRAPPER fdw1 CASCADE"));
    try testing.expectEqual(schema.Status.failed, try status(foreign_ddl, "CREATE SERVER srv1 FOREIGN DATA WRAPPER fdw1"));
    try testing.expectEqual(schema.Status.ok, try status(foreign_ddl, "CREATE SERVER IF NOT EXISTS srv1 FOREIGN DATA WRAPPER nosuch"));
    try testing.expectEqual(schema.Status.failed, try status(foreign_ddl, "CREATE SERVER srv2 FOREIGN DATA WRAPPER nosuch"));
    try testing.expectEqual(schema.Status.failed, try status(foreign_ddl, "ALTER SERVER srv1 OPTIONS (ADD host 'x')"));
    try testing.expectEqual(schema.Status.ok, try status(foreign_ddl, "ALTER SERVER srv1 VERSION '2' OPTIONS (SET host 'x')"));
    try testing.expectEqual(schema.Status.failed, try status(foreign_ddl, "DROP SERVER srv1"));
    try testing.expectEqual(schema.Status.ok, try status(foreign_ddl, "DROP SERVER srv1 CASCADE"));
    try testing.expectEqual(schema.Status.failed, try status(foreign_ddl, "CREATE USER MAPPING FOR PUBLIC SERVER srv1"));
    try testing.expectEqual(schema.Status.ok, try status(foreign_ddl, "CREATE USER MAPPING IF NOT EXISTS FOR PUBLIC SERVER srv1"));
    try testing.expectEqual(schema.Status.failed, try status(foreign_ddl, "CREATE USER MAPPING FOR nosuchrole SERVER srv1"));
    try testing.expectEqual(schema.Status.failed, try status(foreign_ddl, "CREATE USER MAPPING FOR PUBLIC SERVER nosuch"));
    try testing.expectEqual(schema.Status.ok, try status(foreign_ddl, "CREATE USER MAPPING FOR SESSION_USER SERVER srv1"));
    try testing.expectEqual(schema.Status.failed, try status(foreign_ddl, "ALTER USER MAPPING FOR PUBLIC SERVER srv1 OPTIONS (DROP nosuch)"));
    try testing.expectEqual(schema.Status.ok, try status(foreign_ddl, "ALTER USER MAPPING FOR PUBLIC SERVER srv1 OPTIONS (password 'p')"));
    try testing.expectEqual(schema.Status.failed, try status(foreign_ddl, "ALTER USER MAPPING FOR app_user SERVER srv1 OPTIONS (ADD password 'p')"));
    try testing.expectEqual(schema.Status.ok, try status(foreign_ddl, "DROP USER MAPPING FOR PUBLIC SERVER srv1"));
    try testing.expectEqual(schema.Status.failed, try status(foreign_ddl, "DROP USER MAPPING FOR app_user SERVER srv1"));
    try testing.expectEqual(schema.Status.ok, try status(foreign_ddl, "DROP USER MAPPING IF EXISTS FOR app_user SERVER srv1"));
    try testing.expectEqual(schema.Status.ok_with_unchecked, try status(foreign_ddl, "GRANT USAGE ON FOREIGN DATA WRAPPER fdw1 TO PUBLIC"));
    try testing.expectEqual(schema.Status.failed, try status(foreign_ddl, "GRANT USAGE ON FOREIGN DATA WRAPPER nosuch TO PUBLIC"));
    try testing.expectEqual(schema.Status.ok_with_unchecked, try status(foreign_ddl, "GRANT USAGE ON FOREIGN SERVER srv1 TO PUBLIC"));
    try testing.expectEqual(schema.Status.failed, try status(foreign_ddl, "GRANT SELECT ON FOREIGN SERVER srv1 TO PUBLIC"));
    try testing.expectEqual(schema.Status.ok, try status(foreign_ddl, "COMMENT ON FOREIGN DATA WRAPPER fdw1 IS 'x'"));
    try testing.expectEqual(schema.Status.failed, try status(foreign_ddl, "COMMENT ON SERVER nosuch IS 'x'"));
    try testing.expectEqual(schema.Status.failed, try status(foreign_ddl, "IMPORT FOREIGN SCHEMA remote FROM SERVER nosuch INTO public"));
    try testing.expectEqual(schema.Status.ok_with_unchecked, try status(foreign_ddl, "IMPORT FOREIGN SCHEMA remote FROM SERVER srv1 INTO public"));
    try testing.expectEqual(schema.Status.failed, try status(foreign_ddl, "CREATE SUBSCRIPTION s2 SERVER nosuch PUBLICATION p WITH (connect = false)"));
}
