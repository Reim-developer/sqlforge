//! Regression 212: MySQL GRANT, REVOKE, and
//! account management statements did not parse.
//! GRANT was a known gap in the first MySQL build;
//! the grant and account group implements
//! privilege and role grants, CREATE, ALTER, DROP,
//! and RENAME USER, and CREATE and DROP ROLE. The
//! pre-8.0 GRANT ... IDENTIFIED BY form stays
//! rejected, as on the MySQL 9.7 oracle, and an
//! unknown privilege word parses, because the
//! oracle reports it as a semantic error.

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

test "mysql grant and account statements round-trip" {
    try roundTrip("GRANT SELECT (a), UPDATE (b) ON t TO 'u'@'localhost' WITH GRANT OPTION");
    try roundTrip("GRANT ALL PRIVILEGES ON *.* TO 'u'@'%'");
    try roundTrip("GRANT CREATE TEMPORARY TABLES, LOCK TABLES ON db1.* TO 'u'@'%'");
    try roundTrip("GRANT EXECUTE ON PROCEDURE p TO 'u'@'%'");
    try roundTrip("GRANT PROXY ON 'a'@'%' TO 'b'@'%' WITH GRANT OPTION");
    try roundTrip("GRANT r1, 'r2'@'%' TO 'u'@'%' WITH ADMIN OPTION");
    try roundTrip("GRANT BACKUP_ADMIN ON *.* TO 'u'@'%' AS 'admin'@'%' WITH ROLE r1");
    try roundTrip("GRANT FOO ON t TO 'u'@'%'");
    try roundTrip("REVOKE ALL PRIVILEGES, GRANT OPTION FROM 'u'@'%'");
    try roundTrip("REVOKE r1 FROM 'u'@'%'");
    try roundTrip("CREATE USER IF NOT EXISTS 'u'@'%' IDENTIFIED WITH caching_sha2_password BY 'p' REQUIRE SSL WITH MAX_QUERIES_PER_HOUR 10 PASSWORD EXPIRE INTERVAL 90 DAY ACCOUNT LOCK COMMENT 'x'");
    try roundTrip("CREATE USER 'u'@'%' IDENTIFIED BY RANDOM PASSWORD");
    try roundTrip("CREATE USER 'u'@'%' IDENTIFIED BY 'p' AND IDENTIFIED BY 'q' DEFAULT ROLE r1");
    try roundTrip("ALTER USER 'u'@'%' IDENTIFIED BY 'q' RETAIN CURRENT PASSWORD");
    try roundTrip("ALTER USER USER() IDENTIFIED BY 'p'");
    try roundTrip("ALTER USER IF EXISTS 'u'@'%' DEFAULT ROLE ALL");
    try roundTrip("CREATE ROLE IF NOT EXISTS r1, 'r2'@'%'");
    try roundTrip("DROP USER IF EXISTS 'u'@'%', 'v'@'%'");
    try roundTrip("DROP ROLE IF EXISTS r1");
    try roundTrip("RENAME USER 'u'@'%' TO 'v'@'%'");
}

test "mysql removed grant forms reject" {
    try rejects("GRANT SELECT ON t TO 'u'@'%' IDENTIFIED BY 'p'");
    try rejects("GRANT SELECT ON t TO 'u'@'%' REQUIRE SSL");
    try rejects("GRANT SELECT ON t TO 'u'@'%' WITH ADMIN OPTION");
    try rejects("GRANT r1 TO 'u'@'%' WITH GRANT OPTION");
    try rejects("CREATE USER 'u'@'%' COMMENT 'x' ATTRIBUTE '{}'");
}
