//! Comptime schema derivation and query checking.
//!
//! `comptimeSchema(ddl)` parses and derives a schema at
//! compile time and returns a type carrying it. The type's
//! `check(sql)` parses and validates a query literal at
//! compile time: an invalid query is a compile error naming
//! the offending construct and its position; a valid query
//! yields a checked-query type whose result columns are
//! known at comptime and which can re-parse itself at
//! runtime for execution by the caller's driver.
//!
//! The same validation core serves runtime and comptime
//! (check.zig); only the allocator and interner differ.

const std = @import("std");
const ast = @import("ast");
const span_mod = @import("span");
const mem = @import("mem");
const parse_dialect = @import("dialect");
const printer = @import("printer");
const interner_mod = @import("interner");
const model = @import("model.zig");
const dialect_mod = @import("dialect.zig");
const check_mod = @import("check.zig");
const derive_mod = @import("derive.zig");
const parse_with = @import("parse_with.zig");
const errors = @import("diag");

const Schema = model.Schema;
const Dialect = model.Dialect;
const Options = model.Options;
const ResultColumn = model.ResultColumn;
const StatementKind = model.StatementKind;
const Unchecked = model.Unchecked;
const Diagnostic = model.Diagnostic;

pub const Outcome = check_mod.Outcome;

/// Options for comptime schema derivation and checking.
pub const ComptimeOptions = struct {
    /// The dialect the schema and its queries are checked
    /// under. Defaults to SQLite affinity semantics.
    dialect: Dialect = dialect_mod.sqlite,
    /// Checker options (unknown-function policy).
    options: Options = .{},
    /// When true, a query containing constructs the checker
    /// cannot validate is a compile error instead of a
    /// checked query carrying an `unchecked` list.
    reject_unchecked: bool = false,
};

/// Derive a schema type from a DDL literal under the
/// default (SQLite) dialect.
pub fn comptimeSchema(comptime ddl: []const u8) type {
    return comptimeSchemaWith(ddl, .{});
}

/// Derive a schema type from a DDL literal.
///
/// The returned type exposes:
/// - `schema`: the derived schema value (usable at runtime
///   with the runtime checker as well).
/// - `check(sql)`: validate a query literal; returns a
///   checked-query type, or fails compilation with the
///   diagnostics.
/// - `tryCheck(sql)`: validate without failing compilation,
///   returning the raw `Outcome` (for tests and tooling).
pub fn comptimeSchemaWith(comptime ddl: []const u8, comptime copts: ComptimeOptions) type {
    const derived = comptime deriveComptime(ddl, copts.dialect);
    return struct {
        pub const schema: Schema = derived;
        pub const dialect: Dialect = copts.dialect;

        pub fn check(comptime sql: []const u8) type {
            return CheckedQuery(sql, derived, copts);
        }

        pub fn tryCheck(comptime sql: []const u8) Outcome {
            return comptime checkComptime(sql, derived, copts);
        }
    };
}

/// The checked-query type produced by `check`. Its
/// constants are known at comptime; `parse` re-parses the
/// query at runtime (the comptime AST is not materialized
/// as a runtime value).
fn CheckedQuery(
    comptime sql_text: []const u8,
    comptime schema_val: Schema,
    comptime copts: ComptimeOptions,
) type {
    const outcome = comptime checkComptime(sql_text, schema_val, copts);
    comptime {
        if (outcome.diagnostics.len > 0) {
            @compileError(formatDiagnostics(sql_text, outcome.diagnostics));
        }
        if (copts.reject_unchecked and outcome.unchecked.len > 0) {
            @compileError(formatUnchecked(sql_text, outcome.unchecked));
        }
    }
    return struct {
        /// The checked SQL text.
        pub const sql: []const u8 = sql_text;
        /// Result columns (name, type class, nullability),
        /// known at comptime. Empty for statements without
        /// results.
        pub const result_columns: []const ResultColumn = outcome.result_columns;
        pub const statement_kind: StatementKind = outcome.statement_kind;
        /// Constructs the checker could not validate. Empty
        /// when the query was fully checked.
        pub const unchecked: []const Unchecked = outcome.unchecked;

        /// Re-parse the checked query at runtime for
        /// execution. The parse cannot fail for a checked
        /// query (it succeeded at comptime); only allocation
        /// can fail.
        pub fn parse(allocator: std.mem.Allocator) error{ OutOfMemory, ParseError }!ParsedQuery {
            var diag: errors.Diagnostic = undefined;
            const parsed = try parse_with.parseOwned(allocator, sql_text, copts.dialect.mode, &diag);
            return .{ .arena = parsed.arena, .interner = parsed.interner, .statements = parsed.statements, .dialect = copts.dialect.mode };
        }
    };
}

