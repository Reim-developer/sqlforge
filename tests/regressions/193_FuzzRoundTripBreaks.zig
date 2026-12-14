//! Regression 193: breaks found by the PostgreSQL
//! mutation fuzzer at seed 0x7067 past 20,000
//! inputs per shard.
//!
//! - SELECT DISTINCT ON () ... parsed with an empty
//!   expression list and panicked the printer
//!   (shard 1). PostgreSQL rejects the empty list.
//! - SET TIME ZONE INTERVAL and SET TIME ZONE
//!   INTERVAL * '1' parsed as general expressions
//!   and did not round-trip (shards 0 and 2).
//!   PostgreSQL admits only the interval literal
//!   form there.
//! - CREATE TYPE with STORAGE = 'N' printed the
//!   value bare, folding its case on re-parse
//!   (shard 3).
//! - SELECT ~ ~ x printed ~~x, one operator run
//!   (shard 2, index 126300).
//! - GROUP BY (ROLLUP(id)) printed the bare
//!   grouping clause (shard 0, index 123696).
//! - ALTER SUBSCRIPTION ... SKIP (lsn = ) parsed
//!   with no value (shard 2, index 167339).
//! - +(a / 2) printed +a / 2, regrouping at the
//!   shared unary/multiplicative level (shard 1,
//!   index 148593).
//! - LEFT 'xyz' printed "LEFT" 'xyz', which did
//!   not re-parse (shard 2, index 265274).
//! - UPDATE ... SET f1 =SELECT SELECT ... parsed
//!   by consuming the first SELECT as the opening
//!   parenthesis (shard 2, index 358758).
//! - OPERATOR(ROW.-) printed with a quoted schema
//!   that did not re-parse (shard 2, index 941347).
//! - OFFSET before FETCH FIRST printed FETCH
//!   first, which read FETCH as a select-item
//!   alias on re-parse (shard 2, index 1180097).
//! - A doubly parenthesized assignment subquery
//!   printed singly and re-parsed as the query
//!   value form (shard 1, index 1186921), and an
//!   operator tail after it dangled (shard 2,
//!   index 1785832).
//! - A slice upper bound starting with a word
//!   (sg[1:CAST(2 AS text)]) lexed the colon and
//!   word as a SQLite colon parameter and did not
//!   re-parse (shard 1, index 3242174).
//! - WITH ... REPLACE in PostgreSQL mode (and
//!   WITH ... MERGE in SQLite mode) unwrapped a
//!   missing statement handler and panicked.
//! - An XMLEXISTS PASSING operator form printed
//!   bare, outside the primary-expression operand
//!   slot (shard 3, index 3710345).
//! - SET SESSION SESSION TO x printed the
//!   parameter name bare as the scope starter
//!   (shard 0, index 4446281).
//! - A CYCLE mark typed literal with a quoted
//!   type name did not re-parse (shard 3, index
//!   4977494).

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

fn rejects(sql: []const u8) !void {
    var diag: sqlforge.Diagnostic = undefined;
    try testing.expectError(
        error.ParseError,
        sqlforge.parseWithDiagnostic(
            testing.allocator,
            sql,
            .postgres,
            &diag,
        ),
    );
}

test "empty distinct on list rejects" {
    try rejects(
        "SELECT DISTINCT ON () id, tags FROM accounts ORDER BY id",
    );
    try roundTrip("SELECT DISTINCT ON (id) id, tags FROM accounts");
}

test "set time zone interval form" {
    try rejects("SET TIME ZONE INTERVAL");
    try rejects("SET TIME ZONE INTERVAL * '1'");
    try roundTrip("SET TIME ZONE INTERVAL '1' HOUR");
    try roundTrip("SET TIME ZONE INTERVAL '1' HOUR TO MINUTE");
}

test "base type name option case round-trips" {
    try roundTrip(
        "CREATE TYPE base_t (INPUT = base_in, " ++
            "OUTPUT = base_out, STORAGE = 'N')",
    );
    try roundTrip(
        "CREATE TYPE base_t (INPUT = base_in, " ++
            "OUTPUT = base_out, ALIGNMENT = int4, " ++
            "STORAGE = plain)",
    );
}

test "stacked symbol unary operators round-trip" {
    try roundTrip("SELECT ~ ~ itest15");
    try roundTrip("SELECT - -x");
    try roundTrip("SELECT + +x");
    try roundTrip("SELECT - +x");
    try roundTrip("SELECT |/ |/ x");
}

test "rollup function call group item round-trips" {
    try roundTrip(
        "SELECT id, sum(id) FROM accounts " ++
            "GROUP BY (ROLLUP(id)), ()",
    );
    try roundTrip("SELECT id FROM accounts GROUP BY ROLLUP(id)");
    try roundTrip("SELECT id FROM accounts GROUP BY (CUBE(id))");
}

