// Regression 008: COLLATE after IS and IN forms rejected.
//
// Bug: COLLATE was parsed only in the primary postfix
// chain, so it could not follow expressions built by
// the infix loop (IS, ISNULL, NOT NULL, IN, BETWEEN,
// LIKE forms).
// Failing behavior: "SELECT a IS FALSE COLLATE NOCASE
// FROM t" failed at COLLATE (found by the
// grammar-based generator differential).
// Fix: the expression loop accepts COLLATE as a
// postfix operator at binding power 31, above the
// comparison forms it can follow.

const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

test "regression 008: COLLATE follows infix forms" {
    const cases = [_][]const u8{
        "SELECT a IS FALSE COLLATE NOCASE FROM t",
        "SELECT a IS NOT NULL COLLATE NOCASE FROM t",
        "SELECT a FROM t WHERE a NOT NULL COLLATE NOCASE",
        "SELECT a IN (1, 2) COLLATE NOCASE FROM t",
        "SELECT a BETWEEN 1 AND 2 COLLATE NOCASE FROM t",
        "SELECT CASE WHEN 1 THEN 2 END IS FALSE COLLATE NOCASE",
        "SELECT a COLLATE NOCASE IS FALSE FROM t",
        "SELECT a = b COLLATE NOCASE FROM t",
        "SELECT a IS FALSE COLLATE NOCASE = 1 FROM t",
    };
    for (cases) |sql| {
        var parsed = try sqlforge.parseOne(testing.allocator, sql, .unified);
        defer parsed.deinit();
        const printed = try parsed.printStatementsAlloc(testing.allocator);
        defer testing.allocator.free(printed);
        var reparsed = try sqlforge.parseOne(testing.allocator, printed, .unified);
        defer reparsed.deinit();
        try testing.expect(parsed.eqlStatement(
            &parsed.statements[0],
            &reparsed,
            &reparsed.statements[0],
        ));
    }
}
