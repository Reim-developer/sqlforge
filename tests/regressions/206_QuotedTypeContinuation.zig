//! Regression 206: a quoted word continued a
//! PostgreSQL type name across a space, so
//! ADD COLUMN b int GENERATED "with" printed as
//! int.GENERATED with and did not re-parse. Found
//! by the PostgreSQL mutation rerun after the
//! master merge (seed 0x5eed, shard 2, index
//! 4600618). PostgreSQL admits a quoted type word
//! only as the first word or after a dot; SQLite
//! type names are name sequences.

const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

fn roundTrip(sql: []const u8, dialect: sqlforge.Dialect) !void {
    var parsed = try sqlforge.parse(testing.allocator, sql, dialect);
    defer parsed.deinit();
    const printed = try parsed.printStatementsAlloc(testing.allocator);
    defer testing.allocator.free(printed);
    var reparsed = try sqlforge.parse(testing.allocator, printed, dialect);
    defer reparsed.deinit();
    try testing.expect(parsed.eqlStatement(
        &parsed.statements[0],
        &reparsed,
        &reparsed.statements[0],
    ));
    const reprinted = try reparsed.printStatementsAlloc(testing.allocator);
    defer testing.allocator.free(reprinted);
    try testing.expectEqualStrings(printed, reprinted);
}

fn rejects(sql: []const u8, dialect: sqlforge.Dialect) !void {
    var diag: sqlforge.Diagnostic = undefined;
    try testing.expectError(
        error.ParseError,
        sqlforge.parseWithDiagnostic(
            testing.allocator,
            sql,
            dialect,
            &diag,
        ),
    );
}

test "quoted type continuation rejects in postgres" {
    try rejects(
        "ALTER TABLE itest7d ADD COLUMN b int GENERATED \"with\"",
        .postgres,
    );
    try rejects("CREATE TABLE t (b int \"with\")", .postgres);
    try rejects("CREATE TABLE t (b int \"foo\")", .postgres);
    try rejects("SELECT CAST(x AS int \"foo\")", .postgres);
}

test "quoted type words round-trip where admitted" {
    try roundTrip("CREATE TABLE t (b pg_catalog.\"int4\")", .postgres);
    try roundTrip("CREATE TABLE t (b \"pg_catalog\".int4)", .postgres);
    try roundTrip("CREATE TABLE t (b \"with\")", .postgres);
    try roundTrip("CREATE TABLE t (b int \"foo\")", .sqlite);
}
