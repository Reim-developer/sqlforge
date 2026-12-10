// Regression 063: bracket-quoted type names were
// rejected.
//
// Bug: the type-name parser accepted quoted and
// backtick words but not bracket-quoted words.
// Failing behavior: "CREATE TABLE t (b [TEXT])"
// rejected; SQLite accepts it (SQLite TCL test
// corpus).
// Fix: bracket-quoted words continue a type name in
// SQLite mode.

const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

test "regression 063: bracket-quoted type names" {
    var parsed = try sqlforge.parseOne(testing.allocator, "CREATE TABLE t (a \"INTEGER\", b [TEXT], c `INT`)", .sqlite);
    defer parsed.deinit();
    const printed = try parsed.printStatementsAlloc(testing.allocator);
    defer testing.allocator.free(printed);
    var reparsed = try sqlforge.parseOne(testing.allocator, printed, .sqlite);
    defer reparsed.deinit();
}
