//! Regression 187: parenthesized comma join with a
//! join element did not round-trip.
//!
//! Bug: a parenthesized comma list whose later
//! element is a join parses to a cross join with a
//! right-nested join operand, because comma binds
//! looser than JOIN. The printer emitted CROSS JOIN
//! for the cross node, so the printed form regrouped
//! into the left-deep join spine on reparse and the
//! ASTs differed. Found by the seeded mutation
//! fuzzer (sqlite seed 0x5eed, shard 0, index
//! 4585336).
//! Failing behavior: round-trip AST mismatch on
//! SELECT * FROM (a, b JOIN c).
//! Fix: the table printer emits the comma form for
//! the outermost cross join with a join right
//! operand inside parentheses, which reparses to
//! the same right-nested tree. A parenthesized
//! right operand would reparse as a paren node, so
//! it is not used.

const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

fn expectRoundTrip(sql: []const u8, dialect: sqlforge.Dialect) !void {
    var parsed = try sqlforge.parse(testing.allocator, sql, dialect);
    defer parsed.deinit();
    const printed = try parsed.printStatementsAlloc(testing.allocator);
    defer testing.allocator.free(printed);
    var reparsed = try sqlforge.parse(testing.allocator, printed, dialect);
    defer reparsed.deinit();
    try testing.expectEqual(parsed.statements.len, reparsed.statements.len);
    for (parsed.statements, reparsed.statements) |*a, *b| {
        if (!parsed.eqlStatement(a, &reparsed, b)) {
            std.debug.print(
                "round-trip mismatch\nsource: {s}\nprinted: {s}\n",
                .{ sql, printed },
            );
            return error.RoundTripMismatch;
        }
    }
    const reprinted = try reparsed.printStatementsAlloc(testing.allocator);
    defer testing.allocator.free(reprinted);
    try testing.expectEqualStrings(printed, reprinted);
}

test "parenthesized comma join with join element round-trips" {
    try expectRoundTrip("SELECT * FROM (a, b JOIN c)", .sqlite);
    try expectRoundTrip("SELECT * FROM (a, b JOIN c ON b.id = c.id)", .sqlite);
    try expectRoundTrip("SELECT * FROM (a, b LEFT JOIN c ON b.id = c.id)", .sqlite);
    try expectRoundTrip("SELECT * FROM (a, b, c JOIN d)", .sqlite);
    try expectRoundTrip("SELECT * FROM (a, (b, c) JOIN d)", .sqlite);
    try expectRoundTrip(
        "CREATE VIEW v AS SELECT (SELECT * FROM (x, (a, a, a) JOIN a)) IN ()",
        .sqlite,
    );
    // PostgreSQL joined_table admits no comma: the
    // parenthesized comma form is a syntax error
    // there, unlike SQLite.
    var diag: sqlforge.Diagnostic = undefined;
    try testing.expectError(
        error.ParseError,
        sqlforge.parseWithDiagnostic(
            testing.allocator,
            "SELECT * FROM (a, b JOIN c)",
            .postgres,
            &diag,
        ),
    );
}

test "plain cross and comma joins round-trip unchanged" {
    try expectRoundTrip("SELECT * FROM a CROSS JOIN b", .sqlite);
    try expectRoundTrip("SELECT * FROM a, b", .sqlite);
    try expectRoundTrip("SELECT * FROM (a, b)", .sqlite);
    try expectRoundTrip("SELECT * FROM (a JOIN b ON a.id = b.id) JOIN c ON b.id = c.id", .sqlite);
    try expectRoundTrip("SELECT * FROM a JOIN b ON a.id = b.id JOIN c ON b.id = c.id", .sqlite);
}