/// The runtime re-parse of a checked query. Mirrors the
/// shape of the library's `Parsed` handle.
pub const ParsedQuery = struct {
    arena: std.heap.ArenaAllocator,
    interner: interner_mod.Interner,
    statements: []ast.Statement,
    /// The dialect the query was checked and parsed in.
    dialect: parse_dialect.Mode,

    pub fn deinit(self: *ParsedQuery) void {
        self.interner.deinit();
        self.arena.deinit();
    }

    pub fn nameText(self: *const ParsedQuery, name: ast.Name) []const u8 {
        return self.interner.str(name.id);
    }

    pub fn printStatement(self: *const ParsedQuery, writer: *std.Io.Writer, stmt: *const ast.Statement) !void {
        try printer.printStatement(writer, .{ .interner = &self.interner, .mode = self.dialect }, stmt);
    }

    pub fn printStatementsAlloc(self: *const ParsedQuery, allocator: std.mem.Allocator) ![]u8 {
        var aw: std.Io.Writer.Allocating = .init(allocator);
        errdefer aw.deinit();
        // Reserve near the printed size from the
        // statement spans, as in root.zig.
        var total: usize = 256;
        for (self.statements) |*stmt| total += stmt.span.len + 2;
        try aw.ensureTotalCapacity(total);
        printer.printStatements(&aw.writer, .{ .interner = &self.interner, .mode = self.dialect }, self.statements) catch return error.OutOfMemory;
        return try aw.toOwnedSlice();
    }
};

fn bufferSize(input_len: usize) usize {
    return 64 * 1024 + 256 * input_len;
}

const eval_quota = 50_000_000;

fn deriveComptime(comptime ddl: []const u8, comptime dialect: Dialect) Schema {
    @setEvalBranchQuota(eval_quota);
    comptime var buf: [bufferSize(ddl.len)]u8 align(64) = undefined;
    var bump = mem.ComptimeBump.init(&buf);
    const alloc = bump.allocator();
    var interner_state = interner_mod.ComptimeInterner.init();
    const desc = parse_dialect.descForMode(dialect.mode);
    var diag: ?errors.Diagnostic = null;
    const statements = parse_with.parseWith(interner_mod.ComptimeInterner, alloc, &interner_state, ddl, desc, &diag) catch |err| switch (err) {
        error.OutOfMemory => @compileError("sqlforge: comptime schema derivation exceeded its memory limit"),
        error.ParseError => {
            const d = diag orelse @compileError("sqlforge: DDL parse failed");
            const lc = span_mod.lineCol(ddl, d.span.start);
            @compileError(std.fmt.comptimePrint(
                "sqlforge: DDL parse error at {d}:{d} (byte {d})",
                .{ lc.line, lc.col, d.span.start },
            ));
        },
    };
    const outcome = derive_mod.deriveCore(
        interner_mod.ComptimeInterner,
        alloc,
        &interner_state,
        ddl,
        statements,
        dialect,
    ) catch @compileError("sqlforge: comptime schema derivation exceeded its memory limit");
    if (outcome.diagnostics.len > 0) {
        @compileError(formatDiagnostics(ddl, outcome.diagnostics));
    }
    return materializeSchema(outcome.objects, dialect);
}

fn materializeSchema(comptime objects: model.Objects, comptime dialect: Dialect) Schema {
    return .{
        .tables = model.constCopy([]const model.Table, objects.tables),
        .dialect = dialect,
        .indexes = model.constCopy([]const model.Index, objects.indexes),
        .triggers = model.constCopy([]const model.Trigger, objects.triggers),
        .functions = model.constCopy([]const model.UserFunction, objects.functions),
        .sequences = model.constCopy([]const model.Sequence, objects.sequences),
        .types = model.constCopy([]const model.UserType, objects.types),
        .schemas = model.constCopy([]const model.UserSchema, objects.schemas),
        .extensions = model.constCopy([]const model.Extension, objects.extensions),
        .opclasses = model.constCopy([]const model.OperatorClass, objects.opclasses),
        .roles = model.constCopy([]const model.Role, objects.roles),
        .policies = model.constCopy([]const model.Policy, objects.policies),
        .rules = model.constCopy([]const model.Rule, objects.rules),
        .casts = model.constCopy([]const model.Cast, objects.casts),
        .operators = model.constCopy([]const model.Operator, objects.operators),
        .aggregates = model.constCopy([]const model.Aggregate, objects.aggregates),
        .prepared = model.constCopy([]const model.Prepared, objects.prepared),
        .cursors = model.constCopy([]const model.Cursor, objects.cursors),
        .publications = model.constCopy([]const model.Publication, objects.publications),
        .subscriptions = model.constCopy([]const model.Subscription, objects.subscriptions),
        .foreign_data_wrappers = model.constCopy([]const model.ForeignDataWrapper, objects.foreign_data_wrappers),
        .foreign_servers = model.constCopy([]const model.ForeignServer, objects.foreign_servers),
        .user_mappings = model.constCopy([]const model.UserMapping, objects.user_mappings),
        .access_methods = model.constCopy([]const model.AccessMethod, objects.access_methods),
        .languages = model.constCopy([]const model.Language, objects.languages),
        .tablespaces = model.constCopy([]const model.Tablespace, objects.tablespaces),
        .collations = model.constCopy([]const model.Collation, objects.collations),
        .conversions = model.constCopy([]const model.Conversion, objects.conversions),
        .databases = model.constCopy([]const model.Database, objects.databases),
        .event_triggers = model.constCopy([]const model.EventTrigger, objects.event_triggers),
        .statistics = model.constCopy([]const model.Statistics, objects.statistics),
        .text_search = model.constCopy([]const model.TextSearchObject, objects.text_search),
        .transforms = model.constCopy([]const model.Transform, objects.transforms),
        .arena = null,
    };
}

