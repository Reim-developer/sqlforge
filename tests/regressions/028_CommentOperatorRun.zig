// Regression 028: operator run merged a comment start.
//
// Bug: the lexer merged an operator run into a
// following comment start, so ~--1 lexed as a chained
// operator instead of ~ and a comment.
// Failing behavior: "SELECT ~--1 + 2" parsed as a
// chained unary expression; SQLite treats -- as a
// comment and reports incomplete input (found by the
// million-scale generator differential).
// Fix: operator runs stop before -- and /*.

const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

test "regression 028: operator runs stop at comments" {
    try testing.expectError(
        error.ParseError,
        sqlforge.parseOne(testing.allocator, "SELECT ~--1 + 2", .unified),
    );
    var parsed = try sqlforge.parseOne(testing.allocator, "SELECT ~-1", .unified);
    defer parsed.deinit();
    var parsed2 = try sqlforge.parseOne(testing.allocator, "SELECT 1 /* c */ + 2", .unified);
    defer parsed2.deinit();
}
