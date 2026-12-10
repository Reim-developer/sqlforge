// Regression 021: operator run merged a parameter.
//
// Bug: the lexer merged an operator run into a following
// @ parameter, so -@p1 lexed as one custom operator.
// Failing behavior: "UPDATE t SET a = -@p1" failed with
// "expected expression, found operator" (found by the
// grammar-based generator differential).
// Fix: an operator run stops before an '@' that starts
// a parameter, unless the run already ends in '@' (the
// @@ operator).

const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

test "regression 021: @ parameters after operators parse" {
    const cases = [_][]const u8{
        "UPDATE t SET a = -@p1",
        "SELECT -@p1, +@p1, ~@p1 FROM t",
        "SELECT a = @p1 FROM t",
    };
    const reject = [_][]const u8{
        "SELECT a @@ b FROM t",
        "SELECT a <@ b FROM t",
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
