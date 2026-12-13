//! Regression 162: PostgreSQL utility statements
//! rejected or unchecked.
//!
//! Bug: ABORT, START TRANSACTION, COMMIT and
//! ROLLBACK PREPARED, PREPARE TRANSACTION, CALL,
//! DO, DECLARE CURSOR, FETCH, MOVE, CLOSE, COPY,
//! LOCK, LISTEN, NOTIFY, UNLISTEN, DISCARD,
//! CHECKPOINT, LOAD, CLUSTER, REPACK, WAIT FOR
//! LSN, the full VACUUM and ANALYZE option forms,
//! EXPLAIN VERBOSE keyword forms, SECURITY LABEL,
//! REASSIGN OWNED BY, DROP OWNED BY, and IMPORT
//! FOREIGN SCHEMA rejected in PostgreSQL mode,
//! while SET LOCAL CONSTRAINTS and EXPLAIN of a
//! non-explainable statement were accepted.
//! Failing behavior: PostgreSQL 19.0 accepts each
//! form at prepare and rejects the conflicting,
//! misplaced, and unresolvable variants as noted
//! per test.
//! Fix: each form parses, prints, round-trips,
//! and checks with the decidable verdicts;
//! surfaces the modeled schema cannot decide are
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
    var s = try schema.fromDdl(testing.allocator, ddl, schema.postgres);
    defer s.deinit();
    var report = try schema.check(testing.allocator, &s, sql, .{});
    defer report.deinit();
    return report.status;
}

const base_ddl =
    \\CREATE TABLE t (a int, b text);
    \\CREATE TABLE t2 (a int);
    \\CREATE INDEX ti ON t (a);
    \\CREATE PROCEDURE p (x int, INOUT y int DEFAULT 1)
    \\  LANGUAGE sql AS $$ SELECT 1 $$;
    \\CREATE FUNCTION f (x int) RETURNS int
    \\  LANGUAGE sql AS $$ SELECT x $$;
    \\CREATE ROLE app_user;
    \\CREATE TYPE mood AS ENUM ('a');
    \\CREATE DOMAIN dom AS int;
    \\CREATE SEQUENCE seq;
    \\CREATE VIEW v AS SELECT a FROM t;
;

test "transaction utility forms parse and round-trip" {
    try roundTrips("ABORT");
    try roundTrips("ABORT WORK");
    try roundTrips("ABORT TRANSACTION AND CHAIN");
    try roundTrips("ABORT AND NO CHAIN");
    try roundTrips("START TRANSACTION");
    try roundTrips("START TRANSACTION ISOLATION LEVEL SERIALIZABLE, READ ONLY, DEFERRABLE");
    try roundTrips("START TRANSACTION READ WRITE NOT DEFERRABLE ISOLATION LEVEL READ COMMITTED");
    try roundTrips("COMMIT PREPARED 'x1'");
    try roundTrips("ROLLBACK PREPARED 'x1'");
    try roundTrips("PREPARE TRANSACTION 'x1'");
    try rejectsPostgres("START WORK");
    try rejectsPostgres("COMMIT TRANSACTION PREPARED 'x1'");
    try rejectsPostgres("PREPARE TRANSACTION x1");
    try rejectsPostgres("COMMIT PREPARED 'x1' AND CHAIN");
    try rejectsSqlite("ABORT");
    try rejectsSqlite("START TRANSACTION");
    try rejectsSqlite("COMMIT PREPARED 'x1'");
}

test "SET CONSTRAINTS takes no scope" {
    try roundTrips("SET CONSTRAINTS ALL DEFERRED");
    try rejectsPostgres("SET LOCAL CONSTRAINTS ALL IMMEDIATE");
    try rejectsPostgres("SET SESSION CONSTRAINTS ALL DEFERRED");
    try roundTrips("SET LOCAL SESSION AUTHORIZATION app_user");
    try roundTrips("SET SESSION ROLE app_user");
    try testing.expectEqual(schema.Status.ok, try status(base_ddl, "SET ROLE app_user"));
    try testing.expectEqual(schema.Status.failed, try status(base_ddl, "SET ROLE nosuchrole"));
    try testing.expectEqual(schema.Status.failed, try status(base_ddl, "SET SESSION AUTHORIZATION nosuchrole"));
}

test "EXPLAIN VERBOSE keyword forms" {
    try roundTrips("EXPLAIN VERBOSE SELECT 1");
    try roundTrips("EXPLAIN ANALYZE VERBOSE SELECT 1");
    try roundTrips("EXPLAIN ANALYZE SELECT 1");
    try roundTrips("EXPLAIN (VERBOSE) SELECT 1");
    try rejectsPostgres("EXPLAIN VERBOSE ANALYZE SELECT 1");
    try rejectsPostgres("EXPLAIN VERBOSE (COSTS false) SELECT 1");
    try rejectsPostgres("EXPLAIN VACUUM");
    try rejectsPostgres("EXPLAIN SET work_mem = '1MB'");
    try rejectsPostgres("EXPLAIN CREATE TABLE x2 (a int)");
    try roundTrips("EXPLAIN CREATE TABLE x1 AS SELECT 1");
    try rejectsSqlite("EXPLAIN VERBOSE SELECT 1");
}

