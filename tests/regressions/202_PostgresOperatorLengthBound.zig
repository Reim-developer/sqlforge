//! Regression 202: operator runs past 63 bytes
//! lexed in PostgreSQL mode.
//!
//! Bug: a 64-byte operator run parsed as a custom
//! operator. PostgreSQL caps operator names at 63
//! bytes and rejects longer runs as operator too
//! long, in infix and OPERATOR(...) forms alike.
//! Fix: PostgreSQL lexing rejects an operator run
//! past 63 bytes at its span.

const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

test "202: operator length bound" {
    const op63 = "@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@";
    const op64 = "@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@";
    var parsed = try sqlforge.parse(
        testing.allocator,
        "SELECT a " ++ op63 ++ " b FROM t",
        .postgres,
    );
    parsed.deinit();
    try testing.expectError(error.ParseError, sqlforge.parse(
        testing.allocator,
        "SELECT a " ++ op64 ++ " b FROM t",
        .postgres,
    ));
    try testing.expectError(error.ParseError, sqlforge.parse(
        testing.allocator,
        "SELECT a OPERATOR(pg_catalog." ++ op64 ++ ") b FROM t",
        .postgres,
    ));
}
