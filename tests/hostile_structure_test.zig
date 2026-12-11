//! Hostile-structure suite: deterministic attacks on the
//! parser's structural limits. Every case must terminate
//! with a positioned diagnostic or a valid parse whose
//! round-trip holds - never a panic, never a hang.
//! SQLite agreement is asserted where the verdict is
//! fixed by the grammar (depth budgets reject where
//! SQLite's own parser stack also rejects; SQLite
//! accepts NUL-free garbage only as far as its grammar
//! does).

const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

const Outcome = enum { accept, reject };

/// Parse `source` and assert the outcome. A rejection
/// must carry a positioned diagnostic whose span lies
/// inside the input. An acceptance must round-trip.
fn expectOutcome(source: []const u8, want: Outcome) !void {
    var diag: sqlforge.Diagnostic = undefined;
    var parsed = sqlforge.parseWithDiagnostic(testing.allocator, source, .sqlite, &diag) catch |err| switch (err) {
        error.ParseError => {
            if (want != .reject) std.debug.print("unexpected reject: {s}\n", .{source});
            try testing.expectEqual(Outcome.reject, want);
            try testing.expect(diag.span.start <= source.len);
            return;
        },
        error.NotImplemented => return error.UnexpectedNotImplemented,
        error.OutOfMemory => return error.OutOfMemory,
    };
    defer parsed.deinit();
    if (want != .accept) std.debug.print("unexpected accept: {s}\n", .{source});
    try testing.expectEqual(Outcome.accept, want);
    const printed = try parsed.printStatementsAlloc(testing.allocator);
    defer testing.allocator.free(printed);
    var reparsed = try sqlforge.parse(testing.allocator, printed, .sqlite);
    defer reparsed.deinit();
    try testing.expectEqual(parsed.statements.len, reparsed.statements.len);
    for (parsed.statements, reparsed.statements) |*a, *b| {
        try testing.expect(parsed.eqlStatement(a, &reparsed, b));
    }
}

fn repeatAlloc(unit: []const u8, count: usize) ![]u8 {
    const buf = try testing.allocator.alloc(u8, unit.len * count);
    for (0..count) |i| {
        @memcpy(buf[i * unit.len ..][0..unit.len], unit);
    }
    return buf;
}

fn joinAlloc(parts: []const []const u8) ![]u8 {
    var total: usize = 0;
    for (parts) |p| total += p.len;
    const buf = try testing.allocator.alloc(u8, total);
    var off: usize = 0;
    for (parts) |p| {
        @memcpy(buf[off..][0..p.len], p);
        off += p.len;
    }
    return buf;
}

test "hostile: paren nesting on heap frames" {
    // 10,000 open parens: parentheses add no
    // expression height, and parsing runs on heap
    // frames, so the input parses and round-trips
    // instead of overflowing the stack. SQLite's
    // documented bound is expression height (1000);
    // its default-build parser stack rejects deep
    // parens as a build-parameter resource limit.
    const opens = try repeatAlloc("(", 10_000);
    defer testing.allocator.free(opens);
    const closes = try repeatAlloc(")", 10_000);
    defer testing.allocator.free(closes);
    const sql = try joinAlloc(&.{ "SELECT ", opens, "1", closes });
    defer testing.allocator.free(sql);
    try expectOutcome(sql, .accept);
}

test "hostile: paren nesting inside the budget" {
    const opens = try repeatAlloc("(", 50);
    defer testing.allocator.free(opens);
    const closes = try repeatAlloc(")", 50);
    defer testing.allocator.free(closes);
    const sql = try joinAlloc(&.{ "SELECT ", opens, "1", closes });
    defer testing.allocator.free(sql);
    try expectOutcome(sql, .accept);
}

test "hostile: deep subquery nesting parses on heap frames" {
    // 200 nested subqueries: query nesting is bounded
    // by SQLite's documented limits, not a parser
    // budget, so the input parses and round-trips.
    var parts: std.ArrayList([]const u8) = .empty;
    defer parts.deinit(testing.allocator);
    try parts.append(testing.allocator, "SELECT * FROM ");
    for (0..200) |_| try parts.append(testing.allocator, "(SELECT * FROM ");
    try parts.append(testing.allocator, "t");
    for (0..200) |_| try parts.append(testing.allocator, ")");
    const sql = try joinAlloc(parts.items);
    defer testing.allocator.free(sql);
    try expectOutcome(sql, .accept);
}

test "hostile: unary operator chains" {
    const minus = try repeatAlloc("-", 5_000);
    defer testing.allocator.free(minus);
    const sql = try joinAlloc(&.{ "SELECT ", minus, "1" });
    defer testing.allocator.free(sql);
    try expectOutcome(sql, .reject);
    const nots = try repeatAlloc("NOT ", 5_000);
    defer testing.allocator.free(nots);
    const sql2 = try joinAlloc(&.{ "SELECT ", nots, "x FROM t" });
    defer testing.allocator.free(sql2);
    try expectOutcome(sql2, .reject);
}