test "CALL and DO parse, round-trip, and check" {
    try roundTrips("CALL p(1, 2)");
    try roundTrips("CALL public.p(x => 1, y => 2)");
    try roundTrips("CALL p(1, y := 2)");
    try roundTrips("CALL p()");
    try rejectsPostgres("CALL p");
    try rejectsPostgres("CALL p(y => 2, 1)");
    try rejectsSqlite("CALL p(1)");
    try roundTrips("DO $$ BEGIN END $$");
    try roundTrips("DO LANGUAGE plpgsql $$ BEGIN END $$");
    try roundTrips("DO $$ BEGIN END $$ LANGUAGE plpgsql");
    try rejectsSqlite("DO $$ BEGIN END $$");

    try testing.expectEqual(schema.Status.ok, try status(base_ddl, "CALL p(1, 2)"));
    try testing.expectEqual(schema.Status.ok, try status(base_ddl, "CALL p(1)"));
    try testing.expectEqual(schema.Status.ok, try status(base_ddl, "CALL p(x => 1, y => 2)"));
    try testing.expectEqual(schema.Status.failed, try status(base_ddl, "CALL f(1)"));
    try testing.expectEqual(schema.Status.failed, try status(base_ddl, "CALL nosuch(1)"));
    try testing.expectEqual(schema.Status.failed, try status(base_ddl, "CALL p(1, 2, 3)"));
    try testing.expectEqual(schema.Status.failed, try status(base_ddl, "CALL p(y => 2)"));
    try testing.expectEqual(schema.Status.ok_with_unchecked, try status(base_ddl, "DO $$ BEGIN END $$"));
    try testing.expectEqual(schema.Status.failed, try status(base_ddl, "DO LANGUAGE nosuchlang $$ BEGIN END $$"));
}

test "DECLARE CURSOR, FETCH, MOVE, and CLOSE" {
    try roundTrips("DECLARE c CURSOR FOR SELECT a FROM t");
    try roundTrips("DECLARE c BINARY INSENSITIVE SCROLL CURSOR WITH HOLD FOR SELECT a FROM t");
    try roundTrips("DECLARE c NO SCROLL CURSOR WITHOUT HOLD FOR TABLE t");
    try roundTrips("FETCH c");
    try roundTrips("FETCH NEXT FROM c");
    try roundTrips("FETCH PRIOR IN c");
    try roundTrips("FETCH FIRST FROM c");
    try roundTrips("FETCH LAST FROM c");
    try roundTrips("FETCH ABSOLUTE 3 FROM c");
    try roundTrips("FETCH RELATIVE -2 FROM c");
    try roundTrips("FETCH FORWARD 5 FROM c");
    try roundTrips("FETCH FORWARD ALL FROM c");
    try roundTrips("FETCH BACKWARD 2 FROM c");
    try roundTrips("FETCH ALL FROM c");
    try roundTrips("FETCH 5 FROM c");
    try roundTrips("MOVE FORWARD ALL IN c");
    try roundTrips("CLOSE c");
    try roundTrips("CLOSE ALL");
    try roundTrips("EXPLAIN DECLARE c CURSOR FOR SELECT 1");
    try rejectsPostgres("FETCH ABSOLUTE FROM c");
    try rejectsPostgres("FETCH ABSOLUTE 1.5 FROM c");
    try rejectsPostgres("DECLARE c CURSOR FOR INSERT INTO t VALUES (1)");
    try rejectsSqlite("DECLARE c CURSOR FOR SELECT 1");
    try rejectsSqlite("FETCH c");

    const ddl = base_ddl ++ "DECLARE c CURSOR FOR SELECT a, b FROM t;";
    try testing.expectEqual(schema.Status.ok, try status(ddl, "FETCH NEXT FROM c"));
    try testing.expectEqual(schema.Status.ok, try status(ddl, "MOVE ALL FROM c"));
    try testing.expectEqual(schema.Status.ok, try status(ddl, "CLOSE c"));
    try testing.expectEqual(schema.Status.ok, try status(ddl, "UPDATE t SET a = 1 WHERE CURRENT OF c"));
    try testing.expectEqual(schema.Status.ok, try status(ddl, "DELETE FROM t WHERE CURRENT OF c"));
    try testing.expectEqual(schema.Status.failed, try status(ddl, "FETCH NEXT FROM nosuch"));
    try testing.expectEqual(schema.Status.failed, try status(ddl, "CLOSE nosuch"));
    try testing.expectEqual(schema.Status.failed, try status(ddl, "DECLARE c CURSOR FOR SELECT 1"));
    try testing.expectEqual(schema.Status.failed, try status(base_ddl, "DECLARE c CURSOR FOR SELECT nosuch FROM t"));
    try testing.expectEqual(schema.Status.failed, try status(base_ddl, "UPDATE t SET a = 1 WHERE CURRENT OF c"));
    // CLOSE in derivation removes the cursor.
    try testing.expectError(error.DeriveFailed, schema.fromDdl(testing.allocator, ddl ++ " CLOSE c; FETCH c;", schema.postgres));
}

