//! Regression 136: PostgreSQL keyword names in
//! object-name positions rejected or accepted
//! against the PostgreSQL keyword categories.
//!
//! Bug: the PostgreSQL hard-reserved set was the
//! SQLite set plus WITH, so CREATE FUNCTION add
//! (...) rejected although ADD is unreserved in
//! PostgreSQL, CREATE FUNCTION extract (...)
//! accepted although EXTRACT is a col-name keyword
//! and cannot name a function, and CREATE
//! SEQUENCE left accepted although LEFT is a
//! type/function-name keyword and cannot name a
//! sequence.
//! Failing behavior: name positions must follow
//! the PostgreSQL categories (verified against
//! PostgreSQL 16.2): unreserved keywords stand in
//! every name position, col-name keywords name
//! columns, tables, types, schemas, and sequences
//! but not functions, type/function-name keywords
//! name functions and types in DROP signatures
//! but not columns or sequences, and reserved
//! keywords name nothing bare except after a dot.
//! IF is unreserved, so CREATE SCHEMA if and DROP
//! FUNCTION if(int) name the object "if".
//! Fix: the keyword table carries every reserved,
//! col-name, and type/function-name keyword, the
//! dialect descriptor carries the three category
//! tables, the PostgreSQL hard-reserved set is
//! the reserved plus type/function-name classes,
//! and object-name positions parse by name class.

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

fn rejects(sql: []const u8) !void {
    try testing.expectError(error.ParseError, sqlforge.parse(
        testing.allocator,
        sql,
        .postgres,
    ));
}

