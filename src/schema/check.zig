//! Schema checker: validates a parsed statement against a
//! schema and reports structured diagnostics.
//!
//! One validation core serves the runtime API and the
//! comptime layer: it allocates only through the caller's
//! allocator (an arena at runtime, a bump allocator plus
//! typed pools at comptime) and resolves names through the
//! parse's interner, whichever interner implementation
//! produced the AST.
//!
//! Dialect behavior comes from the schema's `Dialect` value
//! (see dialect.zig); this file contains no per-dialect
//! branches beyond reading that struct.
//!
//! Honesty rule: a construct outside the checker's coverage
//! is reported in `Report.unchecked`, never silently passed.

const std = @import("std");
const ast = @import("ast");
const span_mod = @import("span");
const errors = @import("diag");
const mem = @import("mem");
const lexer = @import("lex");
const parser_mod = @import("parser");
const parse_dialect = @import("dialect");
const interner_mod = @import("interner");
const model = @import("model.zig");
const dialect_mod = @import("dialect.zig");
const expr_mod = @import("expr.zig");
const query_mod = @import("query.zig");
const dml_mod = @import("dml.zig");
const ddl_mod = @import("ddl.zig");
const builtins_mod = @import("builtins.zig");

const Span = span_mod.Span;
const SmallVector = mem.SmallVector;
const TypeClass = model.TypeClass;
const Dialect = model.Dialect;
const Schema = model.Schema;
const Table = model.Table;
const Column = model.Column;
const Diagnostic = model.Diagnostic;
const DiagnosticKind = model.DiagnosticKind;
const Unchecked = model.Unchecked;
const ResultColumn = model.ResultColumn;
const Report = model.Report;
const Options = model.Options;

const Expr = ast.Expr;
const Statement = ast.Statement;
const Query = ast.Query;
const Name = ast.Name;
const QualifiedName = ast.QualifiedName;

/// The raw outcome of a check, before arena ownership is
/// attached. Slices are allocated with the allocator given
/// to the core; at comptime they point at comptime storage.
pub const Outcome = struct {
    diagnostics: []const Diagnostic = &.{},
    unchecked: []const Unchecked = &.{},
    result_columns: []const ResultColumn = &.{},
    statement_kind: model.StatementKind = .other,

    pub fn status(self: Outcome) model.Status {
        if (self.diagnostics.len > 0) return .failed;
        if (self.unchecked.len > 0) return .ok_with_unchecked;
        return .ok;
    }
};

/// Check one SQL statement (parsed from `sql`) against
/// `schema`. Parse failures become a single `parse_error`
/// diagnostic. The report owns an arena; call `deinit`.
pub fn check(
    alloc: std.mem.Allocator,
    schema: *const Schema,
    sql: []const u8,
    options: Options,
) CheckError!Report {
    // The PostgreSQL schema dialect is reserved but
    // not implemented.
    if (schema.dialect.mode == .postgres) return error.NotImplemented;
    const arena = try alloc.create(std.heap.ArenaAllocator);
    errdefer alloc.destroy(arena);
    arena.* = std.heap.ArenaAllocator.init(alloc);
    errdefer arena.deinit();
    const a = arena.allocator();

    var parse_diag: errors.Diagnostic = undefined;
    var parsed = parseOne(a, sql, schema.dialect.mode, &parse_diag) catch |err| switch (err) {
        error.OutOfMemory => return error.OutOfMemory,
        error.ParseError => {
            const lc = span_mod.lineCol(sql, parse_diag.span.start);
            const message = try std.fmt.allocPrint(a, "parse error at {d}:{d}: {s}", .{
                lc.line, lc.col, parseDiagText(parse_diag),
            });
            var diags: SmallVector(Diagnostic, 1) = .{};
            try diags.append(a, .{
                .span = parse_diag.span,
                .kind = .parse_error,
                .message = message,
            });
            return .{
                .status = .failed,
                .diagnostics = try mem.finishSlice(a, Diagnostic, diags.constItems()),
                .unchecked = &.{},
                .result_columns = &.{},
                .statement_kind = .other,
                .arena = arena,
            };
        },
    };
    defer parsed.deinit();
    const outcome = try runCheck(
        interner_mod.Interner,
        a,
        schema.dialect,
        schema.tables,
        schema.indexes,
        schema.triggers,
        &parsed.interner,
        sql,
        &parsed.statements[0],
        options,
    );
    return .{
        .status = outcome.status(),
        .diagnostics = @constCast(outcome.diagnostics),
        .unchecked = @constCast(outcome.unchecked),
        .result_columns = @constCast(outcome.result_columns),
        .statement_kind = outcome.statement_kind,
        .arena = arena,
    };
}

