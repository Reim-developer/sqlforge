//! Seeded structure-aware mutation fuzzer.
//!
//! Mutates corpus statements (byte flips, truncations,
//! span deletions and duplications, token swaps,
//! splices, nesting bombs, byte garbage, and
//! structure-aware edits: keyword, operator, literal,
//! and identifier replacement, token deletion and
//! duplication, clause-fragment insertion, balanced
//! parenthesis edits, and token-boundary splices) and
//! requires the parser to answer every mutation with a
//! value or a positioned diagnostic, never a panic.
//! Accepted mutations must also satisfy the round-trip
//! invariant (print, reparse, equal ASTs, stable
//! printed text, comment-preserving round-trip),
//! serialize to a valid sqlforge.json schema v1
//! document, and pass through the schema checker
//! without a crash or an out-of-bounds diagnostic
//! span. Rejected mutations must serialize to a valid
//! failure document.
//!
//! Usage: zig build fuzz-scale [-Dfuzz-count=N]
//! [-Dfuzz-seed=S] [-Dfuzz-dialect=postgres]
//! [-Dfuzz-workers=N]
//! The run is deterministic for a given seed, dialect,
//! and shard layout: shard k of S runs count/S inputs
//! (plus one for the first count%S shards) from a
//! derived seed, so any shard reproduces standalone
//! with --shards S --shard k and a long run resumes
//! shard by shard. A failure prints the dialect,
//! shard, and mutation index and writes the input to
//! mutation-failure.sql.

const std = @import("std");
const sqlforge = @import("sqlforge");

const accept_corpus = @embedFile("accept_corpus");
const tcl_corpus = @embedFile("tcl_corpus");
const sqlsmith_corpus = @embedFile("sqlsmith_corpus");
const pg_basic_corpus = @embedFile("pg_basic_corpus");
const pg_only_corpus = @embedFile("pg_only_corpus");
const pg_keyword_corpus = @embedFile("pg_keyword_corpus");
const pg_setup_corpus = @embedFile("pg_setup_corpus");
const mysql_basic_corpus = @embedFile("mysql_basic_corpus");
const mysql_setup_corpus = @embedFile("mysql_setup_corpus");
const pg_shards = [_][]const u8{
    @embedFile("pg_statements_00"),
    @embedFile("pg_statements_01"),
    @embedFile("pg_statements_02"),
    @embedFile("pg_statements_03"),
};

const max_input = 16384;
const max_seed = 6000;

/// Checker schema DDL mirroring the table shapes of
/// tests/corpus/pg/setup.sql, kept small so derivation
/// is cheap and identical for every worker.
const checker_ddl =
    \\CREATE TABLE accounts (id BIGINT PRIMARY KEY, owner TEXT NOT NULL,
    \\  balance NUMERIC(12, 2) NOT NULL DEFAULT 0, tags TEXT[], meta JSONB,
    \\  created_at TIMESTAMPTZ NOT NULL DEFAULT now());
    \\CREATE TABLE people (id INT PRIMARY KEY, name TEXT, age INT,
    \\  email TEXT, a INT, b INT, c INT, x INT, y INT, z INT, n INT,
    \\  s TEXT, v INT);
    \\CREATE TABLE t (a INT, b INT, c INT, id INT, x INT, y INT, z INT,
    \\  n INT, s TEXT, v INT, name TEXT, title TEXT, body TEXT,
    \\  owner TEXT, balance NUMERIC, meta JSONB, tags TEXT[]);
    \\CREATE TABLE u (a INT, b INT, c INT, id INT, x INT, y INT, z INT,
    \\  n INT, s TEXT, v INT);
    \\CREATE TABLE t1 (a INT, b INT, c INT, id INT, x INT, y INT, z INT,
    \\  n INT, s TEXT, v INT);
    \\CREATE TABLE t2 (a INT, b INT, c INT, id INT, x INT, y INT, z INT,
    \\  n INT, s TEXT, v INT);
    \\CREATE TABLE posts (id INT PRIMARY KEY, user_id INT, title TEXT,
    \\  body TEXT);
    \\CREATE TABLE onek (unique1 INT, unique2 INT, two INT, four INT,
    \\  ten INT, twenty INT, hundred INT, thousand INT, twothousand INT,
    \\  fivethous INT, tenthous INT, odd INT, even INT, stringu1 TEXT,
    \\  stringu2 TEXT, string4 TEXT);
;

