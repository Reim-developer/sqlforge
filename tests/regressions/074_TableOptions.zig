// Regression 074: unknown table options rejected.
//
// Bug: table options other than WITHOUT ROWID and
// STRICT were parse errors.
// Failing behavior: "CREATE TABLE t (a INT) FOO"
// failed to parse; SQLite parses table options and
// rejects unknown ones semantically (SQLite TCL
// test corpus).
// Fix: WITHOUT <name> and unknown bare options
// parse; the schema layer owns the semantic verdict.

const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

test "regression 074: table options parse" {
    const cases = [_][]const u8{
        "CREATE TABLE t (a INT) FOO",
        "CREATE TABLE t (a INT) WITHOUT BAR",
        "CREATE TABLE t (a INT) WITHOUT ROWID, STRICT",
    };
    for (cases) |sql| {
        var parsed = try sqlforge.parseOne(testing.allocator, sql, .sqlite);
        defer parsed.deinit();
    }
}