fn materializeOutcome(comptime outcome: Outcome) Outcome {
    return model.constCopy(Outcome, outcome);
}

fn checkComptime(comptime sql: []const u8, comptime schema_val: Schema, comptime copts: ComptimeOptions) Outcome {
    @setEvalBranchQuota(eval_quota);
    comptime var buf: [bufferSize(sql.len)]u8 align(64) = undefined;
    var bump = mem.ComptimeBump.init(&buf);
    const alloc = bump.allocator();
    var interner_state = interner_mod.ComptimeInterner.init();
    const desc = parse_dialect.descForMode(copts.dialect.mode);
    var diag: ?errors.Diagnostic = null;
    const statements = parse_with.parseWith(interner_mod.ComptimeInterner, alloc, &interner_state, sql, desc, &diag) catch |err| switch (err) {
        error.OutOfMemory => @compileError("sqlforge: comptime query checking exceeded its memory limit"),
        error.ParseError => {
            const d = diag orelse @compileError("sqlforge: query parse failed");
            const lc = span_mod.lineCol(sql, d.span.start);
            const message = std.fmt.comptimePrint("parse error at {d}:{d}: {s}", .{ lc.line, lc.col, check_mod.parseDiagText(d) });
            return .{
                .diagnostics = &.{.{ .span = d.span, .kind = .parse_error, .message = message }},
                .statement_kind = .other,
            };
        },
    };
    if (statements.len != 1) {
        return .{
            .diagnostics = &.{.{
                .span = .{ .start = 0, .len = 0 },
                .kind = .parse_error,
                .message = "expected exactly one statement",
            }},
            .statement_kind = .other,
        };
    }
    const outcome = check_mod.runCheck(
        interner_mod.ComptimeInterner,
        alloc,
        schema_val.dialect,
        schema_val.objects(),
        &interner_state,
        sql,
        &statements[0],
        copts.options,
    ) catch @compileError("sqlforge: comptime query checking exceeded its memory limit");
    return materializeOutcome(outcome);
}

fn formatDiagnostics(comptime source: []const u8, comptime diags: []const Diagnostic) []const u8 {
    comptime var msg: []const u8 = "sqlforge: schema check failed";
    for (diags) |d| {
        const lc = span_mod.lineCol(source, d.span.start);
        msg = msg ++ std.fmt.comptimePrint("\n  {d}:{d}: {s}", .{ lc.line, lc.col, d.message });
        if (d.name.len > 0) {
            msg = msg ++ std.fmt.comptimePrint(" [{s}]", .{d.name});
        }
    }
    return msg;
}

fn formatUnchecked(comptime source: []const u8, comptime unchecked: []const Unchecked) []const u8 {
    comptime var msg: []const u8 = "sqlforge: query contains unchecked constructs (reject_unchecked)";
    for (unchecked) |u| {
        const lc = span_mod.lineCol(source, u.span.start);
        msg = msg ++ std.fmt.comptimePrint("\n  {d}:{d}: unchecked: {s}", .{ lc.line, lc.col, u.construct });
    }
    return msg;
}

test "comptime outcome preserves result collation" {
    const S = comptimeSchema("CREATE TABLE t (a TEXT COLLATE NOCASE)");
    const outcome = S.tryCheck("SELECT a COLLATE NOCASE FROM t");
    try std.testing.expectEqual(@as(usize, 0), outcome.diagnostics.len);
    try std.testing.expectEqual(@as(usize, 1), outcome.result_columns.len);
    const collation = outcome.result_columns[0].collation orelse return error.MissingCollation;
    try std.testing.expectEqualStrings("NOCASE", collation);
    try std.testing.expect(outcome.result_columns[0].collation_span.len > 0);
    const Q = S.check("SELECT a COLLATE NOCASE FROM t");
    try std.testing.expectEqualStrings("NOCASE", Q.result_columns[0].collation.?);
}
