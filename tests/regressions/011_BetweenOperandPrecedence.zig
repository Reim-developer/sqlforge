// Regression 011: BETWEEN low operand precedence wrong.
//
// Bug: both BETWEEN operands were parsed at binding
// power 31, above the comparison forms, so a low
// operand containing =, IN, IS, or a nested BETWEEN
// failed at the AND separator.
// Failing behavior: "SELECT a BETWEEN b NOT IN (1)
// AND c FROM t" failed with "expected AND" (found by
// the grammar-based generator differential).
// Fix: the low operand parses at binding power 20
// (comparison forms included, AND excluded) and the
// high operand at 30, matching SQLite: comparisons
// after the high operand apply to the BETWEEN result.

const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

test "regression 011: BETWEEN operand precedence" {
    const cases = [_][]const u8{
        "SELECT a BETWEEN b NOT IN (1) AND c FROM t",
        "SELECT 1 BETWEEN 0 = 0 AND 2",
        "SELECT 1 BETWEEN 1 BETWEEN 0 AND 2 AND 3",
        "SELECT 2 BETWEEN 0 AND 1 = 0",
        "SELECT 2 BETWEEN 0 AND 1 NOT IN (1)",
        "SELECT 2 BETWEEN 1 AND 3 IS TRUE",
        "SELECT 1 BETWEEN 0 AND 2 AND 0",
        "SELECT a NOT BETWEEN b AND c FROM t",
        "SELECT a BETWEEN b IS TRUE AND c FROM t",
    };
    for (cases) |sql| {
        var parsed = try sqlforge.parseOne(testing.allocator, sql, .unified);
        defer parsed.deinit();
        const printed = try parsed.printStatementsAlloc(testing.allocator);
        defer testing.allocator.free(printed);
        var reparsed = try sqlforge.parseOne(testing.allocator, printed, .unified);
        defer reparsed.deinit();
        try testing.expect(parsed.eqlStatement(
            &parsed.statements[0],
            &reparsed,
            &reparsed.statements[0],
        ));
    }
}

test "regression 011: BETWEEN low operand holds comparison" {
    var parsed = try sqlforge.parseOne(
        testing.allocator,
        "SELECT a BETWEEN b = c AND d FROM t",
        .unified,
    );
    defer parsed.deinit();
    const item = parsed.statements[0].kind.query.body.kind.select.items.items()[0];
    const expr = item.kind.expr.expr;
    try testing.expect(expr.kind == .between);
    try testing.expect(expr.kind.between.low.kind == .binary);
    try testing.expect(expr.kind.between.low.kind.binary.op == .eq);
}

test "regression 011: comparison after BETWEEN applies outside" {
    var parsed = try sqlforge.parseOne(
        testing.allocator,
        "SELECT 2 BETWEEN 0 AND 1 = 0",
        .unified,
    );
    defer parsed.deinit();
    const item = parsed.statements[0].kind.query.body.kind.select.items.items()[0];
    const expr = item.kind.expr.expr;
    try testing.expect(expr.kind == .binary);
    try testing.expect(expr.kind.binary.op == .eq);
    try testing.expect(expr.kind.binary.left.kind == .between);
}
