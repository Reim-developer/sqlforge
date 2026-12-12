//! Corpus tests: accept files must parse, reject statements must
//! fail with a positioned diagnostic.

const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

const accept_files = [_][]const u8{
    @embedFile("corpus/accept/basic.sql"),
};

const pg_files = [_][]const u8{
    @embedFile("corpus/pg/basic.sql"),
    @embedFile("corpus/pg_new/basic.sql"),
};

const reject_files = [_][]const u8{
    @embedFile("corpus/reject/basic.sql"),
};

const sqllogictest_shards = [_][]const u8{
    @embedFile("corpus/sqllogictest/statements-00.sql"),
    @embedFile("corpus/sqllogictest/statements-01.sql"),
    @embedFile("corpus/sqllogictest/statements-02.sql"),
    @embedFile("corpus/sqllogictest/statements-03.sql"),
    @embedFile("corpus/sqllogictest/statements-04.sql"),
    @embedFile("corpus/sqllogictest/statements-05.sql"),
    @embedFile("corpus/sqllogictest/statements-06.sql"),
    @embedFile("corpus/sqllogictest/statements-07.sql"),
};
const sqllogictest_known_reject = @embedFile("corpus/sqllogictest/known_reject.txt");

fn normalize(allocator: std.mem.Allocator, text: []const u8) ![]u8 {
    var out: std.ArrayList(u8) = .empty;
    var it = std.mem.tokenizeAny(u8, text, " \t\r\n");
    var first = true;
    while (it.next()) |word| {
        if (!first) try out.append(allocator, ' ');
        first = false;
        try out.appendSlice(allocator, word);
    }
    return out.toOwnedSlice(allocator);
}

test "sqllogictest corpus parses and round-trips" {
    var known: std.StringHashMapUnmanaged(void) = .empty;
    defer known.deinit(testing.allocator);
    var lines = std.mem.splitScalar(u8, sqllogictest_known_reject, '\n');
    while (lines.next()) |line| {
        const trimmed = std.mem.trim(u8, line, " \t\r");
        if (trimmed.len == 0 or trimmed[0] == '#') continue;
        try known.put(testing.allocator, trimmed, {});
    }

    var total: usize = 0;
    var rejected: usize = 0;
    for (sqllogictest_shards) |shard| {
        var chunks = std.mem.splitSequence(u8, shard, "\n--#\n");
        while (chunks.next()) |chunk| {
            const trimmed = std.mem.trim(u8, chunk, " \t\r\n");
            if (trimmed.len == 0) continue;
            // Skip the file header chunk (comments only).
            if (std.mem.startsWith(u8, trimmed, "-- SQLLogicTest")) continue;
            total += 1;
            var diag: sqlforge.Diagnostic = undefined;
            var parsed = sqlforge.parseWithDiagnostic(testing.allocator, trimmed, .sqlite, &diag) catch |err| {
                if (err != error.ParseError) return err;
                var body = trimmed;
                if (std.mem.startsWith(u8, body, "-- source:")) {
                    if (std.mem.indexOfScalar(u8, body, '\n')) |nl| body = body[nl + 1 ..];
                }
                const norm = try normalize(testing.allocator, body);
                defer testing.allocator.free(norm);
                if (!known.contains(norm)) {
                    std.debug.print("unclassified sqllogictest rejection:\\n{s}\\n", .{trimmed});
                    return error.UnclassifiedRejection;
                }
                rejected += 1;
                continue;
            };
            defer parsed.deinit();
            const printed = try parsed.printStatementsAlloc(testing.allocator);
            defer testing.allocator.free(printed);
            var reparsed = try sqlforge.parse(testing.allocator, printed, .sqlite);
            defer reparsed.deinit();
            try testing.expectEqual(parsed.statements.len, reparsed.statements.len);
            for (parsed.statements, reparsed.statements) |*a, *b| {
                try testing.expect(parsed.eqlStatement(a, &reparsed, b));
            }
        }
    }
    try testing.expectEqual(@as(usize, known.count()), rejected);
    try testing.expect(total >= rejected);
}

fn expectParses(source: []const u8, dialect_: sqlforge.Dialect) !usize {
    var diag: sqlforge.Diagnostic = undefined;
    var parsed = sqlforge.parseWithDiagnostic(testing.allocator, source, dialect_, &diag) catch |err| {
        var buf: [512]u8 = undefined;
        var w: std.Io.Writer = .fixed(&buf);
        diag.render(source, &w) catch {};
        std.debug.print("corpus parse failure: {s}\n", .{w.buffered()});
        return err;
    };
    defer parsed.deinit();
    return parsed.statements.len;
}