/// Check an already-parsed statement against `schema`. The
/// statement's names resolve through `interner`, and spans
/// index into `source`. The report owns an arena; call
/// `deinit`.
pub fn checkStatement(
    alloc: std.mem.Allocator,
    schema: *const Schema,
    interner: *const interner_mod.Interner,
    source: []const u8,
    stmt: *const Statement,
    options: Options,
) CheckError!Report {
    if (schema.dialect.mode == .postgres) return error.NotImplemented;
    const arena = try alloc.create(std.heap.ArenaAllocator);
    errdefer alloc.destroy(arena);
    arena.* = std.heap.ArenaAllocator.init(alloc);
    errdefer arena.deinit();
    const outcome = try runCheck(
        interner_mod.Interner,
        arena.allocator(),
        schema.dialect,
        schema.tables,
        schema.indexes,
        schema.triggers,
        interner,
        source,
        stmt,
        options,
    );
    return .{
        .status = outcome.status(),
        .diagnostics = @constCast(outcome.diagnostics),
        .unchecked = @constCast(outcome.unchecked),
        .result_columns = @constCast(outcome.result_columns),
        .statement_kind = outcome.statement_kind,
        .arena = arena,
    };
}

/// The shared validation core. Generic over the interner
/// implementation so the comptime layer can run it over
/// `ComptimeInterner` with a bump allocator.
pub fn runCheck(
    comptime InternerT: type,
    alloc: std.mem.Allocator,
    dialect: Dialect,
    tables: []const Table,
    indexes: []const model.Index,
    triggers: []const model.Trigger,
    interner: *const InternerT,
    source: []const u8,
    stmt: *const Statement,
    options: Options,
) CheckError!Outcome {
    return runCheckInner(InternerT, alloc, dialect, tables, indexes, triggers, interner, source, stmt, options, null, alloc);
}

/// `runCheck` with a resolution log attached: every name
/// resolution the core performs appends a `Resolution`
/// to `log`. Log storage grows with `log_alloc`; the
/// caller frees the log with that allocator. Verdicts
/// are identical to `runCheck`.
pub fn runCheckWithResolutions(
    comptime InternerT: type,
    alloc: std.mem.Allocator,
    dialect: Dialect,
    tables: []const Table,
    indexes: []const model.Index,
    triggers: []const model.Trigger,
    interner: *const InternerT,
    source: []const u8,
    stmt: *const Statement,
    options: Options,
    log: *SmallVector(Resolution, 8),
    log_alloc: std.mem.Allocator,
) CheckError!Outcome {
    return runCheckInner(InternerT, alloc, dialect, tables, indexes, triggers, interner, source, stmt, options, log, log_alloc);
}

fn runCheckInner(
    comptime InternerT: type,
    alloc: std.mem.Allocator,
    dialect: Dialect,
    tables: []const Table,
    indexes: []const model.Index,
    triggers: []const model.Trigger,
    interner: *const InternerT,
    source: []const u8,
    stmt: *const Statement,
    options: Options,
    log: ?*SmallVector(Resolution, 8),
    log_alloc: std.mem.Allocator,
) CheckError!Outcome {
    var ctx = Ctx(InternerT).init(alloc, dialect, tables, interner, source, options);
    ctx.indexes = indexes;
    ctx.triggers = triggers;
    ctx.resolution_log = log;
    ctx.resolution_log_alloc = log_alloc;
    const result_columns = try ctx.checkStatementKind(stmt);
    return .{
        .diagnostics = try mem.finishSlice(alloc, Diagnostic, ctx.diags.constItems()),
        .unchecked = try mem.finishSlice(alloc, Unchecked, ctx.unchecked.constItems()),
        .result_columns = result_columns,
        .statement_kind = ctx.statement_kind,
    };
}

/// `checkStatement` with a resolution log attached.
/// The report and the log describe the same check:
/// every name the checker resolved, failed to resolve,
/// or left unchecked appears in the log. Log storage
/// grows with `alloc`; free the log with `alloc`.
pub fn checkStatementWithResolutions(
    alloc: std.mem.Allocator,
    schema: *const Schema,
    interner: *const interner_mod.Interner,
    source: []const u8,
    stmt: *const Statement,
    options: Options,
    log: *SmallVector(Resolution, 8),
) CheckError!Report {
    if (schema.dialect.mode == .postgres) return error.NotImplemented;
    const arena = try alloc.create(std.heap.ArenaAllocator);
    errdefer alloc.destroy(arena);
    arena.* = std.heap.ArenaAllocator.init(alloc);
    errdefer arena.deinit();
    const outcome = try runCheckWithResolutions(
        interner_mod.Interner,
        arena.allocator(),
        schema.dialect,
        schema.tables,
        schema.indexes,
        schema.triggers,
        interner,
        source,
        stmt,
        options,
        log,
        alloc,
    );
    return .{
        .status = outcome.status(),
        .diagnostics = @constCast(outcome.diagnostics),
        .unchecked = @constCast(outcome.unchecked),
        .result_columns = @constCast(outcome.result_columns),
        .statement_kind = outcome.statement_kind,
        .arena = arena,
    };
}

const ParsedOne = struct {
    arena: std.heap.ArenaAllocator,
    interner: interner_mod.Interner,
    statements: []Statement,

    pub fn deinit(self: *ParsedOne) void {
        self.interner.deinit();
        self.arena.deinit();
    }
};

