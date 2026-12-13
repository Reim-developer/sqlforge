//! Regression 196: PostgreSQL identifiers were not
//! truncated to 63 bytes.
//!
//! Bug: two columns differing only past byte 63
//! derived as distinct columns, a reference past
//! the bound did not resolve to the truncated
//! column, and result column names kept full
//! length. PostgreSQL truncates every identifier
//! to 63 bytes at a character boundary, quoted and
//! unquoted alike, so the duplicate is a duplicate
//! and the reference resolves. Fix: truncation at
//! the one name-construction point in the parser,
//! PostgreSQL mode only.

const std = @import("std");
const sqlforge = @import("sqlforge");
const schema = sqlforge.schema;
const testing = std.testing;

test "196: truncation collision is a duplicate column" {
    const a63 = "aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa";
    try testing.expectError(error.DeriveFailed, schema.fromDdl(
        testing.allocator,
        "CREATE TABLE dup (" ++ a63 ++ "x int, " ++ a63 ++ "y int);",
        schema.postgres,
    ));
    // 62 bytes plus a distinguishing byte fits.
    const a62 = "aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa";
    var s = try schema.fromDdl(
        testing.allocator,
        "CREATE TABLE dup (" ++ a62 ++ "x int, " ++ a62 ++ "y int);",
        schema.postgres,
    );
    s.deinit();
}

test "196: reference past the bound resolves, name truncates" {
    const a63 = "aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa";
    var s = try schema.fromDdl(
        testing.allocator,
        "CREATE TABLE dup (" ++ a63 ++ "x int);",
        schema.postgres,
    );
    defer s.deinit();
    var report = try schema.check(
        testing.allocator,
        &s,
        "SELECT " ++ a63 ++ "y FROM dup",
        .{},
    );
    defer report.deinit();
    try testing.expectEqual(schema.Status.ok, report.status);
    try testing.expectEqualStrings(a63, report.result_columns[0].name);
}

test "196: truncation does not split a multibyte character" {
    // 62 ASCII bytes plus a two-byte character: the
    // character does not fit in 63 bytes, so the
    // name truncates to the 62 ASCII bytes.
    const b62 = "bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb";
    var s = try schema.fromDdl(
        testing.allocator,
        "CREATE TABLE t (a int);",
        schema.postgres,
    );
    defer s.deinit();
    var report = try schema.check(
        testing.allocator,
        &s,
        "SELECT a AS " ++ b62 ++ "\xc3\xa9x FROM t",
        .{},
    );
    defer report.deinit();
    try testing.expectEqual(schema.Status.ok, report.status);
    try testing.expectEqualStrings(b62, report.result_columns[0].name);
}