/// SQLite variant of the checker schema: same table
/// and column names, SQLite type spellings.
const checker_ddl_sqlite =
    \\CREATE TABLE accounts (id INTEGER PRIMARY KEY, owner TEXT NOT NULL,
    \\  balance NUMERIC NOT NULL DEFAULT 0, tags TEXT, meta TEXT,
    \\  created_at TEXT NOT NULL DEFAULT '');
    \\CREATE TABLE people (id INT PRIMARY KEY, name TEXT, age INT,
    \\  email TEXT, a INT, b INT, c INT, x INT, y INT, z INT, n INT,
    \\  s TEXT, v INT);
    \\CREATE TABLE t (a INT, b INT, c INT, id INT, x INT, y INT, z INT,
    \\  n INT, s TEXT, v INT, name TEXT, title TEXT, body TEXT,
    \\  owner TEXT, balance NUMERIC, meta TEXT, tags TEXT);
    \\CREATE TABLE u (a INT, b INT, c INT, id INT, x INT, y INT, z INT,
    \\  n INT, s TEXT, v INT);
    \\CREATE TABLE t1 (a INT, b INT, c INT, id INT, x INT, y INT, z INT,
    \\  n INT, s TEXT, v INT);
    \\CREATE TABLE t2 (a INT, b INT, c INT, id INT, x INT, y INT, z INT,
    \\  n INT, s TEXT, v INT);
    \\CREATE TABLE posts (id INT PRIMARY KEY, user_id INT, title TEXT,
    \\  body TEXT);
    \\CREATE TABLE onek (unique1 INT, unique2 INT, two INT, four INT,
    \\  ten INT, twenty INT, hundred INT, thousand INT, twothousand INT,
    \\  fivethous INT, tenthous INT, odd INT, even INT, stringu1 TEXT,
    \\  stringu2 TEXT, string4 TEXT);
;

const Config = struct {
    dialect: sqlforge.Dialect = .sqlite,
    count: usize = 1_000_000,
    seed: u64 = 0x5eed,
    workers: usize = 1,
    shards: usize = 0, // 0 means shards = workers
    shard: ?usize = null,
    roundtrip_corpus: bool = false,
    record_current: bool = false,
    input: ?[]const u8 = null,
};

const sqlite_corpora = [_][]const u8{ accept_corpus, tcl_corpus, sqlsmith_corpus };
const mysql_corpora = [_][]const u8{ mysql_basic_corpus, mysql_setup_corpus };
const postgres_corpora = [_][]const u8{
    pg_basic_corpus, pg_only_corpus, pg_keyword_corpus, pg_setup_corpus,
    pg_shards[0],    pg_shards[1],   pg_shards[2],      pg_shards[3],
};

fn corporaFor(dialect: sqlforge.Dialect) []const []const u8 {
    return switch (dialect) {
        .sqlite => &sqlite_corpora,
        .postgres => &postgres_corpora,
        .mysql => &mysql_corpora,
    };
}

/// Seeds are the printed forms of corpus statements
/// that parse in the selected dialect. Shards separate
/// statements with --# lines; statements the parser
/// rejects (the corpora carry oracle-agreeing
/// rejections) are skipped. Printed forms are
/// deduplicated so common statements do not dominate
/// the mutation mix.
fn collectSeeds(
    allocator: std.mem.Allocator,
    dialect: sqlforge.Dialect,
    seeds: *std.ArrayList([]const u8),
) !void {
    var seen: std.StringHashMapUnmanaged(void) = .empty;
    defer seen.deinit(allocator);
    for (corporaFor(dialect)) |corpus| {
        var chunks = std.mem.splitSequence(u8, corpus, "\n--#\n");
        while (chunks.next()) |chunk| {
            const trimmed = std.mem.trim(u8, chunk, " \t\r\n");
            if (trimmed.len == 0) continue;
            var parsed = sqlforge.parse(allocator, trimmed, dialect) catch continue;
            defer parsed.deinit();
            for (parsed.statements) |*stmt| {
                var out: std.Io.Writer.Allocating = .init(allocator);
                try parsed.printStatement(&out.writer, stmt);
                const printed = try out.toOwnedSlice();
                if (printed.len == 0 or printed.len > max_seed or seen.contains(printed)) {
                    allocator.free(printed);
                    continue;
                }
                try seen.put(allocator, printed, {});
                try seeds.append(allocator, printed);
            }
        }
    }
}

fn isTokenByte(c: u8) bool {
    return std.ascii.isAlphanumeric(c) or c == '_' or c == '$';
}

/// Split into token spans (maximal token-byte runs and
/// single other bytes).
fn tokenSpans(buf: []const u8, spans: *[1024][2]usize) usize {
    var n: usize = 0;
    var i: usize = 0;
    while (i < buf.len and n < spans.len) {
        if (std.ascii.isWhitespace(buf[i])) {
            i += 1;
            continue;
        }
        const start = i;
        if (isTokenByte(buf[i])) {
            while (i < buf.len and isTokenByte(buf[i])) i += 1;
        } else {
            i += 1;
        }
        spans[n] = .{ start, i };
        n += 1;
    }
    return n;
}

