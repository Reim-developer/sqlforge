//! Regression 172: PostgreSQL ALTER TRIGGER,
//! ALTER VIEW, and materialized view subforms
//! rejected.
//!
//! Bug: ALTER TRIGGER, ALTER VIEW, CREATE
//! UNLOGGED MATERIALIZED VIEW, and the ALTER
//! MATERIALIZED VIEW column storage, cluster,
//! rename column, and ALL IN TABLESPACE forms
//! rejected in PostgreSQL mode.
//! Failing behavior: PostgreSQL 19.0 accepts
//! each form (rejecting the unlogged
//! materialized view semantically), updates
//! the relation, and rejects unknown triggers,
//! extensions, columns, indexes, and
//! tablespaces, invalid view options, and
//! non-plain storage on fixed-size columns;
//! an unknown RESET parameter is accepted.
//! Fix: each form parses, prints, round-trips,
//! updates derivation, and checks with the
//! decidable verdicts.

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

const rel_ddl = "CREATE TABLE t (a int, b text); CREATE VIEW v AS SELECT a, b FROM t; CREATE MATERIALIZED VIEW mv AS SELECT a, b FROM t; CREATE FUNCTION trg() RETURNS trigger LANGUAGE plpgsql AS $$ BEGIN RETURN NEW; END $$; CREATE TRIGGER trg1 BEFORE INSERT ON t FOR EACH ROW EXECUTE FUNCTION trg();";

test "172: alter forms round-trip" {
    try roundTrips("ALTER TRIGGER trg1 ON t RENAME TO trg2");
    try roundTrips("ALTER TRIGGER trg1 ON t DEPENDS ON EXTENSION plpgsql");
    try roundTrips("ALTER VIEW IF EXISTS v SET (security_barrier = true, check_option = local)");
    try roundTrips("ALTER VIEW v RESET (security_barrier, bogus_option)");
    try roundTrips("ALTER VIEW v ALTER COLUMN a SET DEFAULT 5");
    try roundTrips("ALTER VIEW v RENAME COLUMN a TO a2");
    try roundTrips("CREATE UNLOGGED MATERIALIZED VIEW mv2 AS SELECT 1 AS a");
    try roundTrips("ALTER MATERIALIZED VIEW mv ALTER COLUMN a SET STORAGE plain");
    try roundTrips("ALTER MATERIALIZED VIEW mv CLUSTER ON mv_idx");
    try roundTrips("ALTER MATERIALIZED VIEW mv SET WITHOUT CLUSTER");
    try roundTrips("ALTER MATERIALIZED VIEW ALL IN TABLESPACE pg_default OWNED BY app_user SET TABLESPACE pg_default");
}

test "172: alter checker verdicts" {
    try testing.expectEqual(.ok, try status(rel_ddl, "ALTER TRIGGER trg1 ON t RENAME TO trg2"));
    try testing.expectEqual(.failed, try status(rel_ddl, "ALTER TRIGGER nosuchtrg ON t RENAME TO trg2"));
    try testing.expectEqual(.failed, try status(rel_ddl, "ALTER TRIGGER trg1 ON t DEPENDS ON EXTENSION nosuchext"));
    try testing.expectEqual(.ok, try status(rel_ddl, "ALTER VIEW v SET (check_option = local)"));
    try testing.expectEqual(.failed, try status(rel_ddl, "ALTER VIEW v SET (check_option = bogus)"));
    try testing.expectEqual(.ok, try status(rel_ddl, "ALTER VIEW v RESET (bogus_option)"));
    try testing.expectEqual(.failed, try status(rel_ddl, "ALTER VIEW t RENAME TO t2"));
    try testing.expectEqual(.failed, try status(rel_ddl, "CREATE UNLOGGED MATERIALIZED VIEW mv2 AS SELECT a FROM t"));
    try testing.expectEqual(.ok, try status(rel_ddl, "ALTER MATERIALIZED VIEW mv ALTER COLUMN b SET STORAGE external"));
    try testing.expectEqual(.failed, try status(rel_ddl, "ALTER MATERIALIZED VIEW mv ALTER COLUMN a SET STORAGE external"));
    try testing.expectEqual(.failed, try status(rel_ddl, "ALTER MATERIALIZED VIEW mv CLUSTER ON nosuchindex"));
    try testing.expectEqual(.ok, try status(rel_ddl, "ALTER MATERIALIZED VIEW ALL IN TABLESPACE pg_default SET TABLESPACE pg_default"));
    try testing.expectEqual(.failed, try status(rel_ddl, "ALTER MATERIALIZED VIEW ALL IN TABLESPACE nosuchtablespace SET TABLESPACE pg_default"));
}
