// Regression 023: prefix @ printed into a parameter.
//
// Bug: the printer wrote the prefix @ operator directly
// before its operand, so @(x) printed as @x.
// Failing behavior: "@x" lexes as an @ parameter, so
// the printed form reparsed to a different AST and the
// round-trip invariant failed (found by the
// million-scale mutation fuzzer at mutation 152422).
// Fix: the @ operand always prints parenthesized.
//
// The prefix @ operator is PostgreSQL; in SQLite
// mode @x, @1, and @p1 are parameters and @(x) is
// an invalid token. The round-trip cases below are
// the parameter forms.

const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

test "regression 023: prefix @ round-trips" {
    const cases = [_][]const u8{
        "SELECT @x + 1",
        "SELECT @1",
        "SELECT @p1",
    };
    const reject = [_][]const u8{
        "SELECT @(x)",
        "SELECT @(-x)",
        "SELECT @(abs(x))",
    };
    for (reject) |sql| {
        try testing.expectError(
            error.ParseError,
            sqlforge.parseOne(testing.allocator, sql, .sqlite),
        );
    }
    for (cases) |sql| {
        var parsed = try sqlforge.parseOne(testing.allocator, sql, .sqlite);
        defer parsed.deinit();
        const printed = try parsed.printStatementsAlloc(testing.allocator);
        defer testing.allocator.free(printed);
        var reparsed = try sqlforge.parseOne(testing.allocator, printed, .sqlite);
        defer reparsed.deinit();
        try testing.expect(parsed.eqlStatement(
            &parsed.statements[0],
            &reparsed,
            &reparsed.statements[0],
        ));
    }
}
