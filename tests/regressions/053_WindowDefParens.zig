// Regression 053: a WINDOW definition holding only a
// window name did not round-trip.
//
// Bug: printWindow emitted the bare-name form for a
// name-only window, including in WINDOW definitions,
// and parseWindowDef accepted the bare form. The
// printed "WINDOW w AS PAge" re-parsed with WINDOW
// taken as a table alias, so the round-trip invariant
// broke. SQLite requires the parenthesized form in
// WINDOW definitions; the bare form is an OVER
// reference.
// Failing behavior: "SELECT sum(age) OVER w FROM
// people WINDOW w AS (PAge)" failed the round-trip
// check (mutation fuzz, seed 24301, mutation 220383).
// Fix: WINDOW definitions print parenthesized and the
// parser requires the parentheses there.

const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

test "regression 053: name-only WINDOW definition round-trips" {
    const sql = "SELECT sum(age) OVER w FROM people WINDOW w AS (PAge)";
    var parsed = try sqlforge.parseOne(testing.allocator, sql, .unified);
    defer parsed.deinit();
    const printed = try parsed.printStatementsAlloc(testing.allocator);
    defer testing.allocator.free(printed);
    try testing.expect(std.mem.indexOf(u8, printed, "WINDOW w AS (PAge)") != null);
    var reparsed = try sqlforge.parseOne(testing.allocator, printed, .unified);
    defer reparsed.deinit();
    try testing.expect(
        parsed.eqlStatement(&parsed.statements[0], &reparsed, &reparsed.statements[0]),
    );
}

test "regression 053: bare WINDOW definition rejects" {
    try testing.expectError(
        error.ParseError,
        sqlforge.parseOne(
            testing.allocator,
            "SELECT sum(age) OVER w FROM people WHERE age > 0 WINDOW w AS PAge",
            .unified,
        ),
    );
}

test "regression 053: bare OVER reference still parses" {
    var parsed = try sqlforge.parseOne(
        testing.allocator,
        "SELECT sum(age) OVER w FROM people WINDOW w AS (PARTITION BY age)",
        .unified,
    );
    defer parsed.deinit();
}
