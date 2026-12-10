// Regression 020: ON CONFLICT in invalid insert forms.
//
// Bug: ON CONFLICT parsed after DEFAULT VALUES, in
// REPLACE statements, and after a SELECT source with a
// FROM clause and no WHERE clause.
// Failing behavior: "INSERT INTO u DEFAULT VALUES ON
// CONFLICT DO NOTHING" and "INSERT INTO u SELECT 1, 2
// FROM t ON CONFLICT DO NOTHING" parsed; SQLite
// rejects both (found by the grammar-based generator
// differential).
// Fix: those forms reject ON CONFLICT; a SELECT source
// with WHERE, a compound source, and VALUES sources
// keep it.

const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

test "regression 020: invalid ON CONFLICT forms reject" {
    const cases = [_][]const u8{
        "INSERT INTO u DEFAULT VALUES ON CONFLICT DO NOTHING",
        "REPLACE INTO u VALUES (1) ON CONFLICT DO NOTHING",
        "INSERT INTO u SELECT 1, 2 FROM t ON CONFLICT DO NOTHING",
        "INSERT INTO u SELECT 1, 2 FROM t ON CONFLICT (x) DO UPDATE SET y = 1",
    };
    for (cases) |sql| {
        try testing.expectError(
            error.ParseError,
            sqlforge.parseOne(testing.allocator, sql),
        );
    }
}

test "regression 020: valid ON CONFLICT forms parse" {
    const cases = [_][]const u8{
        "INSERT INTO u VALUES (1, 2) ON CONFLICT DO NOTHING",
        "INSERT INTO u SELECT 1, 2 ON CONFLICT DO NOTHING",
        "INSERT INTO u SELECT 1, 2 FROM t WHERE 1 ON CONFLICT DO NOTHING",
        "INSERT INTO u SELECT 1, 2 UNION SELECT 3, 4 ON CONFLICT DO NOTHING",
        "INSERT INTO u DEFAULT VALUES",
    };
    for (cases) |sql| {
        var parsed = try sqlforge.parseOne(testing.allocator, sql);
        defer parsed.deinit();
    }
}
