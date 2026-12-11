// Regression 085: long operator chains overflowed
// the stack in the printer and in structural
// equality.
//
// Bug: the Pratt loop builds left-deep expression
// trees iteratively, so a chain like 1 + 1 + ...
// with 10,000 links produced a 10,000-deep tree.
// The printer and the reflective equality
// comparator recursed once per link and segfaulted.
// SQLite rejects expression trees deeper than 1000
// (SQLITE_MAX_EXPR_DEPTH); sqlforge accepted them
// and then crashed printing them.
//
// Fix: the parser computes each expression node's
// tree depth at construction and rejects trees
// deeper than 1000 with a too_deep diagnostic; the
// printer walks binary left spines iteratively and
// equality compares expression pairs on an explicit
// stack, so depth-1000 trees print and compare
// without recursion blowup.
const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

fn chain(links: usize) ![]u8 {
    var buf: std.ArrayList(u8) = .empty;
    errdefer buf.deinit(testing.allocator);
    try buf.appendSlice(testing.allocator, "SELECT 1");
    for (0..links) |_| try buf.appendSlice(testing.allocator, " + 1");
    return buf.toOwnedSlice(testing.allocator);
}

test "regression 085: expression tree depth bound" {
    // 1,000 links make a tree of depth 1001: rejected
    // with a positioned too_deep diagnostic.
    const deep = try chain(1000);
    defer testing.allocator.free(deep);
    var diag: sqlforge.Diagnostic = undefined;
    try testing.expectError(
        error.ParseError,
        sqlforge.parseWithDiagnostic(testing.allocator, deep, .sqlite, &diag),
    );
    try testing.expectEqual(sqlforge.diag.Kind.too_deep, diag.kind);

    // 999 links (depth 1000) parse, print, and
    // compare equal after reparsing.
    const ok = try chain(999);
    defer testing.allocator.free(ok);
    var parsed = try sqlforge.parse(testing.allocator, ok, .sqlite);
    defer parsed.deinit();
    const printed = try parsed.printStatementsAlloc(testing.allocator);
    defer testing.allocator.free(printed);
    var reparsed = try sqlforge.parse(testing.allocator, printed, .sqlite);
    defer reparsed.deinit();
    try testing.expect(parsed.eqlStatement(
        &parsed.statements[0],
        &reparsed,
        &reparsed.statements[0],
    ));
}
