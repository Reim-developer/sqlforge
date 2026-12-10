// Regression 060: three trigger forms were
// rejected.
//
// Bug: RAISE required a string-literal message,
// CREATE TRIGGER required a name, and INSERT
// DEFAULT VALUES was rejected inside trigger bodies.
// Failing behavior: "SELECT RAISE(abort, a)",
// "CREATE TRIGGER AFTER UPDATE ON a1 BEGIN ... END",
// and a trigger body holding "INSERT INTO a4 DEFAULT
// VALUES" rejected; SQLite accepts all three (SQLite
// TCL test corpus).
// Fix: the RAISE message is any expression, the
// trigger name is optional in SQLite mode, and the
// trigger-body DEFAULT VALUES rejection is removed.

const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

test "regression 060: trigger forms" {
    const cases = [_][]const u8{
        "SELECT RAISE(abort, a)",
        "CREATE TRIGGER AFTER UPDATE ON a1 BEGIN INSERT INTO a4 DEFAULT VALUES; END",
        "CREATE TRIGGER trg BEFORE INSERT ON t BEGIN SELECT RAISE(ABORT, 'x'); END",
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
