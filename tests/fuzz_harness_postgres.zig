//! PostgreSQL libFuzzer harness: parse, print,
//! reparse, require structural equality and stable
//! printed text, serialize the sqlforge.json schema
//! v1 document, and run the schema checker. A
//! round-trip, serialization, or checker-span failure
//! panics, which libFuzzer reports as a crash with
//! the reproducing input. Built as a static library
//! by the fuzz-harness-postgres build step and linked
//! with clang's fuzzer runtime; see docs/testing.md.
//! Seed files live in tests/fuzz_seeds_postgres/,
//! harvested from the PostgreSQL corpora by
//! tools/harvest_postgres_fuzz_seeds.py.

const std = @import("std");
const sqlforge = @import("sqlforge");

/// One arena reused across iterations, reset with
/// retained capacity after each input (same rationale
/// as tests/fuzz_harness.zig: per-iteration arena
/// churn grows RSS without bound under ASan).
var arena_state: ?std.heap.ArenaAllocator = null;
var schema_state: ?sqlforge.schema.Schema = null;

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

export fn LLVMFuzzerTestOneInput(data: [*]const u8, size: usize) c_int {
    const input = data[0..size];
    if (arena_state == null) {
        arena_state = std.heap.ArenaAllocator.init(std.heap.page_allocator);
    }
    var arena = &arena_state.?;
    defer _ = arena.reset(.retain_capacity);
    const allocator = arena.allocator();
    if (schema_state == null) {
        schema_state = sqlforge.schema.fromDdl(
            std.heap.page_allocator,
            checker_ddl,
            sqlforge.schema.postgres,
        ) catch @panic("checker schema derivation failed");
    }
    const schema = &schema_state.?;
    var diag: sqlforge.Diagnostic = undefined;
    var parsed = sqlforge.parseWithDiagnostic(allocator, input, .postgres, &diag) catch |err| switch (err) {
        error.OutOfMemory => return 0,
        error.ParseError, error.NotImplemented => {
            if (diag.span.start > input.len or diag.span.start + diag.span.len > input.len) {
                @panic("diagnostic span out of bounds");
            }
            const model = sqlforge.json.diagnosticFrom(allocator, input, diag) catch return 0;
            var out: std.Io.Writer.Allocating = .init(allocator);
            sqlforge.json.writeFailure(&out.writer, .{
                .dialect = .postgres,
                .diagnostic = model,
            }) catch return 0;
            expectValidJson(allocator, out.writer.buffered());
            return 0;
        },
    };
    defer parsed.deinit();
    const printed = parsed.printStatementsAlloc(allocator) catch return 0;
    var reparsed = sqlforge.parse(allocator, printed, .postgres) catch {
        @panic("round-trip reparse failed");
    };
    defer reparsed.deinit();
    if (parsed.statements.len != reparsed.statements.len) {
        @panic("round-trip statement count mismatch");
    }
    for (parsed.statements, reparsed.statements) |*a, *b| {
        if (!parsed.eqlStatement(a, &reparsed, b)) {
            @panic("round-trip AST mismatch");
        }
    }
    const reprinted = reparsed.printStatementsAlloc(allocator) catch return 0;
    if (!std.mem.eql(u8, printed, reprinted)) {
        @panic("printed text unstable");
    }
    const printed_comments = parsed.printStatementsAllocWithComments(allocator) catch return 0;
    var reparsed_comments = sqlforge.parse(allocator, printed_comments, .postgres) catch {
        @panic("comment round-trip reparse failed");
    };
    defer reparsed_comments.deinit();
    if (parsed.statements.len != reparsed_comments.statements.len) {
        @panic("comment round-trip statement count mismatch");
    }
    for (parsed.statements, reparsed_comments.statements) |*a, *b| {
        if (!parsed.eqlStatement(a, &reparsed_comments, b)) {
            @panic("comment round-trip AST mismatch");
        }
    }
    if (parsed.comments.len != reparsed_comments.comments.len) {
        @panic("comment round-trip comment count mismatch");
    }
    const doc = sqlforge.json.buildDocument(
        allocator,
        .postgres,
        &parsed.interner,
        parsed.statements,
    ) catch return 0;
    var json_out: std.Io.Writer.Allocating = .init(allocator);
    sqlforge.json.writeDocument(&json_out.writer, doc) catch return 0;
    expectValidJson(allocator, json_out.writer.buffered());
    if (parsed.statements.len > 0) {
        var one: std.Io.Writer.Allocating = .init(allocator);
        parsed.printStatement(&one.writer, &parsed.statements[0]) catch return 0;
        const sql = one.writer.buffered();
        var report = sqlforge.schema.check(allocator, schema, sql, .{}) catch |err| switch (err) {
            error.OutOfMemory => return 0,
            error.NotImplemented => @panic("checker returned NotImplemented"),
        };
        defer report.deinit();
        for (report.diagnostics) |d| {
            if (d.span.start > sql.len or d.span.start + d.span.len > sql.len) {
                @panic("checker diagnostic span out of bounds");
            }
        }
        for (report.unchecked) |u| {
            if (u.span.start > sql.len or u.span.start + u.span.len > sql.len) {
                @panic("checker unchecked span out of bounds");
            }
        }
    }
    return 0;
}

fn expectValidJson(allocator: std.mem.Allocator, text: []const u8) void {
    const parsed = std.json.parseFromSlice(std.json.Value, allocator, text, .{}) catch {
        @panic("json document invalid");
    };
    defer parsed.deinit();
    if (parsed.value != .object) @panic("json document not an object");
    const version = parsed.value.object.get("version") orelse
        @panic("json document missing version");
    if (version != .integer or version.integer != sqlforge.json.schema_version) {
        @panic("json document version mismatch");
    }
}
