// Regression 116: reserved names must round-trip
// through the printer.
//
// Bug: the hard-reserved keyword set lived twice:
// the parser's set in parser.zig and a hand-copied
// printer set in printer.zig. The copies drifted:
// the printer set lacked `default` (a parser
// hard-reserved word), `indexed`, and `outer`, so
// a column named "default" printed bare and the
// output did not re-parse as the same identifier.
//
// Fix: the base set is single-sourced in
// keywords.zig; the printer set is the base union
// position-sensitive extras (including indexed and
// outer), with a comptime assertion that the base
// is a subset. Teeth: on the old printer,
// round-tripping SELECT "default" FROM t fails
// (printed bare, reparse is a syntax error); the
// sweep below fails for default, indexed, outer.
const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

fn expectRoundTrip(alloc: std.mem.Allocator, sql: []const u8) !void {
    var first = try sqlforge.parse(alloc, sql, .sqlite);
    defer first.deinit();
    const printed = try first.printStatementsAlloc(alloc);
    defer alloc.free(printed);
    var second = sqlforge.parse(alloc, printed, .sqlite) catch |err| {
        std.debug.print("reparse failed for {s} -> {s}: {}\n", .{ sql, printed, err });
        return err;
    };
    defer second.deinit();
    try testing.expect(first.eqlStatement(&first.statements[0], &second, &second.statements[0]));
}

test "regression 116: default/indexed/outer round-trip" {
    const alloc = testing.allocator;
    try expectRoundTrip(alloc, "SELECT \"default\" FROM t");
    try expectRoundTrip(alloc, "SELECT \"indexed\" FROM t");
    try expectRoundTrip(alloc, "SELECT \"outer\" FROM t");
    try expectRoundTrip(alloc, "CREATE TABLE \"default\" (\"indexed\" INT, \"outer\" INT)");
    try expectRoundTrip(alloc, "SELECT a AS \"default\" FROM t");
}

test "regression 116: every hard-reserved keyword round-trips as a name" {
    const alloc = testing.allocator;
    inline for (@typeInfo(sqlforge.lex.Keyword).@"enum".field_names) |field_name| {
        const kw = @field(sqlforge.lex.Keyword, field_name);
        if (sqlforge.dialect.hardReservedForMode(.sqlite, kw)) {
            const text = sqlforge.lex.keywordText(kw);
            const sql = try std.fmt.allocPrint(alloc, "SELECT \"{s}\" FROM t", .{text});
            defer alloc.free(sql);
            try expectRoundTrip(alloc, sql);
        }
    }
}
