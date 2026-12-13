//! Regression 194: PostgreSQL dollar parameters
//! accepted trailing junk, $0, and oversized numbers.
//!
//! Bug: the lexer emitted a bare dollar_param token
//! for $1a (the a then read as an alias), $0, and
//! $2147483648. PostgreSQL 19.0 rejects all three at
//! prepare: trailing junk after parameter, there is
//! no parameter $0, and parameter number too large.
//! A $name with no closing dollar also lexed as a
//! SQLite-style named parameter in PostgreSQL mode.
//! Fix: PostgreSQL lexing validates the parameter
//! number and the byte after it, and a dollar sign
//! opening neither a parameter nor a quoted string
//! is an invalid character at the dollar sign.

const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

test "194: dollar parameter junk rejects in postgres mode" {
    const reject = [_][]const u8{
        "SELECT $1a", "SELECT $1_",         "SELECT $0",
        "SELECT $00", "SELECT $2147483648", "SELECT $abc",
        "SELECT $",
    };
    for (reject) |sql| {
        try testing.expectError(
            error.ParseError,
            sqlforge.parse(testing.allocator, sql, .postgres),
        );
    }
    const accept = [_][]const u8{
        "SELECT $1",      "SELECT $01",  "SELECT $2147483647",
        "SELECT $1 AS a", "SELECT $1 a",
    };
    for (accept) |sql| {
        var parsed = try sqlforge.parse(testing.allocator, sql, .postgres);
        parsed.deinit();
    }
    // SQLite named parameters are unchanged.
    var parsed = try sqlforge.parse(testing.allocator, "SELECT $abc", .sqlite);
    parsed.deinit();
}
