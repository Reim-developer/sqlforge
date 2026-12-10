// Regression 013: operator runs absorbed parameters and
// backtick identifiers.
//
// Bug: the lexer scanned maximal operator character
// runs including '?' and '`', so a=? lexed as the
// custom operator "=?" and -`c` as "-`".
// Failing behavior: "SELECT a=? FROM t" and
// "SELECT -`c` FROM t" failed to parse (found by the
// grammar-based generator differential).
// Fix: backtick is not an operator character (it
// starts a quoted identifier), and '?' continues an
// operator run only as its first character (the ?|
// and ?& operators); elsewhere it starts a parameter.

const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

test "regression 013: parameters and backtick names after operators" {
    const cases = [_][]const u8{
        "SELECT a=? FROM t",
        "SELECT a-? FROM t",
        "SELECT a=?1 FROM t",
        "SELECT -`c` FROM t",
        "SELECT a-`c` FROM t",
    };
    // PostgreSQL operator forms reject in SQLite mode.
    const reject = [_][]const u8{
        "SELECT a ?| b FROM t",
        "SELECT a ?& b FROM t",
        "SELECT a ? b FROM t",
        "SELECT a @> b FROM t",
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
