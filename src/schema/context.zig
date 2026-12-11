//! Checker context and shared checking types.
//!
//! `Ctx` carries the schema, dialect, diagnostics,
//! and name-resolution state shared by the expression,
//! query, DML, and DDL checkers. The sibling checker
//! modules take the context as `anytype` self, the
//! same pattern as the parser.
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
const machine_mod = @import("machine.zig");
const tables_mod = @import("tables.zig");
const resolve_mod = @import("resolve.zig");
const compat_mod = @import("compat.zig");
const alter_mod = @import("alter.zig");
const dml_mod = @import("dml.zig");
const ddl_mod = @import("ddl.zig");
const predkey_mod = @import("predkey.zig");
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

pub const CheckError = error{ OutOfMemory, NotImplemented };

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
pub const lookupBuiltinFolded = builtins_mod.lookupBuiltinFolded;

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
    /// Auxiliary virtual-table column (fts5 rank and
    /// table-name columns): resolvable by name, but
    /// excluded from star expansion and implicit INSERT
    /// target lists.
    aux: bool = false,
    /// Excluded from implicit INSERT target lists
    /// (FTS hidden columns and the pseudo rowid).
    insert_excluded: bool = false,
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
    /// Span of the name that introduced the binding
    /// (alias or table name), for duplicate-binding
    /// diagnostics.
    name_span: Span = .{ .start = 0, .len = 0 },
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
    /// Display name of the binding the column was
    /// resolved through (table name or alias).
    binding_display: []const u8 = "",
};

