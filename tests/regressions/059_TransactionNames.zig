// Regression 059: transaction names were rejected.
//
// Bug: BEGIN, COMMIT, and ROLLBACK did not accept
// the optional name after TRANSACTION.
// Failing behavior: "BEGIN TRANSACTION 'foo'" and
// "ROLLBACK TRANSACTION 'foo'" rejected; SQLite
// accepts both (SQLite TCL test corpus).
// Fix: the three statements carry an optional
// transaction name; PostgreSQL mode keywords after
// TRANSACTION remain modes, not names.

const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

test "regression 059: transaction names" {
    const cases = [_][]const u8{
        "BEGIN TRANSACTION 'foo'",
        "BEGIN TRANSACTION foo",
        "COMMIT TRANSACTION 'x'",
        "ROLLBACK TRANSACTION 'y' TO sp",
    };
    for (cases) |sql| {
        var parsed = try sqlforge.parseOne(testing.allocator, sql, .sqlite);
        defer parsed.deinit();
        const printed = try parsed.printStatementsAlloc(testing.allocator);
        defer testing.allocator.free(printed);
        var reparsed = try sqlforge.parseOne(testing.allocator, printed, .sqlite);
        defer reparsed.deinit();
    }
    try testing.expectError(
        error.NotImplemented,
        sqlforge.parseOne(testing.allocator, "BEGIN TRANSACTION ISOLATION LEVEL SERIALIZABLE", .postgres),
    );
}
