// Regression 051: a table of only generated columns
// passed schema derivation.
//
// Bug: deriveCreateTable did not require a stored
// column.
// Failing behavior: deriving "CREATE TABLE g (a INT
// GENERATED ALWAYS AS (1) STORED)" succeeded; SQLite
// rejects it with "must have at least one
// non-generated column". Found by the SQLite
// statement-form audit.
// Fix: derivation fails with constraint_violation when
// every column is generated.

const std = @import("std");
const sqlforge = @import("sqlforge");
const schema = sqlforge.schema;
const testing = std.testing;

test "regression 051: generated-only table fails derivation" {
    var report: schema.Report = undefined;
    try testing.expectError(error.DeriveFailed, schema.fromDdlWithDiagnostic(
        testing.allocator,
        "CREATE TABLE g (a INT GENERATED ALWAYS AS (1) STORED)",
        schema.sqlite,
        &report,
    ));
    defer report.deinit();
    try testing.expect(report.diagnostics.len > 0);
    try testing.expectEqual(
        schema.DiagnosticKind.constraint_violation,
        report.diagnostics[0].kind,
    );
}

test "regression 051: mixed generated table derives" {
    var derived = try schema.fromDdl(
        testing.allocator,
        "CREATE TABLE g (a INT, b INT GENERATED ALWAYS AS (a + 1) STORED)",
        schema.sqlite,
    );
    defer derived.deinit();
    try testing.expectEqual(@as(usize, 1), derived.tables.len);
}
