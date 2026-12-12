//! Regression 139: PostgreSQL ALTER TABLE actions
//! and ALTER INDEX were rejected.
//!
//! Bug: VALIDATE CONSTRAINT, OWNER TO, SET
//! SCHEMA, SET STORAGE, row level security, and
//! the remaining ALTER TABLE actions, plus every
//! ALTER INDEX form, had no grammar, so sqlforge
//! rejected statements PostgreSQL 16.2 accepts
//! (oracle-verified; the harvest alter gaps).
//! Failing behavior: every form below parses and
//! round-trips in PostgreSQL mode; SQLite mode
//! rejects the PostgreSQL-only forms.
//! Fix: the ALTER TABLE action grammar and the
//! ALTER INDEX statement carry the full sets.

const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

fn roundTrips(sql: []const u8, mode: sqlforge.Dialect) !void {
    var parsed = try sqlforge.parse(testing.allocator, sql, mode);
    defer parsed.deinit();
    const printed = try parsed.printStatementsAlloc(testing.allocator);
    defer testing.allocator.free(printed);
    var reparsed = try sqlforge.parse(testing.allocator, printed, mode);
    defer reparsed.deinit();
    try testing.expectEqual(parsed.statements.len, reparsed.statements.len);
    for (parsed.statements, reparsed.statements) |*a, *b| {
        try testing.expect(parsed.eqlStatement(a, &reparsed, b));
    }
}

fn rejects(sql: []const u8, mode: sqlforge.Dialect) !void {
    try testing.expectError(error.ParseError, sqlforge.parse(
        testing.allocator,
        sql,
        mode,
    ));
}

test "139: alter table actions" {
    try roundTrips("ALTER TABLE t VALIDATE CONSTRAINT c;", .postgres);
    try roundTrips("ALTER TABLE t OWNER TO CURRENT_ROLE;", .postgres);
    try roundTrips("ALTER TABLE t SET SCHEMA s;", .postgres);
    try roundTrips("ALTER TABLE t ENABLE ROW LEVEL SECURITY;", .postgres);
    try roundTrips("ALTER TABLE t NO FORCE ROW LEVEL SECURITY;", .postgres);
    try roundTrips("ALTER TABLE t RENAME CONSTRAINT a TO b;", .postgres);
    try roundTrips("ALTER TABLE t CLUSTER ON i;", .postgres);
    try roundTrips("ALTER TABLE t SET WITHOUT CLUSTER;", .postgres);
    try roundTrips("ALTER TABLE t SET TABLESPACE ts;", .postgres);
    try roundTrips("ALTER TABLE t SET (fillfactor = 70, toast.fillfactor = 80);", .postgres);
    try roundTrips("ALTER TABLE t RESET (fillfactor, toast.fillfactor);", .postgres);
    try roundTrips("ALTER TABLE t SET UNLOGGED;", .postgres);
    try roundTrips("ALTER TABLE t SET ACCESS METHOD heap;", .postgres);
    try roundTrips("ALTER TABLE t REPLICA IDENTITY USING INDEX i;", .postgres);
    try roundTrips("ALTER TABLE t DISABLE TRIGGER USER;", .postgres);
    try roundTrips("ALTER TABLE t ENABLE REPLICA TRIGGER trg;", .postgres);
    try roundTrips("ALTER TABLE t ENABLE ALWAYS RULE r;", .postgres);
    try roundTrips("ALTER TABLE t INHERIT p;", .postgres);
    try roundTrips("ALTER TABLE t NO INHERIT p;", .postgres);
    try roundTrips("ALTER TABLE t OF ty;", .postgres);
    try roundTrips("ALTER TABLE t NOT OF;", .postgres);
    try roundTrips("ALTER TABLE ALL IN TABLESPACE ts SET TABLESPACE ts2 NOWAIT;", .postgres);
    try rejects("ALTER TABLE t VALIDATE CONSTRAINT c;", .sqlite);
    try rejects("ALTER TABLE t OWNER TO r;", .sqlite);
}

test "139: alter column actions" {
    try roundTrips("ALTER TABLE t ALTER COLUMN a SET STORAGE plain;", .postgres);
    try roundTrips("ALTER TABLE t ALTER COLUMN a SET STATISTICS -1;", .postgres);
    try roundTrips("ALTER TABLE t ALTER COLUMN a SET (n_distinct = 5);", .postgres);
    try roundTrips("ALTER TABLE t ALTER COLUMN a RESET (n_distinct);", .postgres);
    try roundTrips("ALTER TABLE t ALTER COLUMN a DROP EXPRESSION IF EXISTS;", .postgres);
    try roundTrips("ALTER TABLE t ALTER COLUMN a OPTIONS (ADD x 'y', SET z 'w', DROP q);", .postgres);
    try roundTrips("ALTER TABLE t ALTER COLUMN a TYPE text COLLATE \"C\" USING a::text;", .postgres);
}

test "139: alter index" {
    try roundTrips("ALTER INDEX i RENAME TO j;", .postgres);
    try roundTrips("ALTER INDEX IF EXISTS i SET TABLESPACE ts;", .postgres);
    try roundTrips("ALTER INDEX i SET (fillfactor = 70);", .postgres);
    try roundTrips("ALTER INDEX i RESET (fillfactor);", .postgres);
    try roundTrips("ALTER INDEX i ATTACH PARTITION j;", .postgres);
    try roundTrips("ALTER INDEX i OWNER TO r;", .postgres);
    try roundTrips("ALTER INDEX i NO DEPENDS ON EXTENSION e;", .postgres);
    try roundTrips("ALTER INDEX i ALTER COLUMN 1 SET STATISTICS 10;", .postgres);
    try roundTrips("ALTER INDEX ALL IN TABLESPACE ts OWNED BY r SET TABLESPACE ts2 NOWAIT;", .postgres);
    try rejects("ALTER INDEX i RENAME TO j;", .sqlite);
}
