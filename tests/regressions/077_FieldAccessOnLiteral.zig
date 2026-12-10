// Regression 077: field access on literal and
// parenthesized bases.
//
// Bug: postfix .field was accepted on any primary,
// and the printer emitted "1.x", which does not
// re-parse.
// Failing behavior: "SELECT 1 .x" parsed and printed
// as "1.x" (invalid numeric literal on reparse);
// "SELECT (a).b FROM t" and "SELECT (t).* FROM t"
// parsed. SQLite rejects all three with a syntax
// error at the dot (found by the 5M mutation run,
// mutation 1260885).
// Fix: in SQLite mode a postfix dot extends only a
// bare qualified name; parenthesized qualified stars
// are a PostgreSQL form.

const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

test "regression 077: dot postfix requires a bare name" {
    const reject = [_][]const u8{
        "SELECT 1 .x",
        "SELECT (1).x",
        "SELECT (a).b FROM t",
        "SELECT (t.a).b FROM t",
        "SELECT (SELECT 1).x",
        "SELECT (t).* FROM t",
    };
    for (reject) |sql| {
        try testing.expectError(
            error.ParseError,
            sqlforge.parseOne(testing.allocator, sql, .sqlite),
        );
    }
    const accept = [_][]const u8{
        "SELECT a.b FROM t",
        "SELECT 't'.a FROM t",
        "SELECT (a) FROM t",
        "SELECT (t.a) FROM t",
    };
    for (accept) |sql| {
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
