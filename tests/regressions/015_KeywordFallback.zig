// Regression 015: keyword fallback identifiers misaligned.
//
// Bug: the hard-reserved keyword set rejected SQLite
// fallback keywords (END, LEFT, DESC, WITH, WINDOW, ...)
// as bare identifiers and accepted reserved keywords
// (ORDER, GROUP, TABLE, CHECK, ...) as identifiers.
// Failing behavior: "SELECT end FROM t" failed with
// "expected identifier, found identifier", while
// "SELECT a AS order FROM t" parsed (found by the
// grammar-based generator differential).
// Fix: the reserved set is SQLite's reserved set; every
// other keyword falls back to an identifier in name
// positions. Aliases, qualified names, function names,
// and collation names follow the same rule, call
// suffixes start only in construct form, RAISE takes
// only its SQLite form, and the printer quotes names
// whose bare form would not re-parse.

const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

fn expectRoundTrip(sql: []const u8) !void {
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

test "regression 015: fallback keywords parse as identifiers" {
    const cases = [_][]const u8{
        "SELECT end, left, desc, with, window, over FROM t",
        "SELECT a AS end, b AS cast FROM t",
        "SELECT a end FROM t",
        "SELECT a ilike FROM t",
        "SELECT sum(a) filter FROM t",
        "SELECT t.end, t.cast FROM t",
        "SELECT a FROM t ORDER BY desc",
        "SELECT a COLLATE end FROM t",
        "CREATE TABLE end (left INT, cast TEXT)",
        "SELECT * FROM left",
        "SELECT true(a), current_user(a) FROM t",
        "SELECT raise(abort, 'x') FROM t",
        "SELECT a AS \"order\", b AS \"group\" FROM t",
        "SELECT \"order\", \"group\", \"limit\" FROM t",
    };
    for (cases) |sql| try expectRoundTrip(sql);
}

test "regression 015: reserved keywords reject as identifiers" {
    const cases = [_][]const u8{
        "SELECT select FROM t",
        "SELECT a AS order FROM t",
        "SELECT a AS group FROM t",
        "SELECT t.select FROM t",
        "SELECT a COLLATE cross FROM t",
        "SELECT raise FROM t",
        "SELECT raise(a) FROM t",
        "CREATE TABLE t (order INT)",
        "SELECT * FROM table",
    };
    for (cases) |sql| {
        try testing.expectError(
            error.ParseError,
            sqlforge.parseOne(testing.allocator, sql, .unified),
        );
    }
}
