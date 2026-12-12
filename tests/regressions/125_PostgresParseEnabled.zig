//! Regression 125: PostgreSQL parse entry points were
//! parked behind a blanket error.NotImplemented, and
//! INSERT without INTO was accepted in PostgreSQL mode.
//!
//! Bug: selecting `.postgres` failed before any lexing
//! even though the dialect descriptor and hooks (SELECT
//! INTO, data-modifying CTEs, DISTINCT ON, grouping
//! sets, FETCH FIRST, TABLE command) were implemented
//! and exercised only at the internal ParserType level.
//! The hand-written PostgreSQL corpus also claimed
//! INSERT without INTO is valid PostgreSQL; the real
//! PostgreSQL 16.2 oracle rejects it with a syntax
//! error (INTO is required there, optional in SQLite).
//! Failing behavior: parseOne("SELECT 1", .postgres)
//! returned error.NotImplemented, and INSERT without
//! INTO parsed in PostgreSQL mode.
//! Fix: the root parse entry points run the PostgreSQL
//! descriptor; INSERT requires INTO in PostgreSQL mode.
//! The schema layer was parked the same way at the time;
//! the PostgreSQL schema checker round later enabled it,
//! so the last test now pins derivation instead.

const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

fn expectPgRoundTrips(sql: []const u8) !void {
    var parsed = try sqlforge.parseOne(testing.allocator, sql, .postgres);
    defer parsed.deinit();
    const printed = try parsed.printStatementsAlloc(testing.allocator);
    defer testing.allocator.free(printed);
    var reparsed = try sqlforge.parseOne(testing.allocator, printed, .postgres);
    defer reparsed.deinit();
    try testing.expect(parsed.eqlStatement(
        &parsed.statements[0],
        &reparsed,
        &reparsed.statements[0],
    ));
}

test "125: postgres parse and print are enabled" {
    try expectPgRoundTrips("SELECT 1");
    // SELECT INTO (afterSelectList hook).
    try expectPgRoundTrips("SELECT id INTO TEMP TABLE tmp_ids FROM accounts");
    try expectPgRoundTrips("SELECT id, tags INTO accounts_copy FROM accounts");
    // Data-modifying CTEs (parseCteBody hook).
    try expectPgRoundTrips("WITH moved AS (DELETE FROM accounts WHERE id = 1 RETURNING id) SELECT * FROM moved");
    try expectPgRoundTrips("WITH ins AS (INSERT INTO accounts (id) VALUES (1) RETURNING id) SELECT * FROM ins");
    try expectPgRoundTrips("WITH upd AS (UPDATE accounts SET balance = 0 WHERE id = 2 RETURNING id) SELECT * FROM upd");
}

test "125: postgres INSERT requires INTO" {
    try testing.expectError(
        error.ParseError,
        sqlforge.parseOne(testing.allocator, "INSERT accounts (owner) VALUES ('x')", .postgres),
    );
    // SQLite keeps INTO optional.
    var parsed = try sqlforge.parseOne(testing.allocator, "INSERT INTO accounts (owner) VALUES ('x')", .sqlite);
    defer parsed.deinit();
    var bare = try sqlforge.parseOne(testing.allocator, "INSERT accounts (owner) VALUES ('x')", .sqlite);
    defer bare.deinit();
}

test "125: unimplemented postgres forms fail with a positioned diagnostic" {
    var diag: sqlforge.Diagnostic = undefined;
    try testing.expectError(
        error.ParseError,
        sqlforge.parseOneWithDiagnostic(testing.allocator, "SELECT * FORM accounts", .postgres, &diag),
    );
    try testing.expect(diag.span.start > 0);
    try testing.expect(diag.kind != .not_implemented);
}

test "125: postgres schema layer derives" {
    var s = try sqlforge.schema.fromDdl(testing.allocator, "CREATE TABLE t (a INT);", sqlforge.schema.postgres);
    defer s.deinit();
    try testing.expect(s.table("t") != null);
}
