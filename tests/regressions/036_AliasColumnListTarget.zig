// Regression 036: alias column lists on UPDATE and DELETE.
//
// Bug: UPDATE and DELETE targets accepted alias
// column lists.
// Failing behavior: "DELETE FROM t AS x (a) WHERE 1"
// parsed; SQLite rejects alias column lists on
// UPDATE and DELETE targets (found by the
// million-scale generator differential).
// Fix: target table references reject alias column
// lists.

const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

test "regression 036: target alias column lists reject" {
    const reject = [_][]const u8{
        "DELETE FROM t AS x (a) WHERE 1",
        "UPDATE t AS x (a) SET a = 1",
    };
    for (reject) |sql| {
        try testing.expectError(
            error.ParseError,
            sqlforge.parseOne(testing.allocator, sql, .sqlite),
        );
    }
    // Alias column lists are a PostgreSQL form;
    // SQLite rejects them in every position.
    try testing.expectError(
        error.ParseError,
        sqlforge.parseOne(testing.allocator, "SELECT * FROM (SELECT a FROM t) AS x (a)", .sqlite),
    );
}