/// One recorded name resolution, appended to the
/// context's resolution log when one is attached.
/// The utils layer consumes the log to report the
/// resolution state of each identifier occurrence;
/// recording never changes checker verdicts.
pub const Resolution = struct {
    pub const Kind = enum { column, table, cte, alias, function, collation, type_name, extract_field, field, window, schema, index, trigger };
    pub const State = enum { resolved, unresolved, ambiguous, unchecked };

    span: Span,
    kind: Kind,
    state: State,
    /// Identity displays when resolved; borrowed from
    /// the schema or the parse interner.
    binding_display: []const u8 = "",
    column_display: []const u8 = "",
    binding_id: u32 = 0,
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
    /// An explicit COLLATE on this expression, awaiting
    /// a context that uses the collation (comparison,
    /// ORDER BY, GROUP BY, DISTINCT, indexed column).
    /// SQLite resolves collation names only where the
    /// collation is used; a bare COLLATE expression is
    /// accepted even with an unknown name.
    collation: ?[]const u8 = null,
    collation_span: Span = .{ .start = 0, .len = 0 },
    refs: SmallVector(RefUse, 2) = .{},

    pub fn mergeRefs(self: *ExprInfo, alloc: std.mem.Allocator, other: ExprInfo) CheckError!void {
        // Collation derivation walks into operand
        // expressions: the first explicit collation
        // found propagates to the combined value.
        if (self.collation == null and other.collation != null) {
            self.collation = other.collation;
            self.collation_span = other.collation_span;
        }
        for (other.refs.constItems()) |r| try self.refs.append(alloc, r);
        self.has_agg = self.has_agg or other.has_agg;
        self.has_window = self.has_window or other.has_window;
        self.has_subquery = self.has_subquery or other.has_subquery;
    }

    /// Drop the literal and column-reference identity:
    /// the value is computed, not a direct column or
    /// literal.
    pub fn clearValue(self: *ExprInfo) void {
        self.literal = null;
        self.col_ref = null;
    }

    /// Reclassify a computed value. Collation
    /// derivation is structural in SQLite and walks
    /// through operators, so the collation survives
    /// reclassification.
    pub fn reclassify(self: *ExprInfo, class: TypeClass) void {
        self.class = class;
        self.clearValue();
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

pub const WindowDefEntry = struct {
    key: []const u8,
    name: []const u8,
    info: ExprInfo,
    has_partition: bool,
    has_order: bool,
    has_frame: bool,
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

/// The finished select-items result: result columns,
/// per-item infos for non-star items, aliases, and the
/// per-column provenance GROUP BY resolution reads.
pub const ItemsResult = struct {
    cols: []const ResultColumn,
    infos: []const ExprInfo,
    item_exprs: []const *const Expr,
    aliases: []const AliasEntry,
    col_info: []const ?usize,
    col_refs: []const ?Resolved,
    has_agg: bool,
};

/// Select-items accumulation shared by the frame
/// machine's core frame and the recursive select-list
/// checker: star expansion, qualified-star binding,
/// per-expression recording, and finishing into an
/// `ItemsResult` live here once.
pub const ItemsState = struct {
    result: SmallVector(ResultColumn, 8) = .{},
    infos: SmallVector(ExprInfo, 8) = .{},
    item_exprs: SmallVector(*const Expr, 8) = .{},
    aliases: SmallVector(AliasEntry, 8) = .{},
    col_info: SmallVector(?usize, 8) = .{},
    col_refs: SmallVector(?Resolved, 8) = .{},
    has_agg: bool = false,

    pub fn addStar(self: *ItemsState, ctx: anytype, scope: *Scope, span: Span) CheckError!void {
        try ctx.expandStar(&self.result, &self.col_refs, &self.col_info, scope, null, span);
    }

    pub fn addQualifiedStar(self: *ItemsState, ctx: anytype, qn: QualifiedName, scope: *Scope, span: Span) CheckError!void {
        const parts = qn.parts.constItems();
        const binding = findBinding(scope, try ctx.nameKey(parts[parts.len - 1])) orelse {
            const display = try ctx.qualifiedText(qn);
            try ctx.failRes(span, qn.span, .unknown_table, display, .table, .unresolved, "", "", "no such table: {s}", .{display});
            return;
        };
        try ctx.recordResolution(qn.span, .table, .resolved, binding.display, "", binding.id);
        try ctx.expandStar(&self.result, &self.col_refs, &self.col_info, scope, binding, span);
    }

    pub fn recordExpr(self: *ItemsState, ctx: anytype, aliased: ast.SelectItem.AliasedExpr, info: ExprInfo) CheckError!void {
        if (info.has_agg) self.has_agg = true;
        const index = self.result.len;
        try self.result.append(ctx.alloc, .{
            .name = ctx.resultColumnName(aliased, info),
            .class = info.class,
            .nullable = info.nullable,
            .collation = info.collation,
            .collation_span = info.collation_span,
        });
        try self.col_info.append(ctx.alloc, self.infos.len);
        try self.col_refs.append(ctx.alloc, info.col_ref);
        try self.infos.append(ctx.alloc, info);
        try self.item_exprs.append(ctx.alloc, aliased.expr);
        if (aliased.alias) |alias| {
            try self.aliases.append(ctx.alloc, .{
                .key = try ctx.nameKey(alias),
                .index = index,
                .class = info.class,
                .nullable = info.nullable,
                .info = info,
            });
        }
    }

    pub fn finish(self: *ItemsState, ctx: anytype) CheckError!ItemsResult {
        return .{
            .cols = try ctx.finish(ResultColumn, 8, &self.result),
            .infos = try ctx.finish(ExprInfo, 8, &self.infos),
            .item_exprs = try ctx.finish(*const Expr, 8, &self.item_exprs),
            .aliases = try ctx.finish(AliasEntry, 8, &self.aliases),
            .col_info = try ctx.finish(?usize, 8, &self.col_info),
            .col_refs = try ctx.finish(?Resolved, 8, &self.col_refs),
            .has_agg = self.has_agg,
        };
    }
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

/// Find the first item whose `key` field equals `key`.
/// One generic serves the key-equality scans over
/// columns, indexes, triggers, bindings, and window
/// definitions.
pub fn findByKey(comptime T: type, items: []const T, key: []const u8) ?*const T {
    for (items) |*item| {
        if (std.mem.eql(u8, item.key, key)) return item;
    }
    return null;
}

/// The index of the first item whose `key` field
/// equals `key`, if any.
pub fn findIndexByKey(comptime T: type, items: []const T, key: []const u8) ?usize {
    for (items, 0..) |item, i| {
        if (std.mem.eql(u8, item.key, key)) return i;
    }
    return null;
}

/// True when some item's `key` field equals `key`.
pub fn hasKey(comptime T: type, items: []const T, key: []const u8) bool {
    return findByKey(T, items, key) != null;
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
        if (findByKey(CteBinding, s.ctes.constItems(), key)) |c| return c;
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
        .binding_display = binding.display,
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
        indexes: []const model.Index = &.{},
        triggers: []const model.Trigger = &.{},
        /// Collation spans already validated, so a
        /// collation propagated through nested
        /// comparisons reports once.
        validated_collations: SmallVector(Span, 4) = .{},
        /// Named window definitions of the SELECT core
        /// currently being checked.
        window_defs: []const WindowDefEntry = &.{},
        /// When set, resolved column references append
        /// "tablekey.colkey" identities (view-body
        /// dependency collection).
        ref_collector: ?*SmallVector([]const u8, 8) = null,
        interner: *const InternerT,
        source: []const u8,
        options: Options,
        diags: SmallVector(Diagnostic, 4) = .{},
        unchecked: SmallVector(Unchecked, 4) = .{},
        statement_kind: model.StatementKind = .other,
        next_binding_id: u32 = 1,
        /// Optional resolution log. When set, every name
        /// resolution appends a `Resolution`; when null,
        /// recording is a no-op and checking is unchanged.
        /// Log storage grows with `resolution_log_alloc`,
        /// the allocator the log's owner will free it
        /// with, never with the checker's arena.
        resolution_log: ?*SmallVector(Resolution, 8) = null,
        resolution_log_alloc: std.mem.Allocator = undefined,
        /// Output aliases visible to the expression currently
        /// being checked (set per clause, restored after).
        aliases: []const AliasEntry = &.{},
        /// Frame stack of the checker machine: query,
        /// body, core, table, and CTE checking run on
        /// heap frames so call-stack use is constant
        /// in query nesting depth.
        frames: machine_mod.FrameStack = .{},
        /// Outcome register of the checker machine:
        /// a completed query, body, core, or
        /// first-branch frame leaves its outcome here
        /// for its parent frame.
        res_outcome: ?QueryOutcome = null,
        /// Expression-info register of the checker
        /// machine: a completed expression frame
        /// leaves its info here for its parent frame.
        res_info: ?ExprInfo = null,

        const Self = @This();

        /// Take the outcome register: asserts a
        /// completed frame left an outcome and clears
        /// the register, so a frame that completes
        /// without writing fails here instead of
        /// handing its parent a stale outcome.
        pub fn takeOutcome(self: *Self) QueryOutcome {
            std.debug.assert(self.res_outcome != null);
            const value = self.res_outcome.?;
            self.res_outcome = null;
            return value;
        }

        /// Take the expression-info register, with
        /// the same assert-and-clear contract as
        /// takeOutcome.
        pub fn takeInfo(self: *Self) ExprInfo {
            std.debug.assert(self.res_info != null);
            const value = self.res_info.?;
            self.res_info = null;
            return value;
        }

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

        /// Match key for an AST name, allocated when
        /// folding changes the text. No length cap.
        pub fn nameKey(self: *Self, name: Name) CheckError![]const u8 {
            return self.dialect.nameKeyAlloc(self.alloc, self.nameText(name), self.nameQuoted(name));
        }

        /// Match key for raw text treated as unquoted.
        pub fn rawKey(self: *Self, text: []const u8) CheckError![]const u8 {
            return self.dialect.nameKeyAlloc(self.alloc, text, false);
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
                try self.recordResolution(ty.span, .type_name, .unchecked, "", "", 0);
                return .any;
            }
            const text = try self.typeNameText(ty);
            if (self.dialect.class_of_declared(text)) |class| {
                try self.recordResolution(ty.span, .type_name, .resolved, text, "", 0);
                return class;
            }
            if (self.dialect.strict_types) {
                try self.fail(ty.span, .unknown_type, text, "unknown type: {s}", .{text});
                try self.recordResolution(ty.span, .type_name, .unresolved, "", "", 0);
                return .any;
            }
            // Affinity dialects classify every type name.
            try self.recordResolution(ty.span, .type_name, .resolved, text, "", 0);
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

        /// Append one resolution to the log, when a log
        /// is attached. Recording never changes verdicts.
        pub fn recordResolution(
            self: *Self,
            span: Span,
            kind: @FieldType(Resolution, "kind"),
            state: @FieldType(Resolution, "state"),
            binding_display: []const u8,
            column_display: []const u8,
            binding_id: u32,
        ) CheckError!void {
            if (self.resolution_log) |log| {
                try log.append(self.resolution_log_alloc, .{
                    .span = span,
                    .kind = kind,
                    .state = state,
                    .binding_display = binding_display,
                    .column_display = column_display,
                    .binding_id = binding_id,
                });
            }
        }

        /// Report a diagnostic and record its resolution
        /// in one call: the fail-then-record pair the
        /// resolution sites repeat.
        pub fn failRes(
            self: *Self,
            span: Span,
            res_span: Span,
            kind: DiagnosticKind,
            name: []const u8,
            res_kind: @FieldType(Resolution, "kind"),
            res_state: @FieldType(Resolution, "state"),
            binding_display: []const u8,
            column_display: []const u8,
            comptime fmt: []const u8,
            args: anytype,
        ) CheckError!void {
            try self.fail(span, kind, name, fmt, args);
            try self.recordResolution(res_span, res_kind, res_state, binding_display, column_display, 0);
        }

        /// Drop resolution-log entries at `dropped`
        /// spans, keeping the log in agreement with
        /// diagnostics a caller suppressed. Compaction
        /// is in place, so the log's storage stays
        /// owned by `resolution_log_alloc` (the
        /// allocator its owner frees it with) and no
        /// checker-arena allocation enters the log.
        pub fn rewriteResolutionLog(self: *Self, dropped: []const Span) void {
            const log = self.resolution_log orelse return;
            var write: usize = 0;
            for (log.constItems()) |entry| {
                var is_dropped = false;
                for (dropped) |ds| {
                    if (entry.span.start == ds.start and entry.span.len == ds.len) is_dropped = true;
                }
                if (!is_dropped) {
                    log.items()[write] = entry;
                    write += 1;
                }
            }
            log.len = write;
        }

        // -- tables and resolution (resolve.zig) ----------------------

        pub const Lookup = resolve_mod.Lookup;
        pub const findTable = resolve_mod.findTable;
        pub const findTableIn = resolve_mod.findTableIn;
        pub const findIndex = resolve_mod.findIndex;
        pub const findTrigger = resolve_mod.findTrigger;
        pub const resolveTable = resolve_mod.resolveTable;
        pub const newScope = resolve_mod.newScope;
        pub const tableCols = resolve_mod.tableCols;
        pub const makeBinding = resolve_mod.makeBinding;
        pub const tableScope = resolve_mod.tableScope;
        pub const lookupUnqualified = resolve_mod.lookupUnqualified;
        pub const collectRef = resolve_mod.collectRef;
        pub const rowidCol = resolve_mod.rowidCol;
        pub const findAlias = resolve_mod.findAlias;
        pub const resolveColumn = resolve_mod.resolveColumn;

        // -- type compatibility (compat.zig) ---------------------------

        pub const checkDateLiteral = compat_mod.checkDateLiteral;
        pub const compareCompat = compat_mod.compareCompat;
        pub const checkComparison = compat_mod.checkComparison;
        pub const validateCollationUse = compat_mod.validateCollationUse;
        pub const assignCompat = compat_mod.assignCompat;
        pub const checkAssignable = compat_mod.checkAssignable;
        pub const booleanOk = compat_mod.booleanOk;
        pub const checkBooleanOperand = compat_mod.checkBooleanOperand;
        pub const numericOperand = compat_mod.numericOperand;
        pub const exprKey = compat_mod.exprKey;
        pub const checkGrouped = compat_mod.checkGrouped;
        pub const checkGroupedRefs = compat_mod.checkGroupedRefs;
        pub const checkNoAggWindow = compat_mod.checkNoAggWindow;
        pub const literalInfo = expr_mod.literalInfo;
        pub const checkExpr = machine_mod.checkExpr;
        pub const knownExtractField = expr_mod.knownExtractField;
        pub const joinCaseResult = expr_mod.joinCaseResult;
        pub const checkWindowSpec = machine_mod.checkWindowSpec;
        pub const checkLikeOperator = expr_mod.checkLikeOperator;
        pub const fnReturnClass = builtins_mod.fnReturnClass;
        pub const fnNullable = builtins_mod.fnNullable;

        pub const checkQuery = machine_mod.checkQuery;

        pub const registerCte = machine_mod.registerCte;

        pub const registerCteCols = query_mod.registerCteCols;

        /// The anchor branch of a recursive CTE body.
        pub const checkQueryBodyFirstBranch = machine_mod.checkQueryBodyFirstBranch;

        pub const checkQueryBody = machine_mod.checkQueryBody;

        pub const resultAliases = query_mod.resultAliases;

        pub const checkLimitExpr = query_mod.checkLimitExpr;

        // -- table expressions -------------------------------------------

        pub const applyAliasCols = tables_mod.applyAliasCols;

        pub const bindingFromCols = tables_mod.bindingFromCols;

        pub const colInfosFrom = resolve_mod.colInfosFrom;

        pub const addTableExpr = machine_mod.addTableExpr;
        pub const bindTableFunction = tables_mod.bindTableFunction;
        pub const bindEponymousTvf = tables_mod.bindEponymousTvf;

        pub const mergeUsingColumn = tables_mod.mergeUsingColumn;

        pub const mergeNaturalColumns = tables_mod.mergeNaturalColumns;

        // -- select core ---------------------------------------------------

        pub const resultColumnName = query_mod.resultColumnName;

        pub const expandStar = query_mod.expandStar;

        /// Check a select list (or RETURNING list) against a
        /// scope. Returns result columns, per-item infos for
        /// non-star items, and alias entries.
        pub const checkSelectItems = query_mod.checkSelectItems;

        pub const checkSelectCore = machine_mod.checkSelectCore;

        pub const computePkGrouped = query_mod.computePkGrouped;

        // -- DML checking --------------------------------------------------

        pub const cteScope = dml_mod.cteScope;

        pub const checkReturning = dml_mod.checkReturning;

        /// Resolve a DML target table, rejecting views.
        pub const dmlTarget = dml_mod.dmlTarget;

        pub const resolveTargets = dml_mod.resolveTargets;
        pub const checkDmlTail = dml_mod.checkDmlTail;
        pub const checkInsert = dml_mod.checkInsert;
        pub const dmlCols = dml_mod.dmlCols;

        pub const isIntegerPk = dml_mod.isIntegerPk;

        pub const checkInsertValue = dml_mod.checkInsertValue;

        pub const checkOnConflict = dml_mod.checkOnConflict;
        pub const checkConflictTarget = dml_mod.checkConflictTarget;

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

        pub const checkDeterministic = ddl_mod.checkDeterministic;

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
        pub const virtualTableColumns = ddl_mod.virtualTableColumns;
        pub const collectFkRefs = ddl_mod.collectFkRefs;
        pub const checkGeneratedLoops = ddl_mod.checkGeneratedLoops;
        pub const checkGeneratedWriteLoops = ddl_mod.checkGeneratedWriteLoops;

        pub const checkCreateIndex = ddl_mod.checkCreateIndex;
        pub const normalizePredicateText = ddl_mod.normalizePredicateText;
        pub const encodePredicate = predkey_mod.encodePredicate;
        pub const effectiveExprCollation = ddl_mod.effectiveExprCollation;

        pub const checkCreateTrigger = ddl_mod.checkCreateTrigger;

        pub const checkDrop = ddl_mod.checkDrop;

        /// Validate an ALTER TABLE and return the mutated
        /// table shape (the checker discards it; derivation
        /// keeps it). Returns null when the table is missing
        /// and IF EXISTS applies.
        pub const applyAlter = alter_mod.applyAlter;
        pub const dropColumnBlocked = alter_mod.dropColumnBlocked;

        // -- statement dispatch -------------------------------------------

        pub const tableResultColumns = ddl_mod.tableResultColumns;

        pub const checkStatementKind = ddl_mod.checkStatementKind;
    };
}
