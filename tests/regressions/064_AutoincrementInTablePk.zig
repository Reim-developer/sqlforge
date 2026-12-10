// Regression 064: AUTOINCREMENT in a table PRIMARY
// KEY column list was rejected.
//
// Bug: indexed columns did not accept the
// AUTOINCREMENT keyword SQLite tolerates there.
// Failing behavior: "CREATE TABLE t (x INTEGER,
// PRIMARY KEY (x AUTOINCREMENT))" rejected; SQLite
// accepts it (SQLite TCL test corpus).
// Fix: the keyword is accepted and not represented.

const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

test "regression 064: AUTOINCREMENT in table PRIMARY KEY" {
    var parsed = try sqlforge.parseOne(testing.allocator, "CREATE TABLE t (x INTEGER, PRIMARY KEY (x AUTOINCREMENT))", .sqlite);
    defer parsed.deinit();
    const printed = try parsed.printStatementsAlloc(testing.allocator);
    defer testing.allocator.free(printed);
    var reparsed = try sqlforge.parseOne(testing.allocator, printed, .sqlite);
    defer reparsed.deinit();
}
