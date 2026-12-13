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
const objects_mod = @import("objects.zig");
const admin_mod = @import("admin.zig");
const utility_mod = @import("utility.zig");
const replication_mod = @import("replication.zig");
const foreign_mod = @import("foreign.zig");
const catalog_mod = @import("catalog.zig");
const functions_mod = @import("functions.zig");
const pg_catalog = @import("pg_catalog.zig");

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

/// True when the string literal text is a valid integer
/// input (PostgreSQL integer input syntax: optional sign,
/// decimal or 0x/0o/0b digits, underscores between digits).
pub fn parsesAsIntegerLiteral(text: []const u8) bool {
    const t = std.mem.trim(u8, text, " \t");
    if (t.len == 0) return false;
    var i: usize = 0;
    if (t[i] == '+' or t[i] == '-') i += 1;
    if (i >= t.len) return false;
    var base: u8 = 10;
    if (t[i] == '0' and i + 1 < t.len) {
        switch (t[i + 1]) {
            'x', 'X' => base = 16,
            'o', 'O' => base = 8,
            'b', 'B' => base = 2,
            else => {},
        }
        if (base != 10) i += 2;
    }
    if (i >= t.len) return false;
    var digits: usize = 0;
    var prev_underscore = true;
    while (i < t.len) : (i += 1) {
        const c = t[i];
        if (c == '_') {
            if (prev_underscore) return false;
            prev_underscore = true;
            continue;
        }
        const ok = switch (base) {
            16 => std.ascii.isHex(c),
            8 => c >= '0' and c <= '7',
            2 => c == '0' or c == '1',
            else => std.ascii.isDigit(c),
        };
        if (!ok) return false;
        digits += 1;
        prev_underscore = false;
    }
    return digits > 0 and !prev_underscore;
}

/// True when the string literal text is a valid float or
/// numeric input, including the inf/nan spellings.
pub fn parsesAsRealLiteral(text: []const u8) bool {
    const t = std.mem.trim(u8, text, " \t");
    if (t.len == 0) return false;
    const words = [_][]const u8{
        "inf", "+inf", "-inf", "infinity", "+infinity", "-infinity", "nan",
    };
    for (words) |w| {
        if (std.ascii.eqlIgnoreCase(t, w)) return true;
    }
    // Underscores between digits are accepted by the
    // numeric input functions.
    var buf: [128]u8 = undefined;
    if (t.len > buf.len) return parsesAsNumber(t);
    var n: usize = 0;
    for (t) |c| {
        if (c == '_') continue;
        buf[n] = c;
        n += 1;
    }
    if (std.fmt.parseFloat(f64, buf[0..n])) |_| return true else |_| {}
    return false;
}

/// True when the text is a recognizable PostgreSQL
/// date/time input. The recognizer is deliberately
/// permissive about formats PostgreSQL accepts (ISO,
/// compact, month names, special values) and rejects
/// plain words and out-of-range calendar fields, which
/// are the prepare-stage failures.
pub fn validDatetimeLiteral(text: []const u8) bool {
    const t = std.mem.trim(u8, text, " \t");
    if (t.len == 0) return false;
    const specials = [_][]const u8{
        "epoch",    "infinity",  "-infinity", "now", "today",
        "tomorrow", "yesterday", "allballs",
    };
    for (specials) |w| {
        if (std.ascii.eqlIgnoreCase(t, w)) return true;
    }
    if (!validDateLiteral(t)) return false;
    // A time-only value: HH:MM[:SS[.fraction]] with an
    // optional zone. Ranges are checked loosely (24:00
    // is valid PostgreSQL time input).
    if (isTimeOnly(t)) return true;
    // Otherwise a date part must lead: digits with a
    // separator, compact digits, or a month name.
    var i: usize = 0;
    var saw_digit = false;
    var saw_month = false;
    const months = [_][]const u8{
        "jan", "feb", "mar", "apr", "may", "jun",
        "jul", "aug", "sep", "oct", "nov", "dec",
    };
    while (i < t.len) : (i += 1) {
        const c = t[i];
        if (std.ascii.isDigit(c)) {
            saw_digit = true;
        } else if (std.ascii.isAlphabetic(c)) {
            // Read one word; it must be a month name, a
            // zone abbreviation, or a BC/AD marker.
            var j = i;
            while (j < t.len and std.ascii.isAlphabetic(t[j])) j += 1;
            const word = t[i..j];
            var known = false;
            for (months) |m| {
                if (word.len >= 3 and std.ascii.eqlIgnoreCase(word[0..3], m)) {
                    known = true;
                    saw_month = true;
                }
            }
            const zones = [_][]const u8{
                "utc", "gmt", "z",    "bc",  "ad",  "am",  "pm",
                "est", "edt", "cst",  "cdt", "mst", "mdt", "pst",
                "pdt", "cet", "cest", "ist", "jst",
            };
            for (zones) |z| {
                if (std.ascii.eqlIgnoreCase(word, z)) known = true;
            }
            if (!known) return false;
            i = j - 1;
        } else if (c == '-' or c == '/' or c == '.' or c == ' ' or
            c == ':' or c == '+' or c == 'T' or c == 't')
        {
            continue;
        } else {
            return false;
        }
    }
    return saw_digit or saw_month;
}

fn isTimeOnly(t: []const u8) bool {
    // HH:MM with optional seconds, fraction, and zone.
    if (t.len < 4) return false;
    var i: usize = 0;
    var fields: usize = 0;
    while (i < t.len and fields < 3) {
        var digits: usize = 0;
        while (i < t.len and std.ascii.isDigit(t[i])) : (i += 1) digits += 1;
        if (digits == 0 or digits > 2) return false;
        fields += 1;
        if (i < t.len and t[i] == ':') {
            i += 1;
            continue;
        }
        break;
    }
    if (fields < 2) return false;
    if (i < t.len and t[i] == '.') {
        i += 1;
        var frac: usize = 0;
        while (i < t.len and std.ascii.isDigit(t[i])) : (i += 1) frac += 1;
        if (frac == 0) return false;
    }
    const rest = std.mem.trim(u8, t[i..], " \t");
    if (rest.len == 0) return true;
    if (rest[0] == '+' or rest[0] == '-') {
        for (rest[1..]) |c| {
            if (!std.ascii.isDigit(c) and c != ':') return false;
        }
        return true;
    }
    for (rest) |c| {
        if (!std.ascii.isAlphabetic(c)) return false;
    }
    return true;
}