/// Replacement tokens for structure-aware edits:
/// PostgreSQL keywords and clause words, operators,
/// literals, and identifiers that resolve against the
/// checker schema.
const replacement_tokens = [_][]const u8{
    "SELECT",    "FROM",      "WHERE",      "GROUP",       "BY",         "HAVING",       "ORDER",       "LIMIT",
    "OFFSET",    "JOIN",      "LEFT",       "INNER",       "ON",         "USING",        "UNION",       "ALL",
    "EXCEPT",    "INTERSECT", "DISTINCT",   "AS",          "CASE",       "WHEN",         "THEN",        "ELSE",
    "END",       "AND",       "OR",         "NOT",         "NULL",       "IS",           "IN",          "EXISTS",
    "BETWEEN",   "LIKE",      "ILIKE",      "SIMILAR",     "ESCAPE",     "COLLATE",      "CAST",        "ARRAY",
    "ROW",       "VALUES",    "INSERT",     "INTO",        "UPDATE",     "SET",          "DELETE",      "RETURNING",
    "CONFLICT",  "DO",        "NOTHING",    "EXCLUDED",    "CREATE",     "TABLE",        "INDEX",       "VIEW",
    "DROP",      "ALTER",     "ADD",        "COLUMN",      "PRIMARY",    "KEY",          "REFERENCES",  "CHECK",
    "DEFAULT",   "UNIQUE",    "CONSTRAINT", "WITH",        "RECURSIVE",  "MATERIALIZED", "OVER",        "PARTITION",
    "WINDOW",    "FILTER",    "ROWS",       "RANGE",       "GROUPS",     "PRECEDING",    "FOLLOWING",   "CURRENT",
    "UNBOUNDED", "EXCLUDE",   "TIES",       "NULLS",       "FIRST",      "LAST",         "ASC",         "DESC",
    "FETCH",     "ONLY",      "PERCENT",    "WITHIN",      "ORDINALITY", "LATERAL",      "TABLESAMPLE", "GENERATED",
    "ALWAYS",    "IDENTITY",  "STORED",     "TEMP",        "UNLOGGED",   "IF",           "GRANT",       "REVOKE",
    "BEGIN",     "COMMIT",    "ROLLBACK",   "SAVEPOINT",   "VACUUM",     "ANALYZE",      "EXPLAIN",     "VERBOSE",
    "COSTS",     "FORMAT",    "JSON",       "XML",         "AT",         "ZONE",         "TIME",        "INTERVAL",
    "DATE",      "TRUE",      "FALSE",      "ANY",         "SOME",       "EVERY",        "OVERLAPS",    "SYMMETRIC",
    "=",         "<>",        "!=",         "<",           ">",          "<=",           ">=",          "+",
    "-",         "*",         "/",          "%",           "^",          "||",           "::",          "->",
    "->>",       "#>",        "#>>",        "@>",          "<@",         "?",            "?|",          "?&",
    "@?",        "@@",        "@@@",        "~",           "~*",         "!~",           "!~*",         "<<",
    ">>",        "&",         "|",          "#",           "@",          "!!",           ":=",          "=>",
    ".",         ",",         ";",          "(",           ")",          "[",            "]",           "0",
    "1",         "-1",        "42",         "1.5",         "1e10",       "'x'",          "''",          "'a''b'",
    "E'\\\\n'",  "B'0101'",   "X'1F'",      "$1",          "$2",         "?",            ":name",       "a",
    "b",         "c",         "id",         "x",           "y",          "z",            "n",           "s",
    "v",         "name",      "t",          "u",           "t1",         "t2",           "people",      "accounts",
    "posts",     "onek",      "meta",       "tags",        "owner",      "balance",      "int",         "text",
    "bigint",    "numeric",   "jsonb",      "timestamptz", "count",      "sum",          "avg",         "max",
    "now",       "coalesce",  "nullif",     "greatest",    "least",      "abs",          "length",
};

/// Clause fragments inserted at token boundaries.
const fragments = [_][]const u8{
    " WHERE x > 1",                         " AND a IS NOT NULL",            " OR b = 2",
    " GROUP BY a",                          " HAVING count(*) > 1",          " ORDER BY a DESC NULLS LAST",
    " LIMIT 10",                            " OFFSET 5",                     " LIMIT 10 OFFSET 5",
    " UNION ALL SELECT 1",                  " EXCEPT SELECT 1",              " INTERSECT SELECT 1",
    " JOIN u ON u.id = t.id",               " LEFT JOIN u USING (id)",       " RETURNING *",
    " RETURNING id",                        " ON CONFLICT DO NOTHING",       " ON CONFLICT (id) DO UPDATE SET v = excluded.v",
    "::int",                                "::text",                        "::numeric(10, 2)",
    "[1]",                                  "[1:2]",                         " -> 'k'",
    " ->> 'k'",                             " #> '{a,b}'",                   " @> '{\"a\": 1}'",
    " COLLATE \"C\"",                       " FILTER (WHERE x > 0)",         " OVER (PARTITION BY a ORDER BY b)",
    " OVER ()",                             " WITH ORDINALITY",              " AS t2 (a, b)",
    " FOR UPDATE",                          " FOR SHARE OF t NOWAIT",        " SKIP LOCKED",
    " TABLESAMPLE bernoulli (10)",          " AT TIME ZONE 'UTC'",           " IS DISTINCT FROM 1",
    " IS NOT DISTINCT FROM NULL",           " BETWEEN SYMMETRIC 1 AND 5",    " NOT IN (1, 2, 3)",
    " IN (SELECT id FROM u)",               " EXISTS (SELECT 1 FROM u)",     " CASE WHEN a > 1 THEN 'x' ELSE 'y' END",
    " ARRAY[1, 2, 3]",                      " ROW(1, 'x')",                  " (1, 2) = (1, 2)",
    " DEFAULT",                             " GENERATED ALWAYS AS IDENTITY", " PRIMARY KEY",
    " REFERENCES u (id) ON DELETE CASCADE", " CHECK (a > 0)",                " UNIQUE NULLS NOT DISTINCT",
    " INCLUDE (b)",                         " WHERE a > 0",                  " USING gin (meta)",
    " WITH (fillfactor = 70)",              " ON COMMIT DROP",               " FETCH FIRST 10 ROWS ONLY",
    " FETCH FIRST 10 ROWS WITH TIES",       " WINDOW w AS (PARTITION BY a)",
};

