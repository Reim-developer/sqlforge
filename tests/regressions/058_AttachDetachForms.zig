// Regression 058: ATTACH and DETACH name forms
// were rejected.
//
// Bug: the ATTACH schema name accepted only an
// identifier or string, and DETACH accepted only a
// name.
// Failing behavior: "ATTACH DATABASE ? AS ?",
// "ATTACH DATABASE '' AS NULL", and "DETACH ?"
// rejected; SQLite accepts all three (SQLite TCL
// test corpus).
// Fix: the ATTACH schema name also accepts NULL and
// parameters; DETACH takes an expression.

const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

test "regression 058: ATTACH and DETACH forms" {
    const cases = [_][]const u8{
        "ATTACH DATABASE ? AS ?",
        "ATTACH DATABASE '' AS NULL",
        "DETACH ?",
        "DETACH 'aux'",
    };
    for (cases) |sql| {
        var parsed = try sqlforge.parseOne(testing.allocator, sql, .sqlite);
        defer parsed.deinit();
        const printed = try parsed.printStatementsAlloc(testing.allocator);
        defer testing.allocator.free(printed);
        var reparsed = try sqlforge.parseOne(testing.allocator, printed, .sqlite);
        defer reparsed.deinit();
    }
}
