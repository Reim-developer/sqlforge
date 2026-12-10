// Regression 054: the SQLite equality operator ==
// was rejected.
//
// Bug: == lexed as a custom operator and the SQLite
// dialect rejected custom operators, so every ==
// comparison failed to parse.
// Failing behavior: "SELECT a == b FROM t" rejected
// in SQLite mode; SQLite accepts it (SQLite TCL test
// corpus).
// Fix: == maps to the equality operator in SQLite
// mode; PostgreSQL keeps it a custom operator
// (PostgreSQL support is parked).

const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

test "regression 054: == equality operator" {
    var parsed = try sqlforge.parseOne(testing.allocator, "SELECT a == b, c == 1 FROM t WHERE d == 'x'", .sqlite);
    defer parsed.deinit();
    const printed = try parsed.printStatementsAlloc(testing.allocator);
    defer testing.allocator.free(printed);
    try testing.expect(std.mem.indexOf(u8, printed, "a = b") != null);
    // PostgreSQL selection returns NotImplemented
    // while PostgreSQL support is parked.
    try testing.expectError(
        error.NotImplemented,
        sqlforge.parseOne(testing.allocator, "SELECT a == b FROM t", .postgres),
    );
}
