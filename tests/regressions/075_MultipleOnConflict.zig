// Regression 075: multiple ON CONFLICT clauses.
//
// Bug: INSERT carried at most one ON CONFLICT
// clause.
// Failing behavior: "INSERT INTO t VALUES (1, 2) ON
// CONFLICT(a) DO NOTHING ON CONFLICT(b) DO UPDATE
// SET b = 3" failed at the second clause; SQLite
// parses the sequence and matches constraints
// semantically (SQLite TCL test corpus).
// Fix: INSERT carries a list of ON CONFLICT
// clauses; the printer and schema checker iterate
// them.

const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

test "regression 075: multiple ON CONFLICT clauses" {
    const sql = "INSERT INTO t VALUES (1, 2) ON CONFLICT(a) DO NOTHING ON CONFLICT(b) DO UPDATE SET b = 3";
    var parsed = try sqlforge.parseOne(testing.allocator, sql, .sqlite);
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
