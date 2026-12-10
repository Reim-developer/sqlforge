// Regression 044: REPLACE rejected the ON CONFLICT
// clause.
//
// Bug: parseInsert rejected ON CONFLICT in REPLACE
// statements, and regression 020 asserted that
// rejection as correct.
// Failing behavior: "REPLACE INTO u VALUES (1) ON
// CONFLICT DO NOTHING" failed to parse; SQLite accepts
// and executes the form (verified against SQLite
// 3.45.1, including DO UPDATE producing the updated
// row). Found by the SQLite statement-form audit.
// Fix: only DEFAULT VALUES keeps the rejection;
// REPLACE takes ON CONFLICT like INSERT. Regression
// 020 now lists the REPLACE forms as valid.

const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

test "regression 044: REPLACE takes ON CONFLICT" {
    const cases = [_][]const u8{
        "REPLACE INTO u (a) VALUES (1) ON CONFLICT DO NOTHING",
        "REPLACE INTO u (a, b) VALUES (1, 2) ON CONFLICT (a) DO UPDATE SET b = 3",
        "REPLACE INTO u (a) SELECT 1 ON CONFLICT DO NOTHING RETURNING a",
    };
    for (cases) |sql| {
        var parsed = try sqlforge.parseOne(testing.allocator, sql, .unified);
        defer parsed.deinit();
    }
}

test "regression 044: DEFAULT VALUES still rejects ON CONFLICT" {
    try testing.expectError(
        error.ParseError,
        sqlforge.parseOne(testing.allocator, "REPLACE INTO u DEFAULT VALUES ON CONFLICT DO NOTHING", .unified),
    );
}