fn insertBytes(buf: []u8, len: *usize, at: usize, bytes: []const u8) void {
    if (len.* + bytes.len > buf.len) return;
    std.mem.copyBackwards(u8, buf[at + bytes.len .. len.* + bytes.len], buf[at..len.*]);
    @memcpy(buf[at .. at + bytes.len], bytes);
    len.* += bytes.len;
}

fn deleteSpan(buf: []u8, len: *usize, at: usize, span: usize) void {
    if (at >= len.*) return;
    const n = @min(span, len.* - at);
    std.mem.copyForwards(u8, buf[at .. len.* - n], buf[at + n .. len.*]);
    len.* -= n;
}

fn replaceSpan(buf: []u8, len: *usize, at: usize, span: usize, bytes: []const u8) void {
    if (at >= len.*) return;
    const n = @min(span, len.* - at);
    if (len.* - n + bytes.len > buf.len) return;
    std.mem.copyForwards(u8, buf[at + bytes.len .. len.* - n + bytes.len], buf[at + n .. len.*]);
    @memcpy(buf[at .. at + bytes.len], bytes);
    len.* = len.* - n + bytes.len;
}

fn mutate(random: std.Random, seeds: []const []const u8, buf: []u8) []const u8 {
    const seed = seeds[random.uintLessThan(usize, seeds.len)];
    var len: usize = @min(seed.len, buf.len);
    @memcpy(buf[0..len], seed[0..len]);
    const rounds = 1 + random.uintLessThan(usize, 4);
    for (0..rounds) |_| {
        switch (random.uintLessThan(u8, 17)) {
            0 => { // flip a byte
                if (len > 0) buf[random.uintLessThan(usize, len)] = random.int(u8);
            },
            1 => { // truncate
                if (len > 1) len = random.uintLessThan(usize, len);
            },
            2 => { // insert a byte
                if (len < buf.len) {
                    const at = random.uintLessThan(usize, len + 1);
                    insertBytes(buf, &len, at, &.{random.int(u8)});
                }
            },
            3 => { // delete a span
                if (len > 2) {
                    const at = random.uintLessThan(usize, len);
                    deleteSpan(buf, &len, at, 1 + random.uintLessThan(usize, 16));
                }
            },
            4 => { // duplicate a span
                if (len > 0 and len < buf.len) {
                    const at = random.uintLessThan(usize, len);
                    const span = @min(1 + random.uintLessThan(usize, 24), @min(len - at, buf.len - len));
                    var tmp: [24]u8 = undefined;
                    @memcpy(tmp[0..span], buf[at .. at + span]);
                    insertBytes(buf, &len, at + span, tmp[0..span]);
                }
            },
            5 => { // swap two tokens of equal length
                var spans: [1024][2]usize = undefined;
                const n = tokenSpans(buf[0..len], &spans);
                if (n >= 2) {
                    const a = spans[random.uintLessThan(usize, n)];
                    const b = spans[random.uintLessThan(usize, n)];
                    if (a[0] != b[0] and a[1] - a[0] == b[1] - b[0] and a[1] - a[0] <= 256) {
                        var tmp: [256]u8 = undefined;
                        const alen = a[1] - a[0];
                        @memcpy(tmp[0..alen], buf[a[0] .. a[0] + alen]);
                        @memcpy(buf[a[0] .. a[0] + alen], buf[b[0] .. b[0] + alen]);
                        @memcpy(buf[b[0] .. b[0] + alen], tmp[0..alen]);
                    }
                }
            },
            6 => { // splice with another seed
                const other = seeds[random.uintLessThan(usize, seeds.len)];
                const cut = random.uintLessThan(usize, len + 1);
                const take = @min(other.len, buf.len - cut);
                @memcpy(buf[cut .. cut + take], other[0..take]);
                len = cut + take;
            },
            7 => { // nesting bomb
                const depth = 50 + random.uintLessThan(usize, 400);
                if (len + 2 * depth + 8 < buf.len) {
                    std.mem.copyBackwards(u8, buf[depth .. len + depth], buf[0..len]);
                    @memset(buf[0..depth], '(');
                    @memset(buf[len + depth .. len + 2 * depth], ')');
                    len += 2 * depth;
                }
            },
            8 => { // byte garbage
                const n = @min(1 + random.uintLessThan(usize, 64), buf.len);
                for (0..n) |i| buf[i] = random.int(u8);
                len = n;
            },
            9 => { // replace a token (structure-aware)
                var spans: [1024][2]usize = undefined;
                const n = tokenSpans(buf[0..len], &spans);
                if (n > 0) {
                    const tok = spans[random.uintLessThan(usize, n)];
                    const rep = replacement_tokens[random.uintLessThan(usize, replacement_tokens.len)];
                    replaceSpan(buf, &len, tok[0], tok[1] - tok[0], rep);
                }
            },
            10 => { // delete a token
                var spans: [1024][2]usize = undefined;
                const n = tokenSpans(buf[0..len], &spans);
                if (n > 1) {
                    const tok = spans[random.uintLessThan(usize, n)];
                    deleteSpan(buf, &len, tok[0], tok[1] - tok[0]);
                }
            },
            11 => { // duplicate a token
                var spans: [1024][2]usize = undefined;
                const n = tokenSpans(buf[0..len], &spans);
                if (n > 0) {
                    const tok = spans[random.uintLessThan(usize, n)];
                    const tlen = @min(tok[1] - tok[0], 256);
                    var tmp: [257]u8 = undefined;
                    tmp[0] = ' ';
                    @memcpy(tmp[1 .. 1 + tlen], buf[tok[0] .. tok[0] + tlen]);
                    insertBytes(buf, &len, tok[1], tmp[0 .. 1 + tlen]);
                }
            },
            12 => { // insert a clause fragment at a token boundary
                var spans: [1024][2]usize = undefined;
                const n = tokenSpans(buf[0..len], &spans);
                if (n > 0) {
                    const tok = spans[random.uintLessThan(usize, n)];
                    const frag = fragments[random.uintLessThan(usize, fragments.len)];
                    insertBytes(buf, &len, tok[1], frag);
                }
            },
            13 => { // wrap a token span in parentheses
                var spans: [1024][2]usize = undefined;
                const n = tokenSpans(buf[0..len], &spans);
                if (n >= 2) {
                    const a = random.uintLessThan(usize, n);
                    const b = a + random.uintLessThan(usize, @min(n - a, 8));
                    insertBytes(buf, &len, spans[b][1], ")");
                    insertBytes(buf, &len, spans[a][0], "(");
                }
            },
            14 => { // splice at token boundaries
                var spans: [1024][2]usize = undefined;
                const n = tokenSpans(buf[0..len], &spans);
                const other = seeds[random.uintLessThan(usize, seeds.len)];
                var ospans: [1024][2]usize = undefined;
                const on = tokenSpans(other, &ospans);
                if (n > 0 and on > 0) {
                    const cut = spans[random.uintLessThan(usize, n)][0];
                    const from = ospans[random.uintLessThan(usize, on)][0];
                    const take = @min(other.len - from, buf.len - cut);
                    @memcpy(buf[cut .. cut + take], other[from .. from + take]);
                    len = cut + take;
                }
            },
            15 => { // replace a token with a token from another seed
                var spans: [1024][2]usize = undefined;
                const n = tokenSpans(buf[0..len], &spans);
                const other = seeds[random.uintLessThan(usize, seeds.len)];
                var ospans: [1024][2]usize = undefined;
                const on = tokenSpans(other, &ospans);
                if (n > 0 and on > 0) {
                    const tok = spans[random.uintLessThan(usize, n)];
                    const otok = ospans[random.uintLessThan(usize, on)];
                    replaceSpan(buf, &len, tok[0], tok[1] - tok[0], other[otok[0]..otok[1]]);
                }
            },
            else => { // delete a token range (clause deletion)
                var spans: [1024][2]usize = undefined;
                const n = tokenSpans(buf[0..len], &spans);
                if (n > 2) {
                    const a = random.uintLessThan(usize, n);
                    const b = @min(a + 1 + random.uintLessThan(usize, 6), n - 1);
                    deleteSpan(buf, &len, spans[a][0], spans[b][1] - spans[a][0]);
                }
            },
        }
    }
    return buf[0..len];
}

