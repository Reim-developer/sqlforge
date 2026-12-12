//! Regression 142: PostgreSQL user functions,
//! sequences, types, domains, schemas, and
//! extensions were not modeled by the schema
//! checker.
//!
//! Bug: derivation ignored CREATE FUNCTION, TYPE,
//! DOMAIN, SCHEMA, SEQUENCE, and EXTENSION, so
//! calls to user functions rejected as unknown,
//! column types naming user types were unchecked,
//! and qualified names against created schemas
//! rejected as unknown schemas - verdicts
//! PostgreSQL 16.2 does not give at prepare.
//! Failing behavior: the statements below check
//! against the derived schema with PostgreSQL
//! prepare-stage verdicts, including drop-then-use
//! and alter-then-use.
//! Fix: the object kinds register in the schema
//! model and resolve in the checker.

const std = @import("std");
const sqlforge = @import("sqlforge");
const schema = sqlforge.schema;
const testing = std.testing;

fn status(ddl: []const u8, sql: []const u8) !schema.Status {
    var s = try schema.fromDdl(testing.allocator, ddl, schema.postgres);
    defer s.deinit();
    var report = try schema.check(testing.allocator, &s, sql, .{});
    defer report.deinit();
    return report.status;
}

test "142: user function registration and calls" {
    const ddl = "CREATE FUNCTION add1(a int) RETURNS int " ++
        "LANGUAGE sql AS 'SELECT $1 + 1';";
    try testing.expectEqual(.ok, try status(ddl, "SELECT add1(1)"));
    try testing.expectEqual(.failed, try status(ddl, "SELECT add1()"));
    try testing.expectEqual(.failed, try status(ddl, "SELECT add1('x')"));
    try testing.expectEqual(.failed, try status(ddl, "SELECT nosuch(1)"));
    try testing.expectEqual(.failed, try status(
        ddl ++ " DROP FUNCTION add1(int);",
        "SELECT add1(1)",
    ));
    try testing.expectEqual(.ok, try status(
        ddl ++ " ALTER FUNCTION add1(int) RENAME TO add2;",
        "SELECT add2(1)",
    ));
}

test "142: sequence, type, domain, and schema namespaces" {
    try testing.expectEqual(.ok, try status(
        "CREATE SEQUENCE s1;",
        "SELECT nextval('s1')",
    ));
    try testing.expectEqual(.failed, try status(
        "",
        "SELECT nextval('nosuchseq')",
    ));
    const mood = "CREATE TYPE mood AS ENUM ('a', 'b');" ++
        "CREATE TABLE m(v mood);";
    try testing.expectEqual(.ok, try status(mood, "INSERT INTO m VALUES ('a')"));
    try testing.expectEqual(.failed, try status(mood, "INSERT INTO m VALUES ('c')"));
    try testing.expectEqual(.failed, try status(
        "CREATE DOMAIN pos AS int CHECK (VALUE > 0);" ++
            "CREATE TABLE t(v pos);",
        "INSERT INTO t VALUES ('x')",
    ));
    const app = "CREATE SCHEMA app; CREATE TABLE app.t(i int);";
    try testing.expectEqual(.ok, try status(app, "SELECT i FROM app.t"));
    try testing.expectEqual(.failed, try status(app, "SELECT i FROM t"));
    try testing.expectEqual(.failed, try status("", "SELECT i FROM nosuch.t"));
}

test "142: extension presence" {
    try testing.expectEqual(.ok, try status(
        "CREATE EXTENSION vector; CREATE TABLE e(v vector(3));",
        "SELECT v FROM e",
    ));
    // Availability is installation scope (143):
    // derivation registers any extension name.
    try testing.expectEqual(.failed, try status(
        "CREATE EXTENSION pgcrypto;",
        "CREATE EXTENSION pgcrypto",
    ));
}
