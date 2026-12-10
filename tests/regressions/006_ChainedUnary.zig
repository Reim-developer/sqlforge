// Regression 006: chained unary operators rejected.
//
// Bug: the lexer merges operator character runs into one
// token, so ~+x and -~x arrived as single custom operator
// tokens that the unary parser did not recognize.
// Failing behavior: "SELECT ~+1" and "SELECT -~1" failed
// with "expected expression, found operator" (found by
// the grammar-based generator differential).
// Fix: a custom operator token composed only of unary
// operator characters (~, +, -) parses as a chain of
// unary operators, matching SQLite tokenization. Infix
// custom operators are unaffected.

const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

test "regression 006: chained unary operators parse" {
    const cases = [_][]const u8{
        "SELECT ~+1",
        "SELECT -~1",
        "SELECT ~-x FROM t",
        "SELECT +~x FROM t",
        "SELECT -~+x FROM t",
        "SELECT ~ ~x FROM t",
        "DELETE FROM u WHERE ~+650",
    };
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

test "regression 006: infix custom operators are not sqlite" {
    // Custom infix operators are a PostgreSQL form;
    // SQLite rejects them.
    try testing.expectError(
        error.ParseError,
        sqlforge.parseOne(testing.allocator, "SELECT a @> b FROM t WHERE c ~ 'x'", .sqlite),
    );
}
