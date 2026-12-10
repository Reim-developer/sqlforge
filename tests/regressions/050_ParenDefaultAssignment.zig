// Regression 050: parenthesized DEFAULT assignment
// did not round-trip.
//
// Bug: parseAssignment stored "(DEFAULT)" as an
// expression assignment holding a DEFAULT expression,
// while the bare form stores the dedicated default
// variant. The printer emits DEFAULT for both, so the
// printed form re-parsed to a different AST.
// Failing behavior: "UPDATE t SET a = (DEFAULT)"
// reported a roundtrip AST mismatch. Found by the
// SQLite statement-form audit (the form is accepted
// under the PostgreSQL side of the grammar).
// Fix: an assignment expression of kind default
// normalizes to the default variant.

const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

test "regression 050: parenthesized DEFAULT assignment round-trips" {
    const cases = [_][]const u8{
        "UPDATE t SET a = (DEFAULT)",
        "UPDATE t SET a = DEFAULT",
        "INSERT INTO t (a) VALUES (1) ON CONFLICT (a) DO UPDATE SET a = (DEFAULT)",
    };
    for (cases) |sql| {
        var parsed = try sqlforge.parseOne(testing.allocator, sql, .unified);
        defer parsed.deinit();
        const printed = try parsed.printStatementsAlloc(testing.allocator);
        defer testing.allocator.free(printed);
        var reparsed = try sqlforge.parseOne(testing.allocator, printed, .unified);
        defer reparsed.deinit();
        try testing.expect(
            parsed.eqlStatement(&parsed.statements[0], &reparsed, &reparsed.statements[0]),
        );
    }
}

test "regression 050: parenthesized DEFAULT is the default variant" {
    var parsed = try sqlforge.parseOne(testing.allocator, "UPDATE t SET a = (DEFAULT)", .unified);
    defer parsed.deinit();
    const assignment = parsed.statements[0].kind.update.assignments.constItems()[0];
    try testing.expect(assignment.value == .default);
}