const ExerciseError = error{
    BadDiagnostic,
    RoundTripFailed,
    PrintedUnstable,
    JsonInvalid,
    CheckerBadSpan,
    CheckerFailed,
    OutOfMemory,
};

fn expectValidJson(allocator: std.mem.Allocator, text: []const u8) ExerciseError!void {
    const parsed = std.json.parseFromSlice(std.json.Value, allocator, text, .{}) catch |err| switch (err) {
        error.OutOfMemory => return error.OutOfMemory,
        else => return error.JsonInvalid,
    };
    defer parsed.deinit();
    if (parsed.value != .object) return error.JsonInvalid;
    const version = parsed.value.object.get("version") orelse return error.JsonInvalid;
    if (version != .integer or version.integer != sqlforge.json.schema_version) {
        return error.JsonInvalid;
    }
}

/// Exercise one input through parser, printer, JSON
/// serializer, and schema checker in `dialect`.
/// Returns true when the input was accepted.
fn exercise(
    allocator: std.mem.Allocator,
    dialect: sqlforge.Dialect,
    schema: *const sqlforge.schema.Schema,
    source: []const u8,
) ExerciseError!bool {
    var diag: sqlforge.Diagnostic = undefined;
    var parsed = sqlforge.parseWithDiagnostic(allocator, source, dialect, &diag) catch |err| switch (err) {
        error.OutOfMemory => return error.OutOfMemory,
        error.ParseError, error.NotImplemented => {
            if (diag.span.start > source.len or diag.span.start + diag.span.len > source.len) {
                return error.BadDiagnostic;
            }
            var discard: std.Io.Writer.Discarding = .init(&.{});
            diag.render(source, &discard.writer) catch {};
            const model = sqlforge.json.diagnosticFrom(allocator, source, diag) catch
                return error.OutOfMemory;
            var out: std.Io.Writer.Allocating = .init(allocator);
            sqlforge.json.writeFailure(&out.writer, .{
                .dialect = dialect,
                .diagnostic = model,
            }) catch return error.OutOfMemory;
            try expectValidJson(allocator, out.writer.buffered());
            return false;
        },
    };
    defer parsed.deinit();
    const printed = parsed.printStatementsAlloc(allocator) catch return error.OutOfMemory;
    var reparsed = sqlforge.parse(allocator, printed, dialect) catch |err| switch (err) {
        error.OutOfMemory => return error.OutOfMemory,
        error.ParseError, error.NotImplemented => {
            std.debug.print("printed form does not reparse:\n{s}\n", .{printed});
            return error.RoundTripFailed;
        },
    };
    defer reparsed.deinit();
    if (parsed.statements.len != reparsed.statements.len) return error.RoundTripFailed;
    for (parsed.statements, reparsed.statements) |*a, *b| {
        if (!parsed.eqlStatement(a, &reparsed, b)) {
            std.debug.print("printed form:\n{s}\n", .{printed});
            return error.RoundTripFailed;
        }
    }
    const reprinted = reparsed.printStatementsAlloc(allocator) catch return error.OutOfMemory;
    if (!std.mem.eql(u8, printed, reprinted)) {
        std.debug.print("printed:\n{s}\nreprinted:\n{s}\n", .{ printed, reprinted });
        return error.PrintedUnstable;
    }
    // The comment-preserving print must also reparse
    // to equal statements with equal comment counts.
    const printed_comments = parsed.printStatementsAllocWithComments(allocator) catch
        return error.OutOfMemory;
    var reparsed_comments = sqlforge.parse(allocator, printed_comments, dialect) catch |err| switch (err) {
        error.OutOfMemory => return error.OutOfMemory,
        error.ParseError, error.NotImplemented => return error.RoundTripFailed,
    };
    defer reparsed_comments.deinit();
    if (parsed.statements.len != reparsed_comments.statements.len) return error.RoundTripFailed;
    for (parsed.statements, reparsed_comments.statements) |*a, *b| {
        if (!parsed.eqlStatement(a, &reparsed_comments, b)) return error.RoundTripFailed;
    }
    if (parsed.comments.len != reparsed_comments.comments.len) return error.RoundTripFailed;
    // JSON serializer: document must be valid schema
    // v1 JSON.
    const doc = sqlforge.json.buildDocument(
        allocator,
        dialect,
        &parsed.interner,
        parsed.statements,
    ) catch return error.OutOfMemory;
    var json_out: std.Io.Writer.Allocating = .init(allocator);
    sqlforge.json.writeDocument(&json_out.writer, doc) catch return error.OutOfMemory;
    try expectValidJson(allocator, json_out.writer.buffered());
    // Schema checker: any verdict is acceptable; a
    // crash or an out-of-bounds diagnostic span is
    // not. The checker parses one statement, so it
    // runs on the printed form of the first statement.
    if (parsed.statements.len > 0) {
        var one: std.Io.Writer.Allocating = .init(allocator);
        parsed.printStatement(&one.writer, &parsed.statements[0]) catch
            return error.OutOfMemory;
        const sql = one.writer.buffered();
        var report = sqlforge.schema.check(allocator, schema, sql, .{}) catch |err| switch (err) {
            error.OutOfMemory => return error.OutOfMemory,
            error.NotImplemented => return error.CheckerFailed,
        };
        defer report.deinit();
        for (report.diagnostics) |d| {
            if (d.span.start > sql.len or d.span.start + d.span.len > sql.len) {
                return error.CheckerBadSpan;
            }
        }
        for (report.unchecked) |u| {
            if (u.span.start > sql.len or u.span.start + u.span.len > sql.len) {
                return error.CheckerBadSpan;
            }
        }
    }
    return true;
}

