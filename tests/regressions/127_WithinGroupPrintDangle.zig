//! Regression 127: printing WITHIN GROUP read a
//! dangling slice.
//!
//! Bug: the printer captured the within_group
//! SmallVector by value and stored a slice into the
//! copy's inline buffer in the order frame. The copy
//! died when the call step returned, so printing the
//! ORDER BY items read reused stack memory (a poisoned
//! sort-order enum under the testing allocator, caught
//! by printing the whole PostgreSQL corpus).
//! Failing behavior: printing a percentile_cont
//! WITHIN GROUP statement as part of a multi-statement
//! parse panicked on an out-of-bounds enum index.
//! Fix: capture within_group by pointer so the slice
//! points into the AST.

const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

test "127: within group order items print from the AST" {
    const source =
        "SELECT percentile_cont(0.5) WITHIN GROUP (ORDER BY balance) FROM accounts;" ++
        "SELECT string_agg(owner, ', ' ORDER BY owner) FROM accounts;" ++
        "SELECT percentile_disc(0.5) WITHIN GROUP (ORDER BY balance DESC NULLS LAST) FROM accounts;";
    var parsed = try sqlforge.parse(testing.allocator, source, .postgres);
    defer parsed.deinit();
    const printed = try parsed.printStatementsAlloc(testing.allocator);
    defer testing.allocator.free(printed);
    try testing.expect(std.mem.indexOf(u8, printed, "WITHIN GROUP (ORDER BY balance)") != null);
    try testing.expect(std.mem.indexOf(u8, printed, "ORDER BY balance DESC NULLS LAST") != null);
    var reparsed = try sqlforge.parse(testing.allocator, printed, .postgres);
    defer reparsed.deinit();
    try testing.expectEqual(parsed.statements.len, reparsed.statements.len);
    for (parsed.statements, reparsed.statements) |*a, *b| {
        try testing.expect(parsed.eqlStatement(a, &reparsed, b));
    }
}