test "136: postgresql keyword categories in name positions" {
    // Function and procedure names: unreserved and
    // type/function-name keywords parse, col-name
    // and reserved keywords reject. A qualified
    // schema is a column identifier and the final
    // component is a column label.
    try roundTrips("CREATE FUNCTION add(a int) RETURNS int LANGUAGE sql AS 'SELECT a';");
    try roundTrips("CREATE FUNCTION alter(a int) RETURNS int LANGUAGE sql AS 'SELECT a';");
    try roundTrips("CREATE FUNCTION left(a int) RETURNS int LANGUAGE sql AS 'SELECT a';");
    try roundTrips("CREATE FUNCTION join(a int) RETURNS int LANGUAGE sql AS 'SELECT a';");
    try roundTrips("CREATE PROCEDURE add(a int) LANGUAGE sql AS 'SELECT a';");
    try roundTrips("CREATE FUNCTION between.f(a int) RETURNS int LANGUAGE sql AS 'SELECT a';");
    try roundTrips("CREATE FUNCTION public.select(a int) RETURNS int LANGUAGE sql AS 'SELECT a';");
    try roundTrips("CREATE FUNCTION \"bigint\"(a int) RETURNS int LANGUAGE sql AS 'SELECT a';");
    try rejects("CREATE FUNCTION between(a int) RETURNS int LANGUAGE sql AS 'SELECT a';");
    try rejects("CREATE FUNCTION extract(a int) RETURNS int LANGUAGE sql AS 'SELECT a';");
    try rejects("CREATE FUNCTION bigint(a int) RETURNS int LANGUAGE sql AS 'SELECT a';");
    try rejects("CREATE FUNCTION select(a int) RETURNS int LANGUAGE sql AS 'SELECT a';");
    try rejects("CREATE FUNCTION cast(a int) RETURNS int LANGUAGE sql AS 'SELECT a';");
    try rejects("CREATE FUNCTION user(a int) RETURNS int LANGUAGE sql AS 'SELECT a';");
    try rejects("CREATE FUNCTION left.f(a int) RETURNS int LANGUAGE sql AS 'SELECT a';");
    try rejects("CREATE PROCEDURE between(a int) LANGUAGE sql AS 'SELECT a';");
    // Parameter names follow the function-name
    // class.
    try roundTrips("CREATE FUNCTION f(add int, left int) RETURNS int LANGUAGE sql AS 'SELECT add';");
    try rejects("CREATE FUNCTION f(between int) RETURNS int LANGUAGE sql AS 'SELECT 1';");

    // Type, domain, schema, sequence, and extension
    // names are column identifiers: col-name
    // keywords parse, type/function-name and
    // reserved keywords reject.
    try roundTrips("CREATE TYPE between AS ENUM ('x');");
    try roundTrips("CREATE TYPE add AS ENUM ('x');");
    try roundTrips("CREATE TYPE public.select AS ENUM ('x');");
    try roundTrips("CREATE DOMAIN add AS int;");
    try roundTrips("CREATE DOMAIN between AS int;");
    try roundTrips("CREATE SCHEMA add;");
    try roundTrips("CREATE SCHEMA between;");
    try roundTrips("CREATE SCHEMA if;");
    try roundTrips("CREATE SEQUENCE add;");
    try roundTrips("CREATE SEQUENCE between;");
    try roundTrips("CREATE SEQUENCE public.select;");
    try roundTrips("CREATE SEQUENCE if;");
    try roundTrips("CREATE EXTENSION add;");
    try roundTrips("CREATE EXTENSION between;");
    try roundTrips("CREATE EXTENSION if;");
    try rejects("CREATE TYPE left AS ENUM ('x');");
    try rejects("CREATE TYPE select AS ENUM ('x');");
    try rejects("CREATE DOMAIN left AS int;");
    try rejects("CREATE SCHEMA left;");
    try rejects("CREATE SCHEMA authorization;");
    try rejects("CREATE SEQUENCE left;");
    try rejects("CREATE SEQUENCE authorization;");
    try rejects("CREATE EXTENSION left;");
    try rejects("CREATE EXTENSION with;");

    // DROP signatures: function names follow the
    // function-name class, DROP TYPE and DOMAIN
    // names are type names, and the remaining
    // kinds are column identifiers.
    try roundTrips("DROP FUNCTION IF EXISTS add(int);");
    try roundTrips("DROP FUNCTION IF EXISTS left(int);");
    try roundTrips("DROP FUNCTION if(int);");
    try roundTrips("DROP TYPE IF EXISTS left;");
    try roundTrips("DROP TYPE IF EXISTS add;");
    try roundTrips("DROP TYPE IF EXISTS bigint;");
    try roundTrips("DROP DOMAIN IF EXISTS left;");
    try roundTrips("DROP SCHEMA IF EXISTS between;");
    try roundTrips("DROP SEQUENCE IF EXISTS between;");
    try roundTrips("DROP EXTENSION IF EXISTS between;");
    try rejects("DROP FUNCTION IF EXISTS between(int);");
    try rejects("DROP FUNCTION IF EXISTS select(int);");
    try rejects("DROP TYPE IF EXISTS between;");
    try rejects("DROP DOMAIN IF EXISTS between;");
    try rejects("DROP SCHEMA IF EXISTS left;");
    try rejects("DROP SEQUENCE IF EXISTS left;");
    try rejects("DROP EXTENSION IF EXISTS left;");

    // The same classes govern table, column, and
    // function-call names.
    try roundTrips("CREATE TABLE add (between int, add int);");
    try roundTrips("SELECT add(1), left('abc', 1) FROM t;");
    try roundTrips("SELECT add, between, t.select FROM t;");
    try rejects("CREATE TABLE t (left int);");
    try rejects("CREATE TABLE t (cast int);");
    try rejects("CREATE TABLE left (x int);");
    try rejects("SELECT between(1);");
    try rejects("SELECT left FROM t;");
    // LIKE in a table element list is the LIKE
    // source form, and LIKE as an operator keeps
    // its ESCAPE clause after a string pattern.
    // Col-name special-form functions still call.
    try roundTrips("CREATE TABLE t (a int, LIKE s INCLUDING INDEXES);");
    try roundTrips("SELECT x LIKE 'a' ESCAPE 'b' FROM t;");
    try roundTrips("SELECT coalesce(nullif(x, ''), 'anon') FROM t;");

    // SQLite verdicts are unchanged: ADD stays
    // reserved there and the PostgreSQL object
    // forms reject.
    try testing.expectError(error.ParseError, sqlforge.parse(
        testing.allocator,
        "CREATE TABLE add (x int);",
        .sqlite,
    ));
    try testing.expectError(error.ParseError, sqlforge.parse(
        testing.allocator,
        "CREATE FUNCTION add(a int) RETURNS int LANGUAGE sql AS 'SELECT a';",
        .sqlite,
    ));
}
