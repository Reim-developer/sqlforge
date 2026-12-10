// Regression 046: string-literal names rejected in
// SQLite name positions.
//
// Bug: name parsing accepted string literals only in a
// few DDL positions. SQLite's nm rule accepts a string
// literal wherever a name appears.
// Failing behavior: "SAVEPOINT 's1'", "SELECT t.'a'
// FROM t", "INSERT INTO t ('a') VALUES (1)", "PRAGMA
// 'user_version'", and dozens of sibling forms failed
// to parse; SQLite accepts all of them. Found by the
// SQLite statement-form audit.
// Fix: SQLite name positions parse through
// parseNameOrString / parseQualifiedNameOrString /
// parseNameListOrString, including parts after a dot,
// table and column aliases, window names, collation
// and type names, and the transaction, attach, and
// pragma names. PostgreSQL-only positions (alias
// column lists, INCLUDE lists) stay strict.

const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

test "regression 046: string-literal names parse" {
    const cases = [_][]const u8{
        "SAVEPOINT 's1'",
        "RELEASE SAVEPOINT 's1'",
        "ROLLBACK TO 's1'",
        "DETACH DATABASE 'aux'",
        "ATTACH 'x.db' AS 'aux'",
        "PRAGMA 'main'.'user_version'",
        "ANALYZE 't'",
        "REINDEX 'i1'",
        "SELECT t.'a' FROM t",
        "SELECT * FROM main.'t'",
        "SELECT * FROM t AS 'x'",
        "SELECT * FROM t 'x'",
        "INSERT INTO 't' ('a') VALUES (1)",
        "UPDATE t SET 'a' = 1",
        "INSERT INTO t VALUES (1) ON CONFLICT (a) DO UPDATE SET 'b' = 2",
        "CREATE VIEW v ('a') AS SELECT 1",
        "WITH 'x' ('a') AS (SELECT 1) SELECT * FROM x",
        "CREATE TABLE t9 (a INT, FOREIGN KEY ('a') REFERENCES 't' ('a'))",
        "ALTER TABLE 't' RENAME COLUMN 'a' TO 'c'",
        "ALTER TABLE t DROP COLUMN 'a'",
        "ALTER TABLE t RENAME TO 't9'",
        "DROP TABLE 't'",
        "CREATE INDEX i9 ON 't' (a)",
        "CREATE TRIGGER tr AFTER UPDATE OF 'a' ON 't' BEGIN SELECT 1; END",
        "SELECT a FROM t ORDER BY a COLLATE 'nocase'",
        "CREATE TABLE t9 (a TEXT COLLATE 'nocase')",
        "SELECT CAST(a AS 'INT') FROM t",
        "SELECT * FROM t INDEXED BY 'i1'",
        "SELECT sum(a) OVER 'w' FROM t WINDOW 'w' AS (PARTITION BY a)",
        "SELECT sum(a) OVER ('w' PARTITION BY a) FROM t",
    };
    for (cases) |sql| {
        var parsed = try sqlforge.parseOne(testing.allocator, sql, .unified);
        defer parsed.deinit();
    }
}

test "regression 046: PostgreSQL-only name positions stay strict" {
    const cases = [_][]const u8{
        "SELECT * FROM t AS x ('y')",
        "CREATE INDEX i9 ON t (a) INCLUDE ('b')",
        "SELECT CAST(a AS main.'INT') FROM t",
    };
    for (cases) |sql| {
        try testing.expectError(
            error.ParseError,
            sqlforge.parseOne(testing.allocator, sql, .unified),
        );
    }
}
