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

pub const LiteralInfo = struct {
    class: TypeClass,
    text: []const u8 = "",
    is_string: bool = false,
    is_null: bool = false,
};

/// True when the string literal text parses as a number
/// (the whole text, after trimming spaces).
pub fn parsesAsNumber(text: []const u8) bool {
    const t = std.mem.trim(u8, text, " \t");
    if (t.len == 0) return false;
    if (std.fmt.parseInt(i64, t, 0)) |_| return true else |_| {}
    if (std.fmt.parseFloat(f64, t)) |_| return true else |_| {}
    return false;
}

pub fn parsesAsBool(text: []const u8) bool {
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
pub fn validDateLiteral(text: []const u8) bool {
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
pub fn joinClasses(dialect: Dialect, a: TypeClass, b: TypeClass) ?TypeClass {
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

pub fn numericJoin(a: TypeClass, b: TypeClass) TypeClass {
    if (a == .numeric or b == .numeric) return .numeric;
    if (a == .real or b == .real) return .real;
    return .integer;
}

/// Parse an ordinal literal (a plain positive integer).
pub fn parseOrdinal(text: []const u8) ?usize {
    if (text.len == 0) return null;
    for (text) |c| {
        if (!std.ascii.isDigit(c)) return null;
    }
    return std.fmt.parseInt(usize, text, 10) catch null;
}

// ---------------------------------------------------------------------
// Built-in function table
// ---------------------------------------------------------------------

pub const FnRet = builtins_mod.FnRet;
pub const FnNullable = builtins_mod.FnNullable;
pub const FnAvail = builtins_mod.FnAvail;
pub const BuiltinFn = builtins_mod.BuiltinFn;
pub const builtin_fns = builtins_mod.builtin_fns;
pub const lookupBuiltin = builtins_mod.lookupBuiltin;

pub const ColInfo = struct {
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

pub const Binding = struct {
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
pub const CteBinding = struct {
    key: []const u8,
    display: []const u8,
    cols: []const ColInfo,
};

pub const Scope = struct {
    bindings: SmallVector(Binding, 4) = .{},
    ctes: SmallVector(CteBinding, 2) = .{},
    parent: ?*Scope = null,
};

pub const Resolved = struct {
    binding_id: u32,
    col_index: usize,
    class: TypeClass,
    nullable: bool,
    generated: bool,
    primary_key: bool,
    display: []const u8,
};

pub const RefUse = struct {
    resolved: Resolved,
    in_agg: bool,
};

pub const ExprInfo = struct {
    class: TypeClass = .any,
    nullable: bool = true,
    has_agg: bool = false,
    has_window: bool = false,
    has_subquery: bool = false,
    is_param: bool = false,
    literal: ?LiteralInfo = null,
    col_ref: ?Resolved = null,
    refs: SmallVector(RefUse, 2) = .{},

    pub fn mergeRefs(self: *ExprInfo, alloc: std.mem.Allocator, other: ExprInfo) CheckError!void {
        for (other.refs.constItems()) |r| try self.refs.append(alloc, r);
        self.has_agg = self.has_agg or other.has_agg;
        self.has_window = self.has_window or other.has_window;
        self.has_subquery = self.has_subquery or other.has_subquery;
    }
};

pub const AliasMode = enum {
    /// Output aliases are not visible (WHERE, most clauses).
    none,
    /// Aliases win over input columns (ORDER BY; GROUP BY
    /// under SQLite rules).
    first,
    /// Input columns win; aliases fill gaps (HAVING under
    /// SQLite rules; GROUP BY under PostgreSQL rules).
    fallback,
};

pub const ExprCtx = struct {
    allow_agg: bool,
    allow_window: bool,
    in_agg_arg: bool = false,
    alias_mode: AliasMode = .none,
};

/// One output alias visible to GROUP BY / HAVING / ORDER BY.
pub const AliasEntry = struct {
    key: []const u8,
    index: usize,
    class: TypeClass,
    nullable: bool,
    /// The aliased expression's info, when known (select
    /// items); null for set-operation results.
    info: ?ExprInfo = null,
};

pub const GroupCtx = struct {
    /// Grouped column refs.
    cols: SmallVector(RefUse, 4) = .{},
    /// Structural keys of grouped expressions.
    expr_keys: SmallVector([]const u8, 4) = .{},
    /// Bindings whose primary key is fully grouped: their
    /// other columns are functionally determined.
    pk_grouped: SmallVector(u32, 2) = .{},

    pub fn hasCol(self: *const GroupCtx, r: Resolved) bool {
        for (self.cols.constItems()) |c| {
            if (c.resolved.binding_id == r.binding_id and c.resolved.col_index == r.col_index) return true;
        }
        for (self.pk_grouped.constItems()) |id| {
            if (id == r.binding_id) return true;
        }
        return false;
    }

    pub fn hasExprKey(self: *const GroupCtx, key: []const u8) bool {
        for (self.expr_keys.constItems()) |k| {
            if (std.mem.eql(u8, k, key)) return true;
        }
        return false;
    }
};

pub const QueryOutcome = struct {
    cols: []const ResultColumn,
    /// Scope ORDER BY may reference input columns through;
    /// null for set operations and VALUES (output columns
    /// and ordinals only).
    order_scope: ?*Scope = null,
    /// Grouping context for ORDER BY validation.
    group: ?*const GroupCtx = null,
    has_agg: bool = false,
};

pub const DdlExprRules = struct {
    allow_column_refs: bool,
    what: []const u8,
};

pub fn tableSpan(table: *const Table) Span {
    _ = table;
    return .{ .start = 0, .len = 0 };
}

pub fn className(class: TypeClass) []const u8 {
    return @tagName(class);
}

pub fn findBinding(scope: *Scope, key: []const u8) ?*Binding {
    var cur: ?*Scope = scope;
    while (cur) |s| : (cur = s.parent) {
        for (s.bindings.items()) |*b| {
            if (b.key.len > 0 and std.mem.eql(u8, b.key, key)) return b;
        }
    }
    return null;
}

pub fn findCte(scope: *Scope, key: []const u8) ?*const CteBinding {
    var cur: ?*Scope = scope;
    while (cur) |s| : (cur = s.parent) {
        for (s.ctes.constItems()) |*c| {
            if (std.mem.eql(u8, c.key, key)) return c;
        }
    }
    return null;
}

pub fn bindingCol(binding: *const Binding, col_index: usize) Resolved {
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

pub fn aliasInfo(entry: AliasEntry) ExprInfo {
    if (entry.info) |info| return info;
    return .{ .class = entry.class, .nullable = entry.nullable };
}

pub fn isNullLiteral(info: ExprInfo) bool {
    return info.literal != null and info.literal.?.is_null;
}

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

        pub fn create(self: *Self, comptime T: type, value: T) CheckError!*T {
            if (@inComptime()) {
                comptime var storage: [1]T = undefined;
                storage[0] = value;
                return &storage[0];
            }
            const ptr = try self.alloc.create(T);
            ptr.* = value;
            return ptr;
        }

        pub fn finish(self: *Self, comptime T: type, comptime N: usize, list: *SmallVector(T, N)) CheckError![]T {
            return mem.finishSlice(self.alloc, T, list.constItems());
        }

        // -- names ---------------------------------------------------

        pub fn nameText(self: *Self, name: Name) []const u8 {
            return self.interner.str(name.id);
        }

        pub fn nameQuoted(self: *Self, name: Name) bool {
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

        pub fn qualifiedText(self: *Self, qn: QualifiedName) CheckError![]const u8 {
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
        pub fn resolveTable(self: *Self, qn: QualifiedName) CheckError!?*const Table {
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

        pub fn newScope(self: *Self, parent: ?*Scope) CheckError!*Scope {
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

        pub fn makeBinding(self: *Self, key: []const u8, display: []const u8, cols: []const ColInfo, table: ?*const Table) Binding {
            const id = self.next_binding_id;
            self.next_binding_id += 1;
            return .{
                .id = id,
                .key = key,
                .display = display,
                .cols = cols,
                .table = table,
                // A virtual table's columns are defined by
                // its module and are not modeled, so column
                // references against it are unchecked.
                .unknown_columns = if (table) |t| t.virtual else false,
            };
        }

        /// A scope holding one binding for `table`, for DDL
        /// expression validation and DML targets.
        pub fn tableScope(self: *Self, table: *const Table, key: []const u8, display: []const u8) CheckError!*Scope {
            const scope = try self.newScope(null);
            const cols = try self.tableCols(table);
            try scope.bindings.append(self.alloc, self.makeBinding(key, display, cols, table));
            return scope;
        }

        const Lookup = union(enum) {
            found: Resolved,
            ambiguous,
            unknown_binding,
            not_found,
        };

        pub fn lookupUnqualified(self: *Self, scope: *Scope, key: []const u8) CheckError!Lookup {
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

        pub fn rowidCol(self: *Self, binding: *const Binding, key: []const u8) ?Resolved {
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

        pub fn findAlias(self: *Self, key: []const u8) ?AliasEntry {
            for (self.aliases) |a| {
                if (std.mem.eql(u8, a.key, key)) return a;
            }
            return null;
        }

        /// Resolve a column reference. Returns null (after
        /// recording a diagnostic) when resolution fails.
        pub fn resolveColumn(self: *Self, scope: *Scope, qn: QualifiedName, alias_mode: AliasMode) CheckError!?ExprInfo {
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

        pub const checkDateLiteral = expr_mod.checkDateLiteral;

        pub fn compareCompat(self: *Self, a: ExprInfo, b: ExprInfo) bool {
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

        pub fn checkComparison(self: *Self, span: Span, a: ExprInfo, b: ExprInfo) CheckError!void {
            if (a.class == .datetime) try self.checkDateLiteral(span, b);
            if (b.class == .datetime) try self.checkDateLiteral(span, a);
            if (!self.compareCompat(a, b)) {
                try self.fail(span, .type_mismatch, "", "cannot compare {s} with {s}", .{
                    className(a.class), className(b.class),
                });
            }
        }

        pub fn assignCompat(self: *Self, target: TypeClass, src: ExprInfo, strict_table: bool) bool {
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

        pub fn checkAssignable(self: *Self, span: Span, target: *const ColInfo, src: ExprInfo, strict_table: bool) CheckError!void {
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

        pub fn booleanOk(self: *Self, info: ExprInfo) bool {
            if (!self.dialect.strict_types) return true;
            return info.class == .boolean or info.class == .any or info.is_param or isNullLiteral(info);
        }

        pub fn checkBooleanOperand(self: *Self, span: Span, info: ExprInfo, what: []const u8) CheckError!void {
            if (!self.booleanOk(info)) {
                try self.fail(span, .type_mismatch, "", "{s} operand must be boolean, found {s}", .{
                    what, className(info.class),
                });
            }
        }

        /// Numeric operand rule for arithmetic: returns the
        /// effective class after dialect conversions.
        pub fn numericOperand(self: *Self, span: Span, info: ExprInfo) CheckError!TypeClass {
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

        pub const literalInfo = expr_mod.literalInfo;

        pub const checkExpr = expr_mod.checkExpr;

        pub const knownExtractField = expr_mod.knownExtractField;

        pub const checkUnary = expr_mod.checkUnary;

        pub const checkBinary = expr_mod.checkBinary;

        /// Comparison with row-value awareness. Operands are
        /// checked exactly once.
        pub const checkComparisonExpr = expr_mod.checkComparisonExpr;

        pub const checkIn = expr_mod.checkIn;

        pub const checkCase = expr_mod.checkCase;

        pub const joinCaseResult = expr_mod.joinCaseResult;

        pub const checkFunctionCall = expr_mod.checkFunctionCall;

        pub const checkWindowSpec = expr_mod.checkWindowSpec;

        pub const checkFrameBound = expr_mod.checkFrameBound;

        pub const fnReturnClass = builtins_mod.fnReturnClass;

        pub const fnNullable = builtins_mod.fnNullable;

        // -- grouping validation -----------------------------------------

        /// Structural key for GROUP BY expression matching:
        /// the source slice with whitespace removed and ASCII
        /// lowercased.
        pub fn exprKey(self: *Self, expr: *const Expr) CheckError![]const u8 {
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
        pub fn checkGrouped(self: *Self, expr: *const Expr, info: ExprInfo, group: *const GroupCtx, what: []const u8) CheckError!void {
            if (!self.dialect.strict_types) return;
            if (group.hasExprKey(try self.exprKey(expr))) return;
            try self.checkGroupedRefs(expr.span, info, group, what);
        }

        pub fn checkGroupedRefs(self: *Self, span: Span, info: ExprInfo, group: *const GroupCtx, what: []const u8) CheckError!void {
            if (!self.dialect.strict_types) return;
            for (info.refs.constItems()) |ref| {
                if (ref.in_agg) continue;
                if (!group.hasCol(ref.resolved)) {
                    try self.fail(span, .ungrouped_column, ref.resolved.display, "column {s} must appear in GROUP BY or be used in an aggregate ({s})", .{ ref.resolved.display, what });
                    return;
                }
            }
        }

        pub fn checkNoAggWindow(self: *Self, span: Span, info: ExprInfo, what: []const u8) CheckError!void {
            if (info.has_agg) {
                try self.fail(span, .aggregate_misuse, "", "aggregate function not allowed in {s}", .{what});
            }
            if (info.has_window) {
                try self.fail(span, .aggregate_misuse, "", "window function not allowed in {s}", .{what});
            }
        }

        // -- query checking ----------------------------------------------

        pub const checkQuery = query_mod.checkQuery;

        pub const registerCte = query_mod.registerCte;

        pub const registerCteCols = query_mod.registerCteCols;

        /// The anchor branch of a recursive CTE body.
        pub const checkQueryBodyFirstBranch = query_mod.checkQueryBodyFirstBranch;

        pub const checkQueryBody = query_mod.checkQueryBody;

        pub const checkValues = query_mod.checkValues;

        pub const resultAliases = query_mod.resultAliases;

        pub const checkOrderBy = query_mod.checkOrderBy;

        pub const checkLimitExpr = query_mod.checkLimitExpr;

        // -- table expressions -------------------------------------------

        pub const applyAliasCols = query_mod.applyAliasCols;

        pub const bindingFromCols = query_mod.bindingFromCols;

        pub const colsFromResult = query_mod.colsFromResult;

        pub const addTableExpr = query_mod.addTableExpr;

        pub const mergeUsingColumn = query_mod.mergeUsingColumn;

        pub const mergeNaturalColumns = query_mod.mergeNaturalColumns;

        // -- select core ---------------------------------------------------

        pub const resultColumnName = query_mod.resultColumnName;

        pub const expandStar = query_mod.expandStar;

        /// Check a select list (or RETURNING list) against a
        /// scope. Returns result columns, per-item infos for
        /// non-star items, and alias entries.
        pub const checkSelectItems = query_mod.checkSelectItems;

        pub const checkSelectCore = query_mod.checkSelectCore;

        pub const addGroupItem = query_mod.addGroupItem;

        pub const addGroupExpr = query_mod.addGroupExpr;

        pub const computePkGrouped = query_mod.computePkGrouped;

        // -- DML checking --------------------------------------------------

        pub const cteScope = dml_mod.cteScope;

        pub const checkReturning = dml_mod.checkReturning;

        /// Resolve a DML target table, rejecting views.
        pub const dmlTarget = dml_mod.dmlTarget;

        pub const checkInsert = dml_mod.checkInsert;

        pub const isIntegerPk = dml_mod.isIntegerPk;

        pub const checkInsertValue = dml_mod.checkInsertValue;

        pub const checkOnConflict = dml_mod.checkOnConflict;

        pub const checkIndexedColumn = ddl_mod.checkIndexedColumn;

        /// Check one SET assignment against the target table's
        /// columns. `scope` provides expression resolution.
        pub const checkAssignment = dml_mod.checkAssignment;

        pub const checkUpdate = dml_mod.checkUpdate;

        pub const checkDelete = dml_mod.checkDelete;

        // -- DDL validation and derivation --------------------------------
        //
        // These methods validate DDL statements and derive
        // table shapes from them. The checker uses them to
        // validate DDL against an existing schema; derivation
        // (derive.zig) uses them to build a schema statement
        // by statement. `self.tables` holds the tables known
        // so far in both cases.

        pub const checkDdlExpr = ddl_mod.checkDdlExpr;

        pub const scopeFromColumns = ddl_mod.scopeFromColumns;

        pub const validateForeignKey = ddl_mod.validateForeignKey;

        /// Derive the table shape of a CREATE TABLE. Returns
        /// null when the statement is skipped (existing table
        /// with IF NOT EXISTS) or rejected as a duplicate.
        pub const deriveCreateTable = ddl_mod.deriveCreateTable;

        pub const columnFromDefPass1 = ddl_mod.columnFromDefPass1;

        pub const validateColumnDefExprs = ddl_mod.validateColumnDefExprs;

        pub const deriveCreateView = ddl_mod.deriveCreateView;

        /// Derive the table shape of a CREATE VIRTUAL
        /// TABLE: present, with module-defined columns
        /// left unmodeled.
        pub const deriveCreateVirtualTable = ddl_mod.deriveCreateVirtualTable;

        pub const checkCreateIndex = ddl_mod.checkCreateIndex;

        pub const checkCreateTrigger = ddl_mod.checkCreateTrigger;

        pub const checkDrop = ddl_mod.checkDrop;

        /// Validate an ALTER TABLE and return the mutated
        /// table shape (the checker discards it; derivation
        /// keeps it). Returns null when the table is missing
        /// and IF EXISTS applies.
        pub const applyAlter = ddl_mod.applyAlter;

        // -- statement dispatch -------------------------------------------

        pub const tableResultColumns = ddl_mod.tableResultColumns;

        pub const checkStatementKind = ddl_mod.checkStatementKind;
    };
}
