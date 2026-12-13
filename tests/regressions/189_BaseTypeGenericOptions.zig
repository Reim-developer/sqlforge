//! Regression 189: base-type generic options broke
//! round-trip.
//!
//! Bug: PostgreSQL ignores unrecognized generic
//! options in CREATE TYPE name (options), and the
//! parser discarded them. When every option was
//! unrecognized, the printer emitted
//! CREATE TYPE name (), which neither PostgreSQL
//! nor this parser accepts, so print/reparse
//! failed. Found by the PostgreSQL mutation fuzzer
//! (seed 0x7067, shard 2, index 3800) mutating a
//! range type into the base-type form.
//! Failing behavior: CREATE TYPE floange (subtype =
//! float8, subtype_diff = float8mi) parsed, printed
//! with an empty option list, and did not re-parse.
//! Fix: unrecognized generic options are kept in
//! BaseOptions.generic_options and printed back.
//! Oracle: PostgreSQL 19 accepts the form
//! syntactically (semantic shell-type error) and
//! rejects CREATE TYPE name () as a syntax error.

const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

fn roundTrip(sql: []const u8) !void {
    var parsed = try sqlforge.parse(testing.allocator, sql, .postgres);
    defer parsed.deinit();
    const printed = try parsed.printStatementsAlloc(testing.allocator);
    defer testing.allocator.free(printed);
    var reparsed = try sqlforge.parse(testing.allocator, printed, .postgres);
    defer reparsed.deinit();
    try testing.expect(parsed.eqlStatement(
        &parsed.statements[0],
        &reparsed,
        &reparsed.statements[0],
    ));
    const reprinted = try reparsed.printStatementsAlloc(testing.allocator);
    defer testing.allocator.free(reprinted);
    try testing.expectEqualStrings(printed, reprinted);
}

test "base type with only generic options round-trips" {
    try roundTrip(
        "CREATE TYPE floange (subtype = float8, subtype_diff = float8mi)",
    );
    try roundTrip("CREATE TYPE t (nosuchoption = 1)");
    try roundTrip("CREATE TYPE t (nosuchoption)");
    try roundTrip("CREATE TYPE t (nosuchoption = 'text')");
    try roundTrip(
        "CREATE TYPE t (input = float8in, subtype = float8)",
    );
    try roundTrip("CREATE TYPE t (\"INPUT\" = float8in)");
}

test "empty base type option list rejects" {
    var diag: sqlforge.Diagnostic = undefined;
    try testing.expectError(
        error.ParseError,
        sqlforge.parseWithDiagnostic(
            testing.allocator,
            "CREATE TYPE t ()",
            .postgres,
            &diag,
        ),
    );
}