test "hostile: giant literals and identifiers" {
    const digits = try repeatAlloc("9", 100_000);
    defer testing.allocator.free(digits);
    const sql = try joinAlloc(&.{ "SELECT ", digits });
    defer testing.allocator.free(sql);
    try expectOutcome(sql, .accept);
    const ident = try repeatAlloc("a", 100_000);
    defer testing.allocator.free(ident);
    const sql2 = try joinAlloc(&.{ "SELECT ", ident, " FROM t" });
    defer testing.allocator.free(sql2);
    try expectOutcome(sql2, .accept);
    const str = try repeatAlloc("x", 100_000);
    defer testing.allocator.free(str);
    const sql3 = try joinAlloc(&.{ "SELECT '", str, "'" });
    defer testing.allocator.free(sql3);
    try expectOutcome(sql3, .accept);
}

test "hostile: unterminated constructs" {
    const cases = [_][]const u8{
        "SELECT 'abc",
        "SELECT 'abc''",
        "SELECT \"abc",
        "SELECT `abc",
        "SELECT [abc",
        "SELECT /* comment",
        "SELECT $",
        "SELECT X'0",
        "SELECT X'zz'",
        "CREATE TABLE t (a TEXT DEFAULT 'x",
    };
    for (cases) |sql| try expectOutcome(sql, .reject);
    // SQLite block comments do not nest: the first
    // */ ends the comment, leaving a column and alias.
    try expectOutcome("SELECT /* outer /* inner */ still open", .accept);
    // Dollar-quoted strings are PostgreSQL syntax;
    // in SQLite mode these lex as parameters, which
    // SQLite also accepts at prepare time.
    try expectOutcome("SELECT $$abc", .accept);
    try expectOutcome("SELECT $tag$abc$ta", .accept);
    // An unterminated block comment after a complete
    // statement runs to end of input; SQLite accepts.
    try expectOutcome("SELECT a FROM t WHERE b = 'x' /* tail", .accept);
}

test "hostile: NUL bytes and invalid UTF-8" {
    const cases = [_][]const u8{
        "SELECT \x00",
        "SELECT a\x00b FROM t",
        "SELECT '\x00'",
        "SEL\x00ECT 1",
        "SELECT \xff\xfe FROM t",
        "SELECT \xc3\x28 FROM t",
        "SELECT \xe2\x82 FROM t",
        "SELECT \xf0\x28\x8c\x28 FROM t",
        "\x00",
        "\xff",
    };
    for (cases) |sql| {
        // The verdict may be accept or reject depending
        // on where the bytes land (SQLite treats high
        // bytes as identifier characters); the invariant
        // is termination with a value or a diagnostic.
        var diag: sqlforge.Diagnostic = undefined;
        if (sqlforge.parseWithDiagnostic(testing.allocator, sql, .sqlite, &diag)) |*parsed| {
            var p = parsed.*;
            defer p.deinit();
            const printed = try p.printStatementsAlloc(testing.allocator);
            defer testing.allocator.free(printed);
            var reparsed = try sqlforge.parse(testing.allocator, printed, .sqlite);
            defer reparsed.deinit();
            try testing.expectEqual(p.statements.len, reparsed.statements.len);
        } else |err| switch (err) {
            error.ParseError => try testing.expect(diag.span.start <= sql.len),
            else => return err,
        }
    }
}

test "hostile: 10k-element IN list" {
    var parts: std.ArrayList([]const u8) = .empty;
    defer parts.deinit(testing.allocator);
    try parts.append(testing.allocator, "SELECT * FROM t WHERE x IN (");
    for (0..10_000) |i| {
        if (i > 0) try parts.append(testing.allocator, ", ");
        try parts.append(testing.allocator, "1");
    }
    try parts.append(testing.allocator, ")");
    const sql = try joinAlloc(parts.items);
    defer testing.allocator.free(sql);
    try expectOutcome(sql, .accept);
}

test "hostile: absurd parameter counts" {
    const params = try repeatAlloc("?, ", 5_000);
    defer testing.allocator.free(params);
    const sql = try joinAlloc(&.{ "SELECT ", params, "?" });
    defer testing.allocator.free(sql);
    try expectOutcome(sql, .accept);
    try expectOutcome("SELECT ?99999999999999999999", .reject);
    try expectOutcome("SELECT :x FROM t WHERE y = @", .reject);
}

