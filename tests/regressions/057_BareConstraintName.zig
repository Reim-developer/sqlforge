// Regression 057: a bare CONSTRAINT name with no
// constraint body was rejected.
//
// Bug: column and table constraint parsers required
// a constraint after CONSTRAINT name, and a trailing
// CONSTRAINT name after a table constraint required
// a comma.
// Failing behavior: "CREATE TABLE t (x CONSTRAINT
// c)", "CREATE TABLE t (x, CONSTRAINT c)", and
// "CREATE TABLE t (x, UNIQUE (x) CONSTRAINT c)"
// rejected; SQLite accepts all three (SQLite TCL
// test corpus).
// Fix: an empty constraint kind represents the bare
// name; trailing names parse without a comma.

const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

test "regression 057: bare CONSTRAINT names" {
    const cases = [_][]const u8{
        "CREATE TABLE t (x CONSTRAINT c)",
        "CREATE TABLE t (x, CONSTRAINT c)",
        "CREATE TABLE t (x, UNIQUE (x) CONSTRAINT c)",
        "CREATE TABLE t (x INTEGER CONSTRAINT a CONSTRAINT b CHECK (x > 0))",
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
