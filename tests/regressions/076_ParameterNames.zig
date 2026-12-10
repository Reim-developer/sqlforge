// Regression 076: parameter name grammar.
//
// Bug: $/@/: parameter names required an identifier
// start, and bare sigils lexed as operators.
// Failing behavior: "SELECT $1a", "SELECT @1", and
// "SELECT :1" failed or mislexed, while "SELECT $"
// and "SELECT @" parsed; SQLite parameter names are
// identifier-continuation runs that may start with
// a digit, and a bare sigil is an invalid token
// (verified against SQLite 3.45.1).
// Fix: parameter names scan identifier-continuation
// runs; a bare $ or @ is an invalid token; unknown
// operator characters are invalid tokens in SQLite
// mode.

const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

test "regression 076: parameter names" {
    const accept = [_][]const u8{
        "SELECT $1a",
        "SELECT @1",
        "SELECT :1",
        "SELECT $$x",
        "SELECT $a$b",
        "SELECT a <@b FROM t",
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
    const reject = [_][]const u8{
        "SELECT $",
        "SELECT @",
        "SELECT a @@ b FROM t",
        "SELECT a # b FROM t",
    };
    for (reject) |sql| {
        try testing.expectError(
            error.ParseError,
            sqlforge.parseOne(testing.allocator, sql, .sqlite),
        );
    }
}
