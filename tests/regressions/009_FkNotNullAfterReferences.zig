// Regression 009: NOT NULL after REFERENCES rejected.
//
// Bug: the foreign-key clause parser consumed any NOT
// as the start of NOT DEFERRABLE and then demanded
// DEFERRABLE, so a NOT NULL column constraint after a
// REFERENCES clause failed.
// Failing behavior: "CREATE TABLE t (a REFERENCES u
// NOT NULL)" failed with "expected DEFERRABLE" (found
// by the grammar-based generator differential).
// Fix: NOT is consumed only when DEFERRABLE follows;
// otherwise the clause ends and the constraint loop
// continues.

const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

test "regression 009: constraints after REFERENCES parse" {
    const cases = [_][]const u8{
        "CREATE TABLE t (a REFERENCES u NOT NULL)",
        "CREATE TABLE t (a REFERENCES u ON UPDATE SET NULL NOT NULL)",
        "CREATE TABLE t (a REFERENCES u ON DELETE CASCADE UNIQUE)",
        "CREATE TABLE t (a REFERENCES u NOT DEFERRABLE)",
        "CREATE TABLE t (a REFERENCES u DEFERRABLE INITIALLY DEFERRED NOT NULL)",
        "CREATE TABLE t (a REFERENCES u NOT DEFERRABLE INITIALLY IMMEDIATE CHECK (a > 0))",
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
