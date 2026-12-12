//! Regression 138: PostgreSQL index options and
//! REINDEX forms were rejected.
//!
//! Bug: CREATE INDEX CONCURRENTLY, NULLS NOT
//! DISTINCT, WITH storage parameters, TABLESPACE,
//! operator class parameters, DROP INDEX
//! CONCURRENTLY, EXCLUDE constraints, constraint
//! index options, and the PostgreSQL REINDEX forms
//! had no grammar, so sqlforge rejected statements
//! PostgreSQL 16.2 accepts (oracle-verified).
//! Failing behavior: every form below parses and
//! round-trips in PostgreSQL mode; SQLite mode
//! rejects the PostgreSQL-only forms.
//! Fix: the index, constraint, and REINDEX
//! grammars carry the full option sets.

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

test "138: create and drop index options" {
    try roundTrips("CREATE INDEX CONCURRENTLY i ON t (a);", .postgres);
    try roundTrips("CREATE UNIQUE INDEX CONCURRENTLY IF NOT EXISTS i ON ONLY t USING btree (a COLLATE \"C\" text_pattern_ops DESC NULLS LAST, (lower(b))) INCLUDE (c) NULLS NOT DISTINCT WITH (fillfactor = 70) TABLESPACE ts WHERE a > 0;", .postgres);
    try roundTrips("CREATE UNIQUE INDEX i ON t (a) NULLS DISTINCT;", .postgres);
    try roundTrips("CREATE INDEX i ON t (a int4_ops (foo = 1, bar = 'x'));", .postgres);
    try roundTrips("DROP INDEX CONCURRENTLY IF EXISTS i, j CASCADE;", .postgres);
    try rejects("CREATE INDEX CONCURRENTLY i ON t (a);", .sqlite);
    try rejects("DROP INDEX CONCURRENTLY i;", .sqlite);
    try rejects("CREATE INDEX i ON t (a) NULLS NOT DISTINCT;", .sqlite);
}

test "138: constraint index options and exclude" {
    try roundTrips("CREATE TABLE x (a int UNIQUE NULLS NOT DISTINCT, b int, UNIQUE NULLS DISTINCT (b) INCLUDE (a) WITH (fillfactor = 70) USING INDEX TABLESPACE ts);", .postgres);
    try roundTrips("CREATE TABLE x (a int, b int, PRIMARY KEY (a) INCLUDE (b) WITH (fillfactor = 70) USING INDEX TABLESPACE ts);", .postgres);
    try roundTrips("CREATE TABLE x (a int, EXCLUDE USING gist (a WITH &&) INCLUDE (a) WITH (fillfactor = 70) USING INDEX TABLESPACE ts WHERE (a > 0));", .postgres);
    try roundTrips("CREATE TABLE x (a int, CONSTRAINT c EXCLUDE (a WITH =) DEFERRABLE INITIALLY DEFERRED);", .postgres);
    try roundTrips("CREATE TABLE x (a int, CHECK (a > 0) NO INHERIT);", .postgres);
    try roundTrips("ALTER TABLE t ADD CONSTRAINT c CHECK (a > 0) NOT VALID;", .postgres);
    try roundTrips("ALTER TABLE t ADD PRIMARY KEY USING INDEX i;", .postgres);
    try roundTrips("ALTER TABLE t ADD CONSTRAINT c UNIQUE USING INDEX i;", .postgres);
    try roundTrips("ALTER TABLE t ADD FOREIGN KEY (a) REFERENCES u (a) DEFERRABLE INITIALLY DEFERRED NOT VALID;", .postgres);
}

test "138: reindex forms" {
    try roundTrips("REINDEX INDEX i;", .postgres);
    try roundTrips("REINDEX TABLE t;", .postgres);
    try roundTrips("REINDEX SCHEMA s;", .postgres);
    try roundTrips("REINDEX DATABASE d;", .postgres);
    try roundTrips("REINDEX SYSTEM d;", .postgres);
    try roundTrips("REINDEX (VERBOSE, CONCURRENTLY) INDEX i;", .postgres);
    try roundTrips("REINDEX INDEX CONCURRENTLY i;", .postgres);
    try roundTrips("REINDEX (TABLESPACE ts) TABLE t;", .postgres);
    try roundTrips("REINDEX i;", .sqlite);
    try rejects("REINDEX INDEX i;", .sqlite);
}

test "138: like including options" {
    try roundTrips("CREATE TABLE x (LIKE t INCLUDING ALL EXCLUDING INDEXES, LIKE u INCLUDING GENERATED INCLUDING STATISTICS INCLUDING STORAGE INCLUDING COMMENTS INCLUDING CONSTRAINTS INCLUDING DEFAULTS INCLUDING IDENTITY);", .postgres);
}
