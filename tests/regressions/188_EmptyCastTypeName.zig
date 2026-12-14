//! Regression 188: empty CAST type name accepted in
//! PostgreSQL mode and panicked the checker.
//!
//! Bug: CAST(x AS) with an empty type name is a
//! SQLite form; the parser accepted it in both
//! dialects. In PostgreSQL mode the checker then
//! indexed ty.names[ty.names.len - 1] on the empty
//! name list, underflowing to a garbage name and
//! panicking inside the catalog lookup. Found by
//! the PostgreSQL mutation fuzzer exercising the
//! schema checker (postgres seed 0x7067, shard 0,
//! index 2810).
//! Failing behavior: parse accepted CAST(1 AS) in
//! PostgreSQL mode; check() panicked.
//! Fix: the CAST parser requires a type name in
//! PostgreSQL mode, and typeNameInfo guards empty
//! and short anchored name lists before indexing.
//! Same-class sweep: the other optional type-name
//! sites already guard the empty case (column
//! definitions store null, typed literals restore
//! and decline).

const std = @import("std");
const sqlforge = @import("sqlforge");
const schema = sqlforge.schema;
const testing = std.testing;

test "postgres rejects empty cast type name" {
    var diag: sqlforge.Diagnostic = undefined;
    try testing.expectError(
        error.ParseError,
        sqlforge.parseWithDiagnostic(
            testing.allocator,
            "SELECT CAST(1 AS)",
            .postgres,
            &diag,
        ),
    );
    var parsed = try sqlforge.parse(
        testing.allocator,
        "SELECT CAST(1 AS INT)",
        .postgres,
    );
    defer parsed.deinit();
}

test "sqlite empty cast type checks without panicking" {
    var parsed = try sqlforge.parse(
        testing.allocator,
        "SELECT CAST(1 AS)",
        .sqlite,
    );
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

    var s = try schema.fromDdl(
        testing.allocator,
        "CREATE TABLE t (a INT);",
        schema.sqlite,
    );
    defer s.deinit();
    var report = try schema.check(
        testing.allocator,
        &s,
        "SELECT CAST(a AS) FROM t",
        .{},
    );
    defer report.deinit();
    try testing.expect(report.status != .failed);
}

test "postgres cast checks without panicking" {
    var s = try schema.fromDdl(
        testing.allocator,
        "CREATE TABLE t (a INT);",
        schema.postgres,
    );
    defer s.deinit();
    var report = try schema.check(
        testing.allocator,
        &s,
        "SELECT CAST(a AS TEXT) FROM t",
        .{},
    );
    defer report.deinit();
    try testing.expect(report.status != .failed);
}
