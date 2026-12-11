//! Regression 121: IN table-function printing.
//!
//! The printer's IN step pushed a call frame holding
//! `&call`, the address of a by-value switch capture.
//! The capture copy dies when the step returns, so
//! the frame printed through a dangling pointer:
//! a subquery left-hand side (`(WITH ...) IN f()`)
//! panicked with an out-of-bounds frame index, and
//! the generated-column form printed text that did
//! not reparse. The mutation fuzzer reached the
//! shape at seed 24301, mutation 1885519.
//!
//! Fix: the call frame points into the AST node
//! (`&f.e.kind.in_.source.table_function`), whose
//! lifetime covers the whole print.
//!
//! Teeth: the dangling read is layout-dependent in
//! a test binary, so the deterministic reproducers
//! are the check tool (pre-fix: printer panic on
//! the first case, round-trip reparse failure on
//! the second) and the mutation fuzzer at seed
//! 24301, mutation 1885519 (pre-fix RoundTripFailed,
//! post-fix clean). This test pins the round-trip
//! and exact printed form so the shape stays
//! covered in the unit suite.

const std = @import("std");
const sqlforge = @import("sqlforge");

fn roundTrips(source: []const u8) !void {
    var parsed = try sqlforge.parse(std.testing.allocator, source, .sqlite);
    defer parsed.deinit();
    const printed = try parsed.printStatementsAlloc(std.testing.allocator);
    defer std.testing.allocator.free(printed);
    var reparsed = try sqlforge.parse(std.testing.allocator, printed, .sqlite);
    defer reparsed.deinit();
    try std.testing.expectEqual(parsed.statements.len, reparsed.statements.len);
    for (parsed.statements, reparsed.statements) |*a, *b| {
        try std.testing.expect(parsed.eqlStatement(a, &reparsed, b));
    }
}

test "121: subquery IN table-function round-trips" {
    try roundTrips("SELECT (WITH w1 AS (SELECT 1) SELECT 123) IN f()");
    try roundTrips("SELECT (SELECT 1) IN f(1, 2)");
    try roundTrips("SELECT x IN f() FROM t");

    var parsed = try sqlforge.parse(std.testing.allocator, "SELECT x IN f(1, 2) FROM t", .sqlite);
    defer parsed.deinit();
    const printed = try parsed.printStatementsAlloc(std.testing.allocator);
    defer std.testing.allocator.free(printed);
    try std.testing.expectEqualStrings("SELECT x IN f(1, 2) FROM t;\n", printed);
}

test "121: generated column with IN table-function round-trips" {
    try roundTrips("CREATE TABLE t1 (a, b GENERATED ALWAYS AS ((WITH w1 (xyz) AS (SELECT t1.b FROM t1) SELECT 123) IN f()) VIRTUAL, c)");
}