const ShardResult = struct {
    accepted: usize = 0,
    rejected: usize = 0,
    failed_index: ?usize = null,
    failed_error: ?ExerciseError = null,
    failed_input: []const u8 = "",
};

const Shared = struct {
    config: Config,
    seeds: []const []const u8,
    schema: *const sqlforge.schema.Schema,
    results: []ShardResult,
    io: std.Io,
    next_shard: std.atomic.Value(usize) = .init(0),
    stop: std.atomic.Value(bool) = .init(false),
    backing: std.mem.Allocator,
};

fn shardTotal(config: Config) usize {
    return if (config.shards == 0) config.workers else config.shards;
}

fn shardCount(config: Config, shard: usize) usize {
    const shards = shardTotal(config);
    return config.count / shards + @intFromBool(shard < config.count % shards);
}

fn shardSeed(config: Config, shard: usize) u64 {
    return config.seed +% @as(u64, @intCast(shard)) *% 0x9e3779b97f4a7c15;
}

fn runShard(shared: *Shared, shard: usize) void {
    const config = shared.config;
    var prng = std.Random.DefaultPrng.init(shardSeed(config, shard));
    const random = prng.random();
    var arena = std.heap.ArenaAllocator.init(std.heap.page_allocator);
    defer arena.deinit();
    var buf: [max_input]u8 = undefined;
    const result = &shared.results[shard];
    const count = shardCount(config, shard);
    for (0..count) |i| {
        if (shared.stop.load(.acquire)) return;
        const input = mutate(random, shared.seeds, &buf);
        // With --record-current, record the current
        // input per shard so a panic, which no error
        // return can report, still names its
        // reproducing input. Off by default: the
        // write costs more than the mutation. A panic
        // in a plain run reproduces by bisecting
        // --count, then rerunning with the flag.
        if (config.record_current) {
            var name_buf: [64]u8 = undefined;
            if (std.fmt.bufPrint(&name_buf, "mutation-current-{d}.sql", .{shard})) |name| {
                if (std.Io.Dir.cwd().createFile(shared.io, name, .{})) |file| {
                    file.writeStreamingAll(shared.io, input) catch {};
                    file.close(shared.io);
                } else |_| {}
            } else |_| {}
        }
        const ok = exercise(arena.allocator(), config.dialect, shared.schema, input) catch |err| {
            result.failed_index = i;
            result.failed_error = err;
            result.failed_input = shared.backing.dupe(u8, input) catch "";
            shared.stop.store(true, .release);
            return;
        };
        if (ok) result.accepted += 1 else result.rejected += 1;
        _ = arena.reset(.retain_capacity);
    }
}