test "hostile: operator and punctuation soup" {
    const cases = [_][]const u8{
        ")))",                      "(((",                   ",,,",
        "SELECT ,",                 "SELECT FROM",           "SELECT * FROM",
        "SELECT +",                 "SELECT * *",            "SELECT a b c d",
        "SELECT 1 2",               "FROM t",                "SELECT .",
        "SELECT ..",                "SELECT a..b",           "SELECT a.",
        "SELECT .a",                "INSERT INTO",           "CREATE TABLE",
        "DROP",                     "SELECT a FROM t WHERE", "SELECT a FROM t GROUP",
        "SELECT a FROM t ORDER BY", "SELECT CASE",           "SELECT CASE WHEN",
        "SELECT CAST(",             "SELECT CAST(x)",        "WITH",
        "WITH c AS",                "SELECT EXISTS",         "SELECT EXISTS(",
    };
    for (cases) |sql| try expectOutcome(sql, .reject);
    // An empty CAST type name is valid SQLite.
    try expectOutcome("SELECT CAST(1 AS)", .accept);
    // Empty and whitespace-only input parse to zero
    // statements through parse(); parseOne rejects.
    try testing.expectError(error.ParseError, sqlforge.parseOne(testing.allocator, "", .sqlite));
    try testing.expectError(error.ParseError, sqlforge.parseOne(testing.allocator, "  \n\t ", .sqlite));
    try testing.expectError(error.ParseError, sqlforge.parseOne(testing.allocator, "-- only a comment", .sqlite));
    try testing.expectError(error.ParseError, sqlforge.parseOne(testing.allocator, ";;;", .sqlite));
}

test "hostile: unbalanced brackets in expressions" {
    const cases = [_][]const u8{
        "SELECT a[1 FROM t",
        "SELECT a] FROM t",
        "SELECT f(a, FROM t",
        "SELECT f(,a) FROM t",
        "SELECT (a, b FROM t",
        "SELECT a FROM t WHERE x IN (1,)",
        "CREATE TABLE t (a INT,)",
        "CREATE TABLE t ()",
        "INSERT INTO t VALUES ()",
        "INSERT INTO t VALUES (1),",
    };
    for (cases) |sql| try expectOutcome(sql, .reject);
    // An empty IN list is valid SQLite (always false).
    try expectOutcome("SELECT a FROM t WHERE x IN ()", .accept);
}

test "hostile: CASE and CAST nesting" {
    // CASE nesting adds one height unit per level:
    // 300 levels parse on heap frames, 1000 levels
    // exceed SQLite's height bound (1000) and reject.
    var parts: std.ArrayList([]const u8) = .empty;
    defer parts.deinit(testing.allocator);
    try parts.append(testing.allocator, "SELECT ");
    for (0..300) |_| try parts.append(testing.allocator, "CASE WHEN x THEN ");
    try parts.append(testing.allocator, "1");
    for (0..300) |_| try parts.append(testing.allocator, " END");
    const sql = try joinAlloc(parts.items);
    defer testing.allocator.free(sql);
    try expectOutcome(sql, .accept);

    var deep: std.ArrayList([]const u8) = .empty;
    defer deep.deinit(testing.allocator);
    try deep.append(testing.allocator, "SELECT ");
    for (0..1000) |_| try deep.append(testing.allocator, "CASE WHEN x THEN ");
    try deep.append(testing.allocator, "1");
    for (0..1000) |_| try deep.append(testing.allocator, " END");
    const sql_deep = try joinAlloc(deep.items);
    defer testing.allocator.free(sql_deep);
    try expectOutcome(sql_deep, .reject);
}

test "hostile: deeply chained binary operators" {
    // Left-associative chains iterate in the Pratt
    // loop, building left-deep trees. The tree-depth
    // bound (1000, as in SQLite) rejects a 10,000-link
    // chain; a 999-link chain parses and round-trips.
    const chain = try repeatAlloc(" + 1", 10_000);
    defer testing.allocator.free(chain);
    const sql = try joinAlloc(&.{ "SELECT 1", chain });
    defer testing.allocator.free(sql);
    try expectOutcome(sql, .reject);
    const chain_ok = try repeatAlloc(" + 1", 999);
    defer testing.allocator.free(chain_ok);
    const sql_ok = try joinAlloc(&.{ "SELECT 1", chain_ok });
    defer testing.allocator.free(sql_ok);
    try expectOutcome(sql_ok, .accept);
    // Nested function calls recurse; the budget must
    // reject a 5,000-deep nest.
    const calls = try repeatAlloc("f(", 5_000);
    defer testing.allocator.free(calls);
    const closes = try repeatAlloc(")", 5_000);
    defer testing.allocator.free(closes);
    const sql2 = try joinAlloc(&.{ "SELECT ", calls, "1", closes });
    defer testing.allocator.free(sql2);
    try expectOutcome(sql2, .reject);
}
