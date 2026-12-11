// Regression 052: CREATE VIRTUAL TABLE unsupported.
//
// Bug: parseCreate had no VIRTUAL branch, so every
// CREATE VIRTUAL TABLE form failed to parse.
// Failing behavior: "CREATE VIRTUAL TABLE docs USING
// fts5(title, body)" reported "unexpected identifier,
// expected TABLE, INDEX, VIEW, or TRIGGER". The known
// gap at the start of the SQLite completeness audit.
// Fix: CreateVirtualTable AST node with raw module
// argument text; the parser scans a balanced token
// list (SQLite passes the arguments to the module as
// strings, so semicolons and empty segments are
// ordinary argument text), the printer emits the
// canonical form, and the schema checker registers
// the table with module-defined columns unmodeled.

const std = @import("std");
const sqlforge = @import("sqlforge");
const schema = sqlforge.schema;
const testing = std.testing;

test "regression 052: CREATE VIRTUAL TABLE forms parse and round-trip" {
    const cases = [_][]const u8{
        "CREATE VIRTUAL TABLE docs USING fts5(title, body)",
        "CREATE VIRTUAL TABLE IF NOT EXISTS docs USING fts5(title, tokenize = 'porter')",
        "CREATE VIRTUAL TABLE geo USING rtree(id, x0, x1)",
        "CREATE VIRTUAL TABLE stats USING dbstat",
        "CREATE VIRTUAL TABLE e USING fts5()",
        "CREATE VIRTUAL TABLE temp.tdocs USING fts5(x)",
        "CREATE VIRTUAL TABLE n USING fts5(a, b(c), 'd(e)')",
        "CREATE VIRTUAL TABLE s USING fts5(a; b)",
        "CREATE VIRTUAL TABLE s USING fts5(a,,b,)",
        "CREATE VIRTUAL TABLE s USING fts5(a = 1 + 2, 123)",
    };
    for (cases) |sql| {
        var parsed = try sqlforge.parseOne(testing.allocator, sql, .sqlite);
        defer parsed.deinit();
        const printed = try parsed.printStatementsAlloc(testing.allocator);
        defer testing.allocator.free(printed);
        var reparsed = try sqlforge.parseOne(testing.allocator, printed, .sqlite);
        defer reparsed.deinit();
        try testing.expect(
            parsed.eqlStatement(&parsed.statements[0], &reparsed, &reparsed.statements[0]),
        );
    }
}

test "regression 052: module arguments keep raw text" {
    var parsed = try sqlforge.parseOne(
        testing.allocator,
        "CREATE VIRTUAL TABLE docs USING fts5(title, tokenize = 'porter unicode61')",
        .sqlite,
    );
    defer parsed.deinit();
    const vt = parsed.statements[0].kind.create_virtual_table;
    try testing.expect(vt.args_present);
    try testing.expectEqual(@as(usize, 2), vt.args.len);
    try testing.expectEqualStrings("title", vt.args.constItems()[0].text);
    try testing.expectEqualStrings("tokenize = 'porter unicode61'", vt.args.constItems()[1].text);
}

test "regression 052: invalid CREATE VIRTUAL TABLE forms reject" {
    const cases = [_][]const u8{
        "CREATE TEMP VIRTUAL TABLE vt USING fts5(a)",
        "CREATE VIRTUAL TABLE vt fts5(a)",
        "CREATE VIRTUAL TABLE vt USING fts5(a",
        "CREATE VIRTUAL TABLE vt USING fts5(a) garbage",
        "CREATE VIRTUAL TABLE vt USING",
    };
    for (cases) |sql| {
        try testing.expectError(
            error.ParseError,
            sqlforge.parseOne(testing.allocator, sql, .sqlite),
        );
    }
}

test "regression 052: virtual tables register with unchecked columns" {
    var derived = try schema.fromDdl(
        testing.allocator,
        "CREATE VIRTUAL TABLE docs USING fts5(title, body);",
        schema.sqlite,
    );
    defer derived.deinit();
    const table = derived.table("docs").?;
    try testing.expect(table.virtual);
    // Module columns are modeled (title, body, plus
    // the hidden table-name and rank columns); the
    // original bug was that the table did not
    // register at all.
    try testing.expectEqual(@as(usize, 4), table.columns.len);

    var report = try schema.check(
        testing.allocator,
        &derived,
        "SELECT title FROM docs WHERE docs MATCH 'x'",
        .{},
    );
    defer report.deinit();
    try testing.expect(report.status != .failed);
    try testing.expectEqual(@as(usize, 0), report.unchecked.len);

    var bad = try schema.check(
        testing.allocator,
        &derived,
        "SELECT title FROM missing",
        .{},
    );
    defer bad.deinit();
    try testing.expectEqual(schema.Status.failed, bad.status);
}

test "regression 052: indexes and triggers on virtual tables reject" {
    var derived = try schema.fromDdl(
        testing.allocator,
        "CREATE VIRTUAL TABLE docs USING fts5(title, body);",
        schema.sqlite,
    );
    defer derived.deinit();
    const cases = [_][]const u8{
        "CREATE INDEX i ON docs (title)",
        "CREATE TRIGGER tr AFTER INSERT ON docs BEGIN SELECT 1; END",
        "ALTER TABLE docs ADD COLUMN extra TEXT",
        "ALTER TABLE docs DROP COLUMN title",
    };
    for (cases) |sql| {
        var report = try schema.check(testing.allocator, &derived, sql, .{});
        defer report.deinit();
        try testing.expectEqual(schema.Status.failed, report.status);
    }
    var renamed = try schema.check(
        testing.allocator,
        &derived,
        "ALTER TABLE docs RENAME TO papers",
        .{},
    );
    defer renamed.deinit();
    try testing.expect(renamed.status != .failed);
}
