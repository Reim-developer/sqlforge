// Regression 045: VACUUM INTO accepted only a string
// literal.
//
// Bug: parseVacuum required a string literal after
// INTO and stored the decoded text.
// Failing behavior: "VACUUM INTO 'a' || 'b'" and
// "VACUUM INTO ?" failed to parse; SQLite takes an
// expression as the file name. Found by the SQLite
// statement-form audit.
// Fix: Statement.Vacuum.into is an expression; the
// parser, printer, and schema checker treat it like
// the ATTACH expression.

const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

test "regression 045: VACUUM INTO takes an expression" {
    const cases = [_][]const u8{
        "VACUUM INTO 'backup.db'",
        "VACUUM INTO 'a' || 'b'",
        "VACUUM main INTO ?",
        "VACUUM INTO ('x.db')",
    };
    for (cases) |sql| {
        var parsed = try sqlforge.parseOne(testing.allocator, sql, .unified);
        defer parsed.deinit();
        const stmt = parsed.statements[0];
        try testing.expect(stmt.kind == .vacuum);
        try testing.expect(stmt.kind.vacuum.into != null);
    }
}
