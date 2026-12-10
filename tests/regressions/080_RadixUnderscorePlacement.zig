// Regression 080: radix-prefixed numeric literals
// accepted doubled and trailing underscores
// (SELECT 0xFF__EF, SELECT 0xFFEF_). The decimal
// path validated underscore placement; the radix
// path never did. SQLite rejects both forms.
// Fix: validate underscores in radix literals with
// a radix-aware digit check.
const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

test "regression 080: radix underscore placement" {
    const reject = [_][]const u8{
        "SELECT 0xFF__EF",
        "SELECT 0xFFEF_",
        "SELECT 0XFF__EF",
        "SELECT 0XFFEF_",
        "SELECT 0b1__0",
        "SELECT 0o7_",
    };
    for (reject) |sql| {
        try testing.expectError(
            error.ParseError,
            sqlforge.parseOne(testing.allocator, sql, .sqlite),
        );
    }
    const accept = [_][]const u8{
        "SELECT 0xFF_EF",
        "SELECT 0x1_2",
        "SELECT 0b1010_1010",
    };
    for (accept) |sql| {
        var parsed = try sqlforge.parseOne(testing.allocator, sql, .sqlite);
        defer parsed.deinit();
    }
}
