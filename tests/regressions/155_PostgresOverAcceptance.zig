//! Regression 155: PostgreSQL forms accepted
//! that PostgreSQL 19.0 rejects with SQLSTATE
//! 42601.
//!
//! Bug: CREATE TEMPORARY UNLOGGED TABLE,
//! REFRESH MATERIALIZED VIEW CONCURRENTLY ...
//! WITH NO DATA, ALTER FUNCTION ... WINDOW,
//! SELECT ... LIMIT 1, 2, and SELECT ... WHERE
//! a IN () all parsed in PostgreSQL mode. The
//! LIMIT comma form and the empty IN list are
//! SQLite forms leaking into PostgreSQL mode;
//! the shared CREATE prefix dispatch and the
//! shared function-option parser admitted
//! combinations PostgreSQL reserves to one
//! statement kind.
//! Failing behavior: sqlforge accepts,
//! PostgreSQL rejects (42601) at the same
//! stage for each form.
//! Fix: the CREATE prefix dispatch rejects
//! TEMPORARY with UNLOGGED, GLOBAL or LOCAL
//! without TEMPORARY, and prefixes on object
//! kinds that admit none; REFRESH rejects
//! CONCURRENTLY with WITH NO DATA; ALTER
//! FUNCTION and PROCEDURE reject the
//! CREATE-only options (LANGUAGE, body forms,
//! WINDOW, TRANSFORM); the LIMIT comma form
//! and the empty IN list parse only in SQLite
//! mode, which keeps accepting both.

const std = @import("std");
const sqlforge = @import("sqlforge");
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

