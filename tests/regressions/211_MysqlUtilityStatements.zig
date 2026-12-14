//! Regression 211: MySQL utility statements did
//! not parse at all. SHOW, DESCRIBE, SET, START
//! TRANSACTION, LOCK TABLES, TRUNCATE, CREATE
//! DATABASE, CALL, PREPARE, and EXPLAIN FORMAT
//! were known gaps in the first MySQL build; the
//! utility statement group implements them, and
//! the forms MySQL 9.7 removed (SHOW MASTER
//! STATUS, RESET MASTER, EXPLAIN EXTENDED) stay
//! rejected, as on the oracle.

const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

fn roundTrip(sql: []const u8) !void {
    var parsed = try sqlforge.parse(testing.allocator, sql, .mysql);
    defer parsed.deinit();
    const printed = try parsed.printStatementsAlloc(testing.allocator);
    defer testing.allocator.free(printed);
    var reparsed = try sqlforge.parse(testing.allocator, printed, .mysql);
    defer reparsed.deinit();
    try testing.expect(parsed.eqlStatement(
        &parsed.statements[0],
        &reparsed,
        &reparsed.statements[0],
    ));
}

fn rejects(sql: []const u8) !void {
    var diag: sqlforge.Diagnostic = undefined;
    try testing.expectError(
        error.ParseError,
        sqlforge.parseWithDiagnostic(
            testing.allocator,
            sql,
            .mysql,
            &diag,
        ),
    );
}

test "mysql utility statements round-trip" {
    try roundTrip("SHOW FULL TABLES FROM db1 LIKE 't%'");
    try roundTrip("SHOW CREATE USER 'u'@'%'");
    try roundTrip("SHOW GRANTS FOR 'u'@'localhost' USING r1");
    try roundTrip("DESCRIBE t a");
    try roundTrip("SET @x = 1, NAMES utf8mb4 COLLATE utf8mb4_bin");
    try roundTrip("SET PERSIST_ONLY max_connections = 100");
    try roundTrip("SET SESSION TRANSACTION ISOLATION LEVEL SERIALIZABLE, READ ONLY");
    try roundTrip("START TRANSACTION WITH CONSISTENT SNAPSHOT, READ ONLY");
    try roundTrip("LOCK TABLES t AS tt READ LOCAL, u WRITE");
    try roundTrip("TRUNCATE TABLE u");
    try roundTrip("CREATE DATABASE IF NOT EXISTS db2 DEFAULT CHARACTER SET utf8mb4 ENCRYPTION = 'Y'");
    try roundTrip("CALL p(1, @x)");
    try roundTrip("PREPARE stmt1 FROM 'SELECT 1'");
    try roundTrip("EXECUTE stmt1 USING @x");
    try roundTrip("EXPLAIN FORMAT = JSON SELECT * FROM t");
    try roundTrip("RELEASE SAVEPOINT s1");
    try roundTrip("XA START 'x', 'y', 1 JOIN");
    try roundTrip("CHANGE REPLICATION SOURCE TO SOURCE_HOST = 'h' FOR CHANNEL 'c'");
}

test "mysql removed utility forms reject" {
    try rejects("SHOW MASTER STATUS");
    try rejects("SHOW SLAVE HOSTS");
    try rejects("RESET MASTER");
    try rejects("CHANGE MASTER TO MASTER_HOST = 'h'");
    try rejects("EXPLAIN EXTENDED SELECT 1");
    try rejects("FLUSH HOSTS");
    try rejects("RELEASE s1");
    try rejects("COMMIT AND CHAIN RELEASE");
}
