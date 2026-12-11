// Regression 081: a line comment terminated by a
// lone CR ran to end of input.
//
// Bug: the lexer ended `--` comments only at LF, so
// in CR-line-ending input the comment swallowed the
// rest of the statement.
// Failing behavior: "-- note\rSELECT 1" yielded no
// statement.
// Fix: line comments end at any line break (CRLF, LF,
// or CR) under the shared line-break definition.
const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

test "regression 081: CR terminates a line comment" {
    var parsed = try sqlforge.parseOne(testing.allocator, "-- note\rSELECT 1", .sqlite);
    defer parsed.deinit();
    try testing.expectEqual(@as(usize, 1), parsed.statements.len);
}

test "regression 081: CRLF terminates a line comment" {
    var parsed = try sqlforge.parseOne(testing.allocator, "-- note\r\nSELECT 1", .sqlite);
    defer parsed.deinit();
    try testing.expectEqual(@as(usize, 1), parsed.statements.len);
}
