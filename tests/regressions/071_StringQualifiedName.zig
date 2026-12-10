// Regression 071: string-first qualified column names.
//
// Bug: a string literal as the first part of a
// qualified column name was rejected.
// Failing behavior: "SELECT 't'.a FROM t" failed;
// SQLite reads the string as an identifier in this
// position (SQLite TCL test corpus).
// Fix: a string token followed by a dot starts a
// qualified name in SQLite mode.

const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

test "regression 071: string-first qualified names" {
    var star = try sqlforge.parseOne(testing.allocator, "SELECT 't'.* FROM t", .sqlite);
    defer star.deinit();
    var parsed = try sqlforge.parseOne(testing.allocator, "SELECT 't'.a FROM t", .sqlite);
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