/// True when the text is a recognizable PostgreSQL
/// interval input: number/unit pairs, HH:MM:SS forms, or
/// ISO 8601 duration forms. Plain words are rejected.
pub fn validIntervalLiteral(text: []const u8) bool {
    const t = std.mem.trim(u8, text, " \t");
    if (t.len == 0) return false;
    if (t[0] == 'P' or t[0] == 'p') {
        // ISO 8601 duration: P... with digits and unit
        // letters; a bare P is invalid.
        if (t.len < 2) return false;
        for (t[1..]) |c| {
            if (!std.ascii.isDigit(c) and !std.ascii.isAlphabetic(c) and
                c != '.' and c != '-' and c != '+') return false;
        }
        return true;
    }
    var i: usize = 0;
    var saw_number = false;
    const units = [_][]const u8{
        "year",    "years",  "yr",          "yrs",          "y",         "month",       "months",
        "mon",     "mons",   "week",        "weeks",        "w",         "day",         "days",
        "d",       "hour",   "hours",       "hr",           "hrs",       "h",           "minute",
        "minutes", "min",    "mins",        "m",            "second",    "seconds",     "sec",
        "secs",    "s",      "millisecond", "milliseconds", "ms",        "microsecond", "microseconds",
        "us",      "decade", "decades",     "century",      "centuries", "millennium",  "millennia",
        "ago",
    };
    while (i < t.len) {
        const c = t[i];
        if (std.ascii.isDigit(c) or c == '.' or c == '+' or c == '-' or c == ':') {
            if (std.ascii.isDigit(c)) saw_number = true;
            i += 1;
        } else if (std.ascii.isAlphabetic(c)) {
            var j = i;
            while (j < t.len and std.ascii.isAlphabetic(t[j])) j += 1;
            const word = t[i..j];
            var known = false;
            for (units) |u| {
                if (std.ascii.eqlIgnoreCase(word, u)) known = true;
            }
            if (!known) return false;
            i = j;
        } else if (c == ' ' or c == '\t') {
            i += 1;
        } else {
            return false;
        }
    }
    return saw_number;
}

/// True when the text is valid JSON (balanced structure
/// with JSON tokens; a lightweight recognizer, not a
/// full parser).
pub fn validJsonLiteral(text: []const u8) bool {
    const t = std.mem.trim(u8, text, " \t\n\r");
    if (t.len == 0) return false;
    var depth: i32 = 0;
    var i: usize = 0;
    var in_string = false;
    while (i < t.len) : (i += 1) {
        const c = t[i];
        if (in_string) {
            if (c == '\\') {
                i += 1;
            } else if (c == '"') {
                in_string = false;
            }
            continue;
        }
        switch (c) {
            '"' => in_string = true,
            '{', '[' => depth += 1,
            '}', ']' => {
                depth -= 1;
                if (depth < 0) return false;
            },
            else => {},
        }
    }
    if (in_string or depth != 0) return false;
    const first = t[0];
    if (first == '{' or first == '[' or first == '"') return true;
    if (std.ascii.isDigit(first) or first == '-') return parsesAsRealLiteral(t);
    return std.mem.eql(u8, t, "true") or std.mem.eql(u8, t, "false") or
        std.mem.eql(u8, t, "null");
}

/// True when the text is a valid UUID input.
pub fn validUuidLiteral(text: []const u8) bool {
    var t = std.mem.trim(u8, text, " \t");
    if (t.len >= 2 and t[0] == '{' and t[t.len - 1] == '}') {
        t = t[1 .. t.len - 1];
    }
    var hex: usize = 0;
    for (t) |c| {
        if (std.ascii.isHex(c)) {
            hex += 1;
        } else if (c != '-') {
            return false;
        }
    }
    return hex == 32;
}

/// True when the text is a valid bytea input. The escape
/// format accepts most text; the hex format must be
/// well-formed hex.
pub fn validByteaLiteral(text: []const u8) bool {
    const t = std.mem.trim(u8, text, " \t");
    if (std.mem.startsWith(u8, t, "\\x")) {
        const hex = t[2..];
        if (hex.len % 2 != 0) return false;
        for (hex) |c| {
            if (!std.ascii.isHex(c)) return false;
        }
    }
    return true;
}

/// True when the text is a valid array input for the
/// element class: brace form with elements valid for the
/// element class (quoted elements unquote first).
pub fn validArrayLiteral(text: []const u8, element: TypeClass) bool {
    const t = std.mem.trim(u8, text, " \t");
    if (t.len < 2 or t[0] != '{' or t[t.len - 1] != '}') return false;
    const inner = std.mem.trim(u8, t[1 .. t.len - 1], " \t");
    if (inner.len == 0) return true;
    var depth: i32 = 0;
    var in_quote = false;
    var start: usize = 0;
    var i: usize = 0;
    while (i <= inner.len) : (i += 1) {
        if (i == inner.len or (inner[i] == ',' and depth == 0 and !in_quote)) {
            var elem = std.mem.trim(u8, inner[start..i], " \t");
            start = i + 1;
            if (elem.len >= 2 and elem[0] == '"' and elem[elem.len - 1] == '"') {
                elem = elem[1 .. elem.len - 1];
            } else if (std.ascii.eqlIgnoreCase(elem, "null")) {
                continue;
            } else if (elem.len > 0 and elem[0] == '{') {
                if (!validArrayLiteral(elem, element)) return false;
                continue;
            }
            if (!literalValidForClass(element, elem, .any)) return false;
            continue;
        }
        const c = inner[i];
        if (in_quote) {
            if (c == '\\') i += 1;
            if (c == '"') in_quote = false;
        } else if (c == '"') {
            in_quote = true;
        } else if (c == '{') {
            depth += 1;
        } else if (c == '}') {
            depth -= 1;
        }
    }
    return true;
}

/// True when a string literal is valid input for the
/// class. Text, any, and other accept every literal;
/// the typed classes validate their input syntax,
/// mirroring PostgreSQL prepare-stage coercion of
/// unknown literals.
pub fn literalValidForClass(class: TypeClass, text: []const u8, element: TypeClass) bool {
    return switch (class) {
        .text, .any, .other => true,
        .integer => parsesAsIntegerLiteral(text),
        .real, .numeric, .money => parsesAsRealLiteral(text),
        .boolean => parsesAsBool(text),
        .datetime => validDatetimeLiteral(text),
        .interval => validIntervalLiteral(text),
        .json => validJsonLiteral(text),
        .uuid => validUuidLiteral(text),
        .blob => validByteaLiteral(text),
        .array => validArrayLiteral(text, element),
    };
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
    if (dialect.comparison_typing == .affinity) {
        // Affinity dialects coerce freely at runtime.
        const a_texty = a == .text or a == .datetime;
        const b_texty = b == .text or b == .datetime;
        if (a_texty or b_texty) return .text;
        if (a == .boolean or b == .boolean) return .integer;
        return .any;
    }
    // Strict typing: no implicit join across families.
    // A string literal adapts to the other side; callers
    // with literal information handle that case.
    return null;
}