fn workerMain(shared: *Shared) void {
    while (!shared.stop.load(.acquire)) {
        const shard = shared.next_shard.fetchAdd(1, .acq_rel);
        if (shard >= shared.results.len) return;
        if (shared.config.shard) |only| {
            if (shard != only) continue;
        }
        runShard(shared, shard);
    }
}

/// Round-trip every harvested corpus statement in the
/// selected dialect and report exact counters. This is
/// the deterministic corpus half of the property; the
/// mutation run is the generated half.
fn roundtripCorpus(
    io: std.Io,
    allocator: std.mem.Allocator,
    dialect: sqlforge.Dialect,
    schema: *const sqlforge.schema.Schema,
) !void {
    var arena = std.heap.ArenaAllocator.init(allocator);
    defer arena.deinit();
    var chunks_total: usize = 0;
    var accepted: usize = 0;
    var rejected: usize = 0;
    var statements: usize = 0;
    for (corporaFor(dialect)) |corpus| {
        var chunks = std.mem.splitSequence(u8, corpus, "\n--#\n");
        while (chunks.next()) |chunk| {
            const trimmed = std.mem.trim(u8, chunk, " \t\r\n");
            if (trimmed.len == 0) continue;
            chunks_total += 1;
            // Leave the current chunk in
            // mutation-failure.sql so a panic (which
            // no error return can report) still names
            // its reproducing input.
            if (std.Io.Dir.cwd().createFile(io, "mutation-failure.sql", .{})) |file| {
                file.writeStreamingAll(io, trimmed) catch {};
                file.close(io);
            } else |_| {}
            const ok = exercise(arena.allocator(), dialect, schema, trimmed) catch |err| {
                std.debug.print("corpus round-trip failed: {s}\n{s}\n", .{ @errorName(err), trimmed });
                return err;
            };
            if (ok) {
                accepted += 1;
                var parsed = try sqlforge.parse(arena.allocator(), trimmed, dialect);
                statements += parsed.statements.len;
                parsed.deinit();
            } else {
                rejected += 1;
            }
            _ = arena.reset(.retain_capacity);
        }
    }
    std.debug.print(
        "corpus dialect={s} chunks={d} accepted={d} rejected={d} statements={d} roundtrip_failures=0\n",
        .{ @tagName(dialect), chunks_total, accepted, rejected, statements },
    );
}

