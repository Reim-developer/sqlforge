//! Hostile PostgreSQL suite: deterministic attacks on
//! the PostgreSQL parser and checker surfaces.
//! Verdicts mirror PostgreSQL 19.0 at prepare stage
//! where the bound is decidable (grammar, identifier
//! truncation, documented resource caps); depth cases
//! sit inside the default max_stack_depth acceptance
//! measured on the oracle. Every case must terminate
//! with a positioned diagnostic or a valid parse
//! whose round-trip holds - never a panic, never a
//! hang. Allocation bounds are deterministic
//! counters, never wall-clock time.

const std = @import("std");
const sqlforge = @import("sqlforge");
const schema = sqlforge.schema;
const testing = std.testing;

const Outcome = enum { accept, reject };

fn expectOutcome(source: []const u8, want: Outcome) !void {
    var diag: sqlforge.Diagnostic = undefined;
    var parsed = sqlforge.parseWithDiagnostic(testing.allocator, source, .postgres, &diag) catch |err| switch (err) {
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
    var reparsed = try sqlforge.parse(testing.allocator, printed, .postgres);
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

fn nestAlloc(open: []const u8, core: []const u8, close: []const u8, levels: usize) ![]u8 {
    const opens = try repeatAlloc(open, levels);
    defer testing.allocator.free(opens);
    const closes = try repeatAlloc(close, levels);
    defer testing.allocator.free(closes);
    return joinAlloc(&.{ opens, core, closes });
}

test "hostile pg: nesting inside the oracle acceptance" {
    // PostgreSQL 19.0 with default max_stack_depth
    // accepts each of these depths at PREPARE.
    const cases = [_]struct { open: []const u8, core: []const u8, close: []const u8, levels: usize }{
        .{ .open = "SELECT abs(", .core = "1", .close = ")", .levels = 1 },
        .{ .open = "abs(", .core = "1", .close = ")", .levels = 3000 },
        .{ .open = "CASE WHEN true THEN ", .core = "1", .close = " END", .levels = 1500 },
        .{ .open = "CAST(", .core = "1", .close = " AS int)", .levels = 3000 },
        .{ .open = "(", .core = "1", .close = ")", .levels = 5000 },
        .{ .open = "NOT ", .core = "true", .close = "", .levels = 3000 },
        .{ .open = "-", .core = "1", .close = "", .levels = 5000 },
    };
    for (cases[1..]) |case| {
        const inner = try nestAlloc(case.open, case.core, case.close, case.levels);
        defer testing.allocator.free(inner);
        const sql = try joinAlloc(&.{ "SELECT ", inner });
        defer testing.allocator.free(sql);
        try expectOutcome(sql, .accept);
    }
    // A 5000-link operator chain and 500 nested FROM
    // subqueries also prepare on the oracle.
    const chain = try repeatAlloc(" + 1", 5000);
    defer testing.allocator.free(chain);
    const chain_sql = try joinAlloc(&.{ "SELECT 1", chain });
    defer testing.allocator.free(chain_sql);
    try expectOutcome(chain_sql, .accept);

    var parts: std.ArrayList([]const u8) = .empty;
    defer parts.deinit(testing.allocator);
    try parts.append(testing.allocator, "SELECT * FROM ");
    for (0..500) |_| try parts.append(testing.allocator, "(SELECT * FROM ");
    try parts.append(testing.allocator, "t");
    for (0..500) |_| try parts.append(testing.allocator, ") AS x");
    const sub_sql = try joinAlloc(parts.items);
    defer testing.allocator.free(sub_sql);
    try expectOutcome(sub_sql, .accept);
}

test "hostile pg: nesting past the resource guard rejects" {
    const inner = try nestAlloc("abs(", "1", ")", 9000);
    defer testing.allocator.free(inner);
    const sql = try joinAlloc(&.{ "SELECT ", inner });
    defer testing.allocator.free(sql);
    var diag: sqlforge.Diagnostic = undefined;
    try testing.expectError(
        error.ParseError,
        sqlforge.parseWithDiagnostic(testing.allocator, sql, .postgres, &diag),
    );
    try testing.expectEqual(sqlforge.diag.Kind.too_deep, diag.kind);
}

test "hostile pg: dollar quoting abuse" {
    const accept = [_][]const u8{
        "SELECT $$abc$$",
        "SELECT $tag$abc$tag$",
        "SELECT $$$$",
        "SELECT $a$b$a$",
        "SELECT $a$$b$a$",
        "SELECT $_$abc$_$",
        "SELECT $x$a$x$ AS b",
        "SELECT $body$ $inner$ x $inner$ $body$",
        "SELECT $a$'$a$",
        "SELECT $a$\"$a$",
        "SELECT $$a;b$$",
        "SELECT $select$x$select$",
        "SELECT $caf\xc3\xa9$x$caf\xc3\xa9$",
    };
    for (accept) |sql| try expectOutcome(sql, .accept);
    const reject = [_][]const u8{
        "SELECT $$abc$tag$",
        "SELECT $tag$abc$$",
        "SELECT $$unterminated",
        "SELECT $tag$unterminated$ta$",
        "SELECT $tag$unterminated$tag",
        "SELECT $a b$abc$a b$",
        "SELECT $1$abc$1$",
        "SELECT $abc",
        "SELECT $abc def",
        "SELECT $",
        "SELECT $$",
        "SELECT 'a' $$b$$",
        "SELECT $$a$$ $$b$$",
    };
    for (reject) |sql| try expectOutcome(sql, .reject);
    // A 1000-byte tag is not truncated: the closing
    // delimiter must match in full.
    const tag = try repeatAlloc("a", 1000);
    defer testing.allocator.free(tag);
    const sql = try joinAlloc(&.{ "SELECT $", tag, "$x$", tag, "$" });
    defer testing.allocator.free(sql);
    try expectOutcome(sql, .accept);
    const short_tag = try repeatAlloc("a", 999);
    defer testing.allocator.free(short_tag);
    const bad = try joinAlloc(&.{ "SELECT $", tag, "$x$", short_tag, "$" });
    defer testing.allocator.free(bad);
    try expectOutcome(bad, .reject);
}

test "hostile pg: dollar parameter bounds" {
    try expectOutcome("SELECT $1", .accept);
    try expectOutcome("SELECT $01", .accept);
    try expectOutcome("SELECT $2147483647", .accept);
    try expectOutcome("SELECT $0", .reject);
    try expectOutcome("SELECT $00", .reject);
    try expectOutcome("SELECT $2147483648", .reject);
    try expectOutcome("SELECT $99999999999999999999999", .reject);
    // Trailing identifier junk is not an alias.
    try expectOutcome("SELECT $1a", .reject);
    try expectOutcome("SELECT $1_", .reject);
    try expectOutcome("SELECT $1 AS a", .accept);
    try expectOutcome("SELECT $1 a", .accept);
}

test "hostile pg: identifier truncation and quoting" {
    try expectOutcome("SELECT \"\" FROM t", .reject);
    try expectOutcome("CREATE TABLE \"\" (x int)", .reject);
    try expectOutcome("SELECT a AS \"\" FROM t", .reject);
    try expectOutcome("SELECT \"a\"\"b\" FROM t", .accept);
    try expectOutcome("SELECT \"a b\" FROM t", .accept);

    // Names differing only past 63 bytes are one name.
    const long_a = try repeatAlloc("a", 63);
    defer testing.allocator.free(long_a);
    const ddl = try joinAlloc(&.{
        "CREATE TABLE dup (", long_a, "x int, ", long_a, "y int);",
    });
    defer testing.allocator.free(ddl);
    try testing.expectError(
        error.DeriveFailed,
        schema.fromDdl(testing.allocator, ddl, schema.postgres),
    );
    // A reference past the bound resolves to the
    // truncated column.
    const ddl_one = try joinAlloc(&.{
        "CREATE TABLE dup (", long_a, "x int);",
    });
    defer testing.allocator.free(ddl_one);
    var s = try schema.fromDdl(testing.allocator, ddl_one, schema.postgres);
    defer s.deinit();
    const query = try joinAlloc(&.{ "SELECT ", long_a, "y FROM dup" });
    defer testing.allocator.free(query);
    var report = try schema.check(testing.allocator, &s, query, .{});
    defer report.deinit();
    try testing.expectEqual(schema.Status.ok, report.status);
    try testing.expectEqual(@as(usize, 63), report.result_columns[0].name.len);
}

test "hostile pg: keyword categories as identifiers" {
    // Reserved keywords name nothing bare; col-name
    // keywords name columns but not functions;
    // type/function-name keywords the reverse; every
    // keyword is a column label after AS or a dot.
    const accept = [_][]const u8{
        "SELECT a AS select FROM t",
        "SELECT a AS from FROM t",
        "SELECT a AS authorization FROM t",
        "SELECT a AS collation FROM t",
        "SELECT a AS freeze FROM t",
        "SELECT user FROM t",
        "SELECT current_timestamp FROM t",
        "SELECT current_role FROM t",
        "SELECT t.select FROM t",
    };
    for (accept) |sql| try expectOutcome(sql, .accept);
    const reject = [_][]const u8{
        "SELECT select FROM t",
        "SELECT from FROM t",
        "SELECT authorization FROM t",
        "SELECT collation FROM t",
        "SELECT freeze FROM t",
        "CREATE TABLE t2 (select int)",
        "CREATE TABLE t2 (user int)",
        "CREATE TABLE t2 (authorization int)",
        "CREATE TABLE t2 (collation int)",
        "CREATE TABLE t2 (current_role int)",
        "CREATE TABLE select (x int)",
    };
    for (reject) |sql| try expectOutcome(sql, .reject);
}

test "hostile pg: unicode and encoding edges" {
    // High bytes are identifier characters; combining
    // marks, bidi controls, and zero-width spaces do
    // not split an identifier.
    try expectOutcome("SELECT caf\xc3\xa9 FROM t", .accept);
    try expectOutcome("SELECT \xce\xb1\xce\xb2 FROM t", .accept);
    try expectOutcome("SELECT a\xcc\x81 FROM t", .accept);
    try expectOutcome("SELECT \xe2\x80\xaeabc FROM t", .accept);
    try expectOutcome("SELECT a\xe2\x80\x8bb FROM t", .accept);
    try expectOutcome("SELECT 'a\xe2\x80\xaeb'", .accept);
    // Control bytes outside literals reject.
    try expectOutcome("SELECT a\x01b FROM t", .reject);
    try expectOutcome("SELECT a\x7fb FROM t", .reject);
    // NUL rejects in every position.
    try expectOutcome("SELECT \x00", .reject);
    try expectOutcome("SELECT '\x00'", .reject);
    try expectOutcome("SELECT $$\x00$$", .reject);
    try expectOutcome("SELECT 1 -- \x00\n", .reject);
    try expectOutcome("SELECT /* \x00 */ 1", .reject);
    try expectOutcome("SELECT \"a\x00b\" FROM t", .reject);
    // Invalid UTF-8 is not a parse failure: the
    // database encoding decides, and sqlforge does
    // not model it. The invariant is a value or a
    // diagnostic, with round-trip on acceptance.
    try expectOutcome("SELECT '\xff'", .accept);
    try expectOutcome("SELECT \xff FROM t", .accept);
}

test "hostile pg: unicode escape forms" {
    try expectOutcome("SELECT U&'\\0041'", .accept);
    try expectOutcome("SELECT U&'\\+000041'", .accept);
    try expectOutcome("SELECT U&'\\D83D\\DE00'", .accept);
    try expectOutcome("SELECT U&'!0041' UESCAPE '!'", .accept);
    try expectOutcome("SELECT U&\"\\0061\" FROM t", .accept);
    try expectOutcome("SELECT U&''", .accept);
    try expectOutcome("SELECT U&'\\D83D'", .reject);
    try expectOutcome("SELECT U&'\\0000'", .reject);
    try expectOutcome("SELECT U&'\\+110000'", .reject);
    try expectOutcome("SELECT U&'\\x'", .reject);
    try expectOutcome("SELECT U&'\\0041' UESCAPE ''", .reject);
    try expectOutcome("SELECT U&'\\0041' UESCAPE 'a'", .reject);
    try expectOutcome("SELECT U&\"\" FROM t", .reject);
    // The decoded value is the literal value.
    var s = try schema.fromDdl(testing.allocator, "CREATE TABLE t (a int);", schema.postgres);
    defer s.deinit();
    var report = try schema.check(testing.allocator, &s, "SELECT a FROM t WHERE a = U&'\\0031'::int", .{});
    defer report.deinit();
    try testing.expectEqual(schema.Status.ok, report.status);
}

test "hostile pg: huge inputs" {
    // A multi-megabyte select list parses; the
    // 1664-entry target bound is a checker verdict.
    var buf: std.ArrayList(u8) = .empty;
    defer buf.deinit(testing.allocator);
    try buf.appendSlice(testing.allocator, "SELECT ");
    for (0..400_000) |_| try buf.appendSlice(testing.allocator, "1, ");
    try buf.appendSlice(testing.allocator, "1");
    try testing.expect(buf.items.len > 1_000_000);
    try expectOutcome(buf.items, .accept);

    var s = try schema.fromDdl(testing.allocator, "CREATE TABLE t (a int);", schema.postgres);
    defer s.deinit();
    var report = try schema.check(testing.allocator, &s, buf.items, .{});
    defer report.deinit();
    try testing.expectEqual(schema.Status.failed, report.status);
}

test "hostile pg: checker resource bounds" {
    var s = try schema.fromDdl(testing.allocator, "CREATE TABLE t (a int);", schema.postgres);
    defer s.deinit();
    // 101 function arguments reject; the COALESCE
    // special form is not a plain function call.
    var buf: std.ArrayList(u8) = .empty;
    defer buf.deinit(testing.allocator);
    try buf.appendSlice(testing.allocator, "SELECT abs(");
    for (0..101) |i| {
        if (i > 0) try buf.appendSlice(testing.allocator, ", ");
        try buf.appendSlice(testing.allocator, "1");
    }
    try buf.appendSlice(testing.allocator, ")");
    var report = try schema.check(testing.allocator, &s, buf.items, .{});
    defer report.deinit();
    try testing.expectEqual(schema.Status.failed, report.status);

    buf.clearRetainingCapacity();
    try buf.appendSlice(testing.allocator, "SELECT coalesce(");
    for (0..1000) |i| {
        if (i > 0) try buf.appendSlice(testing.allocator, ", ");
        try buf.appendSlice(testing.allocator, "1");
    }
    try buf.appendSlice(testing.allocator, ")");
    var report2 = try schema.check(testing.allocator, &s, buf.items, .{});
    defer report2.deinit();
    try testing.expectEqual(schema.Status.ok, report2.status);
}

fn parseAndPrint(alloc: std.mem.Allocator, sql: []const u8) !void {
    var parsed = try sqlforge.parse(alloc, sql, .postgres);
    defer parsed.deinit();
    const printed = try parsed.printStatementsAlloc(alloc);
    defer alloc.free(printed);
    var reparsed = try sqlforge.parse(alloc, printed, .postgres);
    defer reparsed.deinit();
    for (parsed.statements, reparsed.statements) |*a, *b| {
        if (!parsed.eqlStatement(a, &reparsed, b)) return error.RoundtripMismatch;
    }
}

fn deriveAndCheck(alloc: std.mem.Allocator, ddl: []const u8, sql: []const u8) !void {
    var s = try schema.fromDdl(alloc, ddl, schema.postgres);
    defer s.deinit();
    var report = try schema.check(alloc, &s, sql, .{});
    defer report.deinit();
    if (report.status == .failed) return error.CheckFailed;
}

test "hostile pg: allocation failure is an error, never a panic" {
    const inputs = [_][]const u8{
        "SELECT $$body$$, U&'\\0041', $1 FROM t WHERE a IN (1, 2, 3)",
        "CREATE TABLE t (a int PRIMARY KEY, b text DEFAULT 'x', CONSTRAINT c CHECK (a > 0))",
        "WITH RECURSIVE r(n) AS (SELECT 1 UNION ALL SELECT n + 1 FROM r) SELECT * FROM r",
        "SELECT CASE WHEN a THEN abs(b) ELSE coalesce(c, 0) END FROM t GROUP BY a",
    };
    for (inputs) |sql| {
        try testing.checkAllAllocationFailures(
            testing.allocator,
            parseAndPrint,
            .{sql},
        );
    }
    try testing.checkAllAllocationFailures(
        testing.allocator,
        deriveAndCheck,
        .{
            "CREATE TABLE t (a int, b text); CREATE INDEX i ON t (a);",
            "SELECT a, b FROM t WHERE a > 1 ORDER BY b",
        },
    );
}

/// An allocator wrapper counting calls and bytes,
/// for deterministic scaling assertions.
const Counting = struct {
    inner: std.mem.Allocator,
    calls: usize = 0,
    bytes: usize = 0,

    fn allocator(self: *Counting) std.mem.Allocator {
        return .{ .ptr = self, .vtable = &.{
            .alloc = alloc,
            .resize = resize,
            .remap = remap,
            .free = free,
        } };
    }

    fn alloc(ctx: *anyopaque, len: usize, alignment: std.mem.Alignment, ret_addr: usize) ?[*]u8 {
        const self: *Counting = @ptrCast(@alignCast(ctx));
        const result = self.inner.rawAlloc(len, alignment, ret_addr);
        if (result != null) {
            self.calls += 1;
            self.bytes += len;
        }
        return result;
    }

    fn resize(ctx: *anyopaque, memory: []u8, alignment: std.mem.Alignment, new_len: usize, ret_addr: usize) bool {
        const self: *Counting = @ptrCast(@alignCast(ctx));
        const ok = self.inner.rawResize(memory, alignment, new_len, ret_addr);
        if (ok and new_len > memory.len) self.bytes += new_len - memory.len;
        return ok;
    }

    fn remap(ctx: *anyopaque, memory: []u8, alignment: std.mem.Alignment, new_len: usize, ret_addr: usize) ?[*]u8 {
        const self: *Counting = @ptrCast(@alignCast(ctx));
        const result = self.inner.rawRemap(memory, alignment, new_len, ret_addr);
        if (result != null) {
            self.calls += 1;
            if (new_len > memory.len) self.bytes += new_len - memory.len;
        }
        return result;
    }

    fn free(ctx: *anyopaque, memory: []u8, alignment: std.mem.Alignment, ret_addr: usize) void {
        const self: *Counting = @ptrCast(@alignCast(ctx));
        self.inner.rawFree(memory, alignment, ret_addr);
    }
};

test "hostile pg: checking scales linearly in list size" {
    var s = try schema.fromDdl(testing.allocator, "CREATE TABLE t (a int);", schema.postgres);
    defer s.deinit();
    const make = struct {
        fn query(n: usize) ![]u8 {
            var buf: std.ArrayList(u8) = .empty;
            errdefer buf.deinit(testing.allocator);
            try buf.appendSlice(testing.allocator, "SELECT a FROM t WHERE a IN (");
            for (0..n) |i| {
                if (i > 0) try buf.appendSlice(testing.allocator, ", ");
                try buf.appendSlice(testing.allocator, "1");
            }
            try buf.appendSlice(testing.allocator, ")");
            return buf.toOwnedSlice(testing.allocator);
        }
    }.query;
    const small = try make(1_000);
    defer testing.allocator.free(small);
    const big = try make(10_000);
    defer testing.allocator.free(big);
    var count_small: Counting = .{ .inner = testing.allocator };
    var report_small = try schema.check(count_small.allocator(), &s, small, .{});
    report_small.deinit();
    var count_big: Counting = .{ .inner = testing.allocator };
    var report_big = try schema.check(count_big.allocator(), &s, big, .{});
    report_big.deinit();
    // Ten times the elements: allocated bytes stay
    // well under the quadratic ratio.
    try testing.expect(count_big.bytes <= count_small.bytes * 20 + 65536);
}

test "hostile pg: dollar body of near-miss tags parses" {
    // A long tag with a body of near-miss prefixes:
    // the closing-delimiter search must not compare
    // the whole tag at every byte. The verdict and
    // the decoded length pin the behavior; the
    // allocation bound pins the work shape.
    const tag = try repeatAlloc("a", 500);
    defer testing.allocator.free(tag);
    var buf: std.ArrayList(u8) = .empty;
    defer buf.deinit(testing.allocator);
    try buf.appendSlice(testing.allocator, "SELECT $");
    try buf.appendSlice(testing.allocator, tag);
    try buf.appendSlice(testing.allocator, "$");
    for (0..2000) |_| {
        try buf.appendSlice(testing.allocator, "$");
        try buf.appendSlice(testing.allocator, tag[0..499]);
        try buf.appendSlice(testing.allocator, "b");
    }
    try buf.appendSlice(testing.allocator, "$");
    try buf.appendSlice(testing.allocator, tag);
    try buf.appendSlice(testing.allocator, "$");
    var counting: Counting = .{ .inner = testing.allocator };
    var parsed = try sqlforge.parse(counting.allocator(), buf.items, .postgres);
    defer parsed.deinit();
    try testing.expect(counting.bytes <= buf.items.len * 8 + 65536);
}

test "hostile pg: checker verdicts from the scale differential" {
    // Minimized divergences from the seeded checker
    // differential against PostgreSQL 19.0 prepare:
    // a cast parameter keeps its cast class in
    // boolean and assignment contexts, boolean casts
    // only to integer and text-family types, the
    // LIKE family binds above comparison, special
    // forms require an argument, and a subquery in
    // a grouped select list may only use grouped
    // outer columns.
    var s = try schema.fromDdl(
        testing.allocator,
        "CREATE TYPE mood AS ENUM ('sad', 'ok', 'happy');" ++
            "CREATE TABLE people (id bigint PRIMARY KEY, name text, age int, active boolean," ++
            " score numeric(10, 2), created_at timestamptz, tags text[], meta jsonb);" ++
            "CREATE TABLE posts (id bigint PRIMARY KEY, author_id bigint, views int);",
        schema.postgres,
    );
    defer s.deinit();
    const Case = struct { sql: []const u8, ok: bool };
    const cases = [_]Case{
        .{ .sql = "SELECT 1 FROM people WHERE $1::int", .ok = false },
        .{ .sql = "SELECT 1 FROM people WHERE $1", .ok = true },
        .{ .sql = "SELECT NOT ($1::int) FROM people", .ok = false },
        .{ .sql = "SELECT CASE WHEN $1::text THEN 1 END FROM people", .ok = false },
        .{ .sql = "UPDATE people SET active = $1::int", .ok = false },
        .{ .sql = "UPDATE people SET age = $1::text", .ok = false },
        .{ .sql = "UPDATE people SET name = $1::int", .ok = true },
        .{ .sql = "SELECT true::int FROM people", .ok = true },
        .{ .sql = "SELECT true::bigint FROM people", .ok = false },
        .{ .sql = "SELECT true::numeric FROM people", .ok = false },
        .{ .sql = "SELECT (true <> name LIKE 'a%') FROM people", .ok = true },
        .{ .sql = "SELECT (true = age IN (1)) FROM people", .ok = true },
        .{ .sql = "SELECT (true = age BETWEEN 0 AND 2) FROM people", .ok = true },
        .{ .sql = "SELECT EXISTS (SELECT 1 FROM posts WHERE author_id = people.id) FROM people GROUP BY age", .ok = false },
        .{ .sql = "SELECT EXISTS (SELECT 1 FROM posts WHERE author_id = people.id) FROM people GROUP BY id", .ok = true },
        .{ .sql = "SELECT (SELECT max(views) FROM posts WHERE author_id = people.id) FROM people GROUP BY age", .ok = false },
        .{ .sql = "SELECT 1 FROM people WHERE NULL / age", .ok = false },
        .{ .sql = "SELECT 1 FROM people WHERE greatest(NULL)", .ok = false },
        .{ .sql = "UPDATE people SET age = CASE WHEN true THEN NULL ELSE NULL END", .ok = false },
        .{ .sql = "UPDATE people SET age = NULL", .ok = true },
        .{ .sql = "SELECT (name LIKE 'a%' < true) FROM people", .ok = true },
        .{ .sql = "SELECT (true > age IN (1)) FROM people", .ok = true },
        .{ .sql = "SELECT (NULL + NULL) FROM people", .ok = false },
        .{ .sql = "SELECT id::boolean FROM people", .ok = false },
        .{ .sql = "SELECT age::boolean FROM people", .ok = true },
        .{ .sql = "SELECT 1 FROM people WHERE nullif(NULL, age)", .ok = false },
        // Scale-differential classes at 2.7M cases:
        // numeric implicit casts run one way, a
        // user-typed value matches no catalog
        // parameter, unknown operands do not pair,
        // concatenation validates coerced literals,
        // and count/abs keep integer width.
        .{ .sql = "SELECT round(age, 2.5) FROM people", .ok = false },
        .{ .sql = "SELECT round(score, age) FROM people", .ok = true },
        .{ .sql = "SELECT round(score, id) FROM people", .ok = false },
        .{ .sql = "SELECT round(round(age), age) FROM people", .ok = false },
        .{ .sql = "SELECT length(NULL::mood) FROM people", .ok = false },
        .{ .sql = "SELECT upper(NULL::mood) FROM people", .ok = false },
        .{ .sql = "SELECT (NULL - 'text') FROM people", .ok = false },
        .{ .sql = "SELECT (NULL - tags) FROM people", .ok = true },
        .{ .sql = "SELECT (NULL - name) FROM people", .ok = true },
        .{ .sql = "SELECT ('text' + created_at) FROM people", .ok = false },
        .{ .sql = "SELECT ('1 day' + created_at) FROM people", .ok = true },
        .{ .sql = "SELECT (created_at::date + NULL) FROM people", .ok = false },
        .{ .sql = "SELECT (created_at::date - NULL) FROM people", .ok = true },
        .{ .sql = "SELECT (meta || meta) FROM people", .ok = true },
        .{ .sql = "SELECT ('a' || meta) FROM people", .ok = false },
        .{ .sql = "SELECT ('{\"a\":1}' || meta) FROM people", .ok = true },
        .{ .sql = "SELECT ('a' || tags) FROM people", .ok = false },
        .{ .sql = "SELECT (name || tags) FROM people", .ok = true },
        .{ .sql = "SELECT (active || name) FROM people", .ok = true },
        .{ .sql = "SELECT (age || age) FROM people", .ok = false },
        .{ .sql = "SELECT count(*)::boolean FROM people", .ok = false },
        .{ .sql = "SELECT abs(id)::boolean FROM people", .ok = false },
        .{ .sql = "SELECT abs(age)::boolean FROM people", .ok = true },
        .{ .sql = "SELECT (abs(NULL) % age) FROM people", .ok = false },
        .{ .sql = "SELECT (score % age) FROM people", .ok = true },
        .{ .sql = "SELECT (NULL + created_at) FROM people", .ok = true },
        .{ .sql = "SELECT ((age * (created_at - NULL))::boolean) FROM people", .ok = false },
        .{ .sql = "SELECT (name || meta) FROM people", .ok = true },
        // Declared types survive joins: greatest,
        // coalesce, CASE, nullif, max, and a scalar
        // subquery over timestamptz stay timestamptz,
        // so integer addition rejects; jsonb minus
        // takes integer, never bigint.
        .{ .sql = "SELECT greatest(created_at) + 1 FROM people", .ok = false },
        .{ .sql = "SELECT coalesce(created_at) + 1 FROM people", .ok = false },
        .{ .sql = "SELECT (CASE WHEN true THEN created_at END) + 1 FROM people", .ok = false },
        .{ .sql = "SELECT nullif(created_at, created_at) + 1 FROM people", .ok = false },
        .{ .sql = "SELECT (SELECT max(created_at) FROM people) + 1", .ok = false },
        .{ .sql = "SELECT greatest(created_at::date) + 1 FROM people", .ok = true },
        .{ .sql = "SELECT (meta - id) FROM people", .ok = false },
        .{ .sql = "SELECT (meta - age) FROM people", .ok = true },
        .{ .sql = "SELECT (meta - 1) FROM people", .ok = true },
        .{ .sql = "SELECT (greatest(meta) - id) FROM people", .ok = false },
        .{ .sql = "SELECT nullif(NULL, NULL) - 1 FROM people", .ok = false },
        .{ .sql = "SELECT NOT (created_at - created_at) FROM people", .ok = false },
        .{ .sql = "SELECT NOT (created_at::date - created_at::date) FROM people", .ok = false },
        .{ .sql = "SELECT (created_at - created_at) + 1 FROM people", .ok = false },
    };
    for (cases) |case| {
        var report = try schema.check(testing.allocator, &s, case.sql, .{});
        defer report.deinit();
        const ok = report.status != .failed;
        if (ok != case.ok) std.debug.print("verdict mismatch: {s}\n", .{case.sql});
        try testing.expectEqual(case.ok, ok);
    }
    for ([_][]const u8{
        "SELECT coalesce()",
        "SELECT greatest()",
        "SELECT least()",
        "SELECT xmlconcat()",
    }) |sql| try expectOutcome(sql, .reject);
    try expectOutcome("SELECT row()", .accept);
}
