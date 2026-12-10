// Regression 019: SQLite trigger body restrictions.
//
// Bug: trigger bodies accepted RETURNING on UPDATE
// and DELETE, table aliases on
// UPDATE and DELETE, and WITH before data-modifying
// statements.
// Failing behavior: "CREATE TRIGGER tr AFTER INSERT ON
// t BEGIN DELETE FROM u RETURNING x; END" parsed
// (found by the grammar-based generator differential).
// Fix: the parser tracks trigger bodies and rejects
// those forms inside them; WITH remains valid before
// SELECT.

const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

test "regression 019: restricted trigger body forms reject" {
    const cases = [_][]const u8{
        "CREATE TRIGGER tr AFTER INSERT ON t BEGIN UPDATE u SET x = 1 RETURNING x; END",
        "CREATE TRIGGER tr AFTER INSERT ON t BEGIN DELETE FROM u RETURNING x; END",
        "CREATE TRIGGER tr AFTER INSERT ON t BEGIN DELETE FROM u AS p WHERE x = 1; END",
        "CREATE TRIGGER tr AFTER INSERT ON t BEGIN UPDATE u AS p SET x = 1; END",
        "CREATE TRIGGER tr AFTER INSERT ON t BEGIN WITH c AS (SELECT 1) INSERT INTO u SELECT * FROM c; END",
    };
    for (cases) |sql| {
        try testing.expectError(
            error.ParseError,
            sqlforge.parseOne(testing.allocator, sql, .unified),
        );
    }
}

test "regression 019: valid trigger bodies parse" {
    const cases = [_][]const u8{
        "CREATE TRIGGER tr AFTER INSERT ON t BEGIN INSERT INTO u VALUES (1); END",
        "CREATE TRIGGER tr AFTER INSERT ON t BEGIN INSERT OR FAIL INTO u VALUES (1); END",
        "CREATE TRIGGER tr AFTER INSERT ON t BEGIN WITH c AS (SELECT 1 AS x) SELECT x FROM c; END",
        "CREATE TRIGGER tr AFTER INSERT ON t BEGIN SELECT raise(abort, 'x'); END",
        "INSERT INTO u DEFAULT VALUES",
        // Regression 060: DEFAULT VALUES inserts are
        // valid in trigger bodies (SQLite TCL corpus).
        "CREATE TRIGGER tr AFTER INSERT ON t BEGIN INSERT INTO u DEFAULT VALUES; END",
        "DELETE FROM u AS p WHERE x = 1 RETURNING x",
    };
    for (cases) |sql| {
        var parsed = try sqlforge.parseOne(testing.allocator, sql, .unified);
        defer parsed.deinit();
    }
}