pub fn main(init: std.process.Init) !void {
    const allocator = init.gpa;
    var config: Config = .{};
    var args = try init.minimal.args.iterateAllocator(allocator);
    defer args.deinit();
    _ = args.skip();
    while (args.next()) |arg| {
        if (std.mem.eql(u8, arg, "--count")) {
            config.count = try std.fmt.parseInt(usize, args.next() orelse return error.MissingValue, 10);
        } else if (std.mem.eql(u8, arg, "--seed")) {
            config.seed = try std.fmt.parseInt(u64, args.next() orelse return error.MissingValue, 0);
        } else if (std.mem.eql(u8, arg, "--dialect")) {
            const value = args.next() orelse return error.MissingValue;
            if (std.mem.eql(u8, value, "postgres")) {
                config.dialect = .postgres;
            } else if (std.mem.eql(u8, value, "sqlite")) {
                config.dialect = .sqlite;
            } else {
                std.debug.print("unknown dialect: {s}\n", .{value});
                return error.UnknownDialect;
            }
        } else if (std.mem.eql(u8, arg, "--workers")) {
            config.workers = @max(1, try std.fmt.parseInt(usize, args.next() orelse return error.MissingValue, 10));
        } else if (std.mem.eql(u8, arg, "--shards")) {
            config.shards = @max(1, try std.fmt.parseInt(usize, args.next() orelse return error.MissingValue, 10));
        } else if (std.mem.eql(u8, arg, "--shard")) {
            config.shard = try std.fmt.parseInt(usize, args.next() orelse return error.MissingValue, 10);
        } else if (std.mem.eql(u8, arg, "--record-current")) {
            config.record_current = true;
        } else if (std.mem.eql(u8, arg, "--roundtrip-corpus")) {
            config.roundtrip_corpus = true;
        } else if (std.mem.eql(u8, arg, "--input")) {
            config.input = args.next() orelse return error.MissingValue;
        } else {
            std.debug.print("unknown argument: {s}\n", .{arg});
            return error.UnknownArgument;
        }
    }
    const shards = shardTotal(config);
    if (config.shard) |only| {
        if (only >= shards) return error.ShardOutOfRange;
    }
    var seeds: std.ArrayList([]const u8) = .empty;
    defer seeds.deinit(allocator);
    try collectSeeds(allocator, config.dialect, &seeds);
    if (seeds.items.len == 0) return error.NoSeeds;
    var schema = try sqlforge.schema.fromDdl(
        allocator,
        if (config.dialect == .postgres) checker_ddl else checker_ddl_sqlite,
        switch (config.dialect) {
            .postgres => sqlforge.schema.postgres,
            .mysql => sqlforge.schema.mysql,
            .sqlite => sqlforge.schema.sqlite,
        },
    );
    defer schema.deinit();
    std.debug.print("dialect={s} seeds={d} count={d} seed=0x{x} workers={d} shards={d}\n", .{
        @tagName(config.dialect), seeds.items.len, config.count, config.seed, config.workers, shards,
    });
    if (config.roundtrip_corpus) {
        try roundtripCorpus(init.io, allocator, config.dialect, &schema);
        return;
    }
    if (config.input) |input| {
        // Exercise one input: the minimization path
        // for a reported failure.
        var arena = std.heap.ArenaAllocator.init(allocator);
        defer arena.deinit();
        const ok = try exercise(arena.allocator(), config.dialect, &schema, input);
        std.debug.print("input {s}\n", .{if (ok) "accepted" else "rejected"});
        if (ok) {
            var parsed = try sqlforge.parse(arena.allocator(), input, config.dialect);
            defer parsed.deinit();
            const printed = try parsed.printStatementsAlloc(arena.allocator());
            std.debug.print("printed:\n{s}\n", .{printed});
        }
        return;
    }
    const results = try allocator.alloc(ShardResult, shards);
    for (results) |*r| r.* = .{};
    var shared: Shared = .{
        .config = config,
        .seeds = seeds.items,
        .schema = &schema,
        .results = results,
        .io = init.io,
        .backing = allocator,
    };
    if (config.workers == 1) {
        workerMain(&shared);
    } else {
        const threads = try allocator.alloc(std.Thread, config.workers);
        for (threads) |*t| t.* = try std.Thread.spawn(.{}, workerMain, .{&shared});
        for (threads) |t| t.join();
    }
    var accepted: usize = 0;
    var rejected: usize = 0;
    for (results, 0..) |result, shard| {
        accepted += result.accepted;
        rejected += result.rejected;
        std.debug.print("shard={d} seed=0x{x} accepted={d} rejected={d}\n", .{
            shard, shardSeed(config, shard), result.accepted, result.rejected,
        });
        if (result.failed_index) |index| {
            std.debug.print(
                "mutation failed: dialect={s} shard={d} index={d} error={s}\ninput:\n{s}\n",
                .{ @tagName(config.dialect), shard, index, @errorName(result.failed_error.?), result.failed_input },
            );
            const file = try std.Io.Dir.cwd().createFile(init.io, "mutation-failure.sql", .{});
            defer file.close(init.io);
            try file.writeStreamingAll(init.io, result.failed_input);
            return result.failed_error.?;
        }
    }
    std.debug.print("mutations={d} accepted={d} rejected={d} roundtrip_failures=0 seed=0x{x}\n", .{
        accepted + rejected, accepted, rejected, config.seed,
    });
}
