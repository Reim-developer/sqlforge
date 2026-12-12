//! Regression 132: PostgreSQL CREATE FUNCTION and
//! CREATE PROCEDURE did not parse.
//!
//! Bug: the CREATE dispatch accepted only TABLE,
//! INDEX, VIEW, and TRIGGER, so every PostgreSQL
//! function or procedure definition rejected with
//! "unexpected identifier".
//! Failing behavior: argument modes, defaults,
//! RETURNS SETOF / TABLE / trigger, LANGUAGE,
//! volatility, STRICT, SECURITY, COST / ROWS / SET
//! clauses, dollar-quoted bodies, and OR REPLACE
//! must parse and round-trip in PostgreSQL mode,
//! reject in SQLite mode, and conflicting options
//! must reject as PostgreSQL rejects them (42601).
//! Fix: CREATE FUNCTION / PROCEDURE parse behind
//! the PostgreSQL fragment gate with structured
//! options and opaque body strings.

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

test "132: create function and procedure parse and round-trip" {
    try roundTrips(
        "CREATE FUNCTION add_one(a int) RETURNS int LANGUAGE sql IMMUTABLE AS $$ SELECT a + 1 $$;",
    );
    try roundTrips(
        "CREATE OR REPLACE FUNCTION trig() RETURNS trigger LANGUAGE plpgsql AS $body$ BEGIN RETURN NEW; END; $body$;",
    );
    try roundTrips(
        "CREATE FUNCTION f(IN a int DEFAULT 1, OUT b int, INOUT c text = 'x', VARIADIC d int[]) " ++
            "RETURNS record LANGUAGE sql AS $$ SELECT 1 $$;",
    );
    try roundTrips(
        "CREATE FUNCTION srf(a int) RETURNS SETOF int AS 'values (1), ($1)' LANGUAGE sql IMMUTABLE;",
    );
    try roundTrips(
        "CREATE FUNCTION tbl() RETURNS TABLE(x int, y text) LANGUAGE sql STABLE STRICT AS $$ SELECT 1, 'a' $$;",
    );
    try roundTrips(
        "CREATE FUNCTION sec() RETURNS void LANGUAGE sql SECURITY DEFINER COST 10 ROWS 5 " ++
            "SET search_path = public, pg_temp AS $$ SELECT 1 $$;",
    );
    try roundTrips(
        "CREATE FUNCTION cfunc() RETURNS int LANGUAGE c AS 'file', 'symbol';",
    );
    try roundTrips(
        "CREATE PROCEDURE p(a int) LANGUAGE plpgsql AS $$ BEGIN RAISE NOTICE '%', a; END $$;",
    );
    try roundTrips(
        "CREATE OR REPLACE PROCEDURE p2() LANGUAGE sql BEGIN ATOMIC SELECT 1; END;",
    );
    // SQLite mode rejects the PostgreSQL forms.
    try testing.expectError(error.ParseError, sqlforge.parse(
        testing.allocator,
        "CREATE FUNCTION f() RETURNS int LANGUAGE sql AS $$ SELECT 1 $$;",
        .sqlite,
    ));
    // Conflicting options reject, as in PostgreSQL.
    try testing.expectError(error.ParseError, sqlforge.parse(
        testing.allocator,
        "CREATE FUNCTION f() RETURNS int LANGUAGE sql AS $$ SELECT 1 $$ IMMUTABLE VOLATILE;",
        .postgres,
    ));
    try testing.expectError(error.ParseError, sqlforge.parse(
        testing.allocator,
        "CREATE FUNCTION f() RETURNS int LANGUAGE sql AS $$ SELECT 1 $$ COST 1 COST 2;",
        .postgres,
    ));
}