test "accept corpus parses" {
    // The accept corpus is the SQLite corpus.
    for (accept_files) |source| {
        const n = try expectParses(source, .sqlite);
        try testing.expect(n > 100);
    }
}

test "postgres corpus parses and round-trips" {
    for (pg_files) |source| {
        var parsed = try sqlforge.parse(testing.allocator, source, .postgres);
        defer parsed.deinit();
        try testing.expect(parsed.statements.len > 5);
        const printed = try parsed.printStatementsAlloc(testing.allocator);
        defer testing.allocator.free(printed);
        var reparsed = try sqlforge.parse(testing.allocator, printed, .postgres);
        defer reparsed.deinit();
        try testing.expectEqual(parsed.statements.len, reparsed.statements.len);
        for (parsed.statements, reparsed.statements) |*a, *b| {
            try testing.expect(parsed.eqlStatement(a, &reparsed, b));
        }
    }
}

test "reject corpus fails with positioned errors" {
    for (reject_files) |source| {
        var chunks = std.mem.splitSequence(u8, source, "\n--#\n");
        var count: usize = 0;
        while (chunks.next()) |chunk| {
            const trimmed = std.mem.trim(u8, chunk, " \t\r\n");
            if (trimmed.len == 0) continue;
            if (std.mem.startsWith(u8, trimmed, "-- Reject")) continue;
            count += 1;
            var diag: sqlforge.Diagnostic = undefined;
            const result = sqlforge.parseOneWithDiagnostic(testing.allocator, trimmed, .sqlite, &diag);
            if (result) |parsed| {
                var p = parsed;
                p.deinit();
                std.debug.print("reject corpus statement parsed successfully:\n{s}\n", .{trimmed});
                return error.RejectCorpusAccepted;
            } else |err| {
                try testing.expectEqual(error.ParseError, err);
                try testing.expect(diag.span.start <= trimmed.len);
            }
        }
        try testing.expect(count > 50);
    }
}

test "statement shapes for representative cases" {
    const alloc = testing.allocator;
    var parsed = try sqlforge.parse(alloc,
        \\SELECT a, count(*) AS n FROM t WHERE a > 1 GROUP BY a HAVING count(*) > 2 ORDER BY n DESC LIMIT 5
    , .sqlite);
    defer parsed.deinit();
    const stmt = &parsed.statements[0];
    try testing.expect(stmt.kind == .query);
    const body = stmt.kind.query.body;
    try testing.expect(body.kind == .select);
    const core = &body.kind.select;
    try testing.expectEqual(@as(usize, 2), core.items.len);
    try testing.expectEqual(@as(usize, 1), core.from.len);
    try testing.expect(core.where != null);
    try testing.expectEqual(@as(usize, 1), core.group_by.len);
    try testing.expect(core.having != null);
    try testing.expectEqual(@as(usize, 1), stmt.kind.query.order_by.len);
    try testing.expect(stmt.kind.query.limit != null);
}

test "create table shape" {
    const alloc = testing.allocator;
    var parsed = try sqlforge.parse(alloc,
        \\CREATE TABLE t (id INTEGER PRIMARY KEY, name TEXT NOT NULL UNIQUE, ref_id INT REFERENCES other (id) ON DELETE CASCADE, CHECK (id > 0))
    , .sqlite);
    defer parsed.deinit();
    const ct = &parsed.statements[0].kind.create_table;
    try testing.expectEqual(@as(usize, 3), ct.columns.len);
    try testing.expectEqual(@as(usize, 1), ct.constraints.len);
    try testing.expectEqualStrings("id", parsed.nameText(ct.columns.constItems()[0].name));
    try testing.expect(ct.columns.constItems()[0].constraints.constItems()[0].kind == .primary_key);
    try testing.expect(ct.columns.constItems()[1].constraints.constItems()[0].kind == .not_null);
    try testing.expect(ct.columns.constItems()[2].constraints.constItems()[0].kind == .references);
}

test "error span points at the offending token" {
    const alloc = testing.allocator;
    var diag: sqlforge.Diagnostic = undefined;
    try testing.expectError(error.ParseError, sqlforge.parseWithDiagnostic(
        alloc,
        "SELECT a FROM t WHERE a = = 1",
        .sqlite,
        &diag,
    ));
    // Second '=' is at byte 26.
    try testing.expectEqual(@as(u32, 26), diag.span.start);
}