fn roundTripsSqlite(sql: []const u8) !void {
    var parsed = try sqlforge.parse(testing.allocator, sql, .sqlite);
    defer parsed.deinit();
    const printed = try parsed.printStatementsAlloc(testing.allocator);
    defer testing.allocator.free(printed);
    var reparsed = try sqlforge.parse(testing.allocator, printed, .sqlite);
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

test "155: CREATE prefix combinations" {
    try rejectsPostgres("CREATE TEMPORARY UNLOGGED TABLE tu (a int)");
    try rejectsPostgres("CREATE TEMP UNLOGGED TABLE tu (a int)");
    try rejectsPostgres("CREATE UNLOGGED TEMP TABLE tu (a int)");
    try rejectsPostgres("CREATE LOCAL TEMP UNLOGGED TABLE tu (a int)");
    try rejectsPostgres("CREATE TEMPORARY UNLOGGED SEQUENCE s");
    try rejectsPostgres("CREATE GLOBAL TABLE tu (a int)");
    try rejectsPostgres("CREATE LOCAL TABLE tu (a int)");
    try rejectsPostgres("CREATE UNLOGGED VIEW v AS SELECT 1");
    try rejectsPostgres("CREATE OR REPLACE UNLOGGED VIEW v AS SELECT 1");
    try rejectsPostgres("CREATE UNLOGGED TRIGGER tr BEFORE INSERT ON t FOR EACH ROW EXECUTE FUNCTION f()");
    try rejectsPostgres("CREATE TEMPORARY TRIGGER tr BEFORE INSERT ON t FOR EACH ROW EXECUTE FUNCTION f()");
    try rejectsPostgres("CREATE OR REPLACE TEMPORARY TRIGGER tr BEFORE INSERT ON t FOR EACH ROW EXECUTE FUNCTION f()");
    try rejectsPostgres("CREATE UNLOGGED INDEX i ON t (a)");
    try rejectsPostgres("CREATE TEMPORARY INDEX i ON t (a)");
    try rejectsPostgres("CREATE TEMPORARY UNIQUE INDEX i ON t (a)");
    try rejectsSqlite("CREATE GLOBAL TABLE tu (a int)");
    try rejectsSqlite("CREATE LOCAL TEMP TABLE tu (a int)");
    try rejectsSqlite("CREATE TEMPORARY INDEX i ON t (a)");
    try roundTrips("CREATE TEMPORARY TABLE tu (a int)");
    try roundTrips("CREATE GLOBAL TEMPORARY TABLE tu (a int)");
    try roundTrips("CREATE LOCAL TEMP TABLE tu (a int)");
    try roundTrips("CREATE UNLOGGED TABLE tu (a int)");
    try roundTrips("CREATE TEMPORARY SEQUENCE s");
    try roundTrips("CREATE UNLOGGED SEQUENCE s");
    try roundTrips("CREATE GLOBAL TEMPORARY VIEW v AS SELECT 1");
    try roundTrips("CREATE OR REPLACE TEMPORARY VIEW v AS SELECT 1");
    try roundTripsSqlite("CREATE TEMP TABLE tu (a int)");
    try roundTripsSqlite("CREATE TEMP TRIGGER tr BEFORE INSERT ON t BEGIN SELECT 1; END");
}

test "155: REFRESH MATERIALIZED VIEW option combination" {
    try rejectsPostgres("REFRESH MATERIALIZED VIEW CONCURRENTLY mv WITH NO DATA");
    try roundTrips("REFRESH MATERIALIZED VIEW CONCURRENTLY mv WITH DATA");
    try roundTrips("REFRESH MATERIALIZED VIEW CONCURRENTLY mv");
    try roundTrips("REFRESH MATERIALIZED VIEW mv WITH NO DATA");
    try roundTrips("REFRESH MATERIALIZED VIEW mv WITH DATA");
}

test "155: ALTER FUNCTION CREATE-only options" {
    try rejectsPostgres("ALTER FUNCTION f(int) WINDOW");
    try rejectsPostgres("ALTER PROCEDURE p() WINDOW");
    try rejectsPostgres("ALTER FUNCTION f(int) LANGUAGE sql");
    try rejectsPostgres("ALTER PROCEDURE p() LANGUAGE sql");
    try rejectsPostgres("ALTER FUNCTION f(int) AS 'select 1'");
    try rejectsPostgres("ALTER FUNCTION f(int) RETURN 1");
    try rejectsPostgres("ALTER FUNCTION f(int) BEGIN ATOMIC SELECT 1; END");
    try rejectsPostgres("ALTER FUNCTION f(int) TRANSFORM FOR TYPE int");
    try rejectsPostgres("ALTER FUNCTION f(int) IMMUTABLE WINDOW");
    try roundTrips("ALTER FUNCTION f(int) IMMUTABLE");
    try roundTrips("ALTER FUNCTION f(int) COST 10 PARALLEL SAFE");
    try roundTrips("ALTER FUNCTION f(int) SUPPORT f");
    try roundTrips("ALTER FUNCTION f(int) SET search_path = public RESET ALL");
    try roundTrips("CREATE FUNCTION f(int) RETURNS int LANGUAGE sql WINDOW AS 'select 1'");
    try roundTrips("CREATE FUNCTION f(int) RETURNS int LANGUAGE sql TRANSFORM FOR TYPE int AS 'select 1'");
}

test "155: LIMIT comma form is SQLite only" {
    try rejectsPostgres("SELECT a FROM t LIMIT 1, 2");
    try rejectsPostgres("SELECT a FROM t LIMIT ALL, 2");
    try rejectsPostgres("SELECT a FROM t UNION SELECT a FROM t LIMIT 1, 2");
    try roundTrips("SELECT a FROM t LIMIT 2 OFFSET 1");
    try roundTripsSqlite("SELECT a FROM t LIMIT 1, 2");
}

test "155: empty IN list is SQLite only" {
    try rejectsPostgres("SELECT a FROM t WHERE a IN ()");
    try rejectsPostgres("SELECT a FROM t WHERE a NOT IN ()");
    try rejectsPostgres("SELECT a FROM t WHERE (a, b) IN ()");
    try roundTrips("SELECT a FROM t WHERE a IN (1, 2)");
    try roundTripsSqlite("SELECT a FROM t WHERE a IN ()");
    try roundTripsSqlite("SELECT a FROM t WHERE a NOT IN ()");
}