pub fn numericJoin(a: TypeClass, b: TypeClass) TypeClass {
    // Real dominates: PostgreSQL resolves a
    // numeric/real pair to double precision, the
    // preferred type of the numeric category, in
    // operators, CASE, and set operations alike.
    if (a == .real or b == .real) return .real;
    if (a == .numeric or b == .numeric) return .numeric;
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
    generated_kind: model.GeneratedKind = .none,
    updatable: bool = true,
    declared: []const u8 = "",
    element_class: TypeClass = .any,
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
    /// User type or domain identity, as on
    /// `model.Column`; empty for a catalog type.
    type_key: []const u8 = "",
    type_schema_key: []const u8 = "",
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
    /// True for the RETURNING old and new row
    /// images: visible to qualified references
    /// and qualified stars, invisible to
    /// unqualified resolution and plain star
    /// expansion, as in PostgreSQL.
    qualified_only: bool = false,
    /// Span of the name that introduced the binding
    /// (alias or table name), for duplicate-binding
    /// diagnostics.
    name_span: Span = .{ .start = 0, .len = 0 },
    /// Match key of the relation's schema when the
    /// binding is a modeled relation; empty for the
    /// main schema and for non-relation bindings.
    schema_key: []const u8 = "",
    /// True when the binding is a modeled relation
    /// (table, view, materialized view, sequence),
    /// so a schema-qualified whole-row reference
    /// can match its schema.
    is_relation: bool = false,
};

/// A CTE visible to table references. CTEs live apart from
/// FROM bindings: a bare column reference must not resolve
/// against a CTE that was never named in FROM.
pub const CteBinding = struct {
    key: []const u8,
    display: []const u8,
    cols: []const ColInfo,
    /// A data-modifying CTE without RETURNING: naming
    /// it in FROM is an error, leaving it unreferenced
    /// is not (PostgreSQL).
    no_returning: bool = false,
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
    element_class: TypeClass = .any,
    declared: []const u8 = "",
    type_key: []const u8 = "",
    type_schema_key: []const u8 = "",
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
    /// Element class when `class` is array.
    element_class: TypeClass = .any,
    /// Declared type text when known (column or cast),
    /// for datetime subtype rules.
    declared: []const u8 = "",
    /// User type or domain identity when known
    /// (column, cast, or user-function result);
    /// empty for a catalog type.
    type_key: []const u8 = "",
    type_schema_key: []const u8 = "",
    /// The fields of an anonymous record value
    /// (a ROW constructor), for (expr).*
    /// expansion. Empty for other values; a
    /// composite-typed value expands through its
    /// type instead.
    record_fields: []const ResultColumn = &.{},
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
        self.type_key = "";
        self.type_schema_key = "";
        self.record_fields = &.{};
    }

    /// Reclassify a computed value. Collation
    /// derivation is structural in SQLite and walks
    /// through operators, so the collation survives
    /// reclassification.
    pub fn reclassify(self: *ExprInfo, class: TypeClass) void {
        self.class = class;
        // A computed value of a concrete class is no
        // longer an untyped parameter: $1::int is an
        // integer in every context, so boolean and
        // assignment checks must see it.
        if (class != .any) self.is_param = false;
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
    /// Set-returning functions are rejected in this
    /// context (PostgreSQL WHERE and kin). Default
    /// true preserves SQLite, which has no such rule
    /// in the checker.
    allow_set_returning: bool = true,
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
    /// A window function appears in the select list.
    has_window: bool = false,
    /// Structural keys of DISTINCT ON expressions, for
    /// the PostgreSQL ordering rule.
    distinct_on_keys: []const []const u8 = &.{},
    /// Structural keys of select-item expressions, in
    /// result order where known (ordinal ORDER BY
    /// matching for DISTINCT ON).
    item_keys: []const []const u8 = &.{},
    /// Columns of outer query levels this query
    /// references (correlation), for grouping
    /// validation at the outer level: a subquery in
    /// a grouped select list may only use grouped
    /// outer columns.
    outer_refs: []const Resolved = &.{},
};

