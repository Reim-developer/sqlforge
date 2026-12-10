// Regression 067: end-of-input block comments.
//
// Bug: an unterminated block comment was always an
// error, and nested-comment lexing applied in SQLite
// mode.
// Failing behavior: "SELECT 1 /* x" failed with an
// unterminated-comment error; SQLite runs a block
// comment with body bytes to end of input, while a
// bare "/*" at end of input is an error (SQLite TCL
// test corpus).
// Fix: SQLite-mode comments end at the first */ and
// a bare /* at end of input fails; PostgreSQL nested
// comments stay behind the dialect seam.

const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

test "regression 067: block comments at end of input" {
    var parsed = try sqlforge.parseOne(testing.allocator, "SELECT 1 /* x", .sqlite);
    defer parsed.deinit();
    var parsed2 = try sqlforge.parseOne(testing.allocator, "SELECT /* a /* b */ 1", .sqlite);
    defer parsed2.deinit();
    try testing.expectError(
        error.ParseError,
        sqlforge.parseOne(testing.allocator, "SELECT 1 /*", .sqlite),
    );
}