test "COPY forms, options, and checker verdicts" {
    try roundTrips("COPY t TO STDOUT");
    try roundTrips("COPY t (a, b) FROM STDIN");
    try roundTrips("COPY t TO '/tmp/out.txt'");
    try roundTrips("COPY t FROM PROGRAM 'cat /tmp/in.txt'");
    try roundTrips("COPY (SELECT a FROM t) TO STDOUT");
    try roundTrips("COPY (INSERT INTO t VALUES (1, 'x') RETURNING a) TO STDOUT");
    try roundTrips("COPY t FROM STDIN WITH (FORMAT csv, HEADER match, FORCE_NOT_NULL (a), ON_ERROR ignore, REJECT_LIMIT 3) WHERE a > 1");
    try roundTrips("COPY t TO STDOUT WITH (FORMAT csv, FORCE_QUOTE *)");
    try roundTrips("COPY t TO STDOUT CSV HEADER DELIMITER ','");
    try rejectsPostgres("COPY (SELECT 1) FROM STDIN");
    try rejectsPostgres("COPY t TO");
    try rejectsSqlite("COPY t TO STDOUT");

    try testing.expectEqual(schema.Status.ok, try status(base_ddl, "COPY t TO STDOUT"));
    try testing.expectEqual(schema.Status.ok, try status(base_ddl, "COPY t (a) FROM STDIN WHERE a > 1"));
    try testing.expectEqual(schema.Status.ok, try status(base_ddl, "COPY (SELECT a FROM t) TO STDOUT WITH (FORMAT csv, HEADER)"));
    try testing.expectEqual(schema.Status.failed, try status(base_ddl, "COPY nosuch TO STDOUT"));
    try testing.expectEqual(schema.Status.failed, try status(base_ddl, "COPY t (nosuch) TO STDOUT"));
    try testing.expectEqual(schema.Status.failed, try status(base_ddl, "COPY t (a, a) TO STDOUT"));
    try testing.expectEqual(schema.Status.failed, try status(base_ddl, "COPY v TO STDOUT"));
    try testing.expectEqual(schema.Status.failed, try status(base_ddl, "COPY seq TO STDOUT"));
    try testing.expectEqual(schema.Status.failed, try status(base_ddl, "COPY t TO STDOUT WHERE a > 1"));
    try testing.expectEqual(schema.Status.failed, try status(base_ddl, "COPY t FROM STDIN WHERE nosuch > 1"));
    try testing.expectEqual(schema.Status.failed, try status(base_ddl, "COPY t TO STDOUT WITH (FORMAT bogus)"));
    try testing.expectEqual(schema.Status.failed, try status(base_ddl, "COPY t TO STDOUT WITH (BOGUS)"));
    try testing.expectEqual(schema.Status.failed, try status(base_ddl, "COPY t TO STDOUT WITH (HEADER, HEADER)"));
    try testing.expectEqual(schema.Status.failed, try status(base_ddl, "COPY t TO STDOUT WITH (FREEZE)"));
    try testing.expectEqual(schema.Status.ok, try status(base_ddl, "COPY t TO STDOUT WITH (FREEZE off)"));
    try testing.expectEqual(schema.Status.failed, try status(base_ddl, "COPY t TO STDOUT WITH (FORMAT binary, DELIMITER ',')"));
    try testing.expectEqual(schema.Status.failed, try status(base_ddl, "COPY t TO STDOUT WITH (QUOTE '\"')"));
    try testing.expectEqual(schema.Status.failed, try status(base_ddl, "COPY t (a) TO STDOUT WITH (FORMAT csv, FORCE_QUOTE (b))"));
    try testing.expectEqual(schema.Status.failed, try status(base_ddl, "COPY t FROM STDIN WITH (REJECT_LIMIT 3)"));
    try testing.expectEqual(schema.Status.failed, try status(base_ddl, "COPY t FROM STDIN WITH (ON_ERROR ignore, REJECT_LIMIT 0)"));
    try testing.expectEqual(schema.Status.failed, try status(base_ddl, "COPY t TO STDOUT WITH (HEADER match)"));
    try testing.expectEqual(schema.Status.ok, try status(base_ddl, "COPY t FROM STDIN WITH (HEADER match)"));
}
