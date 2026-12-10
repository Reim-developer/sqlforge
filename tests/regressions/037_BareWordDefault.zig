// Regression 037: bare word column defaults rejected.
//
// Bug: a bare word column default rejected.
// Failing behavior: "CREATE TABLE t (a INT DEFAULT
// b)" failed; SQLite reads a bare word default as a
// string literal of the word text (found by the
// million-scale generator differential).
// Fix: a bare word default parses as a string
// literal; reserved and join keywords still reject.

const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

test "regression 037: bare word defaults parse as strings" {
    const accept = [_][]const u8{
        "CREATE TABLE t (a INT DEFAULT b)",
        "CREATE TABLE t (a INT DEFAULT end)",
        "CREATE TABLE t (a INT DEFAULT txt COLLATE BINARY)",
    };
    for (accept) |sql| {
        var parsed = try sqlforge.parseOne(testing.allocator, sql, .unified);
        defer parsed.deinit();
        const printed = try parsed.printStatementsAlloc(testing.allocator);
        defer testing.allocator.free(printed);
        var reparsed = try sqlforge.parseOne(testing.allocator, printed, .unified);
        defer reparsed.deinit();
        try testing.expect(parsed.eqlStatement(
            &parsed.statements[0],
            &reparsed,
            &reparsed.statements[0],
        ));
    }
    const reject = [_][]const u8{
        "CREATE TABLE t (a INT DEFAULT order)",
        "CREATE TABLE t (a INT DEFAULT left)",
        "CREATE TABLE t (a INT DEFAULT select)",
    };
    for (reject) |sql| {
        try testing.expectError(
            error.ParseError,
            sqlforge.parseOne(testing.allocator, sql, .unified),
        );
    }
}
