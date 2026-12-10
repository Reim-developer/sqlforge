// Regression 004: CREATE TRIGGER without timing rejected.
//
// Bug: the trigger parser required BEFORE, AFTER, or
// INSTEAD OF after the trigger name. SQLite makes the
// timing optional; an event keyword directly after the
// name means BEFORE (legacy form, still accepted).
// Failing behavior: "CREATE TRIGGER t INSERT ON u BEGIN
// SELECT 1; END" failed with "expected BEFORE, AFTER, or
// INSTEAD OF" (found by the full SQLLogicTest extraction,
// evidence/slt_lang_createtrigger.test).
// Fix: an INSERT, UPDATE, or DELETE keyword in the timing
// position selects the default BEFORE timing.

const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

test "regression 004: trigger timing defaults to BEFORE" {
    const cases = [_][]const u8{
        "CREATE TRIGGER t1r3 INSERT ON t1 BEGIN SELECT 1; END;",
        "CREATE TRIGGER t1r2 DELETE ON t1 BEGIN SELECT 1; END;",
        "CREATE TRIGGER t1r1 UPDATE ON t1 BEGIN SELECT 1; END;",
        "CREATE TRIGGER tr UPDATE OF x ON t1 BEGIN SELECT 1; END;",
    };
    for (cases) |sql| {
        var parsed = try sqlforge.parseOne(testing.allocator, sql, .unified);
        defer parsed.deinit();
        const stmt = parsed.statements[0];
        try testing.expectEqual(
            .before,
            stmt.kind.create_trigger.timing,
        );
        // Canonical form spells the timing out and
        // round-trips to the same AST.
        const printed = try parsed.printStatementsAlloc(testing.allocator);
        defer testing.allocator.free(printed);
        try testing.expect(std.mem.indexOf(u8, printed, " BEFORE ") != null);
        var reparsed = try sqlforge.parseOne(testing.allocator, printed, .unified);
        defer reparsed.deinit();
        try testing.expect(
            parsed.eqlStatement(&stmt, &reparsed, &reparsed.statements[0]),
        );
    }
}

test "regression 004: explicit timing still parses" {
    var parsed = try sqlforge.parseOne(
        testing.allocator,
        "CREATE TRIGGER tr AFTER INSERT ON t1 BEGIN SELECT 1; END;",
        .unified,
    );
    defer parsed.deinit();
    try testing.expectEqual(
        .after,
        parsed.statements[0].kind.create_trigger.timing,
    );
}
