// Regression 069: quoted-string DEFAULT rejected.
//
// Bug: a double-quoted string as a column DEFAULT
// value was rejected.
// Failing behavior: "CREATE TABLE t (a TEXT DEFAULT
// \"x\")" failed; SQLite accepts the quoted string
// form (SQLite TCL test corpus).
// Fix: DEFAULT accepts a quoted string in SQLite
// mode.

const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

test "regression 069: DEFAULT with a quoted string" {
    var parsed = try sqlforge.parseOne(testing.allocator, "CREATE TABLE t (a TEXT DEFAULT \"x\")", .sqlite);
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
