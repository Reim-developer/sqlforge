// Regression 061: SQLite operator lexing followed
// PostgreSQL runs.
//
// Bug: the lexer grouped operator characters into
// PostgreSQL-style runs, so "%-" lexed as one custom
// operator.
// Failing behavior: "SELECT 72%-5" rejected in
// SQLite mode; SQLite lexes % and - separately
// (SQLite TCL test corpus).
// Fix: SQLite mode lexes only SQLite's known
// operators, longest match first.

const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

test "regression 061: SQLite operator lexing" {
    var parsed = try sqlforge.parseOne(testing.allocator, "SELECT 72%-5, 1<2, a||b FROM t", .sqlite);
    defer parsed.deinit();
    const printed = try parsed.printStatementsAlloc(testing.allocator);
    defer testing.allocator.free(printed);
    var reparsed = try sqlforge.parseOne(testing.allocator, printed, .sqlite);
    defer reparsed.deinit();
}
