//! Regression 120: stored-text reference scanning.
//!
//! DROP COLUMN integrity, generated-column cycle
//! detection, and rename rewriting re-read stored
//! SQL text (check constraints, generated
//! expressions, index expressions and predicates).
//! The hand-rolled byte scanners that answered
//! those questions skipped string literals but
//! nothing else: a quoted identifier (`"my col"`)
//! was invisible, so dropping a column a CHECK
//! referenced through quotes was wrongly accepted;
//! a name inside a comment counted as a reference,
//! so dropping a column mentioned only in a
//! comment was wrongly rejected; and identifiers
//! longer than the scanners' 256-byte fold buffer
//! never matched.
//!
//! Fix: one shared lexer-driven scanner
//! (textscan.zig) tokenizes stored text with the
//! real lexer - comments are trivia, literals are
//! single tokens, quoted identifiers decode - and
//! folds through the dialect's allocating name-key
//! path.
//!
//! Teeth: pre-fix, the quoted-reference cases are
//! accepted and the comment cases are rejected;
//! both invert the oracle verdicts below.

const std = @import("std");
const sqlforge = @import("sqlforge");
const schema = sqlforge.schema;
const testing = std.testing;

fn checkStatus(alloc: std.mem.Allocator, ddl: []const u8, sql: []const u8, want: schema.Status) !void {
    var s = try schema.fromDdl(alloc, ddl, schema.sqlite);
    defer s.deinit();
    var result = try schema.check(alloc, &s, sql, .{});
    defer result.deinit();
    try testing.expectEqual(want, result.status);
}

test "120: quoted identifiers count as references" {
    const alloc = testing.allocator;
    try checkStatus(
        alloc,
        "CREATE TABLE t(a INT, \"my col\" INT, CHECK(\"my col\" > 0));",
        "ALTER TABLE t DROP COLUMN \"my col\"",
        .failed,
    );
    try checkStatus(
        alloc,
        "CREATE TABLE t(a INT, \"my col\" INT); CREATE INDEX i ON t(a) WHERE \"my col\" > 0;",
        "ALTER TABLE t DROP COLUMN \"my col\"",
        .failed,
    );
    try checkStatus(
        alloc,
        "CREATE TABLE t(a INT, b INT GENERATED ALWAYS AS (a + 1), c INT GENERATED ALWAYS AS (\"b\" + 1));",
        "ALTER TABLE t DROP COLUMN b",
        .failed,
    );
}

test "120: names in comments and literals are not references" {
    const alloc = testing.allocator;
    try checkStatus(
        alloc,
        "CREATE TABLE t(a INT, b INT, CHECK(a > 0 /* b */));",
        "ALTER TABLE t DROP COLUMN b",
        .ok,
    );
    try checkStatus(
        alloc,
        "CREATE TABLE t(a INT, b INT, CHECK(a > 'b'));",
        "ALTER TABLE t DROP COLUMN b",
        .ok,
    );
}

test "120: rename rewrites quoted references" {
    const alloc = testing.allocator;
    try checkStatus(
        alloc,
        "CREATE TABLE t(\"my col\" INT, g INT GENERATED ALWAYS AS (\"my col\" + 1)); ALTER TABLE t RENAME COLUMN \"my col\" TO c;",
        "INSERT INTO t(c) VALUES(1)",
        .ok,
    );
}
