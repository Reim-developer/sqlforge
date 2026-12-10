// Regression 030: reserved words accepted as PRAGMA names.
//
// Bug: PRAGMA names and values accepted reserved
// keywords such as OR and SELECT.
// Failing behavior: "PRAGMA OR = OFF" and
// "PRAGMA journal_mode = OR" parsed; SQLite rejects
// them (found by the million-scale generator
// differential).
// Fix: pragma names follow the strict name rule;
// pragma values accept ON, DELETE, and DEFAULT in
// addition to strict names.

const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

test "regression 030: pragma names and values are strict" {
    const reject = [_][]const u8{
        "PRAGMA OR = OFF",
        "PRAGMA journal_mode = OR",
        "PRAGMA journal_mode = SELECT",
        "PRAGMA select",
        "PRAGMA journal_mode = NOT",
    };
    for (reject) |sql| {
        try testing.expectError(
            error.ParseError,
            sqlforge.parseOne(testing.allocator, sql, .unified),
        );
    }
    const accept = [_][]const u8{
        "PRAGMA foreign_keys = ON",
        "PRAGMA journal_mode = DELETE",
        "PRAGMA journal_mode = WAL",
        "PRAGMA main.table_info(t)",
    };
    for (accept) |sql| {
        var parsed = try sqlforge.parseOne(testing.allocator, sql, .unified);
        defer parsed.deinit();
    }
}