/// Correlation collector for one query level with
/// an outer scope: resolved references to bindings
/// that existed before the level started.
pub const OuterCollector = struct {
    binding_ids: []const u32,
    refs: SmallVector(Resolved, 8) = .{},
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
        if (parts.len > 1 and ctx.dialect.qualified_star_single_name) {
            // A schema-qualified whole-row reference
            // resolves only against a relation of
            // that schema bound under its own name.
            const schema_key = try ctx.nameKey(parts[parts.len - 2]);
            const want = if (std.mem.eql(u8, schema_key, ctx.dialect.main_schema)) "" else schema_key;
            if (parts.len > 2 or !binding.is_relation or
                !std.mem.eql(u8, binding.schema_key, want))
            {
                const display = try ctx.qualifiedText(qn);
                try ctx.failRes(span, qn.span, .unknown_table, display, .table, .unresolved, "", "", "invalid reference to FROM-clause entry for table: {s}", .{display});
                return;
            }
        }
        try ctx.recordResolution(qn.span, .table, .resolved, binding.display, "", binding.id);
        try ctx.expandStar(&self.result, &self.col_refs, &self.col_info, scope, binding, span);
    }

    /// Expand a (expr).* select item: the fields
    /// of an anonymous record, or the attributes
    /// of a composite-typed value. A scalar value
    /// rejects, as in PostgreSQL; an undecidable
    /// value reports unchecked.
    pub fn addExpand(self: *ItemsState, ctx: anytype, aliased: ast.SelectItem.AliasedExpr, info: ExprInfo) CheckError!void {
        if (info.has_agg) self.has_agg = true;
        if (info.record_fields.len > 0) {
            for (info.record_fields) |field| {
                try self.result.append(ctx.alloc, field);
                try self.col_info.append(ctx.alloc, null);
                try self.col_refs.append(ctx.alloc, null);
            }
            return;
        }
        if (info.type_key.len > 0) {
            if (ctx.compositeAttrs(info.type_key, info.type_schema_key)) |attrs| {
                for (attrs) |attr| {
                    if (attr.hidden) continue;
                    try self.result.append(ctx.alloc, .{
                        .name = attr.name,
                        .class = attr.class,
                        .nullable = true,
                        .element_class = attr.element_class,
                        .type_key = attr.type_key,
                        .type_schema_key = attr.type_schema_key,
                    });
                    try self.col_info.append(ctx.alloc, null);
                    try self.col_refs.append(ctx.alloc, null);
                }
                return;
            }
        }
        if (info.class == .any or info.class == .other or info.is_param) {
            try ctx.noteUnchecked(aliased.expr.span, "row expansion");
            return;
        }
        try ctx.fail(aliased.expr.span, .type_mismatch, "", "type {s} is not composite", .{className(info.class)});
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
            .element_class = info.element_class,
            .declared = info.declared,
            .type_key = info.type_key,
            .type_schema_key = info.type_schema_key,
            .string_literal = if (info.literal) |lit| if (lit.is_string) lit.text else null else null,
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
        .element_class = c.element_class,
        .declared = c.declared,
        .type_key = c.type_key,
        .type_schema_key = c.type_schema_key,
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
        functions: []const model.UserFunction = &.{},
        sequences: []const model.Sequence = &.{},
        types: []const model.UserType = &.{},
        schemas: []const model.UserSchema = &.{},
        extensions: []const model.Extension = &.{},
        opclasses: []const model.OperatorClass = &.{},
        roles: []const model.Role = &.{},
        policies: []const model.Policy = &.{},
        rules: []const model.Rule = &.{},
        casts: []const model.Cast = &.{},
        operators: []const model.Operator = &.{},
        aggregates: []const model.Aggregate = &.{},
        prepared: []const model.Prepared = &.{},
        cursors: []const model.Cursor = &.{},
        publications: []const model.Publication = &.{},
        subscriptions: []const model.Subscription = &.{},
        foreign_data_wrappers: []const model.ForeignDataWrapper = &.{},
        foreign_servers: []const model.ForeignServer = &.{},
        user_mappings: []const model.UserMapping = &.{},
        access_methods: []const model.AccessMethod = &.{},
        languages: []const model.Language = &.{},
        tablespaces: []const model.Tablespace = &.{},
        collations: []const model.Collation = &.{},
        conversions: []const model.Conversion = &.{},
        databases: []const model.Database = &.{},
        event_triggers: []const model.EventTrigger = &.{},
        statistics: []const model.Statistics = &.{},
        text_search: []const model.TextSearchObject = &.{},
        transforms: []const model.Transform = &.{},
        /// OVERRIDING SYSTEM VALUE is in force for
        /// the INSERT or MERGE action being checked:
        /// identity-always columns accept explicit
        /// values.
        overriding_system: bool = false,
        /// The RETURNING list of a MERGE is being
        /// checked: MERGE_ACTION() is admitted
        /// there, including in subqueries, and
        /// nowhere else.
        merge_returning: bool = false,
        /// The relation a CREATE RULE applies to,
        /// while its actions are checked: OLD and
        /// NEW bind to its columns.
        rule_table: ?*const model.Table = null,
        /// Collation spans already validated, so a
        /// collation propagated through nested
        /// comparisons reports once.
        validated_collations: SmallVector(Span, 4) = .{},
        /// Named window definitions of the SELECT core
        /// currently being checked.
        window_defs: []const WindowDefEntry = &.{},
        /// When set, resolved column references append
        /// Column identities (view-body
        /// dependency collection).
        ref_collector: ?*SmallVector(model.Identity, 8) = null,
        /// When set, resolved user-function calls
        /// append `schema.key` identities (view-body
        /// dependency collection).
        function_ref_collector: ?*SmallVector([]const u8, 4) = null,
        /// Stack of correlation collectors, one per
        /// query level checked with an outer scope.
        outer_collectors: SmallVector(OuterCollector, 4) = .{},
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
        /// Highest $n parameter index seen and the set
        /// of indexes seen (bit n-1), for PostgreSQL
        /// parameter-gap validation.
        param_max: u32 = 0,
        param_seen: u256 = 0,
        param_span: Span = .{ .start = 0, .len = 0 },
        /// Schema unqualified object creation and
        /// resolution target first, inside
        /// `CREATE SCHEMA` embedded elements.
        /// Empty means the main schema.
        default_schema_key: []const u8 = "",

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
            objs: model.Objects,
            interner: *const InternerT,
            source: []const u8,
            options: Options,
        ) Self {
            return .{
                .alloc = alloc,
                .dialect = dialect,
                .tables = objs.tables,
                .indexes = objs.indexes,
                .triggers = objs.triggers,
                .functions = objs.functions,
                .sequences = objs.sequences,
                .types = objs.types,
                .schemas = objs.schemas,
                .extensions = objs.extensions,
                .opclasses = objs.opclasses,
                .roles = objs.roles,
                .policies = objs.policies,
                .rules = objs.rules,
                .casts = objs.casts,
                .operators = objs.operators,
                .aggregates = objs.aggregates,
                .prepared = objs.prepared,
                .cursors = objs.cursors,
                .publications = objs.publications,
                .subscriptions = objs.subscriptions,
                .foreign_data_wrappers = objs.foreign_data_wrappers,
                .foreign_servers = objs.foreign_servers,
                .user_mappings = objs.user_mappings,
                .access_methods = objs.access_methods,
                .languages = objs.languages,
                .tablespaces = objs.tablespaces,
                .collations = objs.collations,
                .conversions = objs.conversions,
                .databases = objs.databases,
                .event_triggers = objs.event_triggers,
                .statistics = objs.statistics,
                .text_search = objs.text_search,
                .transforms = objs.transforms,
                .interner = interner,
                .source = source,
                .options = options,
            };
        }

        /// True when `key` names a modeled schema:
        /// a dialect schema (`public`, `pg_temp`)
        /// or a user schema in the model.
        pub fn knownSchema(self: *const Self, key: []const u8) bool {
            if (self.dialect.isKnownSchema(key)) return true;
            for (self.schemas) |s| {
                if (std.mem.eql(u8, s.key, key)) return true;
            }
            return false;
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
            return c == '"' or c == '`' or c == '[' or c == '\'';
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

        /// What a type name resolves to.
        pub const TypeInfo = struct {
            class: TypeClass = .any,
            element_class: TypeClass = .any,
            /// Declared-type text (words joined, lowercased).
            declared: []const u8 = "",
            /// False when the name did not resolve (a
            /// diagnostic was already emitted).
            known: bool = true,
            /// User type or domain identity, when the
            /// name resolves to one.
            type_key: []const u8 = "",
            type_schema_key: []const u8 = "",
            /// Canonical type identity for signature
            /// matching (see model.FunctionParam).
            type_id: []const u8 = "",
            /// A domain declared NOT NULL.
            not_null: bool = false,
            /// A domain with a DEFAULT expression.
            has_default: bool = false,
            /// The name resolves to a shell type.
            shell: bool = false,
            /// The name resolves to a pseudo-type.
            pseudo: bool = false,
            /// Physical storage properties of the
            /// resolved type, for a base-type LIKE
            /// option.
            internal_length: i16 = -1,
            passed_by_value: bool = false,
            alignment: u8 = 'i',
            storage: u8 = 'p',
            collatable: bool = false,
        };

        pub fn typeNameClass(self: *Self, ty: ast.TypeName) CheckError!TypeClass {
            return (try self.typeNameInfo(ty, .column)).class;
        }

        /// Resolve a type name. `purpose` distinguishes
        /// column types (pseudo-types and shell types
        /// rejected) from cast targets (shell types
        /// rejected), function signatures (shell types
        /// admitted; the caller applies the language
        /// restriction), and base-type LIKE and ELEMENT
        /// options (shell types rejected, pseudo-types
        /// reported to the caller).
        pub fn typeNameInfo(self: *Self, ty: ast.TypeName, purpose: enum { column, cast, function_signature, base_option }) CheckError!TypeInfo {
            // An empty type name is the SQLite CAST
            // form CAST(x AS); it carries no type
            // information. Guard before any indexing
            // into ty.names.
            if (ty.names.len == 0) {
                try self.recordResolution(ty.span, .type_name, .unchecked, "", "", 0);
                return .{ .class = .any, .known = false };
            }
            if (ty.anchored and ty.names.len < 2) {
                try self.recordResolution(ty.span, .type_name, .unchecked, "", "", 0);
                return .{ .class = .any, .known = false };
            }
            if (ty.anchored) {
                // [schema.]table.column%TYPE resolves
                // to the referenced column type; an
                // unknown relation or column rejects,
                // as in PostgreSQL.
                const parts = ty.names.constItems();
                const table_name = parts[parts.len - 2];
                const column_name = parts[parts.len - 1];
                const table = if (parts.len == 3)
                    self.findTableInSchema(try self.nameKey(table_name), try self.nameKey(parts[0]))
                else
                    self.findTable(try self.nameKey(table_name));
                const tbl = table orelse {
                    try self.fail(ty.span, .unknown_table, self.nameText(table_name), "relation does not exist: {s}", .{self.nameText(table_name)});
                    try self.recordResolution(ty.span, .type_name, .unresolved, "", "", 0);
                    return .{ .class = .any, .known = false };
                };
                const column_key = try self.nameKey(column_name);
                for (tbl.columns) |column| {
                    if (!std.mem.eql(u8, column.key, column_key)) continue;
                    try self.recordResolution(ty.span, .type_name, .resolved, column.declared, "", 0);
                    var type_id = try self.canonicalTypeId(column.declared);
                    if (column.class == .array) {
                        type_id = try std.fmt.allocPrint(self.alloc, "{s}[]", .{type_id});
                    }
                    return .{
                        .class = column.class,
                        .element_class = column.element_class,
                        .declared = column.declared,
                        .type_key = column.type_key,
                        .type_schema_key = column.type_schema_key,
                        .type_id = type_id,
                    };
                }
                try self.fail(ty.span, .unknown_column, self.nameText(column_name), "column does not exist: {s}", .{self.nameText(column_name)});
                try self.recordResolution(ty.span, .type_name, .unresolved, "", "", 0);
                return .{ .class = .any, .known = false };
            }
            const text = try self.typeNameText(ty);
            if (self.dialect.type_catalog == .affinity) {
                if (ty.array_dims.len > 0) {
                    try self.noteUnchecked(ty.span, "array type");
                    try self.recordResolution(ty.span, .type_name, .unchecked, "", "", 0);
                    return .{ .class = .any, .declared = text };
                }
                const class = self.dialect.class_of_declared(text) orelse .numeric;
                try self.recordResolution(ty.span, .type_name, .resolved, text, "", 0);
                return .{ .class = class, .declared = text };
            }
            // PostgreSQL catalog resolution. A multiword
            // spelling (double precision, timestamp with
            // time zone) matches as a whole first; then a
            // schema qualifier is split off.
            var base_text = text;
            var qualifier: ?[]const u8 = null;
            if (std.mem.startsWith(u8, text, "interval ")) {
                // Interval field restrictions: interval
                // year, interval year to month, and kin.
                const fields = text["interval ".len..];
                const known = [_][]const u8{
                    "year",             "month",       "day",           "hour",          "minute",         "second",
                    "year to month",    "day to hour", "day to minute", "day to second", "hour to minute", "hour to second",
                    "minute to second",
                };
                var field_ok = false;
                for (known) |k| {
                    if (std.mem.eql(u8, fields, k)) field_ok = true;
                }
                if (field_ok) base_text = "interval";
            }
            if (!std.mem.eql(u8, base_text, "interval") and
                self.dialect.class_of_declared(text) == null and
                pg_catalog.lookupType(text) == null and ty.names.len > 1)
            {
                const first = try self.nameKey(ty.names.constItems()[0]);
                // Rebuild the remainder text.
                var rest: SmallVector(u8, 32) = .{};
                for (ty.names.constItems()[1..], 0..) |n, i| {
                    if (i > 0) try rest.append(self.alloc, ' ');
                    for (self.nameText(n)) |c| try rest.append(self.alloc, std.ascii.toLower(c));
                }
                qualifier = first;
                base_text = try self.finish(u8, 32, &rest);
            }
            // User types and domains resolve before
            // the catalog for a single-word name (the
            // search path puts the main schema first)
            // and in their schema when qualified. A
            // table name is its row type.
            const last_name = ty.names.constItems()[ty.names.len - 1];
            const last_key = try self.nameKey(last_name);
            const single_word = ty.names.len == 1 and
                std.mem.indexOfScalar(u8, base_text, ' ') == null;
            var user_type: ?*const model.UserType = null;
            var row_table: ?*const Table = null;
            if (qualifier) |q| {
                if (self.knownSchema(q)) {
                    const schema_key = self.relationSchemaKey(q);
                    user_type = self.findTypeIn(last_key, schema_key, false);
                    if (user_type == null and ty.names.len == 2) {
                        row_table = self.findTableInSchema(last_key, q);
                    }
                    if (user_type == null and row_table == null and ty.names.len == 2) {
                        try self.fail(ty.span, .unknown_type, base_text, "type does not exist: {s}", .{base_text});
                        try self.recordResolution(ty.span, .type_name, .unresolved, "", "", 0);
                        return .{ .class = .any, .declared = base_text, .known = false };
                    }
                } else if (!self.dialect.isCatalogSchema(q)) {
                    try self.fail(ty.span, .unknown_schema, q, "schema does not exist: {s}", .{q});
                    try self.recordResolution(ty.span, .type_name, .unresolved, "", "", 0);
                    return .{ .class = .any, .declared = base_text, .known = false };
                }
            } else if (single_word) {
                user_type = self.findTypeIn(last_key, "", true);
                if (user_type == null) {
                    row_table = self.findTable(last_key);
                }
            }
            if (user_type) |ut| {
                if (ut.kind == .shell and purpose != .function_signature) {
                    try self.fail(ty.span, .unknown_type, base_text, "type is only a shell: {s}", .{base_text});
                    try self.recordResolution(ty.span, .type_name, .unresolved, "", "", 0);
                    return .{ .class = .any, .declared = base_text, .known = false, .shell = true };
                }
                if (ty.params.len > 0 and !ut.type_params) {
                    try self.fail(ty.span, .invalid_literal, base_text, "type {s} takes no type parameters", .{base_text});
                }
                if (ty.params.len > 1 and ut.type_params) {
                    try self.fail(ty.span, .invalid_literal, base_text, "invalid type modifier for type {s}", .{base_text});
                }
                try self.recordResolution(ty.span, .type_name, .resolved, ut.name, "", 0);
                const type_id = try std.fmt.allocPrint(self.alloc, "{s}.{s}", .{ ut.schema_key, ut.key });
                if (ty.array_dims.len > 0) {
                    var id = type_id;
                    for (ty.array_dims.constItems()) |_| {
                        id = try std.fmt.allocPrint(self.alloc, "{s}[]", .{id});
                    }
                    return .{
                        .class = .array,
                        .element_class = ut.class,
                        .declared = base_text,
                        .type_key = ut.key,
                        .type_schema_key = ut.schema_key,
                        .type_id = id,
                        .not_null = ut.not_null,
                        .has_default = ut.has_default,
                        .shell = ut.kind == .shell,
                        .alignment = 'i',
                        .storage = 'x',
                    };
                }
                return .{
                    .class = ut.class,
                    .element_class = ut.element_class,
                    .declared = base_text,
                    .type_key = ut.key,
                    .type_schema_key = ut.schema_key,
                    .type_id = type_id,
                    .not_null = ut.not_null,
                    .has_default = ut.has_default,
                    .shell = ut.kind == .shell,
                    .internal_length = ut.internal_length,
                    .passed_by_value = ut.passed_by_value,
                    .alignment = ut.alignment,
                    .storage = ut.storage,
                    .collatable = ut.collatable,
                };
            }
            if (row_table) |table| {
                if (ty.params.len > 0) {
                    try self.fail(ty.span, .invalid_literal, base_text, "type {s} takes no type parameters", .{base_text});
                }
                try self.recordResolution(ty.span, .type_name, .resolved, table.name, "", 0);
                const type_id = try std.fmt.allocPrint(self.alloc, "{s}.{s}", .{ table.schema_key, table.key });
                if (ty.array_dims.len > 0) {
                    var id = type_id;
                    for (ty.array_dims.constItems()) |_| {
                        id = try std.fmt.allocPrint(self.alloc, "{s}[]", .{id});
                    }
                    return .{
                        .class = .array,
                        .element_class = .other,
                        .declared = base_text,
                        .type_key = table.key,
                        .type_schema_key = table.schema_key,
                        .type_id = id,
                        .alignment = 'i',
                        .storage = 'x',
                    };
                }
                return .{
                    .class = .other,
                    .declared = base_text,
                    .type_key = table.key,
                    .type_schema_key = table.schema_key,
                    .type_id = type_id,
                    .alignment = 'd',
                    .storage = 'x',
                };
            }
            var class: ?TypeClass = self.dialect.class_of_declared(base_text);
            var pseudo = false;
            if (class == null) {
                if (pg_catalog.lookupType(base_text)) |t| {
                    class = t.class;
                    pseudo = t.pseudo;
                }
            }
            if (class == null) {
                if (self.dialect.unknown_type_reject) {
                    try self.fail(ty.span, .unknown_type, base_text, "unknown type: {s}", .{base_text});
                    try self.recordResolution(ty.span, .type_name, .unresolved, "", "", 0);
                    return .{ .class = .any, .declared = base_text, .known = false };
                }
                class = .numeric;
            }
            if (pseudo and purpose == .column) {
                try self.fail(ty.span, .unknown_type, base_text, "type {s} is a pseudo-type and cannot be a column type", .{base_text});
                try self.recordResolution(ty.span, .type_name, .unresolved, "", "", 0);
                return .{ .class = .any, .declared = base_text, .known = false };
            }
            try self.validateTypeParams(ty, base_text);
            if (class.? == .other and purpose != .base_option) {
                try self.noteUnchecked(ty.span, "unmodeled type");
            }
            try self.recordResolution(ty.span, .type_name, .resolved, base_text, "", 0);
            var type_id = try self.canonicalTypeId(base_text);
            const catalog_type = pg_catalog.lookupType(type_id);
            if (ty.array_dims.len > 0) {
                for (ty.array_dims.constItems()) |_| {
                    type_id = try std.fmt.allocPrint(self.alloc, "{s}[]", .{type_id});
                }
                return .{
                    .class = .array,
                    .element_class = class.?,
                    .declared = base_text,
                    .type_id = type_id,
                    .pseudo = pseudo,
                    .alignment = 'i',
                    .storage = 'x',
                };
            }
            return .{
                .class = class.?,
                .declared = base_text,
                .type_id = type_id,
                .pseudo = pseudo,
                .internal_length = if (catalog_type) |t| t.internal_length else -1,
                .passed_by_value = if (catalog_type) |t| t.passed_by_value else false,
                .alignment = if (catalog_type) |t| t.alignment else 'i',
                .storage = if (catalog_type) |t| t.storage else 'p',
                .collatable = class.? == .text,
            };
        }

        /// PostgreSQL type-parameter bounds: lengths at
        /// least 1, numeric precision 1..1000, float
        /// precision 1..53, datetime precision at least 0
        /// (values above 6 round to 6), and
        /// no parameters on types that take none.
        fn validateTypeParams(self: *Self, ty: ast.TypeName, base: []const u8) CheckError!void {
            if (ty.params.len == 0) return;
            const params = ty.params.constItems();
            const length_types = [_][]const u8{ "varchar", "character varying", "char", "character", "bpchar", "bit", "varbit", "bit varying" };
            for (length_types) |n| {
                if (std.mem.eql(u8, base, n)) {
                    const max_len: i64 = if (std.mem.eql(u8, base, "bit") or
                        std.mem.eql(u8, base, "varbit") or
                        std.mem.eql(u8, base, "bit varying")) 83886080 else 10485760;
                    if (params.len != 1 or params[0] < 1 or params[0] > max_len) {
                        try self.fail(ty.span, .invalid_literal, base, "length for type {s} must be between 1 and {d}", .{ base, max_len });
                    }
                    return;
                }
            }
            if (std.mem.eql(u8, base, "numeric") or std.mem.eql(u8, base, "decimal")) {
                if (params.len > 2 or params[0] < 1 or params[0] > 1000 or
                    (params.len == 2 and (params[1] < -1000 or params[1] > 1000)))
                {
                    try self.fail(ty.span, .invalid_literal, base, "numeric precision must be between 1 and 1000", .{});
                }
                return;
            }
            if (std.mem.eql(u8, base, "float")) {
                if (params.len != 1 or params[0] < 1 or params[0] > 53) {
                    try self.fail(ty.span, .invalid_literal, base, "precision for type float must be between 1 and 53", .{});
                }
                return;
            }
            const precision_types = [_][]const u8{
                "time",      "time with time zone",      "time without time zone",      "timetz",
                "timestamp", "timestamp with time zone", "timestamp without time zone", "timestamptz",
                "interval",
            };
            for (precision_types) |n| {
                if (std.mem.eql(u8, base, n)) {
                    // PostgreSQL accepts a precision
                    // above 6 and rounds it to 6.
                    if (params.len != 1 or params[0] < 0) {
                        try self.fail(ty.span, .invalid_literal, base, "precision for type {s} must be at least 0", .{base});
                    }
                    return;
                }
            }
            try self.fail(ty.span, .invalid_literal, base, "type {s} takes no type parameters", .{base});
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
        pub const findTableInSchema = resolve_mod.findTableInSchema;
        pub const relationSchemaKey = resolve_mod.relationSchemaKey;
        pub const findIndexInSchema = resolve_mod.findIndexInSchema;
        pub const sequenceTable = resolve_mod.sequenceTable;
        pub const compositeTable = resolve_mod.compositeTable;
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
        pub const systemCol = resolve_mod.systemCol;
        pub const findAlias = resolve_mod.findAlias;
        pub const resolveColumn = resolve_mod.resolveColumn;

        // -- type compatibility (compat.zig) ---------------------------

        pub const checkDateLiteral = compat_mod.checkDateLiteral;
        pub const compareCompat = compat_mod.compareCompat;
        pub const checkComparison = compat_mod.checkComparison;
        pub const validateCollationUse = compat_mod.validateCollationUse;
        pub const validateCollationImmediate = compat_mod.validateCollationImmediate;
        pub const assignCompat = compat_mod.assignCompat;
        pub const assignCompatElem = compat_mod.assignCompatElem;
        pub const checkJoinPair = compat_mod.checkJoinPair;
        pub const argCompat = compat_mod.argCompat;
        pub const castCompat = compat_mod.castCompat;
        pub const castCompatDeclared = compat_mod.castCompatDeclared;
        pub const autoCastCompat = compat_mod.autoCastCompat;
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
        pub const resolveOperator = expr_mod.resolveOperator;
        pub const combineDatetimeArithmetic = expr_mod.combineDatetimeArithmetic;
        pub const checkJsonOperand = expr_mod.checkJsonOperand;
        pub const checkTextOperand = expr_mod.checkTextOperand;
        pub const fnReturnClass = builtins_mod.fnReturnClass;
        pub const fnNullable = builtins_mod.fnNullable;
        pub const matchPgFunction = builtins_mod.matchPgFunction;
        pub const pgFunctionKinds = builtins_mod.pgFunctionKinds;

        pub const checkQuery = machine_mod.checkQuery;

        pub const registerCte = machine_mod.registerCte;

        pub const registerCteCols = query_mod.registerCteCols;
        pub const validateOrderUsing = query_mod.validateOrderUsing;
        pub const validateLocking = query_mod.validateLocking;
        pub const validateTableSample = query_mod.validateTableSample;
        pub const searchCycleCols = query_mod.searchCycleCols;
        pub const validateSearchCycleShape = query_mod.validateSearchCycleShape;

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
        pub const bindRowsFrom = tables_mod.bindRowsFrom;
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
        pub const resolveInsertTargets = dml_mod.resolveInsertTargets;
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
        pub const resolveAssignmentTargets = dml_mod.resolveAssignmentTargets;
        pub const checkAssignmentDuplicates = dml_mod.checkAssignmentDuplicates;

        pub const checkUpdate = dml_mod.checkUpdate;

        pub const checkDelete = dml_mod.checkDelete;
        pub const checkMerge = dml_mod.checkMerge;
        pub const checkSet = admin_mod.checkSet;
        pub const checkShow = admin_mod.checkShow;
        pub const checkReset = admin_mod.checkReset;
        pub const checkTruncate = admin_mod.checkTruncate;
        pub const checkPrepare = admin_mod.checkPrepare;
        pub const checkExecute = admin_mod.checkExecute;
        pub const checkDeallocate = admin_mod.checkDeallocate;
        pub const checkSettingName = admin_mod.checkSettingName;
        pub const checkSettingChange = admin_mod.checkSettingChange;
        pub const checkGrant = admin_mod.checkGrant;
        pub const checkUtility = utility_mod.checkUtility;
        pub const checkDeclareCursor = utility_mod.checkDeclareCursor;
        pub const checkCursorExists = utility_mod.checkCursorExists;
        pub const findCursor = utility_mod.findCursor;
        pub const checkVacuumPg = utility_mod.checkVacuumPg;
        pub const checkAnalyzePg = utility_mod.checkAnalyzePg;
        pub const checkComment = admin_mod.checkComment;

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
        pub const validateIndexOptions = ddl_mod.validateIndexOptions;

        /// Derive the table shape of a CREATE TABLE. Returns
        /// null when the statement is skipped (existing table
        /// with IF NOT EXISTS) or rejected as a duplicate.
        pub const deriveCreateTable = ddl_mod.deriveCreateTable;
        pub const deriveCreateTableForm = ddl_mod.deriveCreateTableForm;

        pub const columnFromDefPass1 = ddl_mod.columnFromDefPass1;

        pub const validateColumnDefExprs = ddl_mod.validateColumnDefExprs;

        pub const deriveCreateView = ddl_mod.deriveCreateView;
        pub const validateViewStorageParams = ddl_mod.validateViewStorageParams;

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
        pub const validateSelectInto = ddl_mod.validateSelectInto;
        pub const extractPredicateBounds = ddl_mod.extractPredicateBounds;
        pub const PredicateBounds = ddl_mod.PredicateBounds;
        pub const validatePartitionBound = ddl_mod.validatePartitionBound;

        pub const checkDrop = ddl_mod.checkDrop;

        /// Validate an ALTER TABLE and return the mutated
        /// table shape (the checker discards it; derivation
        /// keeps it). Returns null when the table is missing
        /// and IF EXISTS applies.
        pub const applyAlter = alter_mod.applyAlter;
        pub const applyAlterForm = alter_mod.applyAlterForm;
        pub const dropColumnBlocked = alter_mod.dropColumnBlocked;

        // -- PostgreSQL object kinds (objects.zig) ----------------------

        pub const findSequenceIn = objects_mod.findSequenceIn;
        pub const findTypeIn = objects_mod.findTypeIn;
        pub const findSchema = objects_mod.findSchema;
        pub const findExtension = objects_mod.findExtension;
        pub const objectSchemaKey = objects_mod.objectSchemaKey;
        pub const relationNameTaken = objects_mod.relationNameTaken;
        pub const typeNameTaken = objects_mod.typeNameTaken;
        pub const canonicalTypeId = objects_mod.canonicalTypeId;
        pub const roleKnown = objects_mod.roleKnown;
        pub const checkRole = objects_mod.checkRole;
        pub const checkCreateSchema = objects_mod.checkCreateSchema;
        pub const checkCreateRule = objects_mod.checkCreateRule;
        pub const checkAlterRule = objects_mod.checkAlterRule;
        pub const checkCreatePolicy = objects_mod.checkCreatePolicy;
        pub const checkAlterPolicy = objects_mod.checkAlterPolicy;
        pub const checkCreateRole = objects_mod.checkCreateRole;
        pub const checkAlterRole = objects_mod.checkAlterRole;
        pub const checkCreateMaterializedView = objects_mod.checkCreateMaterializedView;
        pub const checkAlterMaterializedView = objects_mod.checkAlterMaterializedView;
        pub const checkRefreshMaterializedView = objects_mod.checkRefreshMaterializedView;
        pub const checkCreateCast = objects_mod.checkCreateCast;
        pub const checkCreateOperator = objects_mod.checkCreateOperator;
        pub const checkAlterOperator = objects_mod.checkAlterOperator;
        pub const checkCreateAggregate = objects_mod.checkCreateAggregate;
        pub const checkAlterAggregate = objects_mod.checkAlterAggregate;
        pub const validateSequenceOptions = objects_mod.validateSequenceOptions;
        pub const validateOwnedBy = objects_mod.validateOwnedBy;
        pub const checkCreateSequence = objects_mod.checkCreateSequence;
        pub const checkCreateType = objects_mod.checkCreateType;
        pub const checkCreateDomain = objects_mod.checkCreateDomain;
        pub const checkCreateExtension = objects_mod.checkCreateExtension;
        pub const accessMethodKnown = objects_mod.accessMethodKnown;
        pub const findOperatorClass = objects_mod.findOperatorClass;
        pub const checkCreateOperatorClass = objects_mod.checkCreateOperatorClass;
        pub const checkCreateOperatorFamily = objects_mod.checkCreateOperatorFamily;
        pub const checkRegclassLiteral = objects_mod.checkRegclassLiteral;
        pub const userTypeLiteralValid = objects_mod.userTypeLiteralValid;
        pub const compositeAttrs = objects_mod.compositeAttrs;
        pub const alterSequence = objects_mod.alterSequence;
        pub const alterType = objects_mod.alterType;
        pub const alterDomain = objects_mod.alterDomain;
        pub const alterIndex = objects_mod.alterIndex;
        pub const checkDropObject = objects_mod.checkDropObject;
        pub const findPublication = replication_mod.findPublication;
        pub const findSubscription = replication_mod.findSubscription;
        pub const checkCreatePublication = replication_mod.checkCreatePublication;
        pub const alterPublication = replication_mod.alterPublication;
        pub const checkCreateSubscription = replication_mod.checkCreateSubscription;
        pub const alterSubscription = replication_mod.alterSubscription;
        pub const checkServerName = foreign_mod.checkServerName;
        pub const findForeignDataWrapper = foreign_mod.findForeignDataWrapper;
        pub const findForeignServer = foreign_mod.findForeignServer;
        pub const findUserMapping = foreign_mod.findUserMapping;
        pub const checkCreateForeignDataWrapper = foreign_mod.checkCreateForeignDataWrapper;
        pub const alterForeignDataWrapper = foreign_mod.alterForeignDataWrapper;
        pub const checkCreateServer = foreign_mod.checkCreateServer;
        pub const alterServer = foreign_mod.alterServer;
        pub const checkCreateUserMapping = foreign_mod.checkCreateUserMapping;
        pub const alterUserMapping = foreign_mod.alterUserMapping;
        pub const checkDropUserMapping = foreign_mod.checkDropUserMapping;
        pub const userMappingRoleKey = foreign_mod.userMappingRoleKey;
        pub const fdwHasDependents = foreign_mod.fdwHasDependents;
        pub const serverHasDependents = foreign_mod.serverHasDependents;
        pub const serverHasForeignTables = foreign_mod.serverHasForeignTables;
        pub const checkForeignOptionsCreate = foreign_mod.checkForeignOptionsCreate;
        pub const applyForeignOptions = foreign_mod.applyForeignOptions;
        pub const deriveCreateForeignTable = foreign_mod.deriveCreateForeignTable;
        pub const findAccessMethod = catalog_mod.findAccessMethod;
        pub const accessMethodKind = catalog_mod.accessMethodKind;
        pub const checkCreateAccessMethod = catalog_mod.checkCreateAccessMethod;
        pub const findLanguage = catalog_mod.findLanguage;
        pub const languageKnown = catalog_mod.languageKnown;
        pub const checkCreateLanguage = catalog_mod.checkCreateLanguage;
        pub const alterLanguage = catalog_mod.alterLanguage;
        pub const findTablespace = catalog_mod.findTablespace;
        pub const tablespaceKnown = catalog_mod.tablespaceKnown;
        pub const checkTablespaceName = catalog_mod.checkTablespaceName;
        pub const checkCreateTablespace = catalog_mod.checkCreateTablespace;
        pub const alterTablespace = catalog_mod.alterTablespace;
        pub const checkHandlerFunction = catalog_mod.checkHandlerFunction;
        pub const findCollation = catalog_mod.findCollation;
        pub const checkCreateCollation = catalog_mod.checkCreateCollation;
        pub const alterCollation = catalog_mod.alterCollation;
        pub const findConversion = catalog_mod.findConversion;
        pub const checkCreateConversion = catalog_mod.checkCreateConversion;
        pub const alterConversion = catalog_mod.alterConversion;
        pub const findDatabase = catalog_mod.findDatabase;
        pub const databaseKnown = catalog_mod.databaseKnown;
        pub const checkCreateDatabase = catalog_mod.checkCreateDatabase;
        pub const alterDatabase = catalog_mod.alterDatabase;
        pub const checkAlterSystem = catalog_mod.checkAlterSystem;
        pub const findEventTrigger = catalog_mod.findEventTrigger;
        pub const checkCreateEventTrigger = catalog_mod.checkCreateEventTrigger;
        pub const alterEventTrigger = catalog_mod.alterEventTrigger;
        pub const roleIsSuperuser = catalog_mod.roleIsSuperuser;
        pub const findStatistics = catalog_mod.findStatistics;
        pub const checkCreateStatistics = catalog_mod.checkCreateStatistics;
        pub const alterStatistics = catalog_mod.alterStatistics;
        pub const alterExtension = catalog_mod.alterExtension;
        pub const alterOperatorClass = catalog_mod.alterOperatorClass;
        pub const alterSchema = catalog_mod.alterSchema;
        pub const findTextSearch = catalog_mod.findTextSearch;
        pub const resolveTextSearch = catalog_mod.resolveTextSearch;
        pub const checkCreateTextSearch = catalog_mod.checkCreateTextSearch;
        pub const alterTextSearch = catalog_mod.alterTextSearch;
        pub const checkDropTextSearch = catalog_mod.checkDropTextSearch;
        pub const checkRegconfigLiteral = catalog_mod.checkRegconfigLiteral;
        pub const checkCreateTransform = catalog_mod.checkCreateTransform;
        pub const checkAlterView = objects_mod.checkAlterView;
        pub const checkAlterTrigger = objects_mod.checkAlterTrigger;
        pub const checkAlterDefaultPrivileges = admin_mod.checkAlterDefaultPrivileges;
        pub const checkAlterLargeObject = admin_mod.checkAlterLargeObject;
        pub const checkDropTransform = catalog_mod.checkDropTransform;
        pub const typeHasDependents = objects_mod.typeHasDependents;

        // -- user functions (functions.zig) ---------------------------

        pub const identityParams = functions_mod.identityParams;
        pub const findFunctionIndex = functions_mod.findFunctionIndex;
        pub const checkCreateFunction = functions_mod.checkCreateFunction;
        pub const matchUserFunction = functions_mod.matchUserFunction;
        pub const matchProcedure = functions_mod.matchProcedure;
        pub const resolveFunctionSignature = functions_mod.resolveFunctionSignature;
        pub const alterFunction = functions_mod.alterFunction;
        pub const userFunctionNameVisible = functions_mod.userFunctionNameVisible;

        // -- statement dispatch -------------------------------------------

        pub const tableResultColumns = ddl_mod.tableResultColumns;
    };
}