fn parseOne(alloc: std.mem.Allocator, sql: []const u8, mode: parse_dialect.Mode, out_diag: *errors.Diagnostic) !ParsedOne {
    return switch (mode) {
        inline else => |m| try parseOneMode(m, alloc, sql, out_diag),
    };
}

fn parseOneMode(comptime mode: parse_dialect.Mode, alloc: std.mem.Allocator, sql: []const u8, out_diag: *errors.Diagnostic) !ParsedOne {
    const desc = parse_dialect.descForMode(mode);
    var arena = std.heap.ArenaAllocator.init(alloc);
    errdefer arena.deinit();
    const a = arena.allocator();
    var interner_state = interner_mod.Interner.init(alloc);
    errdefer interner_state.deinit();
    const lexed = try lexer.lexWithOptions(a, sql, .{
        .dollar_quoting = desc.dollar_quoting,
        .e_strings = desc.e_strings,
    });
    var p = parser_mod.ParserFor(mode).init(a, &interner_state, sql, lexed);
    const statements = p.parseStatements() catch |err| {
        if (p.diag) |pd| out_diag.* = pd;
        return err;
    };
    if (statements.len == 0) {
        out_diag.* = .{ .span = .{ .start = 0, .len = 0 }, .kind = .empty_input };
        return error.ParseError;
    }
    if (statements.len > 1) {
        out_diag.* = .{ .span = statements[1].span, .kind = .trailing_input, .expected = "end of input" };
        return error.ParseError;
    }
    return .{ .arena = arena, .interner = interner_state, .statements = statements };
}

pub fn parseDiagText(diag: errors.Diagnostic) []const u8 {
    return switch (diag.kind) {
        .not_implemented => "dialect not implemented",
        .unexpected_token => "unexpected token",
        .unexpected_eof => "unexpected end of input",
        .unterminated_string => "unterminated string literal",
        .unterminated_quoted_ident => "unterminated quoted identifier",
        .unterminated_comment => "unterminated comment",
        .unterminated_dollar_string => "unterminated dollar-quoted string",
        .invalid_number => "invalid numeric literal",
        .invalid_character => "invalid character",
        .invalid_escape => "invalid escape sequence",
        .invalid_blob => "invalid blob literal",
        .expected_expression => "expected expression",
        .expected_identifier => "expected identifier",
        .expected_statement => "expected statement",
        .empty_input => "empty input",
        .trailing_input => "unexpected trailing input",
        .too_deep => "nesting too deep",
        .invalid_parameter => "invalid parameter",
        .unsupported => "unsupported construct",
    };
}

// ---------------------------------------------------------------------
// Type-class helpers
// ---------------------------------------------------------------------

const context_mod = @import("context.zig");
pub const LiteralInfo = context_mod.LiteralInfo;
pub const parsesAsNumber = context_mod.parsesAsNumber;
pub const parsesAsBool = context_mod.parsesAsBool;
pub const validDateLiteral = context_mod.validDateLiteral;
pub const joinClasses = context_mod.joinClasses;
pub const numericJoin = context_mod.numericJoin;
pub const parseOrdinal = context_mod.parseOrdinal;
pub const FnRet = context_mod.FnRet;
pub const FnNullable = context_mod.FnNullable;
pub const FnAvail = context_mod.FnAvail;
pub const BuiltinFn = context_mod.BuiltinFn;
pub const builtin_fns = context_mod.builtin_fns;
pub const lookupBuiltin = context_mod.lookupBuiltin;
pub const ColInfo = context_mod.ColInfo;
pub const Binding = context_mod.Binding;
pub const CteBinding = context_mod.CteBinding;
pub const Scope = context_mod.Scope;
pub const WindowDefEntry = context_mod.WindowDefEntry;
pub const Resolved = context_mod.Resolved;
pub const Resolution = context_mod.Resolution;
pub const RefUse = context_mod.RefUse;
pub const ExprInfo = context_mod.ExprInfo;
pub const AliasMode = context_mod.AliasMode;
pub const ExprCtx = context_mod.ExprCtx;
pub const AliasEntry = context_mod.AliasEntry;
pub const GroupCtx = context_mod.GroupCtx;
pub const QueryOutcome = context_mod.QueryOutcome;
pub const DdlExprRules = context_mod.DdlExprRules;
pub const tableSpan = context_mod.tableSpan;
pub const className = context_mod.className;
pub const findByKey = context_mod.findByKey;
pub const findIndexByKey = context_mod.findIndexByKey;
pub const hasKey = context_mod.hasKey;
pub const ItemsResult = context_mod.ItemsResult;
pub const ItemsState = context_mod.ItemsState;
pub const findBinding = context_mod.findBinding;
pub const findCte = context_mod.findCte;
pub const bindingCol = context_mod.bindingCol;
pub const aliasInfo = context_mod.aliasInfo;
pub const isNullLiteral = context_mod.isNullLiteral;
pub const Ctx = context_mod.Ctx;
pub const CheckError = context_mod.CheckError;
