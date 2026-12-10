// Regression 070: table constraints required commas.
//
// Bug: consecutive table constraints without commas
// were rejected.
// Failing behavior: "CREATE TABLE t (a INT, b INT,
// PRIMARY KEY(a) UNIQUE(b))" failed; SQLite accepts
// the comma-less sequence (SQLite TCL test corpus).
// Fix: table constraints parse in a loop at
// constraint starts, with or without commas.

const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

test "regression 070: comma-less table constraints" {
    var parsed = try sqlforge.parseOne(testing.allocator, "CREATE TABLE t (a INT, b INT, PRIMARY KEY(a) UNIQUE(b))", .sqlite);
    defer parsed.deinit();
    const printed = try parsed.printStatementsAlloc(testing.allocator);
    defer testing.allocator.free(printed);
    var reparsed = try sqlforge.parseOne(testing.allocator, printed, .sqlite);
    defer reparsed.deinit();
    try testing.expect(parsed.eqlStatement(
        &parsed.statements[0],
        &reparsed,
        &reparsed.statements[0],
    ));
}
