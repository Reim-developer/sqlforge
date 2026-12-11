// Regression 087: long unary chains broke the
// round-trip invariant (found by libFuzzer).
//
// Bug: the printer parenthesized every unary
// operand (operand context was the unary binding
// power plus one, and a unary operand's own
// binding power is the unary binding power), so a
// chain of 80 unary operators printed with 80
// parenthesis levels. Reparsing the printed form
// exceeded the parser nesting budget and failed:
// parse succeeded, print succeeded, reparse
// rejected. Fuzz input: SELECT~+~~~...-R with 80
// unary operators.
//
// Fix: the unary operand context is the unary
// binding power itself. Unary operators are
// right-associative, so a unary operand needs no
// parentheses; binary operands all bind below the
// unary binding power and still parenthesize.
const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

test "regression 087: unary chain round-trip" {
    var buf: std.ArrayList(u8) = .empty;
    defer buf.deinit(testing.allocator);
    try buf.appendSlice(testing.allocator, "SELECT ~+");
    for (0..80) |_| try buf.appendSlice(testing.allocator, "~");
    try buf.appendSlice(testing.allocator, "-R");
    var parsed = try sqlforge.parse(testing.allocator, buf.items, .sqlite);
    defer parsed.deinit();
    const printed = try parsed.printStatementsAlloc(testing.allocator);
    defer testing.allocator.free(printed);
    var reparsed = try sqlforge.parse(testing.allocator, printed, .sqlite);
    defer reparsed.deinit();
    try testing.expect(parsed.eqlStatement(
        &parsed.statements[0],
        &reparsed,
        &reparsed.statements[0],
    ));
}
