// Regression 073: bracket-quoted names with digits.
//
// Bug: bracket-quoted identifiers were tokenized as
// operators and names, so names starting with digits
// or containing quotes failed.
// Failing behavior: "SELECT [14a] FROM t" failed;
// SQLite reads bracket names raw to the closing
// bracket (SQLite TCL test corpus).
// Fix: SQLite-mode lexing emits bracket names as
// single raw tokens.

const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

test "regression 073: raw bracket names" {
    const cases = [_][]const u8{
        "SELECT [t].* FROM t",
        "SELECT [14a] FROM t",
        "SELECT [a b] FROM t",
        "CREATE TABLE [my table] ([col 1] INT)",
    };
    for (cases) |sql| {
        var parsed = try sqlforge.parseOne(testing.allocator, sql, .sqlite);
        defer parsed.deinit();
        const printed = try parsed.printStatementsAlloc(testing.allocator);
        defer testing.allocator.free(printed);
        var reparsed = try sqlforge.parseOne(testing.allocator, printed, .sqlite);
        defer reparsed.deinit();
        try testing.expect(parsed.eqlStatement(
            &parsed.statements[0],
            &reparsed,
            &reparsed.statements[0],
        ));
    }
}
