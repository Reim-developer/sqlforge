// Regression 072: RAISE message argument forms.
//
// Bug: RAISE accepted any expression as its message
// argument.
// Failing behavior: "raise(ABORT, 1)" and
// "raise(ABORT, format('x'))" parsed inside trigger
// bodies; SQLite accepts only a string literal or a
// bare identifier (SQLite TCL test corpus).
// Fix: the RAISE message is a string literal or a
// bare identifier.

const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

test "regression 072: RAISE message forms" {
    const reject = [_][]const u8{
        "CREATE TRIGGER trg AFTER INSERT ON t BEGIN SELECT raise(ABORT, 1); END",
        "CREATE TRIGGER trg AFTER INSERT ON t BEGIN SELECT raise(ABORT, format('x')); END",
    };
    for (reject) |sql| {
        try testing.expectError(
            error.ParseError,
            sqlforge.parseOne(testing.allocator, sql, .sqlite),
        );
    }
    const accept = [_][]const u8{
        "CREATE TRIGGER trg AFTER INSERT ON t BEGIN SELECT raise(ABORT, 'x'); END",
        "CREATE TRIGGER trg AFTER INSERT ON t BEGIN SELECT raise(ABORT, a); END",
        "CREATE TRIGGER trg AFTER INSERT ON t BEGIN SELECT raise(IGNORE); END",
    };
    for (accept) |sql| {
        var parsed = try sqlforge.parseOne(testing.allocator, sql, .sqlite);
        defer parsed.deinit();
    }
}
