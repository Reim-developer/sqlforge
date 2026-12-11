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
const lexer = @import("lex");
const parser_mod = @import("parser");
const parse_dialect = @import("dialect");
const printer = @import("printer");
const interner_mod = @import("interner");
const model = @import("model.zig");
const dialect_mod = @import("dialect.zig");
const check_mod = @import("check.zig");
const derive_mod = @import("derive.zig");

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
            var arena = std.heap.ArenaAllocator.init(allocator);
            errdefer arena.deinit();
            const a = arena.allocator();
            var interner_state = interner_mod.Interner.init(allocator);
            errdefer interner_state.deinit();
            if (copts.dialect.mode == .postgres)
                @compileError("the PostgreSQL schema dialect is not implemented yet");
            const desc = parse_dialect.descForMode(copts.dialect.mode);
            const lexed = try lexer.lexWithOptions(a, sql_text, .{
                .dollar_quoting = desc.dollar_quoting,
                .e_strings = desc.e_strings,
            });
            var p = parser_mod.ParserFor(copts.dialect.mode).init(a, &interner_state, sql_text, lexed);
            const statements = try p.parseStatements();
            return .{ .arena = arena, .interner = interner_state, .statements = statements, .dialect = copts.dialect.mode };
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
        try printer.printStatements(&aw.writer, .{ .interner = &self.interner, .mode = self.dialect }, self.statements);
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
    if (dialect.mode == .postgres)
        @compileError("the PostgreSQL schema dialect is not implemented yet");
    const desc = parse_dialect.descForMode(dialect.mode);
    const lexed = lexer.lexWithOptions(alloc, ddl, .{
        .dollar_quoting = desc.dollar_quoting,
        .e_strings = desc.e_strings,
    }) catch
        @compileError("sqlforge: comptime schema derivation exceeded its memory limit");
    var p = parser_mod.ParserType(interner_mod.ComptimeInterner, desc).init(alloc, &interner_state, ddl, lexed);
    const statements = p.parseStatements() catch |err| switch (err) {
        error.OutOfMemory => @compileError("sqlforge: comptime schema derivation exceeded its memory limit"),
        error.ParseError => {
            const d = p.diag orelse @compileError("sqlforge: DDL parse failed");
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
    return materializeSchema(outcome.tables, outcome.indexes, outcome.triggers, dialect);
}

/// Copy a comptime string into const storage so it can be
/// captured by type declarations and runtime constants.
/// Slices into comptime vars (allocator buffers, typed
/// pools) cannot escape comptime evaluation directly.
fn constStr(comptime s: []const u8) []const u8 {
    const arr: [s.len]u8 = s[0..s.len].*;
    return &arr;
}

fn constTexts(comptime texts: []const []const u8) []const []const u8 {
    comptime var out: [texts.len][]const u8 = undefined;
    inline for (texts, 0..) |t, i| out[i] = constStr(t);
    const const_out: [texts.len][]const u8 = out;
    return &const_out;
}

fn materializeSchema(comptime tables: []const model.Table, comptime indexes: []const model.Index, comptime triggers: []const model.Trigger, comptime dialect: Dialect) Schema {
    comptime var out: [tables.len]model.Table = undefined;
    inline for (tables, 0..) |t, i| {
        comptime var cols: [t.columns.len]model.Column = undefined;
        inline for (t.columns, 0..) |c, j| {
            cols[j] = .{
                .name = constStr(c.name),
                .key = constStr(c.key),
                .declared = constStr(c.declared),
                .class = c.class,
                .nullable = c.nullable,
                .primary_key = c.primary_key,
                .generated = c.generated,
                .has_default = c.has_default,
                .hidden = c.hidden,
                .generated_expr = constStr(c.generated_expr),
                .generated_stored = c.generated_stored,
                .collation = constStr(c.collation),
            };
        }
        const const_cols: [t.columns.len]model.Column = cols;
        comptime var uniques: [t.uniques.len][]const []const u8 = undefined;
        inline for (t.uniques, 0..) |set, ui| {
            comptime var keys: [set.len][]const u8 = undefined;
            inline for (set, 0..) |k, ki| keys[ki] = constStr(k);
            const const_keys: [set.len][]const u8 = keys;
            uniques[ui] = &const_keys;
        }
        const const_uniques: [t.uniques.len][]const []const u8 = uniques;
        out[i] = .{
            .name = constStr(t.name),
            .key = constStr(t.key),
            .columns = &const_cols,
            .without_rowid = t.without_rowid,
            .strict = t.strict,
            .is_view = t.is_view,
            .virtual = t.virtual,
            .module = if (t.module) |m| constStr(m) else null,
            .uniques = &const_uniques,
            .unknown_columns = t.unknown_columns,
            .view_error = t.view_error,
            .view_error_diag = t.view_error_diag,
            .temp = t.temp,
            .checks = constTexts(t.checks),
            .view_refs = constTexts(t.view_refs),
            .fk_refs = constTexts(t.fk_refs),
            .read_only = t.read_only,
        };
    }
    const const_tables: [tables.len]model.Table = out;
    comptime var idx_out: [indexes.len]model.Index = undefined;
    inline for (indexes, 0..) |idx, i| {
        comptime var keys: [idx.columns.len][]const u8 = undefined;
        inline for (idx.columns, 0..) |k, ki| keys[ki] = constStr(k);
        const const_keys: [idx.columns.len][]const u8 = keys;
        idx_out[i] = .{
            .name = constStr(idx.name),
            .key = constStr(idx.key),
            .table_key = constStr(idx.table_key),
            .unique = idx.unique,
            .columns = &const_keys,
            .where_text = constStr(idx.where_text),
            .where_key = constStr(idx.where_key),
            .where_unknown = idx.where_unknown,
            .expr_texts = constTexts(idx.expr_texts),
            .expr_keys = constTexts(idx.expr_keys),
            .collates = constTexts(idx.collates),
        };
    }
    const const_indexes: [indexes.len]model.Index = idx_out;
    comptime var trg_out: [triggers.len]model.Trigger = undefined;
    inline for (triggers, 0..) |trg, i| {
        trg_out[i] = .{
            .name = constStr(trg.name),
            .key = constStr(trg.key),
            .table_key = constStr(trg.table_key),
            .instead_of = trg.instead_of,
            .on_insert = trg.on_insert,
            .on_update = trg.on_update,
            .on_delete = trg.on_delete,
        };
    }
    const const_triggers: [triggers.len]model.Trigger = trg_out;
    return .{ .tables = &const_tables, .dialect = dialect, .indexes = &const_indexes, .triggers = &const_triggers, .arena = null };
}

fn materializeOutcome(comptime outcome: Outcome) Outcome {
    comptime var diags: [outcome.diagnostics.len]Diagnostic = undefined;
    inline for (outcome.diagnostics, 0..) |d, i| {
        diags[i] = .{
            .span = d.span,
            .kind = d.kind,
            .name = constStr(d.name),
            .message = constStr(d.message),
        };
    }
    const const_diags: [outcome.diagnostics.len]Diagnostic = diags;
    comptime var unchecked: [outcome.unchecked.len]Unchecked = undefined;
    inline for (outcome.unchecked, 0..) |u, i| {
        unchecked[i] = .{ .span = u.span, .construct = constStr(u.construct) };
    }
    const const_unchecked: [outcome.unchecked.len]Unchecked = unchecked;
    comptime var cols: [outcome.result_columns.len]ResultColumn = undefined;
    inline for (outcome.result_columns, 0..) |c, i| {
        cols[i] = .{ .name = constStr(c.name), .class = c.class, .nullable = c.nullable };
    }
    const const_cols: [outcome.result_columns.len]ResultColumn = cols;
    return .{
        .diagnostics = &const_diags,
        .unchecked = &const_unchecked,
        .result_columns = &const_cols,
        .statement_kind = outcome.statement_kind,
    };
}

fn checkComptime(comptime sql: []const u8, comptime schema_val: Schema, comptime copts: ComptimeOptions) Outcome {
    @setEvalBranchQuota(eval_quota);
    comptime var buf: [bufferSize(sql.len)]u8 align(64) = undefined;
    var bump = mem.ComptimeBump.init(&buf);
    const alloc = bump.allocator();
    var interner_state = interner_mod.ComptimeInterner.init();
    if (copts.dialect.mode == .postgres)
        @compileError("the PostgreSQL schema dialect is not implemented yet");
    const desc = parse_dialect.descForMode(copts.dialect.mode);
    const lexed = lexer.lexWithOptions(alloc, sql, .{
        .dollar_quoting = desc.dollar_quoting,
        .e_strings = desc.e_strings,
    }) catch
        @compileError("sqlforge: comptime query checking exceeded its memory limit");
    var p = parser_mod.ParserType(interner_mod.ComptimeInterner, desc).init(alloc, &interner_state, sql, lexed);
    const statements = p.parseStatements() catch |err| switch (err) {
        error.OutOfMemory => @compileError("sqlforge: comptime query checking exceeded its memory limit"),
        error.ParseError => {
            const d = p.diag orelse @compileError("sqlforge: query parse failed");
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
        schema_val.tables,
        schema_val.indexes,
        schema_val.triggers,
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
