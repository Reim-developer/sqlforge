//! Regression 133: PostgreSQL CREATE TYPE and
//! CREATE DOMAIN did not parse.
//!
//! Bug: the CREATE dispatch had no TYPE or DOMAIN
//! form, so composite, enum, range, and shell
//! types and domains rejected in PostgreSQL mode.
//! Failing behavior: the four type forms and
//! domains with default, check, not-null, and
//! collate constraints must parse and round-trip
//! in PostgreSQL mode and reject in SQLite mode;
//! an unknown or repeated range attribute must
//! reject as PostgreSQL rejects it (42601).
//! Fix: CREATE TYPE and CREATE DOMAIN parse
//! behind the PostgreSQL fragment gate with
//! structured range options and domain
//! constraints in written order.

const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

fn roundTrips(sql: []const u8) !void {
    var parsed = try sqlforge.parse(testing.allocator, sql, .postgres);
    defer parsed.deinit();
    const printed = try parsed.printStatementsAlloc(testing.allocator);
    defer testing.allocator.free(printed);
    var reparsed = try sqlforge.parse(testing.allocator, printed, .postgres);
    defer reparsed.deinit();
    try testing.expectEqual(parsed.statements.len, reparsed.statements.len);
    for (parsed.statements, reparsed.statements) |*a, *b| {
        try testing.expect(parsed.eqlStatement(a, &reparsed, b));
    }
}

test "133: create type and domain parse and round-trip" {
    try roundTrips("CREATE TYPE mood AS ENUM ('sad', 'ok', 'happy');");
    try roundTrips("CREATE TYPE comp AS (a int, b text[], c double precision);");
    try roundTrips("CREATE TYPE shell;");
    try roundTrips(
        "CREATE TYPE rng AS RANGE (subtype = float8, subtype_diff = float8mi, " ++
            "canonical = float8range_canonical, multirange_type_name = float8multirange);",
    );
    try roundTrips(
        "CREATE TYPE rng2 AS RANGE (subtype = text, subtype_opclass = text_ops, collation = \"C\");",
    );
    try roundTrips("CREATE DOMAIN posint AS int CHECK (VALUE > 0);");
    try roundTrips(
        "CREATE DOMAIN d AS varchar(10) COLLATE \"C\" DEFAULT 'x' NOT NULL " ++
            "CONSTRAINT d_check CHECK (VALUE <> '');",
    );
    try roundTrips("CREATE DOMAIN d2 int DEFAULT 1 + 2 NOT NULL;");
    try testing.expectError(error.ParseError, sqlforge.parse(
        testing.allocator,
        "CREATE TYPE mood AS ENUM ('sad');",
        .sqlite,
    ));
    try testing.expectError(error.ParseError, sqlforge.parse(
        testing.allocator,
        "CREATE TYPE rng AS RANGE (subtype = int, subtype = int);",
        .postgres,
    ));
    try testing.expectError(error.ParseError, sqlforge.parse(
        testing.allocator,
        "CREATE TYPE rng AS RANGE (bogus = int);",
        .postgres,
    ));
}
