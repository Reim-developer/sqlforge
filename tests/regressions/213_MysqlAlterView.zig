//! Regression 213: MySQL multi-action ALTER TABLE
//! and CREATE VIEW ... WITH CHECK OPTION did not
//! parse; both were known gaps in the first MySQL
//! build. The alter and view group implements the
//! MySQL action set and the view header options.
//! The MariaDB IF EXISTS column forms and the
//! WAIT lock-wait form stay rejected, as on the
//! MySQL 9.7 oracle.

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

test "mysql alter table and view forms round-trip" {
    try roundTrip("ALTER TABLE t ADD COLUMN c INT FIRST, ADD INDEX idx_c (c)");
    try roundTrip("ALTER TABLE t ADD (e INT, f INT)");
    try roundTrip("ALTER TABLE t ADD INDEX (a)");
    try roundTrip("ALTER TABLE t CHANGE COLUMN a a2 BIGINT NOT NULL");
    try roundTrip("ALTER TABLE t MODIFY COLUMN b VARCHAR(10) FIRST");
    try roundTrip("ALTER TABLE t DROP INDEX idx1, DROP PRIMARY KEY");
    try roundTrip("ALTER TABLE t RENAME TO db1.t2");
    try roundTrip("ALTER TABLE t CONVERT TO CHARACTER SET utf8mb4 COLLATE utf8mb4_bin");
    try roundTrip("ALTER TABLE t ENGINE = InnoDB, COMMENT = 'x'");
    try roundTrip("ALTER TABLE t ADD COLUMN g INT, ALGORITHM = INPLACE, LOCK = NONE");
    try roundTrip("ALTER TABLE t ADD PARTITION (PARTITION p1 VALUES LESS THAN (10))");
    try roundTrip("ALTER TABLE t EXCHANGE PARTITION p1 WITH TABLE t2 WITHOUT VALIDATION");
    try roundTrip("CREATE OR REPLACE ALGORITHM = MERGE DEFINER = 'u'@'%' SQL SECURITY INVOKER VIEW v1 (x) AS SELECT a FROM t WITH LOCAL CHECK OPTION");
    try roundTrip("CREATE VIEW v1 AS SELECT a FROM t WITH CHECK OPTION");
    try roundTrip("ALTER VIEW v1 AS SELECT a FROM t");
}

test "mysql rejected alter forms" {
    try rejects("ALTER TABLE t ADD COLUMN IF NOT EXISTS c INT");
    try rejects("ALTER TABLE t DROP COLUMN IF EXISTS c");
    try rejects("ALTER TABLE t WAIT 10");
}
