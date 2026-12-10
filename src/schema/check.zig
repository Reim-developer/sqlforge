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
const interner_mod = @import("interner");
const model = @import("model.zig");
const dialect_mod = @import("dialect.zig");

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

pub const CheckError = error{OutOfMemory};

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
    const arena = try alloc.create(std.heap.ArenaAllocator);
    errdefer alloc.destroy(arena);
    arena.* = std.heap.ArenaAllocator.init(alloc);
    errdefer arena.deinit();
    const a = arena.allocator();

    var parse_diag: errors.Diagnostic = undefined;
    var parsed = parseOne(a, sql, &parse_diag) catch |err| switch (err) {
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
    const arena = try alloc.create(std.heap.ArenaAllocator);
    errdefer alloc.destroy(arena);
    arena.* = std.heap.ArenaAllocator.init(alloc);
    errdefer arena.deinit();
    const outcome = try runCheck(
        interner_mod.Interner,
        arena.allocator(),
        schema.dialect,
        schema.tables,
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
    interner: *const InternerT,
    source: []const u8,
    stmt: *const Statement,
    options: Options,
) CheckError!Outcome {
    var ctx = Ctx(InternerT).init(alloc, dialect, tables, interner, source, options);
    const result_columns = try ctx.checkStatementKind(stmt);
    return .{
        .diagnostics = try mem.finishSlice(alloc, Diagnostic, ctx.diags.constItems()),
        .unchecked = try mem.finishSlice(alloc, Unchecked, ctx.unchecked.constItems()),
        .result_columns = result_columns,
        .statement_kind = ctx.statement_kind,
    };
}

const ParsedOne = struct {
    arena: std.heap.ArenaAllocator,
    interner: interner_mod.Interner,
    statements: []Statement,

    fn deinit(self: *ParsedOne) void {
        self.interner.deinit();
        self.arena.deinit();
    }
};

fn parseOne(alloc: std.mem.Allocator, sql: []const u8, out_diag: *errors.Diagnostic) !ParsedOne {
    var arena = std.heap.ArenaAllocator.init(alloc);
    errdefer arena.deinit();
    const a = arena.allocator();
    var interner_state = interner_mod.Interner.init(alloc);
    errdefer interner_state.deinit();
    const lexed = try lexer.lex(a, sql);
    var p = parser_mod.Parser.init(a, &interner_state, sql, lexed);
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

const LiteralInfo = struct {
    class: TypeClass,
    text: []const u8 = "",
    is_string: bool = false,
    is_null: bool = false,
};

/// True when the string literal text parses as a number
/// (the whole text, after trimming spaces).
fn parsesAsNumber(text: []const u8) bool {
    const t = std.mem.trim(u8, text, " \t");
    if (t.len == 0) return false;
    if (std.fmt.parseInt(i64, t, 0)) |_| return true else |_| {}
    if (std.fmt.parseFloat(f64, t)) |_| return true else |_| {}
    return false;
}

fn parsesAsBool(text: []const u8) bool {
    const t = std.mem.trim(u8, text, " \t");
    return std.ascii.eqlIgnoreCase(t, "true") or std.ascii.eqlIgnoreCase(t, "false") or
        std.ascii.eqlIgnoreCase(t, "t") or std.ascii.eqlIgnoreCase(t, "f") or
        std.ascii.eqlIgnoreCase(t, "yes") or std.ascii.eqlIgnoreCase(t, "no") or
        std.ascii.eqlIgnoreCase(t, "on") or std.ascii.eqlIgnoreCase(t, "off") or
        std.mem.eql(u8, t, "1") or std.mem.eql(u8, t, "0");
}

/// Validate a date/datetime literal's calendar sanity:
/// YYYY-MM-DD with an optional time part. Only the date
/// part is validated; other shapes pass.
fn validDateLiteral(text: []const u8) bool {
    if (text.len < 10) return true;
    const digits = "0123456789";
    for ([_]usize{ 0, 1, 2, 3, 5, 6, 8, 9 }) |i| {
        if (std.mem.indexOfScalar(u8, digits, text[i]) == null) return true;
    }
    if (text[4] != '-' or text[7] != '-') return true;
    const year = std.fmt.parseInt(u32, text[0..4], 10) catch return true;
    const month = std.fmt.parseInt(u32, text[5..7], 10) catch return true;
    const day = std.fmt.parseInt(u32, text[8..10], 10) catch return true;
    if (month < 1 or month > 12) return false;
    const leap = (year % 4 == 0 and year % 100 != 0) or year % 400 == 0;
    const days_in_month = [_]u32{ 31, if (leap) 29 else 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31 };
    return day >= 1 and day <= days_in_month[month - 1];
}

/// Join two classes for CASE results, set operations, and
/// coalesce. Returns null when the classes cannot join.
fn joinClasses(dialect: Dialect, a: TypeClass, b: TypeClass) ?TypeClass {
    if (a == b) return a;
    // An unknown class (parameter, untyped literal) adopts
    // the other side's class.
    if (a == .any) return b;
    if (b == .any) return a;
    if (a.isNumericFamily() and b.isNumericFamily()) return numericJoin(a, b);
    const a_texty = a == .text or a == .datetime;
    const b_texty = b == .text or b == .datetime;
    if (a_texty and b_texty) return .text;
    if (!dialect.strict_types) {
        // Affinity dialects coerce freely at runtime.
        if (a_texty or b_texty) return .text;
        if (a == .boolean or b == .boolean) return .integer;
        return .any;
    }
    return null;
}

fn numericJoin(a: TypeClass, b: TypeClass) TypeClass {
    if (a == .numeric or b == .numeric) return .numeric;
    if (a == .real or b == .real) return .real;
    return .integer;
}

/// Parse an ordinal literal (a plain positive integer).
fn parseOrdinal(text: []const u8) ?usize {
    if (text.len == 0) return null;
    for (text) |c| {
        if (!std.ascii.isDigit(c)) return null;
    }
    return std.fmt.parseInt(usize, text, 10) catch null;
}

// ---------------------------------------------------------------------
// Built-in function table
// ---------------------------------------------------------------------

const FnRet = enum {
    fixed_integer,
    fixed_real,
    fixed_numeric,
    fixed_text,
    fixed_blob,
    fixed_boolean,
    fixed_datetime,
    fixed_any,
    first_arg,
    promote_numeric,
    coalesce_join,
    sum_promote,
    dialect_random,
};

const FnNullable = enum {
    /// Never null (count, random, now, ...).
    never,
    /// Null when any argument is null.
    any_arg,
    /// Always possibly null (aggregates over empty sets,
    /// date functions on invalid input, lag/lead).
    always,
    /// Null only when every argument is null (coalesce).
    coalesce,
};

const FnAvail = enum { both, sqlite, postgres };

const BuiltinFn = struct {
    name: []const u8,
    min_args: u8,
    max_args: ?u8, // null: variadic
    ret: FnRet,
    nullable: FnNullable = .any_arg,
    aggregate: bool = false,
    /// min/max: aggregate at one argument, scalar above
    /// (SQLite). In strict dialects they are aggregates at
    /// any arity, so two arguments are an arity error.
    minmax: bool = false,
    window_only: bool = false,
    avail: FnAvail = .both,
};

const builtin_fns = [_]BuiltinFn{
    // Aggregates
    .{ .name = "count", .min_args = 0, .max_args = 1, .ret = .fixed_integer, .nullable = .never, .aggregate = true },
    .{ .name = "sum", .min_args = 1, .max_args = 1, .ret = .sum_promote, .nullable = .always, .aggregate = true },
    .{ .name = "avg", .min_args = 1, .max_args = 1, .ret = .fixed_real, .nullable = .always, .aggregate = true },
    .{ .name = "total", .min_args = 1, .max_args = 1, .ret = .fixed_real, .nullable = .never, .aggregate = true, .avail = .sqlite },
    .{ .name = "min", .min_args = 1, .max_args = null, .ret = .first_arg, .nullable = .always, .aggregate = true, .minmax = true },
    .{ .name = "max", .min_args = 1, .max_args = null, .ret = .first_arg, .nullable = .always, .aggregate = true, .minmax = true },
    .{ .name = "group_concat", .min_args = 1, .max_args = 2, .ret = .fixed_text, .nullable = .always, .aggregate = true, .avail = .sqlite },
    .{ .name = "string_agg", .min_args = 2, .max_args = 2, .ret = .fixed_text, .nullable = .always, .aggregate = true, .avail = .postgres },
    .{ .name = "bool_and", .min_args = 1, .max_args = 1, .ret = .fixed_boolean, .nullable = .always, .aggregate = true, .avail = .postgres },
    .{ .name = "bool_or", .min_args = 1, .max_args = 1, .ret = .fixed_boolean, .nullable = .always, .aggregate = true, .avail = .postgres },
    .{ .name = "every", .min_args = 1, .max_args = 1, .ret = .fixed_boolean, .nullable = .always, .aggregate = true, .avail = .postgres },
    // Window functions
    .{ .name = "row_number", .min_args = 0, .max_args = 0, .ret = .fixed_integer, .nullable = .never, .window_only = true },
    .{ .name = "rank", .min_args = 0, .max_args = 0, .ret = .fixed_integer, .nullable = .never, .window_only = true },
    .{ .name = "dense_rank", .min_args = 0, .max_args = 0, .ret = .fixed_integer, .nullable = .never, .window_only = true },
    .{ .name = "percent_rank", .min_args = 0, .max_args = 0, .ret = .fixed_real, .nullable = .never, .window_only = true },
    .{ .name = "cume_dist", .min_args = 0, .max_args = 0, .ret = .fixed_real, .nullable = .never, .window_only = true },
    .{ .name = "ntile", .min_args = 1, .max_args = 1, .ret = .fixed_integer, .nullable = .never, .window_only = true },
    .{ .name = "lag", .min_args = 1, .max_args = 3, .ret = .first_arg, .nullable = .always, .window_only = true },
    .{ .name = "lead", .min_args = 1, .max_args = 3, .ret = .first_arg, .nullable = .always, .window_only = true },
    .{ .name = "first_value", .min_args = 1, .max_args = 1, .ret = .first_arg, .nullable = .always, .window_only = true },
    .{ .name = "last_value", .min_args = 1, .max_args = 1, .ret = .first_arg, .nullable = .always, .window_only = true },
    .{ .name = "nth_value", .min_args = 2, .max_args = 2, .ret = .first_arg, .nullable = .always, .window_only = true },
    // Scalar: general
    .{ .name = "coalesce", .min_args = 1, .max_args = null, .ret = .coalesce_join, .nullable = .coalesce },
    .{ .name = "ifnull", .min_args = 2, .max_args = 2, .ret = .coalesce_join, .nullable = .coalesce, .avail = .sqlite },
    .{ .name = "nullif", .min_args = 2, .max_args = 2, .ret = .first_arg, .nullable = .always },
    .{ .name = "abs", .min_args = 1, .max_args = 1, .ret = .promote_numeric },
    .{ .name = "round", .min_args = 1, .max_args = 2, .ret = .promote_numeric },
    .{ .name = "floor", .min_args = 1, .max_args = 1, .ret = .promote_numeric },
    .{ .name = "ceil", .min_args = 1, .max_args = 1, .ret = .promote_numeric },
    .{ .name = "ceiling", .min_args = 1, .max_args = 1, .ret = .promote_numeric },
    .{ .name = "trunc", .min_args = 1, .max_args = 2, .ret = .promote_numeric },
    .{ .name = "sign", .min_args = 1, .max_args = 1, .ret = .promote_numeric },
    .{ .name = "mod", .min_args = 2, .max_args = 2, .ret = .promote_numeric },
    .{ .name = "sqrt", .min_args = 1, .max_args = 1, .ret = .fixed_real },
    .{ .name = "cbrt", .min_args = 1, .max_args = 1, .ret = .fixed_real },
    .{ .name = "exp", .min_args = 1, .max_args = 1, .ret = .fixed_real },
    .{ .name = "ln", .min_args = 1, .max_args = 1, .ret = .fixed_real },
    .{ .name = "log", .min_args = 1, .max_args = 2, .ret = .fixed_real },
    .{ .name = "log10", .min_args = 1, .max_args = 1, .ret = .fixed_real },
    .{ .name = "power", .min_args = 2, .max_args = 2, .ret = .fixed_real },
    .{ .name = "pow", .min_args = 2, .max_args = 2, .ret = .fixed_real },
    .{ .name = "sin", .min_args = 1, .max_args = 1, .ret = .fixed_real },
    .{ .name = "cos", .min_args = 1, .max_args = 1, .ret = .fixed_real },
    .{ .name = "tan", .min_args = 1, .max_args = 1, .ret = .fixed_real },
    .{ .name = "asin", .min_args = 1, .max_args = 1, .ret = .fixed_real },
    .{ .name = "acos", .min_args = 1, .max_args = 1, .ret = .fixed_real },
    .{ .name = "atan", .min_args = 1, .max_args = 1, .ret = .fixed_real },
    .{ .name = "atan2", .min_args = 2, .max_args = 2, .ret = .fixed_real },
    .{ .name = "sinh", .min_args = 1, .max_args = 1, .ret = .fixed_real },
    .{ .name = "cosh", .min_args = 1, .max_args = 1, .ret = .fixed_real },
    .{ .name = "tanh", .min_args = 1, .max_args = 1, .ret = .fixed_real },
    .{ .name = "degrees", .min_args = 1, .max_args = 1, .ret = .fixed_real },
    .{ .name = "radians", .min_args = 1, .max_args = 1, .ret = .fixed_real },
    .{ .name = "pi", .min_args = 0, .max_args = 0, .ret = .fixed_real, .nullable = .never },
    .{ .name = "random", .min_args = 0, .max_args = 0, .ret = .dialect_random, .nullable = .never },
    // Scalar: text
    .{ .name = "length", .min_args = 1, .max_args = 1, .ret = .fixed_integer },
    .{ .name = "char_length", .min_args = 1, .max_args = 1, .ret = .fixed_integer, .avail = .postgres },
    .{ .name = "character_length", .min_args = 1, .max_args = 1, .ret = .fixed_integer, .avail = .postgres },
    .{ .name = "octet_length", .min_args = 1, .max_args = 1, .ret = .fixed_integer, .avail = .postgres },
    .{ .name = "lower", .min_args = 1, .max_args = 1, .ret = .fixed_text },
    .{ .name = "upper", .min_args = 1, .max_args = 1, .ret = .fixed_text },
    .{ .name = "trim", .min_args = 1, .max_args = 2, .ret = .fixed_text },
    .{ .name = "ltrim", .min_args = 1, .max_args = 2, .ret = .fixed_text },
    .{ .name = "rtrim", .min_args = 1, .max_args = 2, .ret = .fixed_text },
    .{ .name = "btrim", .min_args = 1, .max_args = 2, .ret = .fixed_text, .avail = .postgres },
    .{ .name = "substr", .min_args = 2, .max_args = 3, .ret = .fixed_text },
    .{ .name = "substring", .min_args = 2, .max_args = 3, .ret = .fixed_text },
    .{ .name = "replace", .min_args = 3, .max_args = 3, .ret = .fixed_text },
    .{ .name = "instr", .min_args = 2, .max_args = 2, .ret = .fixed_integer, .avail = .sqlite },
    .{ .name = "strpos", .min_args = 2, .max_args = 2, .ret = .fixed_integer, .avail = .postgres },
    .{ .name = "concat", .min_args = 0, .max_args = null, .ret = .fixed_text, .nullable = .never, .avail = .postgres },
    .{ .name = "concat_ws", .min_args = 1, .max_args = null, .ret = .fixed_text, .avail = .postgres },
    .{ .name = "split_part", .min_args = 3, .max_args = 3, .ret = .fixed_text, .avail = .postgres },
    .{ .name = "left", .min_args = 2, .max_args = 2, .ret = .fixed_text, .avail = .postgres },
    .{ .name = "right", .min_args = 2, .max_args = 2, .ret = .fixed_text, .avail = .postgres },
    .{ .name = "repeat", .min_args = 2, .max_args = 2, .ret = .fixed_text, .avail = .postgres },
    .{ .name = "reverse", .min_args = 1, .max_args = 1, .ret = .fixed_text, .avail = .postgres },
    .{ .name = "md5", .min_args = 1, .max_args = 1, .ret = .fixed_text, .avail = .postgres },
    .{ .name = "printf", .min_args = 1, .max_args = null, .ret = .fixed_text, .avail = .sqlite },
    .{ .name = "format", .min_args = 1, .max_args = null, .ret = .fixed_text },
    .{ .name = "hex", .min_args = 1, .max_args = 1, .ret = .fixed_text, .avail = .sqlite },
    .{ .name = "typeof", .min_args = 1, .max_args = 1, .ret = .fixed_text, .avail = .sqlite },
    .{ .name = "quote", .min_args = 1, .max_args = 1, .ret = .fixed_text, .nullable = .never, .avail = .sqlite },
    .{ .name = "char", .min_args = 0, .max_args = null, .ret = .fixed_text, .avail = .sqlite },
    .{ .name = "unicode", .min_args = 1, .max_args = 1, .ret = .fixed_integer, .avail = .sqlite },
    .{ .name = "randomblob", .min_args = 1, .max_args = 1, .ret = .fixed_blob, .avail = .sqlite },
    .{ .name = "zeroblob", .min_args = 1, .max_args = 1, .ret = .fixed_blob, .avail = .sqlite },
    .{ .name = "gen_random_uuid", .min_args = 0, .max_args = 0, .ret = .fixed_text, .nullable = .never, .avail = .postgres },
    .{ .name = "pg_typeof", .min_args = 1, .max_args = 1, .ret = .fixed_text, .avail = .postgres },
    // Scalar: date/time
    .{ .name = "date", .min_args = 1, .max_args = null, .ret = .fixed_datetime, .nullable = .always, .avail = .sqlite },
    .{ .name = "time", .min_args = 1, .max_args = null, .ret = .fixed_datetime, .nullable = .always, .avail = .sqlite },
    .{ .name = "datetime", .min_args = 1, .max_args = null, .ret = .fixed_datetime, .nullable = .always, .avail = .sqlite },
    .{ .name = "julianday", .min_args = 1, .max_args = null, .ret = .fixed_real, .nullable = .always, .avail = .sqlite },
    .{ .name = "strftime", .min_args = 2, .max_args = null, .ret = .fixed_text, .nullable = .always, .avail = .sqlite },
    .{ .name = "unixepoch", .min_args = 0, .max_args = null, .ret = .fixed_integer, .nullable = .always, .avail = .sqlite },
    .{ .name = "now", .min_args = 0, .max_args = 0, .ret = .fixed_datetime, .nullable = .never, .avail = .postgres },
    .{ .name = "clock_timestamp", .min_args = 0, .max_args = 0, .ret = .fixed_datetime, .nullable = .never, .avail = .postgres },
    .{ .name = "statement_timestamp", .min_args = 0, .max_args = 0, .ret = .fixed_datetime, .nullable = .never, .avail = .postgres },
    .{ .name = "transaction_timestamp", .min_args = 0, .max_args = 0, .ret = .fixed_datetime, .nullable = .never, .avail = .postgres },
    .{ .name = "to_char", .min_args = 2, .max_args = 2, .ret = .fixed_text, .avail = .postgres },
    .{ .name = "to_number", .min_args = 2, .max_args = 2, .ret = .fixed_numeric, .avail = .postgres },
    .{ .name = "to_date", .min_args = 2, .max_args = 2, .ret = .fixed_datetime, .avail = .postgres },
    .{ .name = "to_timestamp", .min_args = 1, .max_args = 2, .ret = .fixed_datetime, .avail = .postgres },
    .{ .name = "age", .min_args = 1, .max_args = 2, .ret = .fixed_any, .avail = .postgres },
    // Scalar: JSON (SQLite JSON1 + common PostgreSQL builders)
    .{ .name = "json_extract", .min_args = 2, .max_args = null, .ret = .fixed_any, .avail = .sqlite },
    .{ .name = "json_object", .min_args = 0, .max_args = null, .ret = .fixed_any, .avail = .sqlite },
    .{ .name = "json_array", .min_args = 0, .max_args = null, .ret = .fixed_any, .avail = .sqlite },
    .{ .name = "json_type", .min_args = 1, .max_args = 2, .ret = .fixed_text, .avail = .sqlite },
    .{ .name = "json_valid", .min_args = 1, .max_args = 2, .ret = .fixed_integer, .avail = .sqlite },
    .{ .name = "json_array_length", .min_args = 1, .max_args = 2, .ret = .fixed_integer, .avail = .sqlite },
    .{ .name = "jsonb_build_object", .min_args = 0, .max_args = null, .ret = .fixed_any, .avail = .postgres },
    .{ .name = "jsonb_build_array", .min_args = 0, .max_args = null, .ret = .fixed_any, .avail = .postgres },
};

fn lookupBuiltin(name: []const u8, dialect: Dialect) ?BuiltinFn {
    for (builtin_fns) |f| {
        if (!std.mem.eql(u8, f.name, name)) continue;
        const avail_ok = switch (f.avail) {
            .both => true,
            .sqlite => std.mem.eql(u8, dialect.name, "sqlite"),
            .postgres => std.mem.eql(u8, dialect.name, "postgres"),
        };
        if (avail_ok) return f;
        return null;
    }
    return null;
}

// ---------------------------------------------------------------------
// Checker context, scopes, and resolution
// ---------------------------------------------------------------------

const ColInfo = struct {
    name: []const u8,
    key: []const u8,
    class: TypeClass,
    nullable: bool,
    generated: bool = false,
    primary_key: bool = false,
    has_default: bool = false,
    /// Hidden from unqualified resolution and star expansion
    /// (the right side of a USING/NATURAL merged column).
    hidden: bool = false,
};

const Binding = struct {
    id: u32,
    /// Match key of the binding name; empty for anonymous
    /// bindings (unaliased subqueries).
    key: []const u8,
    display: []const u8,
    cols: []const ColInfo,
    table: ?*const Table = null,
    /// Columns are not known (table functions): references
    /// resolve with an unchecked note instead of an error.
    unknown_columns: bool = false,
    /// Set when this binding sits on the nullable side of an
    /// outer join.
    nullable_side: bool = false,
};

/// A CTE visible to table references. CTEs live apart from
/// FROM bindings: a bare column reference must not resolve
/// against a CTE that was never named in FROM.
const CteBinding = struct {
    key: []const u8,
    display: []const u8,
    cols: []const ColInfo,
};

const Scope = struct {
    bindings: SmallVector(Binding, 4) = .{},
    ctes: SmallVector(CteBinding, 2) = .{},
    parent: ?*Scope = null,
};

const Resolved = struct {
    binding_id: u32,
    col_index: usize,
    class: TypeClass,
    nullable: bool,
    generated: bool,
    primary_key: bool,
    display: []const u8,
};

const RefUse = struct {
    resolved: Resolved,
    in_agg: bool,
};

const ExprInfo = struct {
    class: TypeClass = .any,
    nullable: bool = true,
    has_agg: bool = false,
    has_window: bool = false,
    has_subquery: bool = false,
    is_param: bool = false,
    literal: ?LiteralInfo = null,
    col_ref: ?Resolved = null,
    refs: SmallVector(RefUse, 2) = .{},

    fn mergeRefs(self: *ExprInfo, alloc: std.mem.Allocator, other: ExprInfo) CheckError!void {
        for (other.refs.constItems()) |r| try self.refs.append(alloc, r);
        self.has_agg = self.has_agg or other.has_agg;
        self.has_window = self.has_window or other.has_window;
        self.has_subquery = self.has_subquery or other.has_subquery;
    }
};

const AliasMode = enum {
    /// Output aliases are not visible (WHERE, most clauses).
    none,
    /// Aliases win over input columns (ORDER BY; GROUP BY
    /// under SQLite rules).
    first,
    /// Input columns win; aliases fill gaps (HAVING under
    /// SQLite rules; GROUP BY under PostgreSQL rules).
    fallback,
};

const ExprCtx = struct {
    allow_agg: bool,
    allow_window: bool,
    in_agg_arg: bool = false,
    alias_mode: AliasMode = .none,
};

/// One output alias visible to GROUP BY / HAVING / ORDER BY.
const AliasEntry = struct {
    key: []const u8,
    index: usize,
    class: TypeClass,
    nullable: bool,
    /// The aliased expression's info, when known (select
    /// items); null for set-operation results.
    info: ?ExprInfo = null,
};

const GroupCtx = struct {
    /// Grouped column refs.
    cols: SmallVector(RefUse, 4) = .{},
    /// Structural keys of grouped expressions.
    expr_keys: SmallVector([]const u8, 4) = .{},
    /// Bindings whose primary key is fully grouped: their
    /// other columns are functionally determined.
    pk_grouped: SmallVector(u32, 2) = .{},

    fn hasCol(self: *const GroupCtx, r: Resolved) bool {
        for (self.cols.constItems()) |c| {
            if (c.resolved.binding_id == r.binding_id and c.resolved.col_index == r.col_index) return true;
        }
        for (self.pk_grouped.constItems()) |id| {
            if (id == r.binding_id) return true;
        }
        return false;
    }

    fn hasExprKey(self: *const GroupCtx, key: []const u8) bool {
        for (self.expr_keys.constItems()) |k| {
            if (std.mem.eql(u8, k, key)) return true;
        }
        return false;
    }
};

const QueryOutcome = struct {
    cols: []const ResultColumn,
    /// Scope ORDER BY may reference input columns through;
    /// null for set operations and VALUES (output columns
    /// and ordinals only).
    order_scope: ?*Scope = null,
    /// Grouping context for ORDER BY validation.
    group: ?*const GroupCtx = null,
    has_agg: bool = false,
};

pub fn Ctx(comptime InternerT: type) type {
    return struct {
        alloc: std.mem.Allocator,
        dialect: Dialect,
        tables: []const Table,
        interner: *const InternerT,
        source: []const u8,
        options: Options,
        diags: SmallVector(Diagnostic, 4) = .{},
        unchecked: SmallVector(Unchecked, 4) = .{},
        statement_kind: model.StatementKind = .other,
        next_binding_id: u32 = 1,
        /// Output aliases visible to the expression currently
        /// being checked (set per clause, restored after).
        aliases: []const AliasEntry = &.{},

        const Self = @This();

        pub fn init(
            alloc: std.mem.Allocator,
            dialect: Dialect,
            tables: []const Table,
            interner: *const InternerT,
            source: []const u8,
            options: Options,
        ) Self {
            return .{
                .alloc = alloc,
                .dialect = dialect,
                .tables = tables,
                .interner = interner,
                .source = source,
                .options = options,
            };
        }

        // -- allocation helpers (comptime-safe) ---------------------

        fn create(self: *Self, comptime T: type, value: T) CheckError!*T {
            if (@inComptime()) {
                comptime var storage: [1]T = undefined;
                storage[0] = value;
                return &storage[0];
            }
            const ptr = try self.alloc.create(T);
            ptr.* = value;
            return ptr;
        }

        fn finish(self: *Self, comptime T: type, comptime N: usize, list: *SmallVector(T, N)) CheckError![]T {
            return mem.finishSlice(self.alloc, T, list.constItems());
        }

        // -- names ---------------------------------------------------

        pub fn nameText(self: *Self, name: Name) []const u8 {
            return self.interner.str(name.id);
        }

        fn nameQuoted(self: *Self, name: Name) bool {
            if (name.span.start >= self.source.len) return false;
            const c = self.source[name.span.start];
            return c == '"' or c == '`' or c == '[';
        }

        /// Match key for an AST name, allocated.
        pub fn nameKey(self: *Self, name: Name) CheckError![]const u8 {
            const text = self.nameText(name);
            var buf: [512]u8 = undefined;
            const key = self.dialect.nameKey(text, self.nameQuoted(name), &buf);
            if (key.ptr == text.ptr) return text;
            return self.alloc.dupe(u8, key);
        }

        /// Match key for raw text treated as unquoted.
        pub fn rawKey(self: *Self, text: []const u8) CheckError![]const u8 {
            var buf: [512]u8 = undefined;
            const key = self.dialect.nameKey(text, false, &buf);
            if (key.ptr == text.ptr) return text;
            return self.alloc.dupe(u8, key);
        }

        fn qualifiedText(self: *Self, qn: QualifiedName) CheckError![]const u8 {
            var out: SmallVector(u8, 32) = .{};
            for (qn.parts.constItems(), 0..) |part, i| {
                if (i > 0) try out.append(self.alloc, '.');
                for (self.nameText(part)) |c| try out.append(self.alloc, c);
            }
            return self.finish(u8, 32, &out);
        }

        /// The declared-type text of a type name: words joined
        /// by spaces, lowercased.
        pub fn typeNameText(self: *Self, ty: ast.TypeName) CheckError![]const u8 {
            var out: SmallVector(u8, 32) = .{};
            for (ty.names.constItems(), 0..) |n, i| {
                if (i > 0) try out.append(self.alloc, ' ');
                for (self.nameText(n)) |c| try out.append(self.alloc, std.ascii.toLower(c));
            }
            return self.finish(u8, 32, &out);
        }

        pub fn typeNameClass(self: *Self, ty: ast.TypeName) CheckError!TypeClass {
            if (ty.array_dims.len > 0) {
                try self.noteUnchecked(ty.span, "array type");
                return .any;
            }
            const text = try self.typeNameText(ty);
            if (self.dialect.class_of_declared(text)) |class| return class;
            if (self.dialect.strict_types) {
                try self.fail(ty.span, .unknown_type, text, "unknown type: {s}", .{text});
                return .any;
            }
            return .numeric;
        }

        // -- diagnostics ---------------------------------------------

        pub fn fail(self: *Self, span: Span, kind: DiagnosticKind, name: []const u8, comptime fmt: []const u8, args: anytype) CheckError!void {
            const message = try std.fmt.allocPrint(self.alloc, fmt, args);
            try self.diags.append(self.alloc, .{
                .span = span,
                .kind = kind,
                .name = name,
                .message = message,
            });
        }

        pub fn noteUnchecked(self: *Self, span: Span, construct: []const u8) CheckError!void {
            try self.unchecked.append(self.alloc, .{ .span = span, .construct = construct });
        }

        fn className(class: TypeClass) []const u8 {
            return @tagName(class);
        }

        // -- tables ----------------------------------------------------

        pub fn findTable(self: *Self, key: []const u8) ?*const Table {
            for (self.tables) |*t| {
                if (std.mem.eql(u8, t.key, key)) return t;
            }
            return null;
        }

        /// Resolve a table reference to a schema table,
        /// recording a diagnostic when it does not exist.
        /// CTE shadowing is handled by the caller.
        fn resolveTable(self: *Self, qn: QualifiedName) CheckError!?*const Table {
            const parts = qn.parts.constItems();
            const display = try self.qualifiedText(qn);
            if (parts.len == 2) {
                const schema_key = try self.nameKey(parts[0]);
                if (!self.dialect.isKnownSchema(schema_key)) {
                    try self.fail(qn.span, .unknown_schema, display, "no such schema: {s}", .{self.nameText(parts[0])});
                    return null;
                }
            } else if (parts.len >= 3) {
                try self.noteUnchecked(qn.span, "three-part table name");
            }
            const key = try self.nameKey(parts[parts.len - 1]);
            return self.findTable(key) orelse {
                try self.fail(qn.span, .unknown_table, display, "no such table: {s}", .{display});
                return null;
            };
        }

        // -- scopes and bindings --------------------------------------

        fn newScope(self: *Self, parent: ?*Scope) CheckError!*Scope {
            return self.create(Scope, .{ .parent = parent });
        }

        pub fn tableCols(self: *Self, table: *const Table) CheckError![]const ColInfo {
            var cols: SmallVector(ColInfo, 8) = .{};
            for (table.columns) |c| {
                try cols.append(self.alloc, .{
                    .name = c.name,
                    .key = c.key,
                    .class = c.class,
                    .nullable = c.nullable,
                    .generated = c.generated,
                    .primary_key = c.primary_key,
                    .has_default = c.has_default,
                });
            }
            return self.finish(ColInfo, 8, &cols);
        }

        fn makeBinding(self: *Self, key: []const u8, display: []const u8, cols: []const ColInfo, table: ?*const Table) Binding {
            const id = self.next_binding_id;
            self.next_binding_id += 1;
            return .{ .id = id, .key = key, .display = display, .cols = cols, .table = table };
        }

        /// A scope holding one binding for `table`, for DDL
        /// expression validation and DML targets.
        pub fn tableScope(self: *Self, table: *const Table, key: []const u8, display: []const u8) CheckError!*Scope {
            const scope = try self.newScope(null);
            const cols = try self.tableCols(table);
            try scope.bindings.append(self.alloc, self.makeBinding(key, display, cols, table));
            return scope;
        }

        fn findBinding(scope: *Scope, key: []const u8) ?*Binding {
            var cur: ?*Scope = scope;
            while (cur) |s| : (cur = s.parent) {
                for (s.bindings.items()) |*b| {
                    if (b.key.len > 0 and std.mem.eql(u8, b.key, key)) return b;
                }
            }
            return null;
        }

        fn findCte(scope: *Scope, key: []const u8) ?*const CteBinding {
            var cur: ?*Scope = scope;
            while (cur) |s| : (cur = s.parent) {
                for (s.ctes.constItems()) |*c| {
                    if (std.mem.eql(u8, c.key, key)) return c;
                }
            }
            return null;
        }

        fn bindingCol(binding: *const Binding, col_index: usize) Resolved {
            const c = binding.cols[col_index];
            return .{
                .binding_id = binding.id,
                .col_index = col_index,
                .class = c.class,
                .nullable = c.nullable or binding.nullable_side,
                .generated = c.generated,
                .primary_key = c.primary_key,
                .display = c.name,
            };
        }

        const Lookup = union(enum) {
            found: Resolved,
            ambiguous,
            unknown_binding,
            not_found,
        };

        fn lookupUnqualified(self: *Self, scope: *Scope, key: []const u8) CheckError!Lookup {
            var cur: ?*Scope = scope;
            while (cur) |s| : (cur = s.parent) {
                var found: ?Resolved = null;
                var ambiguous = false;
                var saw_unknown = false;
                for (s.bindings.items()) |*b| {
                    if (b.unknown_columns) {
                        saw_unknown = true;
                        continue;
                    }
                    for (b.cols, 0..) |c, ci| {
                        if (c.hidden) continue;
                        if (!std.mem.eql(u8, c.key, key)) continue;
                        if (found != null) ambiguous = true;
                        found = bindingCol(b, ci);
                    }
                    if (found == null and self.dialect.rowid_columns) {
                        if (self.rowidCol(b, key)) |r| found = r;
                    }
                }
                if (ambiguous) return .ambiguous;
                if (found) |r| return .{ .found = r };
                if (saw_unknown) return .unknown_binding;
            }
            return .not_found;
        }

        fn rowidCol(self: *Self, binding: *const Binding, key: []const u8) ?Resolved {
            _ = self;
            const table = binding.table orelse return null;
            if (table.without_rowid or table.is_view) return null;
            if (!std.mem.eql(u8, key, "rowid") and !std.mem.eql(u8, key, "_rowid_") and
                !std.mem.eql(u8, key, "oid")) return null;
            // An INTEGER PRIMARY KEY column is a rowid alias:
            // rowid resolves to that column.
            if (table.hasIntegerPrimaryKey()) {
                for (binding.cols, 0..) |c, ci| {
                    if (c.primary_key and c.class == .integer) {
                        return bindingCol(binding, ci);
                    }
                }
            }
            return .{
                .binding_id = binding.id,
                .col_index = std.math.maxInt(usize),
                .class = .integer,
                .nullable = false,
                .generated = false,
                .primary_key = false,
                .display = "rowid",
            };
        }

        fn findAlias(self: *Self, key: []const u8) ?AliasEntry {
            for (self.aliases) |a| {
                if (std.mem.eql(u8, a.key, key)) return a;
            }
            return null;
        }

        fn aliasInfo(entry: AliasEntry) ExprInfo {
            if (entry.info) |info| return info;
            return .{ .class = entry.class, .nullable = entry.nullable };
        }

        /// Resolve a column reference. Returns null (after
        /// recording a diagnostic) when resolution fails.
        fn resolveColumn(self: *Self, scope: *Scope, qn: QualifiedName, alias_mode: AliasMode) CheckError!?ExprInfo {
            const parts = qn.parts.constItems();
            const display = try self.qualifiedText(qn);
            if (parts.len == 1) {
                const key = try self.nameKey(parts[0]);
                if (alias_mode == .first) {
                    if (self.findAlias(key)) |entry| return aliasInfo(entry);
                }
                switch (try self.lookupUnqualified(scope, key)) {
                    .found => |r| {
                        var info: ExprInfo = .{
                            .class = r.class,
                            .nullable = r.nullable,
                            .col_ref = r,
                        };
                        try info.refs.append(self.alloc, .{ .resolved = r, .in_agg = false });
                        return info;
                    },
                    .ambiguous => {
                        try self.fail(qn.span, .ambiguous_column, display, "ambiguous column name: {s}", .{display});
                        return null;
                    },
                    .unknown_binding => {
                        try self.noteUnchecked(qn.span, "column reference into a relation with unknown columns");
                        return .{ .class = .any, .nullable = true };
                    },
                    .not_found => {
                        if (alias_mode == .fallback) {
                            if (self.findAlias(key)) |entry| return aliasInfo(entry);
                        }
                        try self.fail(qn.span, .unknown_column, display, "no such column: {s}", .{display});
                        return null;
                    },
                }
            }
            // Qualified: binding.column (schema.binding.column
            // resolves by its last two parts).
            if (parts.len >= 3) {
                const schema_key = try self.nameKey(parts[parts.len - 3]);
                if (!self.dialect.isKnownSchema(schema_key)) {
                    try self.noteUnchecked(qn.span, "three-part name with unmodeled schema qualifier");
                }
            }
            const binding_key = try self.nameKey(parts[parts.len - 2]);
            const col_key = try self.nameKey(parts[parts.len - 1]);
            const binding = findBinding(scope, binding_key) orelse {
                try self.fail(qn.span, .unknown_column, display, "no such column: {s}", .{display});
                return null;
            };
            if (binding.unknown_columns) {
                try self.noteUnchecked(qn.span, "column reference into a relation with unknown columns");
                return .{ .class = .any, .nullable = true };
            }
            for (binding.cols, 0..) |c, ci| {
                if (std.mem.eql(u8, c.key, col_key)) {
                    const r = bindingCol(binding, ci);
                    var info: ExprInfo = .{
                        .class = r.class,
                        .nullable = r.nullable,
                        .col_ref = r,
                    };
                    try info.refs.append(self.alloc, .{ .resolved = r, .in_agg = false });
                    return info;
                }
            }
            if (self.dialect.rowid_columns) {
                if (self.rowidCol(binding, col_key)) |r| {
                    var info: ExprInfo = .{
                        .class = r.class,
                        .nullable = r.nullable,
                        .col_ref = r,
                    };
                    try info.refs.append(self.alloc, .{ .resolved = r, .in_agg = false });
                    return info;
                }
            }
            try self.fail(qn.span, .unknown_column, display, "no such column: {s}", .{display});
            return null;
        }

        // -- type compatibility ----------------------------------------

        fn isNullLiteral(info: ExprInfo) bool {
            return info.literal != null and info.literal.?.is_null;
        }

        fn checkDateLiteral(self: *Self, span: Span, info: ExprInfo) CheckError!void {
            if (!self.dialect.strict_types) return;
            const lit = info.literal orelse return;
            if (!lit.is_string) return;
            if (!validDateLiteral(lit.text)) {
                try self.fail(span, .invalid_literal, lit.text, "invalid datetime literal: '{s}'", .{lit.text});
            }
        }

        fn compareCompat(self: *Self, a: ExprInfo, b: ExprInfo) bool {
            const d = self.dialect;
            if (a.class == .any or b.class == .any) return true;
            if (a.is_param or b.is_param) return true;
            if (isNullLiteral(a) or isNullLiteral(b)) return true;
            if (a.class == b.class) return true;
            if (a.class.isNumericFamily() and b.class.isNumericFamily()) return true;
            const a_texty = a.class == .text or a.class == .datetime;
            const b_texty = b.class == .text or b.class == .datetime;
            if (a_texty and b_texty) {
                if (a.literal != null or b.literal != null) return true;
                return !d.strict_types;
            }
            if ((a.class.isNumericFamily() and b_texty) or (b.class.isNumericFamily() and a_texty)) {
                const lit_side = if (a_texty) a else b;
                if (lit_side.literal) |lit| {
                    if (lit.is_string) return parsesAsNumber(lit.text);
                }
                return false;
            }
            if (a.class == .boolean or b.class == .boolean) {
                const other = if (a.class == .boolean) b else a;
                if (other.class.isNumericFamily()) return !d.strict_types;
                if (other.literal) |lit| {
                    if (lit.is_string) return parsesAsBool(lit.text);
                }
                return false;
            }
            return false;
        }

        fn checkComparison(self: *Self, span: Span, a: ExprInfo, b: ExprInfo) CheckError!void {
            if (a.class == .datetime) try self.checkDateLiteral(span, b);
            if (b.class == .datetime) try self.checkDateLiteral(span, a);
            if (!self.compareCompat(a, b)) {
                try self.fail(span, .type_mismatch, "", "cannot compare {s} with {s}", .{
                    className(a.class), className(b.class),
                });
            }
        }

        fn assignCompat(self: *Self, target: TypeClass, src: ExprInfo, strict_table: bool) bool {
            const d = self.dialect;
            if (isNullLiteral(src)) return true;
            if (src.class == .any or target == .any or src.is_param) return true;
            if (src.class == target) return true;
            if (src.class.isNumericFamily() and target.isNumericFamily()) return true;
            if (target == .blob or src.class == .blob) return false;
            if (target == .boolean and src.class == .integer) return true;
            if (target == .integer and src.class == .boolean) return true;
            if ((target == .text and src.class == .datetime) or
                (target == .datetime and src.class == .text)) return true;
            if (target == .text and src.class.isNumericFamily()) return true;
            if (target == .text and src.class == .boolean) return true;
            if (target.isNumericFamily() and src.class == .text) {
                if (src.literal) |lit| {
                    if (lit.is_string) return parsesAsNumber(lit.text);
                }
                return !d.strict_types and !strict_table;
            }
            if (target == .boolean and src.class == .text) {
                if (src.literal) |lit| {
                    if (lit.is_string) return parsesAsBool(lit.text);
                }
                return !d.strict_types;
            }
            return false;
        }

        fn checkAssignable(self: *Self, span: Span, target: *const ColInfo, src: ExprInfo, strict_table: bool) CheckError!void {
            if (isNullLiteral(src) and !target.nullable) {
                try self.fail(span, .not_null_violation, target.name, "NULL assigned to NOT NULL column: {s}", .{target.name});
                return;
            }
            if (!self.assignCompat(target.class, src, strict_table)) {
                try self.fail(span, .type_mismatch, target.name, "cannot assign {s} to {s} column: {s}", .{
                    className(src.class), className(target.class), target.name,
                });
            }
            if (target.class == .datetime) try self.checkDateLiteral(span, src);
        }

        fn booleanOk(self: *Self, info: ExprInfo) bool {
            if (!self.dialect.strict_types) return true;
            return info.class == .boolean or info.class == .any or info.is_param or isNullLiteral(info);
        }

        fn checkBooleanOperand(self: *Self, span: Span, info: ExprInfo, what: []const u8) CheckError!void {
            if (!self.booleanOk(info)) {
                try self.fail(span, .type_mismatch, "", "{s} operand must be boolean, found {s}", .{
                    what, className(info.class),
                });
            }
        }

        /// Numeric operand rule for arithmetic: returns the
        /// effective class after dialect conversions.
        fn numericOperand(self: *Self, span: Span, info: ExprInfo) CheckError!TypeClass {
            switch (info.class) {
                .integer, .real, .numeric => return info.class,
                .any => return .any,
                .boolean => {
                    if (self.dialect.strict_types) {
                        try self.fail(span, .type_mismatch, "", "boolean operand in arithmetic", .{});
                    }
                    return .integer;
                },
                .text => {
                    if (info.literal) |lit| {
                        if (lit.is_string and parsesAsNumber(lit.text)) return .real;
                    }
                    if (self.dialect.strict_types) {
                        try self.fail(span, .type_mismatch, "", "text operand in arithmetic", .{});
                    }
                    return .real;
                },
                .datetime => {
                    if (self.dialect.strict_types) {
                        try self.fail(span, .type_mismatch, "", "datetime operand in arithmetic", .{});
                        return .any;
                    }
                    return .real;
                },
                .blob => {
                    // SQLite coerces blobs numerically at
                    // runtime; strict dialects reject them.
                    if (self.dialect.strict_types) {
                        try self.fail(span, .type_mismatch, "", "blob operand in arithmetic", .{});
                        return .any;
                    }
                    return .real;
                },
            }
        }

        // -- expression checking ----------------------------------------

        fn literalInfo(self: *Self, lit: ast.Literal) ExprInfo {
            return switch (lit) {
                .null => .{ .class = .any, .nullable = true, .literal = .{ .class = .any, .is_null = true } },
                .true_, .false_ => .{ .class = .boolean, .nullable = false, .literal = .{ .class = .boolean } },
                .number => |text| .{
                    .class = self.dialect.class_of_number_literal(text),
                    .nullable = false,
                    .literal = .{ .class = self.dialect.class_of_number_literal(text), .text = text },
                },
                .string => |text| .{
                    .class = .text,
                    .nullable = false,
                    .literal = .{ .class = .text, .text = text, .is_string = true },
                },
                .blob => .{ .class = .blob, .nullable = false, .literal = .{ .class = .blob } },
                .bit_string => .{ .class = .blob, .nullable = false, .literal = .{ .class = .blob } },
                .current_date => .{
                    .class = .datetime,
                    .nullable = false,
                    .literal = .{ .class = .datetime },
                },
                .current_time => .{
                    .class = .datetime,
                    .nullable = false,
                    .literal = .{ .class = .datetime },
                },
                .current_timestamp => .{
                    .class = .datetime,
                    .nullable = false,
                    .literal = .{ .class = .datetime },
                },
                .current_user, .session_user => .{
                    .class = .text,
                    .nullable = false,
                    .literal = .{ .class = .text },
                },
            };
        }

        pub fn checkExpr(self: *Self, expr: *const Expr, scope: *Scope, ectx: ExprCtx) CheckError!ExprInfo {
            switch (expr.kind) {
                .literal => |lit| return self.literalInfo(lit),
                .parameter => return .{ .class = .any, .nullable = true, .is_param = true },
                .default => return .{ .class = .any, .nullable = true },
                .column => |qn| {
                    var info = try self.resolveColumn(scope, qn, ectx.alias_mode) orelse
                        return .{ .class = .any, .nullable = true };
                    if (ectx.in_agg_arg) {
                        for (info.refs.items()) |*r| r.in_agg = true;
                    }
                    return info;
                },
                .unary => |u| return self.checkUnary(expr, u, scope, ectx),
                .binary => |b| return self.checkBinary(expr, b, scope, ectx),
                .is_null => |n| {
                    var info = try self.checkExpr(n.expr, scope, ectx);
                    info.class = .boolean;
                    info.nullable = false;
                    info.literal = null;
                    info.col_ref = null;
                    return info;
                },
                .is_truth => |t| {
                    var info = try self.checkExpr(t.expr, scope, ectx);
                    try self.checkBooleanOperand(expr.span, info, "IS TRUE/FALSE");
                    info.class = .boolean;
                    info.nullable = false;
                    info.literal = null;
                    info.col_ref = null;
                    return info;
                },
                .is_distinct_from => |d| {
                    const a = try self.checkExpr(d.left, scope, ectx);
                    const b = try self.checkExpr(d.right, scope, ectx);
                    try self.checkComparison(expr.span, a, b);
                    var info: ExprInfo = .{ .class = .boolean, .nullable = false };
                    try info.mergeRefs(self.alloc, a);
                    try info.mergeRefs(self.alloc, b);
                    return info;
                },
                .between => |b| {
                    const v = try self.checkExpr(b.expr, scope, ectx);
                    const lo = try self.checkExpr(b.low, scope, ectx);
                    const hi = try self.checkExpr(b.high, scope, ectx);
                    try self.checkComparison(expr.span, v, lo);
                    try self.checkComparison(expr.span, v, hi);
                    var info: ExprInfo = .{
                        .class = .boolean,
                        .nullable = v.nullable or lo.nullable or hi.nullable,
                    };
                    try info.mergeRefs(self.alloc, v);
                    try info.mergeRefs(self.alloc, lo);
                    try info.mergeRefs(self.alloc, hi);
                    return info;
                },
                .in_ => |in| return self.checkIn(expr, in, scope, ectx),
                .like => |like| {
                    const v = try self.checkExpr(like.expr, scope, ectx);
                    const pat = try self.checkExpr(like.pattern, scope, ectx);
                    var info: ExprInfo = .{
                        .class = .boolean,
                        .nullable = v.nullable or pat.nullable,
                    };
                    try info.mergeRefs(self.alloc, v);
                    try info.mergeRefs(self.alloc, pat);
                    if (like.escape) |esc| {
                        const e = try self.checkExpr(esc, scope, ectx);
                        try info.mergeRefs(self.alloc, e);
                        info.nullable = info.nullable or e.nullable;
                    }
                    if (self.dialect.strict_types) {
                        if (pat.class != .text and pat.class != .any and !pat.is_param and !isNullLiteral(pat)) {
                            try self.fail(expr.span, .type_mismatch, "", "LIKE pattern must be text, found {s}", .{className(pat.class)});
                        }
                        if (v.class != .text and v.class != .any and !v.is_param and !isNullLiteral(v)) {
                            try self.fail(expr.span, .type_mismatch, "", "LIKE operand must be text, found {s}", .{className(v.class)});
                        }
                    }
                    return info;
                },
                .case_ => |c| return self.checkCase(expr, c, scope, ectx),
                .cast => |c| {
                    var info = try self.checkExpr(c.expr, scope, ectx);
                    info.class = try self.typeNameClass(c.type_name);
                    info.literal = null;
                    info.col_ref = null;
                    return info;
                },
                .function_call => |*call| return self.checkFunctionCall(expr.span, call, scope, ectx),
                .extract => |e| {
                    var info = try self.checkExpr(e.source, scope, ectx);
                    if (self.dialect.strict_types) {
                        const field = self.nameText(e.field);
                        if (!knownExtractField(field)) {
                            try self.fail(expr.span, .constraint_violation, field, "unknown EXTRACT field: {s}", .{field});
                        }
                        if (info.class != .datetime and info.class != .any and !info.is_param and !isNullLiteral(info)) {
                            try self.fail(expr.span, .type_mismatch, "", "EXTRACT source must be datetime, found {s}", .{className(info.class)});
                        }
                    } else {
                        try self.noteUnchecked(expr.span, "EXTRACT");
                    }
                    info.class = .numeric;
                    info.literal = null;
                    info.col_ref = null;
                    return info;
                },
                .substring => |s| {
                    var info = try self.checkExpr(s.string, scope, ectx);
                    if (s.from) |f| {
                        const fi = try self.checkExpr(f, scope, ectx);
                        try info.mergeRefs(self.alloc, fi);
                    }
                    if (s.for_) |f| {
                        const fi = try self.checkExpr(f, scope, ectx);
                        try info.mergeRefs(self.alloc, fi);
                    }
                    info.class = .text;
                    info.literal = null;
                    info.col_ref = null;
                    return info;
                },
                .trim => |t| {
                    var info = try self.checkExpr(t.source, scope, ectx);
                    if (t.chars) |c| {
                        const ci = try self.checkExpr(c, scope, ectx);
                        try info.mergeRefs(self.alloc, ci);
                    }
                    info.class = .text;
                    info.literal = null;
                    info.col_ref = null;
                    return info;
                },
                .position => |p| {
                    var info = try self.checkExpr(p.substring, scope, ectx);
                    const b = try self.checkExpr(p.string, scope, ectx);
                    try info.mergeRefs(self.alloc, b);
                    info.class = .integer;
                    info.literal = null;
                    info.col_ref = null;
                    return info;
                },
                .overlay => |o| {
                    var info = try self.checkExpr(o.string, scope, ectx);
                    const p = try self.checkExpr(o.placing, scope, ectx);
                    try info.mergeRefs(self.alloc, p);
                    const f = try self.checkExpr(o.from, scope, ectx);
                    try info.mergeRefs(self.alloc, f);
                    if (o.for_) |fo| {
                        const fi = try self.checkExpr(fo, scope, ectx);
                        try info.mergeRefs(self.alloc, fi);
                    }
                    info.class = .text;
                    info.literal = null;
                    info.col_ref = null;
                    return info;
                },
                .subquery => |q| {
                    const outcome = try self.checkQuery(q, scope);
                    var info: ExprInfo = .{ .has_subquery = true };
                    if (outcome.cols.len != 1) {
                        if (self.dialect.scalar_subquery_multi_col_error) {
                            try self.fail(expr.span, .subquery_arity, "", "scalar subquery returns {d} columns, expected 1", .{outcome.cols.len});
                        } else {
                            try self.noteUnchecked(expr.span, "multi-column scalar subquery");
                        }
                    }
                    if (outcome.cols.len > 0) {
                        info.class = outcome.cols[0].class;
                        info.nullable = true;
                    }
                    return info;
                },
                .exists => |q| {
                    _ = try self.checkQuery(q, scope);
                    return .{ .class = .boolean, .nullable = false, .has_subquery = true };
                },
                .row => |elems| {
                    var info: ExprInfo = .{ .class = .any, .nullable = false };
                    for (elems.constItems()) |e| {
                        const ei = try self.checkExpr(e, scope, ectx);
                        try info.mergeRefs(self.alloc, ei);
                    }
                    return info;
                },
                .array => |a| {
                    var info: ExprInfo = .{ .class = .any, .nullable = false };
                    switch (a) {
                        .elements => |elems| {
                            for (elems.constItems()) |e| {
                                const ei = try self.checkExpr(e, scope, ectx);
                                try info.mergeRefs(self.alloc, ei);
                            }
                        },
                        .query => |q| {
                            _ = try self.checkQuery(q, scope);
                            info.has_subquery = true;
                        },
                    }
                    try self.noteUnchecked(expr.span, "array value type");
                    return info;
                },
                .subscript => |s| {
                    var info = try self.checkExpr(s.base, scope, ectx);
                    if (s.index) |idx| {
                        const ii = try self.checkExpr(idx, scope, ectx);
                        try info.mergeRefs(self.alloc, ii);
                    }
                    if (s.slice) |sl| {
                        if (sl.lower) |lo| {
                            const li = try self.checkExpr(lo, scope, ectx);
                            try info.mergeRefs(self.alloc, li);
                        }
                        if (sl.upper) |hi| {
                            const hi_i = try self.checkExpr(hi, scope, ectx);
                            try info.mergeRefs(self.alloc, hi_i);
                        }
                    }
                    info.class = .any;
                    info.literal = null;
                    info.col_ref = null;
                    return info;
                },
                .field => |f| {
                    var info = try self.checkExpr(f.base, scope, ectx);
                    try self.noteUnchecked(expr.span, "composite field access");
                    info.class = .any;
                    info.literal = null;
                    info.col_ref = null;
                    return info;
                },
                .collate => |c| {
                    var info = try self.checkExpr(c.expr, scope, ectx);
                    const cname = self.nameText(c.name);
                    if (!self.dialect.strict_types) {
                        const known = std.ascii.eqlIgnoreCase(cname, "binary") or
                            std.ascii.eqlIgnoreCase(cname, "nocase") or
                            std.ascii.eqlIgnoreCase(cname, "rtrim");
                        if (!known) {
                            try self.fail(expr.span, .constraint_violation, cname, "no such collation sequence: {s}", .{cname});
                        }
                    } else {
                        try self.noteUnchecked(expr.span, "collation name");
                    }
                    info.literal = null;
                    info.col_ref = null;
                    return info;
                },
                .typed_literal => |t| {
                    const class = try self.typeNameClass(t.type_name);
                    if (class == .datetime) {
                        try self.checkDateLiteral(expr.span, .{
                            .class = .text,
                            .literal = .{ .class = .text, .text = t.value, .is_string = true },
                        });
                    }
                    return .{
                        .class = class,
                        .nullable = false,
                        .literal = .{ .class = class, .text = t.value, .is_string = class == .text },
                    };
                },
                .quantified => |q| {
                    const a = try self.checkExpr(q.left, scope, ectx);
                    var info: ExprInfo = .{ .class = .boolean, .nullable = a.nullable };
                    try info.mergeRefs(self.alloc, a);
                    if (q.right.kind == .subquery) {
                        const outcome = try self.checkQuery(q.right.kind.subquery, scope);
                        info.has_subquery = true;
                        if (outcome.cols.len != 1) {
                            try self.fail(expr.span, .subquery_arity, "", "quantified subquery returns {d} columns, expected 1", .{outcome.cols.len});
                        } else {
                            try self.checkComparison(expr.span, a, .{ .class = outcome.cols[0].class, .nullable = outcome.cols[0].nullable });
                        }
                    } else {
                        const b = try self.checkExpr(q.right, scope, ectx);
                        try info.mergeRefs(self.alloc, b);
                        info.nullable = info.nullable or b.nullable;
                        try self.checkComparison(expr.span, a, b);
                    }
                    return info;
                },
            }
        }

        fn knownExtractField(field: []const u8) bool {
            const fields = [_][]const u8{
                "year", "month", "day", "hour", "minute", "second", "epoch",
                "dow", "doy", "quarter", "week", "isodow", "isoyear",
                "century", "decade", "millennium", "microseconds",
                "milliseconds", "timezone", "timezone_hour", "timezone_minute",
            };
            for (fields) |f| {
                if (std.ascii.eqlIgnoreCase(f, field)) return true;
            }
            return false;
        }

        fn checkUnary(self: *Self, expr: *const Expr, u: Expr.Unary, scope: *Scope, ectx: ExprCtx) CheckError!ExprInfo {
            var info = try self.checkExpr(u.expr, scope, ectx);
            info.literal = null;
            info.col_ref = null;
            switch (u.op) {
                .neg, .pos => {
                    info.class = try self.numericOperand(expr.span, info);
                },
                .not_ => {
                    try self.checkBooleanOperand(expr.span, info, "NOT");
                    info.class = .boolean;
                },
                .bit_not => {
                    info.class = .integer;
                },
                .abs => {
                    info.class = try self.numericOperand(expr.span, info);
                },
                .sqrt, .cbrt => {
                    _ = try self.numericOperand(expr.span, info);
                    info.class = .real;
                },
            }
            return info;
        }

        fn checkBinary(self: *Self, expr: *const Expr, b: Expr.Binary, scope: *Scope, ectx: ExprCtx) CheckError!ExprInfo {
            switch (b.op) {
                .eq, .ne, .lt, .le, .gt, .ge => {
                    return self.checkComparisonExpr(expr, b, scope, ectx);
                },
                else => {},
            }
            const a = try self.checkExpr(b.left, scope, ectx);
            const r = try self.checkExpr(b.right, scope, ectx);
            var info: ExprInfo = .{ .nullable = a.nullable or r.nullable };
            try info.mergeRefs(self.alloc, a);
            try info.mergeRefs(self.alloc, r);
            switch (b.op) {
                .and_, .or_ => {
                    try self.checkBooleanOperand(expr.span, a, "AND/OR");
                    try self.checkBooleanOperand(expr.span, r, "AND/OR");
                    info.class = .boolean;
                },
                .add, .sub, .mul, .div, .mod => {
                    if (self.dialect.strict_types and
                        ((a.class == .datetime and r.class == .integer) or
                            (r.class == .datetime and a.class == .integer and b.op == .add)))
                    {
                        info.class = .datetime;
                    } else if (self.dialect.strict_types and a.class == .datetime and r.class == .datetime and b.op == .sub) {
                        info.class = .integer;
                    } else {
                        const ac = try self.numericOperand(expr.span, a);
                        const rc = try self.numericOperand(expr.span, r);
                        info.class = if (ac == .any or rc == .any) .any else numericJoin(ac, rc);
                        if (b.op == .div and ac == .integer and rc == .integer) info.class = .integer;
                    }
                },
                .pow => {
                    _ = try self.numericOperand(expr.span, a);
                    _ = try self.numericOperand(expr.span, r);
                    info.class = .real;
                },
                .bit_and, .bit_or, .shift_left, .shift_right => {
                    info.class = .integer;
                },
                .concat => {
                    info.class = .text;
                },
                .json_arrow => info.class = .any,
                .json_arrow_text => info.class = .text,
                .json_path => info.class = .any,
                .json_path_text => info.class = .text,
                .contains, .contained_by, .key_exists, .key_exists_any, .key_exists_all => {
                    info.class = .boolean;
                },
                .regex_match, .regex_imatch, .regex_not_match, .regex_not_imatch, .starts_with, .at_at => {
                    if (self.dialect.strict_types) {
                        if (r.class != .text and r.class != .any and !r.is_param and !isNullLiteral(r)) {
                            try self.fail(expr.span, .type_mismatch, "", "pattern operand must be text, found {s}", .{className(r.class)});
                        }
                    }
                    info.class = .boolean;
                },
                .custom => {
                    try self.noteUnchecked(expr.span, "custom operator");
                    info.class = .any;
                },
                .eq, .ne, .lt, .le, .gt, .ge => unreachable,
            }
            return info;
        }

        /// Comparison with row-value awareness. Operands are
        /// checked exactly once.
        fn checkComparisonExpr(self: *Self, expr: *const Expr, b: Expr.Binary, scope: *Scope, ectx: ExprCtx) CheckError!ExprInfo {
            var info: ExprInfo = .{ .class = .boolean, .nullable = false };
            const left_row = b.left.kind == .row;
            const right_row = b.right.kind == .row;
            if (left_row and right_row) {
                const le = b.left.kind.row.constItems();
                const re = b.right.kind.row.constItems();
                if (le.len != re.len) {
                    try self.fail(expr.span, .arity_mismatch, "", "row comparison arity mismatch: {d} vs {d}", .{ le.len, re.len });
                }
                const n = @min(le.len, re.len);
                for (le[0..n], re[0..n]) |x, y| {
                    const xi = try self.checkExpr(x, scope, ectx);
                    const yi = try self.checkExpr(y, scope, ectx);
                    try info.mergeRefs(self.alloc, xi);
                    try info.mergeRefs(self.alloc, yi);
                    info.nullable = info.nullable or xi.nullable or yi.nullable;
                    try self.checkComparison(expr.span, xi, yi);
                }
                for (le[n..]) |x| {
                    const xi = try self.checkExpr(x, scope, ectx);
                    try info.mergeRefs(self.alloc, xi);
                }
                for (re[n..]) |y| {
                    const yi = try self.checkExpr(y, scope, ectx);
                    try info.mergeRefs(self.alloc, yi);
                }
                return info;
            }
            if (left_row != right_row) {
                const row_expr = if (left_row) b.left else b.right;
                const other_expr = if (left_row) b.right else b.left;
                if (other_expr.kind == .subquery) {
                    const outcome = try self.checkQuery(other_expr.kind.subquery, scope);
                    info.has_subquery = true;
                    const row_len = row_expr.kind.row.len;
                    if (outcome.cols.len != row_len) {
                        try self.fail(expr.span, .arity_mismatch, "", "row comparison arity mismatch: {d} vs {d}", .{ row_len, outcome.cols.len });
                    }
                    const n = @min(row_len, outcome.cols.len);
                    for (row_expr.kind.row.constItems()[0..n], outcome.cols[0..n]) |x, col| {
                        const xi = try self.checkExpr(x, scope, ectx);
                        try info.mergeRefs(self.alloc, xi);
                        try self.checkComparison(expr.span, xi, .{ .class = col.class, .nullable = col.nullable });
                    }
                    info.nullable = true;
                    return info;
                }
                const ri = try self.checkExpr(row_expr, scope, ectx);
                const oi = try self.checkExpr(other_expr, scope, ectx);
                try info.mergeRefs(self.alloc, ri);
                try info.mergeRefs(self.alloc, oi);
                try self.fail(expr.span, .arity_mismatch, "", "row value compared with scalar value", .{});
                return info;
            }
            const a = try self.checkExpr(b.left, scope, ectx);
            const r = try self.checkExpr(b.right, scope, ectx);
            try info.mergeRefs(self.alloc, a);
            try info.mergeRefs(self.alloc, r);
            info.nullable = a.nullable or r.nullable;
            try self.checkComparison(expr.span, a, r);
            return info;
        }

        fn checkIn(self: *Self, expr: *const Expr, in: Expr.In, scope: *Scope, ectx: ExprCtx) CheckError!ExprInfo {
            var info: ExprInfo = .{ .class = .boolean, .nullable = false };
            const lhs_is_row = in.expr.kind == .row;
            const lhs_arity: usize = if (lhs_is_row) in.expr.kind.row.len else 1;
            var lhs_infos: SmallVector(ExprInfo, 4) = .{};
            if (lhs_is_row) {
                for (in.expr.kind.row.constItems()) |e| {
                    const ei = try self.checkExpr(e, scope, ectx);
                    try info.mergeRefs(self.alloc, ei);
                    info.nullable = info.nullable or ei.nullable;
                    try lhs_infos.append(self.alloc, ei);
                }
            } else {
                const li = try self.checkExpr(in.expr, scope, ectx);
                try info.mergeRefs(self.alloc, li);
                info.nullable = li.nullable;
                try lhs_infos.append(self.alloc, li);
            }
            switch (in.source) {
                .list => |elems| {
                    for (elems.constItems()) |e| {
                        if (lhs_is_row) {
                            if (e.kind != .row or e.kind.row.len != lhs_arity) {
                                try self.fail(e.span, .arity_mismatch, "", "IN list element arity mismatch", .{});
                                const ei = try self.checkExpr(e, scope, ectx);
                                try info.mergeRefs(self.alloc, ei);
                                continue;
                            }
                            for (e.kind.row.constItems(), lhs_infos.constItems()) |x, li| {
                                const xi = try self.checkExpr(x, scope, ectx);
                                try info.mergeRefs(self.alloc, xi);
                                info.nullable = info.nullable or xi.nullable;
                                try self.checkComparison(expr.span, li, xi);
                            }
                        } else {
                            const ei = try self.checkExpr(e, scope, ectx);
                            try info.mergeRefs(self.alloc, ei);
                            info.nullable = info.nullable or ei.nullable;
                            try self.checkComparison(expr.span, lhs_infos.constItems()[0], ei);
                        }
                    }
                },
                .query => |q| {
                    const outcome = try self.checkQuery(q, scope);
                    info.has_subquery = true;
                    if (outcome.cols.len != lhs_arity) {
                        try self.fail(expr.span, .arity_mismatch, "", "IN subquery returns {d} columns, expected {d}", .{ outcome.cols.len, lhs_arity });
                    } else {
                        for (outcome.cols, lhs_infos.constItems()) |col, li| {
                            try self.checkComparison(expr.span, li, .{ .class = col.class, .nullable = col.nullable });
                        }
                    }
                },
                .table => |qn| {
                    if (try self.resolveTable(qn)) |table| {
                        if (table.columns.len != lhs_arity) {
                            try self.fail(expr.span, .arity_mismatch, "", "IN table has {d} columns, expected {d}", .{ table.columns.len, lhs_arity });
                        } else {
                            for (table.columns, lhs_infos.constItems()) |col, li| {
                                try self.checkComparison(expr.span, li, .{ .class = col.class, .nullable = col.nullable });
                            }
                        }
                    }
                },
                .table_function => |*call| {
                    _ = try self.checkFunctionCall(expr.span, call, scope, ectx);
                    try self.noteUnchecked(expr.span, "IN table function");
                },
            }
            return info;
        }

        fn checkCase(self: *Self, expr: *const Expr, c: Expr.Case, scope: *Scope, ectx: ExprCtx) CheckError!ExprInfo {
            var info: ExprInfo = .{ .class = .any, .nullable = c.else_ == null };
            var operand: ?ExprInfo = null;
            if (c.operand) |op| {
                operand = try self.checkExpr(op, scope, ectx);
                try info.mergeRefs(self.alloc, operand.?);
                info.nullable = info.nullable or operand.?.nullable;
            }
            var result_class: ?TypeClass = null;
            for (c.whens.constItems()) |when| {
                const cond = try self.checkExpr(when.condition, scope, ectx);
                try info.mergeRefs(self.alloc, cond);
                if (operand) |op| {
                    try self.checkComparison(expr.span, op, cond);
                } else {
                    try self.checkBooleanOperand(expr.span, cond, "WHEN");
                }
                const res = try self.checkExpr(when.result, scope, ectx);
                try info.mergeRefs(self.alloc, res);
                info.nullable = info.nullable or res.nullable;
                result_class = try self.joinCaseResult(expr.span, result_class, res);
            }
            if (c.else_) |e| {
                const res = try self.checkExpr(e, scope, ectx);
                try info.mergeRefs(self.alloc, res);
                info.nullable = info.nullable or res.nullable;
                result_class = try self.joinCaseResult(expr.span, result_class, res);
            }
            info.class = result_class orelse .any;
            return info;
        }

        fn joinCaseResult(self: *Self, span: Span, current: ?TypeClass, res: ExprInfo) CheckError!?TypeClass {
            if (isNullLiteral(res)) return current;
            const cur = current orelse return res.class;
            if (joinClasses(self.dialect, cur, res.class)) |joined| return joined;
            try self.fail(span, .type_mismatch, "", "CASE branches have incompatible types: {s} and {s}", .{
                className(cur), className(res.class),
            });
            return .any;
        }

        fn checkFunctionCall(self: *Self, span: Span, call: *const ast.FunctionCall, scope: *Scope, ectx: ExprCtx) CheckError!ExprInfo {
            const name_parts = call.name.parts.constItems();
            const name_text = self.nameText(name_parts[name_parts.len - 1]);
            var lower_buf: [128]u8 = undefined;
            const lower = std.ascii.lowerString(&lower_buf, name_text);
            const fn_name = try self.alloc.dupe(u8, lower);

            var qualified_known = true;
            if (name_parts.len > 1) {
                const schema_key = try self.nameKey(name_parts[name_parts.len - 2]);
                qualified_known = self.dialect.isKnownSchema(schema_key) or
                    std.mem.eql(u8, schema_key, "pg_catalog");
                if (!qualified_known) {
                    try self.noteUnchecked(span, "schema-qualified function");
                }
            }
            const builtin = if (qualified_known) lookupBuiltin(fn_name, self.dialect) else null;

            const arg_count = call.args.len;
            const is_aggregate = if (builtin) |f|
                f.aggregate and (!f.minmax or arg_count == 1 or self.dialect.strict_types)
            else
                false;

            var info: ExprInfo = .{ .class = .any, .nullable = true };
            var arg_infos: SmallVector(ExprInfo, 4) = .{};
            const arg_ectx: ExprCtx = .{
                .allow_agg = false,
                .allow_window = false,
                .in_agg_arg = ectx.in_agg_arg or is_aggregate,
                .alias_mode = ectx.alias_mode,
            };
            if (call.star) {
                if (!std.mem.eql(u8, fn_name, "count")) {
                    try self.fail(span, .function_arity, name_text, "star argument is only valid for count: {s}", .{name_text});
                }
            }
            for (call.args.constItems()) |arg| {
                const arg_expr = switch (arg) {
                    .expr => |e| e,
                    .named => |n| blk: {
                        try self.noteUnchecked(span, "named function argument");
                        break :blk n.value;
                    },
                };
                const ai = try self.checkExpr(arg_expr, scope, arg_ectx);
                try info.mergeRefs(self.alloc, ai);
                if (ai.has_agg) {
                    try self.fail(span, .aggregate_misuse, name_text, "nested aggregate function: {s}", .{name_text});
                }
                if (ai.has_window) {
                    try self.fail(span, .aggregate_misuse, name_text, "window function in function argument: {s}", .{name_text});
                }
                try arg_infos.append(self.alloc, ai);
            }
            for (call.order_by.constItems()) |term| {
                const ti = try self.checkExpr(term.expr, scope, arg_ectx);
                try info.mergeRefs(self.alloc, ti);
            }
            if (call.filter) |filter_expr| {
                const fi = try self.checkExpr(filter_expr, scope, arg_ectx);
                try info.mergeRefs(self.alloc, fi);
                try self.checkBooleanOperand(span, fi, "FILTER");
                if (!is_aggregate) {
                    try self.fail(span, .aggregate_misuse, name_text, "FILTER requires an aggregate function: {s}", .{name_text});
                }
            }
            if (call.within_group) |wg| {
                for (wg.constItems()) |term| {
                    const ti = try self.checkExpr(term.expr, scope, arg_ectx);
                    try info.mergeRefs(self.alloc, ti);
                }
                if (!is_aggregate) {
                    try self.fail(span, .aggregate_misuse, name_text, "WITHIN GROUP requires an aggregate function: {s}", .{name_text});
                }
            }

            if (builtin) |f| {
                if (!call.star) {
                    if (arg_count < f.min_args or (f.max_args != null and arg_count > f.max_args.?)) {
                        try self.fail(span, .function_arity, name_text, "wrong number of arguments to function {s}: {d}", .{ name_text, arg_count });
                    }
                }
                if (call.distinct and !is_aggregate and self.dialect.strict_types) {
                    // SQLite accepts DISTINCT in any function
                    // call (a no-op for scalar functions).
                    try self.fail(span, .aggregate_misuse, name_text, "DISTINCT requires an aggregate function: {s}", .{name_text});
                }
                info.class = self.fnReturnClass(f, arg_infos.constItems());
                info.nullable = self.fnNullable(f, arg_infos.constItems());
            } else {
                switch (self.options.unknown_functions) {
                    .unchecked => try self.noteUnchecked(span, "unknown function"),
                    .@"error" => try self.fail(span, .unknown_function, name_text, "no such function: {s}", .{name_text}),
                }
                info.class = .any;
                info.nullable = true;
            }

            if (call.over) |window| {
                try self.checkWindowSpec(window, scope);
                info.has_window = true;
                if (is_aggregate) info.has_agg = false;
                if (builtin) |f| {
                    if (!f.aggregate and !f.window_only) {
                        try self.fail(span, .aggregate_misuse, name_text, "OVER requires an aggregate or window function: {s}", .{name_text});
                    }
                }
            } else if (builtin) |f| {
                if (f.window_only) {
                    try self.fail(span, .aggregate_misuse, name_text, "window function requires OVER: {s}", .{name_text});
                }
                if (is_aggregate) {
                    info.has_agg = true;
                    if (!ectx.allow_agg) {
                        try self.fail(span, .aggregate_misuse, name_text, "aggregate function not allowed here: {s}", .{name_text});
                    }
                }
            }
            if (info.has_window and !ectx.allow_window) {
                try self.fail(span, .aggregate_misuse, name_text, "window function not allowed here: {s}", .{name_text});
            }
            return info;
        }

        fn checkWindowSpec(self: *Self, window: ast.Window, scope: *Scope) CheckError!void {
            if (window.name != null and window.partition_by.len == 0 and
                window.order_by.len == 0 and window.frame == null)
            {
                try self.noteUnchecked(window.span, "named window reference");
            }
            const ectx: ExprCtx = .{ .allow_agg = false, .allow_window = false };
            for (window.partition_by.constItems()) |e| {
                _ = try self.checkExpr(e, scope, ectx);
            }
            for (window.order_by.constItems()) |term| {
                _ = try self.checkExpr(term.expr, scope, ectx);
            }
            if (window.frame) |frame| {
                try self.checkFrameBound(frame.start, scope, ectx);
                if (frame.end) |end| try self.checkFrameBound(end, scope, ectx);
                if (frame.exclude != null) {
                    try self.noteUnchecked(window.span, "window frame exclusion");
                }
            }
        }

        fn checkFrameBound(self: *Self, bound: ast.Window.Bound, scope: *Scope, ectx: ExprCtx) CheckError!void {
            switch (bound) {
                .preceding, .following => |e| {
                    _ = try self.checkExpr(e, scope, ectx);
                },
                else => {},
            }
        }

        fn fnReturnClass(self: *Self, f: BuiltinFn, args: []const ExprInfo) TypeClass {
            switch (f.ret) {
                .fixed_integer => return .integer,
                .fixed_real => return .real,
                .fixed_numeric => return .numeric,
                .fixed_text => return .text,
                .fixed_blob => return .blob,
                .fixed_boolean => return .boolean,
                .fixed_datetime => return .datetime,
                .fixed_any => return .any,
                .first_arg => return if (args.len > 0) args[0].class else .any,
                .promote_numeric => {
                    if (args.len == 0) return .any;
                    var result: TypeClass = .integer;
                    var saw_any = false;
                    var saw_numeric = false;
                    for (args) |a| {
                        if (a.class == .any or a.is_param) saw_any = true;
                        if (a.class.isNumericFamily()) {
                            result = numericJoin(result, a.class);
                            saw_numeric = true;
                        }
                    }
                    if (!saw_numeric) return .any;
                    return if (saw_any and result == .integer) .any else result;
                },
                .coalesce_join => {
                    var result: ?TypeClass = null;
                    for (args) |a| {
                        if (isNullLiteral(a)) continue;
                        if (result) |cur| {
                            result = joinClasses(self.dialect, cur, a.class) orelse .any;
                        } else {
                            result = a.class;
                        }
                    }
                    return result orelse .any;
                },
                .sum_promote => {
                    if (args.len == 0) return .any;
                    return switch (args[0].class) {
                        .integer => if (self.dialect.strict_types) .numeric else .integer,
                        .real => .real,
                        .numeric => .numeric,
                        else => .any,
                    };
                },
                .dialect_random => return if (self.dialect.strict_types) .real else .integer,
            }
        }

        fn fnNullable(self: *Self, f: BuiltinFn, args: []const ExprInfo) bool {
            _ = self;
            switch (f.nullable) {
                .never => return false,
                .always => return true,
                .coalesce => {
                    for (args) |a| {
                        if (!a.nullable) return false;
                    }
                    return true;
                },
                .any_arg => {
                    for (args) |a| {
                        if (a.nullable) return true;
                    }
                    return false;
                },
            }
        }

        // -- grouping validation -----------------------------------------

        /// Structural key for GROUP BY expression matching:
        /// the source slice with whitespace removed and ASCII
        /// lowercased.
        fn exprKey(self: *Self, expr: *const Expr) CheckError![]const u8 {
            const slice = expr.span.slice(self.source);
            var out: SmallVector(u8, 32) = .{};
            for (slice) |c| {
                if (c == ' ' or c == '\t' or c == '\n' or c == '\r') continue;
                try out.append(self.alloc, std.ascii.toLower(c));
            }
            return self.finish(u8, 32, &out);
        }

        /// Validate one expression's refs against the group
        /// set. Non-strict dialects allow bare columns.
        fn checkGrouped(self: *Self, expr: *const Expr, info: ExprInfo, group: *const GroupCtx, what: []const u8) CheckError!void {
            if (!self.dialect.strict_types) return;
            if (group.hasExprKey(try self.exprKey(expr))) return;
            for (info.refs.constItems()) |ref| {
                if (ref.in_agg) continue;
                if (!group.hasCol(ref.resolved)) {
                    try self.fail(expr.span, .ungrouped_column, ref.resolved.display, "column {s} must appear in GROUP BY or be used in an aggregate ({s})", .{ ref.resolved.display, what });
                    return;
                }
            }
        }

        fn checkNoAggWindow(self: *Self, span: Span, info: ExprInfo, what: []const u8) CheckError!void {
            if (info.has_agg) {
                try self.fail(span, .aggregate_misuse, "", "aggregate function not allowed in {s}", .{what});
            }
            if (info.has_window) {
                try self.fail(span, .aggregate_misuse, "", "window function not allowed in {s}", .{what});
            }
        }

        // -- query checking ----------------------------------------------

        pub fn checkQuery(self: *Self, query: *const Query, outer: ?*Scope) CheckError!QueryOutcome {
            const scope = try self.newScope(outer);
            if (query.with) |with| {
                for (with.ctes.constItems()) |cte| {
                    try self.registerCte(scope, cte, with.recursive);
                }
            }
            const outcome = try self.checkQueryBody(query.body, scope);
            if (query.order_by.len > 0) {
                try self.checkOrderBy(query.order_by.constItems(), outcome);
            }
            if (query.limit) |limit| {
                const limit_scope = outcome.order_scope orelse scope;
                if (limit.count) |count| try self.checkLimitExpr(count, limit_scope, "LIMIT");
                if (limit.offset) |offset| try self.checkLimitExpr(offset, limit_scope, "OFFSET");
            }
            return outcome;
        }

        fn registerCte(self: *Self, scope: *Scope, cte: ast.Cte, recursive: bool) CheckError!void {
            const key = try self.nameKey(cte.name);
            if (recursive) {
                // Pre-register so the body can reference the
                // CTE itself; columns come from the explicit
                // list or the anchor branch.
                var cols: SmallVector(ColInfo, 8) = .{};
                if (cte.columns.len > 0) {
                    for (cte.columns.constItems()) |col| {
                        try cols.append(self.alloc, .{
                            .name = self.nameText(col),
                            .key = try self.nameKey(col),
                            .class = .any,
                            .nullable = true,
                        });
                    }
                } else {
                    const anchor = try self.checkQueryBodyFirstBranch(cte.query.body, scope);
                    for (anchor.cols) |rc| {
                        try cols.append(self.alloc, .{
                            .name = rc.name,
                            .key = try self.rawKey(rc.name),
                            .class = rc.class,
                            .nullable = rc.nullable,
                        });
                    }
                }
                try scope.ctes.append(self.alloc, .{
                    .key = key,
                    .display = self.nameText(cte.name),
                    .cols = try self.finish(ColInfo, 8, &cols),
                });
                const outcome = try self.checkQuery(cte.query, scope);
                if (outcome.cols.len != cols.len) {
                    try self.fail(cte.span, .arity_mismatch, self.nameText(cte.name), "recursive CTE column count mismatch: {d} vs {d}", .{ cols.len, outcome.cols.len });
                }
                return;
            }
            const outcome = try self.checkQuery(cte.query, scope);
            var col_infos: SmallVector(ColInfo, 8) = .{};
            if (cte.columns.len > 0) {
                if (cte.columns.len != outcome.cols.len) {
                    try self.fail(cte.span, .arity_mismatch, self.nameText(cte.name), "CTE column list has {d} names for {d} columns", .{ cte.columns.len, outcome.cols.len });
                }
                for (cte.columns.constItems(), 0..) |col, i| {
                    const src = if (i < outcome.cols.len) outcome.cols[i] else ResultColumn{ .name = "?", .class = .any, .nullable = true };
                    try col_infos.append(self.alloc, .{
                        .name = self.nameText(col),
                        .key = try self.nameKey(col),
                        .class = src.class,
                        .nullable = src.nullable,
                    });
                }
            } else {
                for (outcome.cols) |rc| {
                    try col_infos.append(self.alloc, .{
                        .name = rc.name,
                        .key = try self.rawKey(rc.name),
                        .class = rc.class,
                        .nullable = rc.nullable,
                    });
                }
            }
            try scope.ctes.append(self.alloc, .{
                .key = key,
                .display = self.nameText(cte.name),
                .cols = try self.finish(ColInfo, 8, &col_infos),
            });
        }

        /// The anchor branch of a recursive CTE body.
        fn checkQueryBodyFirstBranch(self: *Self, body: *const ast.QueryBody, scope: *Scope) CheckError!QueryOutcome {
            switch (body.kind) {
                .select => |*core| return self.checkSelectCore(core, scope),
                .values => |rows| return .{ .cols = try self.checkValues(rows, scope) },
                .set_op => |set| return self.checkQueryBodyFirstBranch(set.left, scope),
                .paren => |inner| return self.checkQuery(inner, scope),
            }
        }

        fn checkQueryBody(self: *Self, body: *const ast.QueryBody, scope: *Scope) CheckError!QueryOutcome {
            switch (body.kind) {
                .select => |*core| return self.checkSelectCore(core, scope),
                .values => |rows| return .{ .cols = try self.checkValues(rows, scope) },
                .set_op => |set| {
                    const left = try self.checkQueryBody(set.left, scope);
                    const right = try self.checkQueryBody(set.right, scope);
                    if (left.cols.len != right.cols.len) {
                        try self.fail(body.span, .arity_mismatch, "", "set operation column count mismatch: {d} vs {d}", .{ left.cols.len, right.cols.len });
                        return .{ .cols = left.cols };
                    }
                    var joined: SmallVector(ResultColumn, 8) = .{};
                    for (left.cols, right.cols) |l, r| {
                        const class = joinClasses(self.dialect, l.class, r.class) orelse blk: {
                            try self.fail(body.span, .type_mismatch, "", "set operation column types are incompatible: {s} and {s}", .{ className(l.class), className(r.class) });
                            break :blk .any;
                        };
                        try joined.append(self.alloc, .{
                            .name = l.name,
                            .class = class,
                            .nullable = l.nullable or r.nullable,
                        });
                    }
                    return .{ .cols = try self.finish(ResultColumn, 8, &joined) };
                },
                .paren => |inner| return self.checkQuery(inner, scope),
            }
        }

        fn checkValues(self: *Self, rows: []const SmallVector(*Expr, 4), scope: *Scope) CheckError![]const ResultColumn {
            const ectx: ExprCtx = .{ .allow_agg = false, .allow_window = false };
            var result: SmallVector(ResultColumn, 8) = .{};
            var width: ?usize = null;
            for (rows) |row| {
                if (width) |w| {
                    if (row.len != w) {
                        const span = if (row.len > 0) row.constItems()[0].span else Span{ .start = 0, .len = 0 };
                        try self.fail(span, .arity_mismatch, "", "VALUES row has {d} expressions, expected {d}", .{ row.len, w });
                    }
                } else {
                    width = row.len;
                    for (0..row.len) |i| {
                        const name = try std.fmt.allocPrint(self.alloc, "column{d}", .{i + 1});
                        try result.append(self.alloc, .{ .name = name, .class = .any, .nullable = true });
                    }
                }
                for (row.constItems(), 0..) |expr, i| {
                    const info = try self.checkExpr(expr, scope, ectx);
                    if (i < result.len) {
                        var slot = &result.items()[i];
                        slot.class = joinClasses(self.dialect, slot.class, info.class) orelse .any;
                        slot.nullable = slot.nullable or info.nullable;
                    }
                }
            }
            return self.finish(ResultColumn, 8, &result);
        }

        fn resultAliases(self: *Self, cols: []const ResultColumn) CheckError![]const AliasEntry {
            var out: SmallVector(AliasEntry, 8) = .{};
            for (cols, 0..) |c, i| {
                try out.append(self.alloc, .{
                    .key = try self.rawKey(c.name),
                    .index = i,
                    .class = c.class,
                    .nullable = c.nullable,
                });
            }
            return self.finish(AliasEntry, 8, &out);
        }

        fn checkOrderBy(self: *Self, terms: []const ast.OrderItem, outcome: QueryOutcome) CheckError!void {
            const saved_aliases = self.aliases;
            defer self.aliases = saved_aliases;
            self.aliases = try self.resultAliases(outcome.cols);
            const empty_scope = try self.newScope(null);
            const scope = outcome.order_scope orelse empty_scope;
            const ectx: ExprCtx = .{ .allow_agg = true, .allow_window = true, .alias_mode = .first };
            for (terms) |term| {
                if (term.expr.kind == .literal and term.expr.kind.literal == .number) {
                    if (parseOrdinal(term.expr.kind.literal.number)) |ordinal| {
                        if (ordinal < 1 or ordinal > outcome.cols.len) {
                            try self.fail(term.expr.span, .ordinal_out_of_range, term.expr.kind.literal.number, "ORDER BY position {d} is out of range (1..{d})", .{ ordinal, outcome.cols.len });
                        }
                        continue;
                    }
                }
                const info = try self.checkExpr(term.expr, scope, ectx);
                if (outcome.group) |group| {
                    try self.checkGrouped(term.expr, info, group, "ORDER BY");
                } else if (outcome.has_agg and self.dialect.strict_types) {
                    for (info.refs.constItems()) |ref| {
                        if (!ref.in_agg) {
                            try self.fail(term.expr.span, .ungrouped_column, ref.resolved.display, "column {s} must appear in GROUP BY or be used in an aggregate (ORDER BY)", .{ref.resolved.display});
                            break;
                        }
                    }
                }
            }
        }

        fn checkLimitExpr(self: *Self, expr: *const Expr, scope: *Scope, what: []const u8) CheckError!void {
            const info = try self.checkExpr(expr, scope, .{ .allow_agg = false, .allow_window = false });
            if (info.refs.len > 0) {
                try self.fail(expr.span, .type_mismatch, "", "{s} must not reference columns", .{what});
                return;
            }
            if (info.class != .integer and info.class != .any and !info.is_param) {
                try self.fail(expr.span, .type_mismatch, "", "{s} must be an integer, found {s}", .{ what, className(info.class) });
            }
        }

        // -- table expressions -------------------------------------------

        fn applyAliasCols(self: *Self, cols: []const ColInfo, alias: ast.TableAlias) CheckError![]const ColInfo {
            if (alias.columns.len == 0) return cols;
            if (alias.columns.len > cols.len) {
                try self.fail(alias.span, .arity_mismatch, self.nameText(alias.name), "alias column list has {d} names for {d} columns", .{ alias.columns.len, cols.len });
            }
            var out: SmallVector(ColInfo, 8) = .{};
            for (cols, 0..) |c, i| {
                var renamed = c;
                if (i < alias.columns.len) {
                    const col_name = alias.columns.constItems()[i];
                    renamed.name = self.nameText(col_name);
                    renamed.key = try self.nameKey(col_name);
                }
                try out.append(self.alloc, renamed);
            }
            return self.finish(ColInfo, 8, &out);
        }

        fn bindingFromCols(self: *Self, cols: []const ColInfo, alias: ?ast.TableAlias, base_key: []const u8, base_display: []const u8, table: ?*const Table) CheckError!Binding {
            var finished = cols;
            var key = base_key;
            var display = base_display;
            if (alias) |a| {
                key = try self.nameKey(a.name);
                display = self.nameText(a.name);
                finished = try self.applyAliasCols(cols, a);
            }
            return self.makeBinding(key, display, finished, table);
        }

        fn colsFromResult(self: *Self, cols: []const ResultColumn) CheckError![]const ColInfo {
            var col_infos: SmallVector(ColInfo, 8) = .{};
            for (cols) |rc| {
                try col_infos.append(self.alloc, .{
                    .name = rc.name,
                    .key = try self.rawKey(rc.name),
                    .class = rc.class,
                    .nullable = rc.nullable,
                });
            }
            return self.finish(ColInfo, 8, &col_infos);
        }

        fn addTableExpr(self: *Self, scope: *Scope, table_expr: *const ast.TableExpr, query_scope: *Scope) CheckError!void {
            switch (table_expr.kind) {
                .table => |t| {
                    if (t.indexed_by != null or t.not_indexed) {
                        try self.noteUnchecked(table_expr.span, "INDEXED BY");
                    }
                    const parts = t.name.parts.constItems();
                    // A CTE with this name shadows the schema
                    // table.
                    if (parts.len == 1) {
                        const key = try self.nameKey(parts[0]);
                        if (findCte(scope, key)) |cte| {
                            try scope.bindings.append(self.alloc, try self.bindingFromCols(cte.cols, t.alias, cte.key, cte.display, null));
                            return;
                        }
                    }
                    const table = try self.resolveTable(t.name) orelse return;
                    const cols = try self.tableCols(table);
                    const display = self.nameText(parts[parts.len - 1]);
                    try scope.bindings.append(self.alloc, try self.bindingFromCols(cols, t.alias, table.key, display, table));
                },
                .subquery => |s| {
                    const outer = if (table_expr.lateral) scope else query_scope;
                    const outcome = try self.checkQuery(s.query, outer);
                    if (s.alias == null and self.dialect.strict_types) {
                        try self.fail(table_expr.span, .missing_alias, "", "subquery in FROM must have an alias", .{});
                    }
                    const cols = try self.colsFromResult(outcome.cols);
                    try scope.bindings.append(self.alloc, try self.bindingFromCols(cols, s.alias, "", "", null));
                },
                .function => |f| {
                    _ = try self.checkFunctionCall(table_expr.span, &f.call, scope, .{ .allow_agg = false, .allow_window = false });
                    var binding = self.makeBinding("", "", &.{}, null);
                    binding.unknown_columns = true;
                    if (f.alias) |a| {
                        binding.key = try self.nameKey(a.name);
                        binding.display = self.nameText(a.name);
                        if (a.columns.len > 0) {
                            var cols: SmallVector(ColInfo, 8) = .{};
                            for (a.columns.constItems()) |col| {
                                try cols.append(self.alloc, .{
                                    .name = self.nameText(col),
                                    .key = try self.nameKey(col),
                                    .class = .any,
                                    .nullable = true,
                                });
                            }
                            binding.cols = try self.finish(ColInfo, 8, &cols);
                            binding.unknown_columns = false;
                        }
                    }
                    if (binding.unknown_columns) {
                        try self.noteUnchecked(table_expr.span, "table function columns");
                    }
                    try scope.bindings.append(self.alloc, binding);
                },
                .join => |j| {
                    const left_start = scope.bindings.len;
                    try self.addTableExpr(scope, j.left, query_scope);
                    const right_start = scope.bindings.len;
                    try self.addTableExpr(scope, j.right, query_scope);
                    const right_end = scope.bindings.len;
                    switch (j.kind) {
                        .left => for (scope.bindings.items()[right_start..right_end]) |*b| {
                            b.nullable_side = true;
                        },
                        .right => for (scope.bindings.items()[left_start..right_start]) |*b| {
                            b.nullable_side = true;
                        },
                        .full => for (scope.bindings.items()[left_start..right_end]) |*b| {
                            b.nullable_side = true;
                        },
                        .inner, .cross => {},
                    }
                    if (j.natural) {
                        try self.mergeNaturalColumns(scope, left_start, right_start, right_end);
                    }
                    if (j.constraint) |constraint| {
                        switch (constraint) {
                            .on => |on_expr| {
                                const info = try self.checkExpr(on_expr, scope, .{ .allow_agg = false, .allow_window = false });
                                try self.checkBooleanOperand(on_expr.span, info, "ON");
                            },
                            .using => |cols| {
                                for (cols.constItems()) |col| {
                                    try self.mergeUsingColumn(scope, col, left_start, right_start, right_end);
                                }
                            },
                        }
                    }
                },
                .values => |v| {
                    const cols = try self.checkValues(v.rows, scope);
                    const col_infos = try self.colsFromResult(cols);
                    try scope.bindings.append(self.alloc, try self.bindingFromCols(col_infos, v.alias, "", "", null));
                },
                .paren => |inner| {
                    try self.addTableExpr(scope, inner, query_scope);
                },
            }
        }

        fn mergeUsingColumn(self: *Self, scope: *Scope, col: Name, left_start: usize, right_start: usize, right_end: usize) CheckError!void {
            const key = try self.nameKey(col);
            var found_left = false;
            for (scope.bindings.items()[left_start..right_start]) |*b| {
                for (b.cols) |c| {
                    if (!c.hidden and std.mem.eql(u8, c.key, key)) found_left = true;
                }
            }
            var found_right = false;
            for (scope.bindings.items()[right_start..right_end]) |*b| {
                var new_cols: SmallVector(ColInfo, 8) = .{};
                for (b.cols) |c| {
                    var cc = c;
                    if (std.mem.eql(u8, c.key, key)) {
                        found_right = true;
                        cc.hidden = true;
                    }
                    try new_cols.append(self.alloc, cc);
                }
                b.cols = try self.finish(ColInfo, 8, &new_cols);
            }
            if (!found_left or !found_right) {
                try self.fail(col.span, .unknown_column, self.nameText(col), "USING column not present on both sides: {s}", .{self.nameText(col)});
            }
        }

        fn mergeNaturalColumns(self: *Self, scope: *Scope, left_start: usize, right_start: usize, right_end: usize) CheckError!void {
            var left_keys: SmallVector([]const u8, 8) = .{};
            for (scope.bindings.items()[left_start..right_start]) |*b| {
                for (b.cols) |c| {
                    if (!c.hidden) try left_keys.append(self.alloc, c.key);
                }
            }
            for (scope.bindings.items()[right_start..right_end]) |*b| {
                var new_cols: SmallVector(ColInfo, 8) = .{};
                for (b.cols) |c| {
                    var cc = c;
                    for (left_keys.constItems()) |k| {
                        if (std.mem.eql(u8, k, c.key)) cc.hidden = true;
                    }
                    try new_cols.append(self.alloc, cc);
                }
                b.cols = try self.finish(ColInfo, 8, &new_cols);
            }
        }

        // -- select core ---------------------------------------------------

        fn resultColumnName(self: *Self, item: ast.SelectItem.AliasedExpr, info: ExprInfo) []const u8 {
            if (item.alias) |alias| return self.nameText(alias);
            if (info.col_ref) |r| return r.display;
            if (self.dialect.strict_types) {
                if (item.expr.kind == .function_call) {
                    const parts = item.expr.kind.function_call.name.parts.constItems();
                    return self.nameText(parts[parts.len - 1]);
                }
                return "?column?";
            }
            return item.expr.span.slice(self.source);
        }

        fn expandStar(
            self: *Self,
            result: *SmallVector(ResultColumn, 8),
            col_refs: *SmallVector(?Resolved, 8),
            col_info: *SmallVector(?usize, 8),
            scope: *Scope,
            only: ?*Binding,
            span: Span,
        ) CheckError!void {
            var expanded_any = false;
            for (scope.bindings.items()) |*b| {
                if (only) |o| {
                    if (b.id != o.id) continue;
                }
                if (b.unknown_columns) {
                    try self.noteUnchecked(span, "star over a relation with unknown columns");
                    continue;
                }
                for (b.cols, 0..) |c, ci| {
                    if (c.hidden) continue;
                    expanded_any = true;
                    try result.append(self.alloc, .{
                        .name = c.name,
                        .class = c.class,
                        .nullable = c.nullable or b.nullable_side,
                    });
                    try col_refs.append(self.alloc, bindingCol(b, ci));
                    try col_info.append(self.alloc, null);
                }
            }
            if (!expanded_any and only == null) {
                try self.noteUnchecked(span, "star with no expandable relation");
            }
        }

        /// Check a select list (or RETURNING list) against a
        /// scope. Returns result columns, per-item infos for
        /// non-star items, and alias entries.
        fn checkSelectItems(
            self: *Self,
            items: []const ast.SelectItem,
            scope: *Scope,
            ectx: ExprCtx,
        ) CheckError!struct {
            cols: []const ResultColumn,
            infos: []const ExprInfo,
            item_exprs: []const *const Expr,
            aliases: []const AliasEntry,
            /// Per result column: the info index of the item
            /// that produced it (null for star columns), and
            /// the plain column reference it denotes, when
            /// any. GROUP BY ordinals resolve through these.
            col_info: []const ?usize,
            col_refs: []const ?Resolved,
            has_agg: bool,
        } {
            var result: SmallVector(ResultColumn, 8) = .{};
            var infos: SmallVector(ExprInfo, 8) = .{};
            var item_exprs: SmallVector(*const Expr, 8) = .{};
            var aliases: SmallVector(AliasEntry, 8) = .{};
            var col_info: SmallVector(?usize, 8) = .{};
            var col_refs: SmallVector(?Resolved, 8) = .{};
            var has_agg = false;
            for (items) |item| {
                switch (item.kind) {
                    .star => {
                        try self.expandStar(&result, &col_refs, &col_info, scope, null, item.span);
                    },
                    .qualified_star => |qn| {
                        const parts = qn.parts.constItems();
                        const binding = findBinding(scope, try self.nameKey(parts[parts.len - 1])) orelse {
                            const display = try self.qualifiedText(qn);
                            try self.fail(item.span, .unknown_table, display, "no such table: {s}", .{display});
                            continue;
                        };
                        try self.expandStar(&result, &col_refs, &col_info, scope, binding, item.span);
                    },
                    .expr => |aliased| {
                        const info = try self.checkExpr(aliased.expr, scope, ectx);
                        if (info.has_agg) has_agg = true;
                        const index = result.len;
                        try result.append(self.alloc, .{
                            .name = self.resultColumnName(aliased, info),
                            .class = info.class,
                            .nullable = info.nullable,
                        });
                        try col_info.append(self.alloc, infos.len);
                        try col_refs.append(self.alloc, info.col_ref);
                        try infos.append(self.alloc, info);
                        try item_exprs.append(self.alloc, aliased.expr);
                        if (aliased.alias) |alias| {
                            try aliases.append(self.alloc, .{
                                .key = try self.nameKey(alias),
                                .index = index,
                                .class = info.class,
                                .nullable = info.nullable,
                                .info = info,
                            });
                        }
                    },
                }
            }
            return .{
                .cols = try self.finish(ResultColumn, 8, &result),
                .infos = try self.finish(ExprInfo, 8, &infos),
                .item_exprs = try self.finish(*const Expr, 8, &item_exprs),
                .aliases = try self.finish(AliasEntry, 8, &aliases),
                .col_info = try self.finish(?usize, 8, &col_info),
                .col_refs = try self.finish(?Resolved, 8, &col_refs),
                .has_agg = has_agg,
            };
        }

        fn checkSelectCore(self: *Self, core: *const ast.SelectCore, query_scope: *Scope) CheckError!QueryOutcome {
            const scope = try self.newScope(query_scope);
            for (core.from.constItems()) |*table_expr| {
                try self.addTableExpr(scope, table_expr, query_scope);
            }

            const plain: ExprCtx = .{ .allow_agg = false, .allow_window = false };
            const with_agg: ExprCtx = .{ .allow_agg = true, .allow_window = true };

            const items = try self.checkSelectItems(core.items.constItems(), scope, with_agg);

            if (core.where) |where| {
                // SQLite resolves output aliases in WHERE as
                // a fallback when no input column matches.
                const saved_aliases = self.aliases;
                defer self.aliases = saved_aliases;
                self.aliases = items.aliases;
                const mode: AliasMode = if (self.dialect.aliases_in_where) .fallback else .none;
                const diags_before = self.diags.len;
                const info = try self.checkExpr(where, scope, .{
                    .allow_agg = false,
                    .allow_window = false,
                    .alias_mode = mode,
                });
                // An alias can carry an aggregate or window
                // function into WHERE; direct uses already
                // failed inside checkFunctionCall.
                if (info.has_agg or info.has_window) {
                    var already_reported = false;
                    for (self.diags.constItems()[diags_before..]) |d| {
                        if (d.kind == .aggregate_misuse) already_reported = true;
                    }
                    if (!already_reported) {
                        try self.checkNoAggWindow(where.span, info, "WHERE");
                    }
                }
                try self.checkBooleanOperand(where.span, info, "WHERE");
            }
            switch (core.distinct) {
                .distinct_on => |exprs| {
                    for (exprs.constItems()) |e| {
                        _ = try self.checkExpr(e, scope, plain);
                    }
                    try self.noteUnchecked(core.span, "DISTINCT ON ordering rule");
                },
                else => {},
            }

            // GROUP BY.
            var group: GroupCtx = .{};
            const has_group_by = core.group_by.len > 0;
            if (has_group_by) {
                const saved_aliases = self.aliases;
                defer self.aliases = saved_aliases;
                self.aliases = items.aliases;
                for (core.group_by.constItems()) |group_item| {
                    try self.addGroupItem(&group, group_item, scope, items);
                }
                try self.computePkGrouped(&group, scope);
            }

            // HAVING.
            var having_info: ?ExprInfo = null;
            if (core.having) |having| {
                const saved_aliases = self.aliases;
                defer self.aliases = saved_aliases;
                self.aliases = items.aliases;
                const mode: AliasMode = if (self.dialect.aliases_in_having) .fallback else .none;
                const info = try self.checkExpr(having, scope, .{
                    .allow_agg = true,
                    .allow_window = false,
                    .alias_mode = mode,
                });
                try self.checkBooleanOperand(having.span, info, "HAVING");
                having_info = info;
            }

            // Grouping validation.
            if (has_group_by) {
                for (items.infos, items.item_exprs) |info, expr| {
                    try self.checkGrouped(expr, info, &group, "select list");
                }
                if (core.having) |having| {
                    if (having_info) |info| {
                        try self.checkGrouped(having, info, &group, "HAVING");
                    }
                }
            } else if (items.has_agg and self.dialect.strict_types) {
                for (items.infos, items.item_exprs) |info, expr| {
                    for (info.refs.constItems()) |ref| {
                        if (!ref.in_agg) {
                            try self.fail(expr.span, .ungrouped_column, ref.resolved.display, "column {s} must appear in GROUP BY or be used in an aggregate (select list)", .{ref.resolved.display});
                            break;
                        }
                    }
                }
            }

            for (core.windows.constItems()) |w| {
                try self.checkWindowSpec(w.window, scope);
            }

            const group_ptr: ?*const GroupCtx = if (has_group_by)
                try self.create(GroupCtx, group)
            else
                null;
            return .{
                .cols = items.cols,
                .order_scope = scope,
                .group = group_ptr,
                .has_agg = items.has_agg,
            };
        }

        fn addGroupItem(self: *Self, group: *GroupCtx, item: ast.GroupItem, scope: *Scope, items: anytype) CheckError!void {
            switch (item) {
                .expr => |e| try self.addGroupExpr(group, e, scope, items),
                .rollup => |exprs| {
                    for (exprs.constItems()) |e| try self.addGroupExpr(group, e, scope, items);
                },
                .cube => |exprs| {
                    for (exprs.constItems()) |e| try self.addGroupExpr(group, e, scope, items);
                },
                .grouping_sets => |sets| {
                    for (sets) |set| try self.addGroupItem(group, set, scope, items);
                },
                .empty => {},
            }
        }

        fn addGroupExpr(self: *Self, group: *GroupCtx, expr: *const Expr, scope: *Scope, items: anytype) CheckError!void {
            // Ordinals (dialect-gated).
            if (expr.kind == .literal and expr.kind.literal == .number and self.dialect.group_by_ordinals) {
                if (parseOrdinal(expr.kind.literal.number)) |ordinal| {
                    if (ordinal < 1 or ordinal > items.cols.len) {
                        try self.fail(expr.span, .ordinal_out_of_range, expr.kind.literal.number, "GROUP BY position {d} is out of range (1..{d})", .{ ordinal, items.cols.len });
                        return;
                    }
                    // The ordinal groups by the referenced
                    // select item: its refs and structural key.
                    const col_index = ordinal - 1;
                    if (items.col_info[col_index]) |info_index| {
                        for (items.infos[info_index].refs.constItems()) |ref| {
                            try group.cols.append(self.alloc, ref);
                        }
                        try group.expr_keys.append(self.alloc, try self.exprKey(items.item_exprs[info_index]));
                    } else if (items.col_refs[col_index]) |ref| {
                        try group.cols.append(self.alloc, .{ .resolved = ref, .in_agg = false });
                    }
                    return;
                }
            }
            const mode: AliasMode = if (self.dialect.group_by_prefers_input) .fallback else .first;
            const info = try self.checkExpr(expr, scope, .{
                .allow_agg = false,
                .allow_window = false,
                .alias_mode = mode,
            });
            for (info.refs.constItems()) |ref| {
                try group.cols.append(self.alloc, ref);
            }
            try group.expr_keys.append(self.alloc, try self.exprKey(expr));
            // When the term resolved through an alias, the
            // aliased item's structural key also counts.
            if (expr.kind == .column and expr.kind.column.parts.len == 1) {
                const key = try self.nameKey(expr.kind.column.parts.constItems()[0]);
                if (self.findAlias(key)) |entry| {
                    if (items.col_info[entry.index]) |info_index| {
                        try group.expr_keys.append(self.alloc, try self.exprKey(items.item_exprs[info_index]));
                    }
                }
            }
        }

        fn computePkGrouped(self: *Self, group: *GroupCtx, scope: *Scope) CheckError!void {
            var cur: ?*Scope = scope;
            while (cur) |s| : (cur = s.parent) {
                for (s.bindings.items()) |*b| {
                    var pk_total: usize = 0;
                    var pk_grouped_count: usize = 0;
                    for (b.cols, 0..) |c, ci| {
                        if (!c.primary_key) continue;
                        pk_total += 1;
                        for (group.cols.constItems()) |g| {
                            if (g.resolved.binding_id == b.id and g.resolved.col_index == ci) {
                                pk_grouped_count += 1;
                            }
                        }
                    }
                    if (pk_total > 0 and pk_grouped_count == pk_total) {
                        try group.pk_grouped.append(self.alloc, b.id);
                    }
                }
            }
        }

        // -- DML checking --------------------------------------------------

        fn cteScope(self: *Self, with: ?ast.With) CheckError!*Scope {
            const scope = try self.newScope(null);
            if (with) |w| {
                for (w.ctes.constItems()) |cte| {
                    try self.registerCte(scope, cte, w.recursive);
                }
            }
            return scope;
        }

        fn checkReturning(self: *Self, returning: []const ast.SelectItem, scope: *Scope) CheckError![]const ResultColumn {
            if (returning.len == 0) return &.{};
            const items = try self.checkSelectItems(returning, scope, .{
                .allow_agg = false,
                .allow_window = false,
            });
            return items.cols;
        }

        /// Resolve a DML target table, rejecting views.
        fn dmlTarget(self: *Self, qn: QualifiedName, span: Span) CheckError!?*const Table {
            const table = try self.resolveTable(qn) orelse return null;
            if (table.is_view) {
                const display = try self.qualifiedText(qn);
                try self.fail(span, .constraint_violation, display, "cannot modify view: {s}", .{display});
                return null;
            }
            return table;
        }

        fn checkInsert(self: *Self, ins: *const ast.Insert) CheckError![]const ResultColumn {
            const ctes = try self.cteScope(ins.with);
            const table = try self.dmlTarget(ins.table, ins.span) orelse return &.{};
            const cols = try self.tableCols(table);
            const strict_table = table.strict;

            // Target columns.
            var targets: SmallVector(usize, 8) = .{};
            if (ins.columns.len > 0) {
                for (ins.columns.constItems()) |col_name| {
                    const key = try self.nameKey(col_name);
                    var found: ?usize = null;
                    for (cols, 0..) |c, ci| {
                        if (std.mem.eql(u8, c.key, key)) found = ci;
                    }
                    if (found == null) {
                        try self.fail(col_name.span, .unknown_column, self.nameText(col_name), "no such column: {s}", .{self.nameText(col_name)});
                        continue;
                    }
                    // PostgreSQL rejects a column specified
                    // more than once; SQLite accepts it (the
                    // later value wins).
                    if (self.dialect.strict_types) {
                        for (targets.constItems()) |t| {
                            if (t == found.?) {
                                try self.fail(col_name.span, .duplicate_column, self.nameText(col_name), "duplicate column in INSERT list: {s}", .{self.nameText(col_name)});
                            }
                        }
                    }
                    if (cols[found.?].generated) {
                        try self.fail(col_name.span, .generated_column_write, cols[found.?].name, "cannot write generated column: {s}", .{cols[found.?].name});
                    }
                    try targets.append(self.alloc, found.?);
                }
            } else {
                for (cols, 0..) |c, ci| {
                    if (!c.generated) try targets.append(self.alloc, ci);
                }
            }

            // Columns not targeted must be fillable.
            for (cols, 0..) |c, ci| {
                var targeted = false;
                for (targets.constItems()) |t| {
                    if (t == ci) targeted = true;
                }
                if (targeted or c.generated) continue;
                if (!c.nullable and !c.has_default and !isIntegerPk(table, c)) {
                    try self.fail(ins.span, .not_null_violation, c.name, "NOT NULL column omitted without a default: {s}", .{c.name});
                }
            }

            // Source.
            switch (ins.source) {
                .values => |rows| {
                    const ectx: ExprCtx = .{ .allow_agg = false, .allow_window = false };
                    for (rows) |row| {
                        if (row.len != targets.len) {
                            try self.fail(ins.span, .arity_mismatch, "", "INSERT VALUES row has {d} expressions for {d} target columns", .{ row.len, targets.len });
                        }
                        const n = @min(row.len, targets.len);
                        for (row.constItems()[0..n], targets.constItems()[0..n]) |expr, ti| {
                            try self.checkInsertValue(expr, &cols[ti], ctes, ectx, strict_table);
                        }
                        for (row.constItems()[n..]) |expr| {
                            _ = try self.checkExpr(expr, ctes, ectx);
                        }
                    }
                },
                .query => |q| {
                    const outcome = try self.checkQuery(q, ctes);
                    if (outcome.cols.len != targets.len) {
                        try self.fail(ins.span, .arity_mismatch, "", "INSERT source returns {d} columns for {d} target columns", .{ outcome.cols.len, targets.len });
                    }
                    const n = @min(outcome.cols.len, targets.len);
                    for (outcome.cols[0..n], targets.constItems()[0..n]) |src, ti| {
                        try self.checkAssignable(ins.span, &cols[ti], .{
                            .class = src.class,
                            .nullable = src.nullable,
                        }, strict_table);
                    }
                },
                .default_values => {},
            }

            // Target scope for ON CONFLICT and RETURNING.
            const target_scope = try self.newScope(ctes);
            const alias_key = if (ins.alias) |a| try self.nameKey(a) else table.key;
            const alias_display = if (ins.alias) |a| self.nameText(a) else table.name;
            try target_scope.bindings.append(self.alloc, self.makeBinding(alias_key, alias_display, cols, table));

            if (ins.on_conflict) |oc| {
                try self.checkOnConflict(oc, target_scope, table, cols, strict_table);
            }
            return self.checkReturning(ins.returning.constItems(), target_scope);
        }

        fn isIntegerPk(table: *const Table, col: ColInfo) bool {
            return col.primary_key and col.class == .integer and table.hasIntegerPrimaryKey();
        }

        fn checkInsertValue(self: *Self, expr: *const Expr, target: *const ColInfo, scope: *Scope, ectx: ExprCtx, strict_table: bool) CheckError!void {
            if (expr.kind == .default) {
                if (!target.nullable and !target.has_default) {
                    try self.fail(expr.span, .not_null_violation, target.name, "DEFAULT used for NOT NULL column without a default: {s}", .{target.name});
                }
                return;
            }
            const info = try self.checkExpr(expr, scope, ectx);
            try self.checkAssignable(expr.span, target, info, strict_table);
        }

        fn checkOnConflict(self: *Self, oc: ast.Insert.OnConflict, target_scope: *Scope, table: *const Table, cols: []const ColInfo, strict_table: bool) CheckError!void {
            if (oc.target) |target| {
                if (target.constraint_name != null) {
                    try self.noteUnchecked(tableSpan(table), "ON CONFLICT constraint name");
                }
                for (target.columns.constItems()) |indexed| {
                    try self.checkIndexedColumn(indexed, target_scope);
                }
                if (target.where) |where| {
                    const info = try self.checkExpr(where, target_scope, .{ .allow_agg = false, .allow_window = false });
                    try self.checkBooleanOperand(where.span, info, "ON CONFLICT WHERE");
                }
            }
            switch (oc.action) {
                .nothing => {},
                .update => |update| {
                    if (oc.target == null and self.dialect.strict_types) {
                        try self.fail(tableSpan(table), .constraint_violation, table.name, "ON CONFLICT DO UPDATE requires a conflict target", .{});
                    }
                    const scope = try self.newScope(target_scope.parent);
                    // Target binding plus the excluded binding.
                    for (target_scope.bindings.constItems()) |b| {
                        try scope.bindings.append(self.alloc, b);
                    }
                    const excluded_key = try self.rawKey("excluded");
                    try scope.bindings.append(self.alloc, self.makeBinding(excluded_key, "excluded", cols, table));
                    for (update.assignments.constItems()) |assignment| {
                        try self.checkAssignment(assignment, scope, table, cols, strict_table);
                    }
                    if (update.where) |where| {
                        const info = try self.checkExpr(where, scope, .{ .allow_agg = false, .allow_window = false });
                        try self.checkBooleanOperand(where.span, info, "WHERE");
                    }
                },
            }
        }

        fn tableSpan(table: *const Table) Span {
            _ = table;
            return .{ .start = 0, .len = 0 };
        }

        fn checkIndexedColumn(self: *Self, indexed: ast.IndexedColumn, scope: *Scope) CheckError!void {
            switch (indexed.kind) {
                .column => |name| {
                    const key = try self.nameKey(name);
                    switch (try self.lookupUnqualified(scope, key)) {
                        .found => {},
                        .ambiguous => try self.fail(name.span, .ambiguous_column, self.nameText(name), "ambiguous column name: {s}", .{self.nameText(name)}),
                        else => try self.fail(name.span, .unknown_column, self.nameText(name), "no such column: {s}", .{self.nameText(name)}),
                    }
                },
                .expr => |e| {
                    _ = try self.checkExpr(e, scope, .{ .allow_agg = false, .allow_window = false });
                },
            }
            if (indexed.opclass != null) {
                try self.noteUnchecked(indexed.span, "operator class");
            }
        }

        /// Check one SET assignment against the target table's
        /// columns. `scope` provides expression resolution.
        fn checkAssignment(self: *Self, assignment: ast.Assignment, scope: *Scope, table: *const Table, cols: []const ColInfo, strict_table: bool) CheckError!void {
            var targets: SmallVector(usize, 4) = .{};
            for (assignment.columns.constItems()) |col_name| {
                const key = try self.nameKey(col_name);
                var found: ?usize = null;
                for (cols, 0..) |c, ci| {
                    if (std.mem.eql(u8, c.key, key)) found = ci;
                }
                if (found == null) {
                    try self.fail(col_name.span, .unknown_column, self.nameText(col_name), "no such column: {s}", .{self.nameText(col_name)});
                    continue;
                }
                if (cols[found.?].generated) {
                    try self.fail(col_name.span, .generated_column_write, cols[found.?].name, "cannot write generated column: {s}", .{cols[found.?].name});
                }
                try targets.append(self.alloc, found.?);
            }
            _ = table;
            switch (assignment.value) {
                .default => {
                    for (targets.constItems()) |ti| {
                        const target = &cols[ti];
                        if (!target.nullable and !target.has_default) {
                            try self.fail(assignment.span, .not_null_violation, target.name, "DEFAULT used for NOT NULL column without a default: {s}", .{target.name});
                        }
                    }
                },
                .expr => |expr| {
                    if (targets.len > 1) {
                        if (expr.kind == .row) {
                            const elems = expr.kind.row.constItems();
                            if (elems.len != targets.len) {
                                try self.fail(assignment.span, .arity_mismatch, "", "assignment row has {d} expressions for {d} columns", .{ elems.len, targets.len });
                            }
                            const n = @min(elems.len, targets.len);
                            for (elems[0..n], targets.constItems()[0..n]) |e, ti| {
                                const info = try self.checkExpr(e, scope, .{ .allow_agg = false, .allow_window = false });
                                try self.checkAssignable(e.span, &cols[ti], info, strict_table);
                            }
                        } else {
                            _ = try self.checkExpr(expr, scope, .{ .allow_agg = false, .allow_window = false });
                            try self.fail(assignment.span, .arity_mismatch, "", "multi-column assignment requires a row value", .{});
                        }
                    } else if (targets.len == 1) {
                        const info = try self.checkExpr(expr, scope, .{ .allow_agg = false, .allow_window = false });
                        try self.checkAssignable(expr.span, &cols[targets.constItems()[0]], info, strict_table);
                    } else {
                        _ = try self.checkExpr(expr, scope, .{ .allow_agg = false, .allow_window = false });
                    }
                },
                .query => |q| {
                    const outcome = try self.checkQuery(q, scope);
                    if (outcome.cols.len != targets.len) {
                        try self.fail(assignment.span, .arity_mismatch, "", "assignment subquery returns {d} columns for {d} target columns", .{ outcome.cols.len, targets.len });
                    }
                    const n = @min(outcome.cols.len, targets.len);
                    for (outcome.cols[0..n], targets.constItems()[0..n]) |src, ti| {
                        try self.checkAssignable(assignment.span, &cols[ti], .{
                            .class = src.class,
                            .nullable = src.nullable,
                        }, strict_table);
                    }
                },
            }
        }

        fn checkUpdate(self: *Self, upd: *const ast.Update) CheckError![]const ResultColumn {
            const ctes = try self.cteScope(upd.with);
            const table = try self.dmlTarget(upd.table.name, upd.span) orelse return &.{};
            const cols = try self.tableCols(table);
            const scope = try self.newScope(ctes);
            try scope.bindings.append(self.alloc, try self.bindingFromCols(cols, upd.table.alias, table.key, table.name, table));
            for (upd.from.constItems()) |*table_expr| {
                try self.addTableExpr(scope, table_expr, ctes);
            }
            var assigned: SmallVector(usize, 4) = .{};
            for (upd.assignments.constItems()) |assignment| {
                if (self.dialect.strict_types) {
                    for (assignment.columns.constItems()) |col_name| {
                        const key = try self.nameKey(col_name);
                        for (cols, 0..) |c, ci| {
                            if (!std.mem.eql(u8, c.key, key)) continue;
                            for (assigned.constItems()) |a| {
                                if (a == ci) {
                                    try self.fail(col_name.span, .duplicate_column, c.name, "multiple assignments to column: {s}", .{c.name});
                                }
                            }
                            try assigned.append(self.alloc, ci);
                        }
                    }
                }
                try self.checkAssignment(assignment, scope, table, cols, table.strict);
            }
            if (upd.where) |where| {
                const info = try self.checkExpr(where, scope, .{ .allow_agg = false, .allow_window = false });
                try self.checkBooleanOperand(where.span, info, "WHERE");
            }
            for (upd.order_by.constItems()) |term| {
                _ = try self.checkExpr(term.expr, scope, .{ .allow_agg = false, .allow_window = false });
            }
            if (upd.limit) |limit| {
                if (limit.count) |count| try self.checkLimitExpr(count, scope, "LIMIT");
                if (limit.offset) |offset| try self.checkLimitExpr(offset, scope, "OFFSET");
            }
            return self.checkReturning(upd.returning.constItems(), scope);
        }

        fn checkDelete(self: *Self, del: *const ast.Delete) CheckError![]const ResultColumn {
            const ctes = try self.cteScope(del.with);
            const table = try self.dmlTarget(del.table.name, del.span) orelse return &.{};
            const cols = try self.tableCols(table);
            const scope = try self.newScope(ctes);
            try scope.bindings.append(self.alloc, try self.bindingFromCols(cols, del.table.alias, table.key, table.name, table));
            for (del.using.constItems()) |*table_expr| {
                try self.addTableExpr(scope, table_expr, ctes);
            }
            if (del.where) |where| {
                const info = try self.checkExpr(where, scope, .{ .allow_agg = false, .allow_window = false });
                try self.checkBooleanOperand(where.span, info, "WHERE");
            }
            for (del.order_by.constItems()) |term| {
                _ = try self.checkExpr(term.expr, scope, .{ .allow_agg = false, .allow_window = false });
            }
            if (del.limit) |limit| {
                if (limit.count) |count| try self.checkLimitExpr(count, scope, "LIMIT");
                if (limit.offset) |offset| try self.checkLimitExpr(offset, scope, "OFFSET");
            }
            return self.checkReturning(del.returning.constItems(), scope);
        }

        // -- DDL validation and derivation --------------------------------
        //
        // These methods validate DDL statements and derive
        // table shapes from them. The checker uses them to
        // validate DDL against an existing schema; derivation
        // (derive.zig) uses them to build a schema statement
        // by statement. `self.tables` holds the tables known
        // so far in both cases.

        const DdlExprRules = struct {
            allow_column_refs: bool,
            what: []const u8,
        };

        fn checkDdlExpr(self: *Self, expr: *const Expr, scope: *Scope, rules: DdlExprRules) CheckError!ExprInfo {
            const before = self.diags.len;
            const info = try self.checkExpr(expr, scope, .{ .allow_agg = false, .allow_window = false });
            if (info.has_subquery) {
                try self.fail(expr.span, .constraint_violation, "", "subquery not allowed in {s}", .{rules.what});
            }
            if (!rules.allow_column_refs) {
                // A column reference here is a constraint
                // violation; resolution failures against the
                // table scope would only add noise, so drop
                // unknown-column diagnostics from this expr
                // and report the violation once.
                var saw_ref = info.refs.len > 0;
                var kept: SmallVector(Diagnostic, 4) = .{};
                for (self.diags.constItems()[before..]) |d| {
                    if (d.kind == .unknown_column) {
                        saw_ref = true;
                    } else {
                        try kept.append(self.alloc, d);
                    }
                }
                if (saw_ref) {
                    self.diags.len = before;
                    for (kept.constItems()) |d| try self.diags.append(self.alloc, d);
                    try self.fail(expr.span, .constraint_violation, "", "column reference not allowed in {s}", .{rules.what});
                }
            }
            return info;
        }

        fn scopeFromColumns(self: *Self, table_name: []const u8, table_key: []const u8, columns: []const Column) CheckError!*Scope {
            var cols: SmallVector(ColInfo, 8) = .{};
            for (columns) |c| {
                try cols.append(self.alloc, .{
                    .name = c.name,
                    .key = c.key,
                    .class = c.class,
                    .nullable = c.nullable,
                    .generated = c.generated,
                    .primary_key = c.primary_key,
                    .has_default = c.has_default,
                });
            }
            const scope = try self.newScope(null);
            try scope.bindings.append(self.alloc, self.makeBinding(table_key, table_name, try self.finish(ColInfo, 8, &cols), null));
            return scope;
        }

        fn validateForeignKey(self: *Self, fk: ast.ForeignKey, local_count: usize, span: Span, self_table: ?*const Table) CheckError!void {
            const parts = fk.table.parts.constItems();
            const key = try self.nameKey(parts[parts.len - 1]);
            var target: ?*const Table = self.findTable(key);
            if (target == null and self_table != null and std.mem.eql(u8, self_table.?.key, key)) {
                target = self_table;
            }
            const display = try self.qualifiedText(fk.table);
            if (target == null) {
                if (self.dialect.strict_types) {
                    try self.fail(span, .unknown_table, display, "no such table: {s}", .{display});
                } else {
                    try self.noteUnchecked(span, "foreign key target table");
                }
                return;
            }
            const t = target.?;
            if (fk.columns.len > 0) {
                if (fk.columns.len != local_count) {
                    try self.fail(span, .arity_mismatch, display, "foreign key has {d} local columns but references {d}", .{ local_count, fk.columns.len });
                }
                for (fk.columns.constItems()) |col_name| {
                    const ckey = try self.nameKey(col_name);
                    if (t.column(ckey) == null) {
                        try self.fail(col_name.span, .unknown_column, self.nameText(col_name), "no such column: {s}", .{self.nameText(col_name)});
                    }
                }
            } else {
                var pk_count: usize = 0;
                for (t.columns) |c| {
                    if (c.primary_key) pk_count += 1;
                }
                if (pk_count != local_count) {
                    try self.fail(span, .arity_mismatch, display, "foreign key has {d} local columns but the target primary key has {d}", .{ local_count, pk_count });
                }
            }
        }

        /// Derive the table shape of a CREATE TABLE. Returns
        /// null when the statement is skipped (existing table
        /// with IF NOT EXISTS) or rejected as a duplicate.
        pub fn deriveCreateTable(self: *Self, ct: *const ast.CreateTable) CheckError!?Table {
            const parts = ct.name.parts.constItems();
            const display = self.nameText(parts[parts.len - 1]);
            const key = try self.nameKey(parts[parts.len - 1]);
            if (parts.len == 2) {
                const schema_key = try self.nameKey(parts[0]);
                if (!self.dialect.isKnownSchema(schema_key)) {
                    try self.fail(ct.name.span, .unknown_schema, display, "no such schema: {s}", .{self.nameText(parts[0])});
                    return null;
                }
            } else if (parts.len >= 3) {
                try self.noteUnchecked(ct.name.span, "three-part table name");
            }
            if (self.findTable(key) != null) {
                if (ct.if_not_exists) {
                    try self.noteUnchecked(ct.span, "CREATE TABLE IF NOT EXISTS on an existing table");
                    return null;
                }
                try self.fail(ct.name.span, .duplicate_table, display, "table already exists: {s}", .{display});
                return null;
            }
            if (ct.temp) {
                try self.noteUnchecked(ct.span, "temporary table");
            }
            if (ct.as_query) |query| {
                const outcome = try self.checkQuery(query, null);
                var columns: SmallVector(Column, 8) = .{};
                if (ct.as_columns.len > 0 and ct.as_columns.len != outcome.cols.len) {
                    try self.fail(ct.span, .arity_mismatch, display, "column name list has {d} names for {d} columns", .{ ct.as_columns.len, outcome.cols.len });
                }
                for (outcome.cols, 0..) |rc, i| {
                    var name = rc.name;
                    var ckey = try self.rawKey(rc.name);
                    if (i < ct.as_columns.len) {
                        name = self.nameText(ct.as_columns.constItems()[i]);
                        ckey = try self.nameKey(ct.as_columns.constItems()[i]);
                    }
                    try columns.append(self.alloc, .{
                        .name = name,
                        .key = ckey,
                        .class = rc.class,
                        .nullable = rc.nullable,
                    });
                }
                return .{
                    .name = display,
                    .key = key,
                    .columns = try self.finish(Column, 8, &columns),
                    .without_rowid = ct.without_rowid,
                    .strict = ct.strict,
                };
            }

            var columns: SmallVector(Column, 8) = .{};
            var pk_defined = false;
            // Pass 1: names, types, simple constraint flags.
            for (ct.columns.constItems()) |def| {
                const col = try self.columnFromDefPass1(def, ct.strict, &columns);
                if (col.primary_key) {
                    if (pk_defined) {
                        try self.fail(def.span, .constraint_violation, col.name, "table has more than one primary key", .{});
                    }
                    pk_defined = true;
                }
                try columns.append(self.alloc, col);
            }
            // Table constraints: primary keys first so pass 2
            // sees final PK flags.
            for (ct.constraints.constItems()) |constraint| {
                switch (constraint.kind) {
                    .primary_key => |k| {
                        if (pk_defined) {
                            try self.fail(constraint.span, .constraint_violation, display, "table has more than one primary key", .{});
                        }
                        pk_defined = true;
                        for (k.columns.constItems()) |indexed| {
                            switch (indexed.kind) {
                                .column => |name| {
                                    const ckey = try self.nameKey(name);
                                    var found = false;
                                    for (columns.items()) |*c| {
                                        if (std.mem.eql(u8, c.key, ckey)) {
                                            c.primary_key = true;
                                            found = true;
                                        }
                                    }
                                    if (!found) {
                                        try self.fail(name.span, .unknown_column, self.nameText(name), "no such column: {s}", .{self.nameText(name)});
                                    }
                                },
                                .expr => |e| {
                                    try self.fail(e.span, .constraint_violation, display, "expression in primary key", .{});
                                },
                            }
                        }
                    },
                    else => {},
                }
            }
            // PK nullability.
            const provisional: Table = .{
                .name = display,
                .key = key,
                .columns = columns.constItems(),
                .without_rowid = ct.without_rowid,
                .strict = ct.strict,
            };
            for (columns.items()) |*c| {
                if (!c.primary_key) continue;
                if (self.dialect.primary_key_implies_not_null or ct.strict or ct.without_rowid) {
                    c.nullable = false;
                } else if (provisional.hasIntegerPrimaryKey() and c.class == .integer) {
                    c.nullable = false;
                }
            }
            if (ct.without_rowid and !pk_defined) {
                try self.fail(ct.span, .constraint_violation, display, "PRIMARY KEY missing on WITHOUT ROWID table: {s}", .{display});
            }
            // Pass 2: expression-bearing constraints.
            const scope = try self.scopeFromColumns(display, key, columns.constItems());
            for (ct.columns.constItems(), 0..) |def, ci| {
                try self.validateColumnDefExprs(def, ci, columns.items(), scope, &provisional);
            }
            for (ct.constraints.constItems()) |constraint| {
                switch (constraint.kind) {
                    .primary_key => {},
                    .unique => |k| {
                        for (k.columns.constItems()) |indexed| {
                            try self.checkIndexedColumn(indexed, scope);
                        }
                    },
                    .check => |e| {
                        _ = try self.checkDdlExpr(e, scope, .{ .allow_column_refs = true, .what = "CHECK constraint" });
                    },
                    .foreign_key => |fkc| {
                        for (fkc.columns.constItems()) |col_name| {
                            const ckey = try self.nameKey(col_name);
                            var found = false;
                            for (columns.constItems()) |c| {
                                if (std.mem.eql(u8, c.key, ckey)) found = true;
                            }
                            if (!found) {
                                try self.fail(col_name.span, .unknown_column, self.nameText(col_name), "no such column: {s}", .{self.nameText(col_name)});
                            }
                        }
                        try self.validateForeignKey(fkc.fk, fkc.columns.len, constraint.span, &provisional);
                    },
                }
            }
            return .{
                .name = display,
                .key = key,
                .columns = try self.finish(Column, 8, &columns),
                .without_rowid = ct.without_rowid,
                .strict = ct.strict,
            };
        }

        fn columnFromDefPass1(self: *Self, def: ast.ColumnDef, strict_table: bool, existing: *SmallVector(Column, 8)) CheckError!Column {
            const display = self.nameText(def.name);
            const key = try self.nameKey(def.name);
            for (existing.constItems()) |c| {
                if (std.mem.eql(u8, c.key, key)) {
                    try self.fail(def.name.span, .duplicate_column, display, "duplicate column name: {s}", .{display});
                }
            }
            var declared: []const u8 = "";
            var class: TypeClass = .any;
            if (def.type_name) |ty| {
                declared = try self.typeNameText(ty);
                class = try self.typeNameClass(ty);
                if (strict_table and !self.dialect.strict_types) {
                    const ok = std.mem.eql(u8, declared, "int") or
                        std.mem.eql(u8, declared, "integer") or
                        std.mem.eql(u8, declared, "real") or
                        std.mem.eql(u8, declared, "text") or
                        std.mem.eql(u8, declared, "blob") or
                        std.mem.eql(u8, declared, "any");
                    if (!ok) {
                        try self.fail(ty.span, .constraint_violation, declared, "unknown datatype for STRICT table: {s}", .{declared});
                    }
                }
            } else if (self.dialect.strict_types) {
                try self.fail(def.name.span, .unknown_type, display, "column has no type: {s}", .{display});
            }
            var col: Column = .{
                .name = display,
                .key = key,
                .declared = declared,
                .class = class,
            };
            for (def.constraints.constItems()) |constraint| {
                switch (constraint.kind) {
                    .primary_key => |pk| {
                        col.primary_key = true;
                        if (pk.autoincrement and class != .integer) {
                            try self.fail(constraint.span, .constraint_violation, display, "AUTOINCREMENT requires INTEGER PRIMARY KEY: {s}", .{display});
                        }
                    },
                    .not_null => col.nullable = false,
                    .null_ => col.nullable = true,
                    .unique => {},
                    .check => {},
                    .default => col.has_default = true,
                    .references => {},
                    .collate => |cname| {
                        if (!self.dialect.strict_types) {
                            const text = self.nameText(cname);
                            const known = std.ascii.eqlIgnoreCase(text, "binary") or
                                std.ascii.eqlIgnoreCase(text, "nocase") or
                                std.ascii.eqlIgnoreCase(text, "rtrim");
                            if (!known) {
                                try self.fail(constraint.span, .constraint_violation, text, "no such collation sequence: {s}", .{text});
                            }
                        } else {
                            try self.noteUnchecked(constraint.span, "collation name");
                        }
                    },
                    .generated => |g| {
                        col.generated = true;
                        switch (g) {
                            .identity_always, .identity_by_default => col.has_default = true,
                            .stored, .virtual => {},
                        }
                    },
                }
            }
            return col;
        }

        fn validateColumnDefExprs(self: *Self, def: ast.ColumnDef, col_index: usize, columns: []Column, scope: *Scope, self_table: *const Table) CheckError!void {
            for (def.constraints.constItems()) |constraint| {
                switch (constraint.kind) {
                    .check => |e| {
                        _ = try self.checkDdlExpr(e, scope, .{ .allow_column_refs = true, .what = "CHECK constraint" });
                    },
                    .default => |e| {
                        const info = try self.checkDdlExpr(e, scope, .{ .allow_column_refs = false, .what = "DEFAULT" });
                        const target: ColInfo = .{
                            .name = columns[col_index].name,
                            .key = columns[col_index].key,
                            .class = columns[col_index].class,
                            .nullable = true, // DEFAULT NULL on NOT NULL fails at insert, not create
                        };
                        try self.checkAssignable(e.span, &target, info, self_table.strict);
                    },
                    .references => |fk| {
                        try self.validateForeignKey(fk, 1, constraint.span, self_table);
                    },
                    .generated => |g| {
                        const gen_expr: ?*const Expr = switch (g) {
                            .stored => |e| e,
                            .virtual => |e| e,
                            .identity_always, .identity_by_default => null,
                        };
                        if (gen_expr) |e| {
                            const info = try self.checkDdlExpr(e, scope, .{ .allow_column_refs = true, .what = "generated column" });
                            for (info.refs.constItems()) |ref| {
                                if (ref.resolved.col_index == col_index) {
                                    try self.fail(e.span, .constraint_violation, columns[col_index].name, "generated column references itself: {s}", .{columns[col_index].name});
                                } else if (self.dialect.strict_types and ref.resolved.col_index < columns.len and columns[ref.resolved.col_index].generated) {
                                    try self.fail(e.span, .constraint_violation, columns[col_index].name, "generated column references another generated column: {s}", .{columns[col_index].name});
                                }
                            }
                            if (def.type_name == null) {
                                columns[col_index].class = info.class;
                            }
                        }
                    },
                    else => {},
                }
            }
        }

        pub fn deriveCreateView(self: *Self, cv: *const ast.CreateView) CheckError!?Table {
            const parts = cv.name.parts.constItems();
            const display = self.nameText(parts[parts.len - 1]);
            const key = try self.nameKey(parts[parts.len - 1]);
            if (self.findTable(key) != null) {
                if (cv.if_not_exists) {
                    try self.noteUnchecked(cv.span, "CREATE VIEW IF NOT EXISTS on an existing relation");
                    return null;
                }
                try self.fail(cv.name.span, .duplicate_table, display, "relation already exists: {s}", .{display});
                return null;
            }
            const outcome = try self.checkQuery(cv.query, null);
            if (cv.columns.len > 0 and cv.columns.len != outcome.cols.len) {
                try self.fail(cv.span, .arity_mismatch, display, "view column list has {d} names for {d} columns", .{ cv.columns.len, outcome.cols.len });
            }
            var columns: SmallVector(Column, 8) = .{};
            for (outcome.cols, 0..) |rc, i| {
                var name = rc.name;
                var ckey = try self.rawKey(rc.name);
                if (i < cv.columns.len) {
                    name = self.nameText(cv.columns.constItems()[i]);
                    ckey = try self.nameKey(cv.columns.constItems()[i]);
                }
                for (columns.constItems()) |c| {
                    if (std.mem.eql(u8, c.key, ckey)) {
                        try self.fail(cv.span, .duplicate_column, name, "duplicate column name: {s}", .{name});
                    }
                }
                try columns.append(self.alloc, .{
                    .name = name,
                    .key = ckey,
                    .class = rc.class,
                    .nullable = rc.nullable,
                });
            }
            return .{
                .name = display,
                .key = key,
                .columns = try self.finish(Column, 8, &columns),
                .is_view = true,
            };
        }

        pub fn checkCreateIndex(self: *Self, ci: *const ast.CreateIndex) CheckError!void {
            const table = try self.resolveTable(ci.table) orelse return;
            if (table.is_view) {
                try self.fail(ci.span, .constraint_violation, table.name, "cannot create index on view: {s}", .{table.name});
                return;
            }
            if (ci.method != null) {
                try self.noteUnchecked(ci.span, "index method");
            }
            try self.noteUnchecked(ci.span, "index name uniqueness");
            const scope = try self.tableScope(table, table.key, table.name);
            for (ci.columns.constItems()) |indexed| {
                try self.checkIndexedColumn(indexed, scope);
            }
            for (ci.include.constItems()) |col_name| {
                const key = try self.nameKey(col_name);
                if (table.column(key) == null) {
                    try self.fail(col_name.span, .unknown_column, self.nameText(col_name), "no such column: {s}", .{self.nameText(col_name)});
                }
            }
            if (ci.where) |where| {
                const info = try self.checkDdlExpr(where, scope, .{ .allow_column_refs = true, .what = "index predicate" });
                try self.checkBooleanOperand(where.span, info, "index predicate");
            }
        }

        pub fn checkCreateTrigger(self: *Self, ct: *const ast.CreateTrigger) CheckError!void {
            const table = try self.resolveTable(ct.table) orelse return;
            for (ct.events.constItems()) |event| {
                switch (event) {
                    .update => |cols| {
                        for (cols.constItems()) |col_name| {
                            const key = try self.nameKey(col_name);
                            if (table.column(key) == null) {
                                try self.fail(col_name.span, .unknown_column, self.nameText(col_name), "no such column: {s}", .{self.nameText(col_name)});
                            }
                        }
                    },
                    else => {},
                }
            }
            if (ct.when) |when| {
                const scope = try self.newScope(null);
                const cols = try self.tableCols(table);
                try scope.bindings.append(self.alloc, self.makeBinding(try self.rawKey("old"), "old", cols, table));
                try scope.bindings.append(self.alloc, self.makeBinding(try self.rawKey("new"), "new", cols, table));
                const info = try self.checkDdlExpr(when, scope, .{ .allow_column_refs = true, .what = "trigger WHEN" });
                try self.checkBooleanOperand(when.span, info, "WHEN");
            }
            switch (ct.body) {
                .statements => try self.noteUnchecked(ct.span, "trigger body"),
                .execute => try self.noteUnchecked(ct.span, "trigger procedure"),
            }
            try self.noteUnchecked(ct.span, "trigger name uniqueness");
        }

        pub fn checkDrop(self: *Self, drop: *const ast.Drop) CheckError!void {
            switch (drop.kind) {
                .table, .view => {
                    for (drop.names.constItems()) |qn| {
                        const parts = qn.parts.constItems();
                        const key = try self.nameKey(parts[parts.len - 1]);
                        const display = try self.qualifiedText(qn);
                        const table = self.findTable(key) orelse {
                            if (!drop.if_exists) {
                                try self.fail(qn.span, .unknown_table, display, "no such table: {s}", .{display});
                            }
                            continue;
                        };
                        if (drop.kind == .table and table.is_view) {
                            try self.fail(qn.span, .constraint_violation, display, "cannot DROP TABLE a view (use DROP VIEW): {s}", .{display});
                        }
                        if (drop.kind == .view and !table.is_view) {
                            try self.fail(qn.span, .constraint_violation, display, "cannot DROP VIEW a table (use DROP TABLE): {s}", .{display});
                        }
                    }
                    if (drop.behavior == .cascade) {
                        try self.noteUnchecked(drop.span, "CASCADE dependent objects");
                    }
                },
                .index, .trigger => {
                    try self.noteUnchecked(drop.span, "DROP INDEX/TRIGGER (indexes and triggers are not modeled)");
                },
            }
        }

        /// Validate an ALTER TABLE and return the mutated
        /// table shape (the checker discards it; derivation
        /// keeps it). Returns null when the table is missing
        /// and IF EXISTS applies.
        pub fn applyAlter(self: *Self, alter: *const ast.AlterTable) CheckError!?Table {
            const parts = alter.name.parts.constItems();
            const key = try self.nameKey(parts[parts.len - 1]);
            const table = self.findTable(key) orelse {
                if (!alter.if_exists) {
                    const display = try self.qualifiedText(alter.name);
                    try self.fail(alter.name.span, .unknown_table, display, "no such table: {s}", .{display});
                }
                return null;
            };
            var columns: SmallVector(Column, 8) = .{};
            for (table.columns) |c| try columns.append(self.alloc, c);
            var name = table.name;
            var table_key = table.key;
            for (alter.actions.constItems()) |action| {
                switch (action) {
                    .add_column => |add| {
                        const ckey = try self.nameKey(add.column.name);
                        var exists = false;
                        for (columns.constItems()) |c| {
                            if (std.mem.eql(u8, c.key, ckey)) exists = true;
                        }
                        if (exists) {
                            if (!add.if_not_exists) {
                                try self.fail(add.column.name.span, .duplicate_column, self.nameText(add.column.name), "duplicate column name: {s}", .{self.nameText(add.column.name)});
                            }
                            continue;
                        }
                        const col = try self.columnFromDefPass1(add.column, table.strict, &columns);
                        if (col.primary_key) {
                            try self.fail(add.column.span, .constraint_violation, col.name, "cannot add a PRIMARY KEY column: {s}", .{col.name});
                        }
                        for (add.column.constraints.constItems()) |constraint| {
                            if (constraint.kind == .unique) {
                                try self.fail(constraint.span, .constraint_violation, col.name, "cannot add a UNIQUE column: {s}", .{col.name});
                            }
                        }
                        if (!col.nullable and !col.has_default) {
                            // Both dialects accept this at
                            // prepare time and fail only when
                            // the table is non-empty.
                            try self.noteUnchecked(add.column.span, "ADD COLUMN NOT NULL without default on a possibly non-empty table");
                        }
                        try columns.append(self.alloc, col);
                        const scope = try self.scopeFromColumns(name, table_key, columns.constItems());
                        const provisional: Table = .{
                            .name = name,
                            .key = table_key,
                            .columns = columns.constItems(),
                            .without_rowid = table.without_rowid,
                            .strict = table.strict,
                            .is_view = table.is_view,
                        };
                        try self.validateColumnDefExprs(add.column, columns.len - 1, columns.items(), scope, &provisional);
                    },
                    .drop_column => |drop_col| {
                        const ckey = try self.nameKey(drop_col.name);
                        var index: ?usize = null;
                        for (columns.constItems(), 0..) |c, i| {
                            if (std.mem.eql(u8, c.key, ckey)) index = i;
                        }
                        if (index == null) {
                            if (!drop_col.if_exists) {
                                try self.fail(drop_col.name.span, .unknown_column, self.nameText(drop_col.name), "no such column: {s}", .{self.nameText(drop_col.name)});
                            }
                            continue;
                        }
                        if (columns.constItems()[index.?].primary_key) {
                            try self.fail(drop_col.name.span, .constraint_violation, self.nameText(drop_col.name), "cannot drop a PRIMARY KEY column: {s}", .{self.nameText(drop_col.name)});
                            continue;
                        }
                        if (columns.len == 1) {
                            try self.fail(drop_col.name.span, .constraint_violation, self.nameText(drop_col.name), "cannot drop the only column of a table: {s}", .{self.nameText(drop_col.name)});
                            continue;
                        }
                        var kept: SmallVector(Column, 8) = .{};
                        for (columns.constItems(), 0..) |c, i| {
                            if (i != index.?) try kept.append(self.alloc, c);
                        }
                        columns = kept;
                    },
                    .rename_to => |new_name| {
                        const new_key = try self.nameKey(new_name);
                        if (self.findTable(new_key) != null and !std.mem.eql(u8, new_key, table_key)) {
                            try self.fail(new_name.span, .duplicate_table, self.nameText(new_name), "table already exists: {s}", .{self.nameText(new_name)});
                        } else {
                            name = self.nameText(new_name);
                            table_key = new_key;
                        }
                    },
                    .rename_column => |rename| {
                        const from_key = try self.nameKey(rename.from);
                        const to_key = try self.nameKey(rename.to);
                        var index: ?usize = null;
                        for (columns.constItems(), 0..) |c, i| {
                            if (std.mem.eql(u8, c.key, from_key)) index = i;
                            if (std.mem.eql(u8, c.key, to_key) and !std.mem.eql(u8, c.key, from_key)) {
                                try self.fail(rename.to.span, .duplicate_column, self.nameText(rename.to), "duplicate column name: {s}", .{self.nameText(rename.to)});
                            }
                        }
                        if (index == null) {
                            try self.fail(rename.from.span, .unknown_column, self.nameText(rename.from), "no such column: {s}", .{self.nameText(rename.from)});
                        } else {
                            columns.items()[index.?].name = self.nameText(rename.to);
                            columns.items()[index.?].key = to_key;
                        }
                    },
                    .alter_column => |alter_col| {
                        const ckey = try self.nameKey(alter_col.name);
                        var index: ?usize = null;
                        for (columns.constItems(), 0..) |c, i| {
                            if (std.mem.eql(u8, c.key, ckey)) index = i;
                        }
                        if (index == null) {
                            try self.fail(alter_col.name.span, .unknown_column, self.nameText(alter_col.name), "no such column: {s}", .{self.nameText(alter_col.name)});
                            continue;
                        }
                        switch (alter_col.action) {
                            .set_type => |set_type| {
                                columns.items()[index.?].declared = try self.typeNameText(set_type.type_name);
                                columns.items()[index.?].class = try self.typeNameClass(set_type.type_name);
                                if (set_type.using) |using| {
                                    const scope = try self.scopeFromColumns(name, table_key, columns.constItems());
                                    _ = try self.checkDdlExpr(using, scope, .{ .allow_column_refs = true, .what = "USING" });
                                }
                            },
                            .set_default => |e| {
                                const scope = try self.scopeFromColumns(name, table_key, columns.constItems());
                                _ = try self.checkDdlExpr(e, scope, .{ .allow_column_refs = false, .what = "DEFAULT" });
                                columns.items()[index.?].has_default = true;
                            },
                            .drop_default => columns.items()[index.?].has_default = false,
                            .set_not_null => columns.items()[index.?].nullable = false,
                            .drop_not_null => columns.items()[index.?].nullable = true,
                        }
                    },
                    .add_constraint => |constraint| {
                        const scope = try self.scopeFromColumns(name, table_key, columns.constItems());
                        switch (constraint.kind) {
                            .primary_key => |k| {
                                var pk_exists = false;
                                for (columns.constItems()) |c| {
                                    if (c.primary_key) pk_exists = true;
                                }
                                if (pk_exists) {
                                    try self.fail(constraint.span, .constraint_violation, name, "table has more than one primary key", .{});
                                }
                                for (k.columns.constItems()) |indexed| {
                                    switch (indexed.kind) {
                                        .column => |col_name| {
                                            const ckey = try self.nameKey(col_name);
                                            var found = false;
                                            for (columns.items()) |*c| {
                                                if (std.mem.eql(u8, c.key, ckey)) {
                                                    c.primary_key = true;
                                                    if (self.dialect.primary_key_implies_not_null) c.nullable = false;
                                                    found = true;
                                                }
                                            }
                                            if (!found) {
                                                try self.fail(col_name.span, .unknown_column, self.nameText(col_name), "no such column: {s}", .{self.nameText(col_name)});
                                            }
                                        },
                                        .expr => |e| {
                                            try self.fail(e.span, .constraint_violation, name, "expression in primary key", .{});
                                        },
                                    }
                                }
                            },
                            .unique => |k| {
                                for (k.columns.constItems()) |indexed| {
                                    try self.checkIndexedColumn(indexed, scope);
                                }
                            },
                            .check => |e| {
                                _ = try self.checkDdlExpr(e, scope, .{ .allow_column_refs = true, .what = "CHECK constraint" });
                            },
                            .foreign_key => |fkc| {
                                for (fkc.columns.constItems()) |col_name| {
                                    const ckey = try self.nameKey(col_name);
                                    var found = false;
                                    for (columns.constItems()) |c| {
                                        if (std.mem.eql(u8, c.key, ckey)) found = true;
                                    }
                                    if (!found) {
                                        try self.fail(col_name.span, .unknown_column, self.nameText(col_name), "no such column: {s}", .{self.nameText(col_name)});
                                    }
                                }
                                const provisional: Table = .{
                                    .name = name,
                                    .key = table_key,
                                    .columns = columns.constItems(),
                                    .without_rowid = table.without_rowid,
                                    .strict = table.strict,
                                    .is_view = table.is_view,
                                };
                                try self.validateForeignKey(fkc.fk, fkc.columns.len, constraint.span, &provisional);
                            },
                        }
                    },
                    .drop_constraint => {
                        try self.noteUnchecked(alter.span, "DROP CONSTRAINT (constraint names are not modeled)");
                    },
                }
            }
            return .{
                .name = name,
                .key = table_key,
                .columns = try self.finish(Column, 8, &columns),
                .without_rowid = table.without_rowid,
                .strict = table.strict,
                .is_view = table.is_view,
            };
        }

        // -- statement dispatch -------------------------------------------

        fn tableResultColumns(self: *Self, table: Table) CheckError![]const ResultColumn {
            var out: SmallVector(ResultColumn, 8) = .{};
            for (table.columns) |c| {
                try out.append(self.alloc, .{ .name = c.name, .class = c.class, .nullable = c.nullable });
            }
            return self.finish(ResultColumn, 8, &out);
        }

        pub fn checkStatementKind(self: *Self, stmt: *const Statement) CheckError![]const ResultColumn {
            switch (stmt.kind) {
                .query => |q| {
                    self.statement_kind = .query;
                    const outcome = try self.checkQuery(q, null);
                    return outcome.cols;
                },
                .insert => |*ins| {
                    self.statement_kind = .insert;
                    return self.checkInsert(ins);
                },
                .update => |*upd| {
                    self.statement_kind = .update;
                    return self.checkUpdate(upd);
                },
                .delete => |*del| {
                    self.statement_kind = .delete;
                    return self.checkDelete(del);
                },
                .create_table => |*ct| {
                    self.statement_kind = .ddl;
                    if (try self.deriveCreateTable(ct)) |table| {
                        return self.tableResultColumns(table);
                    }
                    return &.{};
                },
                .create_view => |*cv| {
                    self.statement_kind = .ddl;
                    if (try self.deriveCreateView(cv)) |table| {
                        return self.tableResultColumns(table);
                    }
                    return &.{};
                },
                .create_index => |*ci| {
                    self.statement_kind = .ddl;
                    try self.checkCreateIndex(ci);
                    return &.{};
                },
                .create_trigger => |*ct| {
                    self.statement_kind = .ddl;
                    try self.checkCreateTrigger(ct);
                    return &.{};
                },
                .drop => |*drop| {
                    self.statement_kind = .ddl;
                    try self.checkDrop(drop);
                    return &.{};
                },
                .alter_table => |*alter| {
                    self.statement_kind = .ddl;
                    _ = try self.applyAlter(alter);
                    return &.{};
                },
                .explain => |*explain| {
                    return self.checkStatementKind(explain.statement);
                },
                .pragma => {
                    self.statement_kind = .other;
                    try self.noteUnchecked(stmt.span, "PRAGMA");
                    return &.{};
                },
                .analyze => |a| {
                    self.statement_kind = .other;
                    if (a.name) |qn| {
                        _ = try self.resolveTable(qn);
                    }
                    return &.{};
                },
                .reindex => |r| {
                    self.statement_kind = .other;
                    if (r.name) |qn| {
                        const parts = qn.parts.constItems();
                        const key = try self.nameKey(parts[parts.len - 1]);
                        if (self.findTable(key) == null) {
                            try self.noteUnchecked(stmt.span, "REINDEX target (indexes are not modeled)");
                        }
                    }
                    return &.{};
                },
                .attach => |a| {
                    self.statement_kind = .other;
                    const scope = try self.newScope(null);
                    _ = try self.checkExpr(a.expr, scope, .{ .allow_agg = false, .allow_window = false });
                    if (a.key) |key_expr| {
                        _ = try self.checkExpr(key_expr, scope, .{ .allow_agg = false, .allow_window = false });
                    }
                    return &.{};
                },
                .begin, .commit, .rollback, .savepoint, .release, .vacuum, .detach => {
                    self.statement_kind = .other;
                    return &.{};
                },
            }
        }
    };
}