test "option equals requires a value" {
    try rejects("ALTER SUBSCRIPTION sub1 SKIP (lsn = )");
    try roundTrip("ALTER SUBSCRIPTION sub1 SKIP (lsn = '0/1')");
}

test "unary operand at shared level round-trips" {
    try roundTrip("SELECT +(a / 2)");
    try roundTrip("SELECT +a / 2");
    try roundTrip("SELECT -(a * 2)");
    try roundTrip("SELECT ~(a * 2)");
    try roundTrip(
        "CREATE TABLE prt1_m (a int, b int, c int) " ++
            "PARTITION BY RANGE (a, +(a(b) / 2))",
    );
}

test "quoted type name typed literal round-trips" {
    try roundTrip("INSERT INTO itest2 VALUES (LEFT 'xyz')");
    try roundTrip("SELECT \"LEFT\" 'xyz'");
    try roundTrip("SELECT \"a\" FROM t");
}

test "assignment subquery requires parentheses" {
    try rejects(
        "UPDATE t SET f1 =SELECT SELECT " ++
            "JSON_ARRAYAGG(owner RETURNING BY owner) " ++
            "FROM accounts",
    );
    try roundTrip("UPDATE t SET f1 = (SELECT max(id) FROM accounts)");
    try roundTrip(
        "UPDATE t SET (f1, f2) = (SELECT id, tags FROM accounts)",
    );
}

test "quoted operator schema round-trips" {
    try roundTrip("SELECT OPERATOR(ROW.-) a FROM t");
    try roundTrip("SELECT OPERATOR(pg_catalog.-) a FROM t");
}

test "fetch first without from or order by round-trips" {
    try roundTrip("SELECT 1 FETCH FIRST 10 ROWS ONLY");
    try roundTrip(
        "SELECT foo FROM (SELECT 1 OFFSET 0 " ++
            "FETCH FIRST 10 ROWS WITH TIES) AS foo",
    );
    try roundTrip("SELECT 1 AS fetch");
}

test "assignment subquery value forms round-trip" {
    try roundTrip(
        "UPDATE update_test SET (b, a) = " ++
            "((SELECT a + 1, b FROM update_test " ++
            "WHERE a = 1000)) WHERE a = length",
    );
    try roundTrip(
        "UPDATE t SET (b, a) = (SELECT a, b FROM t)",
    );
}

test "assignment subquery operator tail round-trips" {
    try roundTrip(
        "UPDATE update_test SET (b, a) = " ++
            "((SELECT a, b FROM update_test WHERE b) " ++
            "= 41 AND c = 'car') WHERE a = 100 AND b = 20",
    );
}

test "slice bounds starting with a word round-trip" {
    try roundTrip("SELECT sg[1:CAST(2 AS text)].t FROM t");
    try roundTrip("SELECT sg[1:f(2)] FROM t");
    try testing.expectError(
        error.ParseError,
        sqlforge.parse(testing.allocator, "SELECT :nm", .postgres),
    );
}

test "with before dialect-only statement rejects" {
    try testing.expectError(
        error.ParseError,
        sqlforge.parse(
            testing.allocator,
            "WITH x AS (SELECT 1) REPLACE INTO t VALUES (1)",
            .postgres,
        ),
    );
    try testing.expectError(
        error.ParseError,
        sqlforge.parse(
            testing.allocator,
            "WITH x AS (SELECT 1) MERGE INTO t USING s " ++
                "ON true WHEN MATCHED THEN DELETE",
            .sqlite,
        ),
    );
}

test "xml passing operator forms round-trip" {
    try roundTrip(
        "SELECT XMLEXISTS('//a' PASSING " ++
            "(CAST('<a/>' AS xml) BETWEEN SYMMETRIC 1 AND 5))",
    );
    try roundTrip("SELECT XMLEXISTS('//a' PASSING (x + 1))");
}

test "set parameter named like a starter round-trips" {
    try roundTrip("SET SESSION SESSION TO regress_range_parted_user");
    try roundTrip("SET LOCAL role = x");
}

test "cycle mark quoted typed literal round-trips" {
    try roundTrip(
        "WITH RECURSIVE search_graph (f, t, label) AS " ++
            "(SELECT * FROM graph AS g UNION ALL " ++
            "SELECT g.* FROM graph AS g, search_graph AS sg " ++
            "WHERE g.f = sg.t) CYCLE f, t SET is_cycle " ++
            "TO INNER '(1,1)' DEFAULT point '(0,0)' " ++
            "USING path SELECT * FROM search_graph",
    );
}
