//! Built-in function table: arity, return class, nullability,
//! determinism, and dialect availability for the documented
//! function set.
//!
//! Target function surface: SQLite 3.50.0 for `avail = .sqlite`
//! entries (unistr/unistr_quote arrived in 3.50.0). Oracles
//! older than 3.50 reject those two functions; the schema
//! differential classifies that skew in
//! tools/schema_divergences.txt. Determinism mirrors SQLite's
//! SQLITE_DETERMINISTIC classification as observed through
//! index-expression rejection: date/time functions are
//! deterministic for this rule (date('now') is accepted in
//! index expressions and generated columns).
const std = @import("std");
const model = @import("model.zig");
const context_mod = @import("context.zig");

const TypeClass = model.TypeClass;
const Dialect = model.Dialect;

const ExprInfo = context_mod.ExprInfo;
const numericJoin = context_mod.numericJoin;
const joinClasses = context_mod.joinClasses;
const isNullLiteral = context_mod.isNullLiteral;

pub const FnRet = enum {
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

pub const FnNullable = enum {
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

pub const FnAvail = enum { both, sqlite, postgres };

pub const BuiltinFn = struct {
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
    /// False for functions SQLite rejects in index
    /// expressions, generated columns, and partial
    /// index predicates (random, sqlite_version, ...).
    deterministic: bool = true,
};

pub const builtin_fns = [_]BuiltinFn{
    // Aggregates
    .{ .name = "count", .min_args = 0, .max_args = 1, .ret = .fixed_integer, .nullable = .never, .aggregate = true },
    .{ .name = "sum", .min_args = 1, .max_args = 1, .ret = .sum_promote, .nullable = .always, .aggregate = true },
    .{ .name = "avg", .min_args = 1, .max_args = 1, .ret = .fixed_real, .nullable = .always, .aggregate = true },
    .{ .name = "total", .min_args = 1, .max_args = 1, .ret = .fixed_real, .nullable = .never, .aggregate = true, .avail = .sqlite },
    .{ .name = "min", .min_args = 1, .max_args = null, .ret = .first_arg, .nullable = .always, .aggregate = true, .minmax = true },
    .{ .name = "max", .min_args = 1, .max_args = null, .ret = .first_arg, .nullable = .always, .aggregate = true, .minmax = true },
    .{ .name = "group_concat", .min_args = 1, .max_args = 2, .ret = .fixed_text, .nullable = .always, .aggregate = true, .avail = .sqlite },
    .{ .name = "string_agg", .min_args = 2, .max_args = 2, .ret = .fixed_text, .nullable = .always, .aggregate = true },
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
    .{ .name = "trunc", .min_args = 1, .max_args = 1, .ret = .promote_numeric, .avail = .sqlite },
    .{ .name = "trunc", .min_args = 1, .max_args = 2, .ret = .promote_numeric, .avail = .postgres },
    .{ .name = "sign", .min_args = 1, .max_args = 1, .ret = .promote_numeric },
    .{ .name = "mod", .min_args = 2, .max_args = 2, .ret = .promote_numeric },
    .{ .name = "sqrt", .min_args = 1, .max_args = 1, .ret = .fixed_real },
    .{ .name = "cbrt", .min_args = 1, .max_args = 1, .ret = .fixed_real, .avail = .postgres },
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
    .{ .name = "random", .min_args = 0, .max_args = 0, .ret = .dialect_random, .nullable = .never, .deterministic = false },
    // Scalar: text
    .{ .name = "length", .min_args = 1, .max_args = 1, .ret = .fixed_integer },
    .{ .name = "char_length", .min_args = 1, .max_args = 1, .ret = .fixed_integer, .avail = .postgres },
    .{ .name = "character_length", .min_args = 1, .max_args = 1, .ret = .fixed_integer, .avail = .postgres },
    .{ .name = "octet_length", .min_args = 1, .max_args = 1, .ret = .fixed_integer },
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
    .{ .name = "concat", .min_args = 0, .max_args = null, .ret = .fixed_text, .nullable = .never },
    .{ .name = "concat_ws", .min_args = 1, .max_args = null, .ret = .fixed_text },
    .{ .name = "split_part", .min_args = 3, .max_args = 3, .ret = .fixed_text, .avail = .postgres },
    .{ .name = "left", .min_args = 2, .max_args = 2, .ret = .fixed_text, .avail = .postgres },
    .{ .name = "right", .min_args = 2, .max_args = 2, .ret = .fixed_text, .avail = .postgres },
    .{ .name = "repeat", .min_args = 2, .max_args = 2, .ret = .fixed_text, .avail = .postgres },
    .{ .name = "reverse", .min_args = 1, .max_args = 1, .ret = .fixed_text, .avail = .postgres },
    .{ .name = "md5", .min_args = 1, .max_args = 1, .ret = .fixed_text, .avail = .postgres },
    .{ .name = "printf", .min_args = 0, .max_args = null, .ret = .fixed_text, .avail = .sqlite },
    .{ .name = "format", .min_args = 0, .max_args = null, .ret = .fixed_text },
    .{ .name = "hex", .min_args = 1, .max_args = 1, .ret = .fixed_text, .avail = .sqlite },
    .{ .name = "typeof", .min_args = 1, .max_args = 1, .ret = .fixed_text, .avail = .sqlite },
    .{ .name = "quote", .min_args = 1, .max_args = 1, .ret = .fixed_text, .nullable = .never, .avail = .sqlite },
    .{ .name = "char", .min_args = 0, .max_args = null, .ret = .fixed_text, .avail = .sqlite },
    .{ .name = "unicode", .min_args = 1, .max_args = 1, .ret = .fixed_integer, .avail = .sqlite },
    .{ .name = "unistr", .min_args = 1, .max_args = 1, .ret = .fixed_text, .avail = .sqlite },
    .{ .name = "unistr_quote", .min_args = 1, .max_args = 1, .ret = .fixed_text, .nullable = .never, .avail = .sqlite },
    .{ .name = "randomblob", .min_args = 1, .max_args = 1, .ret = .fixed_blob, .avail = .sqlite, .deterministic = false },
    .{ .name = "zeroblob", .min_args = 1, .max_args = 1, .ret = .fixed_blob, .avail = .sqlite },
    .{ .name = "gen_random_uuid", .min_args = 0, .max_args = 0, .ret = .fixed_text, .nullable = .never, .avail = .postgres, .deterministic = false },
    .{ .name = "pg_typeof", .min_args = 1, .max_args = 1, .ret = .fixed_text, .avail = .postgres },
    // Scalar: date/time
    .{ .name = "date", .min_args = 0, .max_args = null, .ret = .fixed_datetime, .nullable = .always, .avail = .sqlite },
    .{ .name = "time", .min_args = 0, .max_args = null, .ret = .fixed_datetime, .nullable = .always, .avail = .sqlite },
    .{ .name = "datetime", .min_args = 0, .max_args = null, .ret = .fixed_datetime, .nullable = .always, .avail = .sqlite },
    .{ .name = "julianday", .min_args = 0, .max_args = null, .ret = .fixed_real, .nullable = .always, .avail = .sqlite },
    .{ .name = "strftime", .min_args = 1, .max_args = null, .ret = .fixed_text, .nullable = .always, .avail = .sqlite },
    .{ .name = "unixepoch", .min_args = 0, .max_args = null, .ret = .fixed_integer, .nullable = .always, .avail = .sqlite },
    .{ .name = "now", .min_args = 0, .max_args = 0, .ret = .fixed_datetime, .nullable = .never, .avail = .postgres },
    .{ .name = "clock_timestamp", .min_args = 0, .max_args = 0, .ret = .fixed_datetime, .nullable = .never, .avail = .postgres, .deterministic = false },
    .{ .name = "statement_timestamp", .min_args = 0, .max_args = 0, .ret = .fixed_datetime, .nullable = .never, .avail = .postgres },
    .{ .name = "transaction_timestamp", .min_args = 0, .max_args = 0, .ret = .fixed_datetime, .nullable = .never, .avail = .postgres },
    .{ .name = "to_char", .min_args = 2, .max_args = 2, .ret = .fixed_text, .avail = .postgres },
    .{ .name = "to_number", .min_args = 2, .max_args = 2, .ret = .fixed_numeric, .avail = .postgres },
    .{ .name = "to_date", .min_args = 2, .max_args = 2, .ret = .fixed_datetime, .avail = .postgres },
    .{ .name = "to_timestamp", .min_args = 1, .max_args = 2, .ret = .fixed_datetime, .avail = .postgres },
    .{ .name = "age", .min_args = 1, .max_args = 2, .ret = .fixed_any, .avail = .postgres },
    // Scalar: JSON (SQLite JSON1 + common PostgreSQL builders)
    .{ .name = "json_extract", .min_args = 0, .max_args = null, .ret = .fixed_any, .avail = .sqlite },
    .{ .name = "json_object", .min_args = 0, .max_args = null, .ret = .fixed_any, .avail = .sqlite },
    .{ .name = "json_array", .min_args = 0, .max_args = null, .ret = .fixed_any, .avail = .sqlite },
    .{ .name = "json_type", .min_args = 1, .max_args = 2, .ret = .fixed_text, .avail = .sqlite },
    .{ .name = "json_valid", .min_args = 1, .max_args = 2, .ret = .fixed_integer, .avail = .sqlite },
    .{ .name = "json_array_length", .min_args = 1, .max_args = 2, .ret = .fixed_integer, .avail = .sqlite },
    .{ .name = "jsonb_build_object", .min_args = 0, .max_args = null, .ret = .fixed_any, .avail = .postgres },
    .{ .name = "jsonb_build_array", .min_args = 0, .max_args = null, .ret = .fixed_any, .avail = .postgres },
    // Scalar: SQLite connection and FTS auxiliaries
    .{ .name = "acosh", .min_args = 1, .max_args = 1, .ret = .fixed_real, .avail = .sqlite },
    .{ .name = "asinh", .min_args = 1, .max_args = 1, .ret = .fixed_real, .avail = .sqlite },
    .{ .name = "atanh", .min_args = 1, .max_args = 1, .ret = .fixed_real, .avail = .sqlite },
    .{ .name = "log2", .min_args = 1, .max_args = 1, .ret = .fixed_real, .avail = .sqlite },
    .{ .name = "iif", .min_args = 3, .max_args = 3, .ret = .fixed_any, .avail = .sqlite },
    .{ .name = "likely", .min_args = 1, .max_args = 1, .ret = .first_arg, .avail = .sqlite },
    .{ .name = "unlikely", .min_args = 1, .max_args = 1, .ret = .first_arg, .avail = .sqlite },
    .{ .name = "likelihood", .min_args = 2, .max_args = 2, .ret = .first_arg, .avail = .sqlite },
    .{ .name = "glob", .min_args = 2, .max_args = 2, .ret = .fixed_boolean, .avail = .sqlite },
    .{ .name = "like", .min_args = 2, .max_args = 3, .ret = .fixed_boolean, .avail = .sqlite },
    .{ .name = "soundex", .min_args = 1, .max_args = 1, .ret = .fixed_text, .avail = .sqlite },
    .{ .name = "unhex", .min_args = 1, .max_args = 2, .ret = .fixed_blob, .avail = .sqlite },
    .{ .name = "timediff", .min_args = 2, .max_args = 2, .ret = .fixed_text, .avail = .sqlite },
    .{ .name = "changes", .min_args = 0, .max_args = 0, .ret = .fixed_integer, .nullable = .never, .avail = .sqlite, .deterministic = false },
    .{ .name = "total_changes", .min_args = 0, .max_args = 0, .ret = .fixed_integer, .nullable = .never, .avail = .sqlite, .deterministic = false },
    .{ .name = "last_insert_rowid", .min_args = 0, .max_args = 0, .ret = .fixed_integer, .nullable = .never, .avail = .sqlite, .deterministic = false },
    .{ .name = "sqlite_version", .min_args = 0, .max_args = 0, .ret = .fixed_text, .nullable = .never, .avail = .sqlite, .deterministic = false },
    .{ .name = "sqlite_source_id", .min_args = 0, .max_args = 0, .ret = .fixed_text, .nullable = .never, .avail = .sqlite, .deterministic = false },
    .{ .name = "sqlite_compileoption_used", .min_args = 1, .max_args = 1, .ret = .fixed_integer, .nullable = .never, .avail = .sqlite },
    .{ .name = "sqlite_compileoption_get", .min_args = 1, .max_args = 1, .ret = .fixed_text, .nullable = .always, .avail = .sqlite },
    .{ .name = "load_extension", .min_args = 1, .max_args = 2, .ret = .fixed_any, .nullable = .always, .avail = .sqlite, .deterministic = false },
    .{ .name = "bm25", .min_args = 0, .max_args = null, .ret = .fixed_real, .avail = .sqlite },
    .{ .name = "highlight", .min_args = 4, .max_args = 4, .ret = .fixed_text, .avail = .sqlite },
    .{ .name = "snippet", .min_args = 6, .max_args = 6, .ret = .fixed_text, .avail = .sqlite },
    .{ .name = "offsets", .min_args = 1, .max_args = 1, .ret = .fixed_text, .avail = .sqlite },
    .{ .name = "matchinfo", .min_args = 1, .max_args = 2, .ret = .fixed_blob, .avail = .sqlite },
    .{ .name = "fts5_source_id", .min_args = 0, .max_args = 0, .ret = .fixed_text, .nullable = .never, .avail = .sqlite },
    // Scalar: JSON (remaining SQLite JSON1 surface)
    .{ .name = "json", .min_args = 1, .max_args = 1, .ret = .fixed_any, .avail = .sqlite },
    .{ .name = "jsonb", .min_args = 1, .max_args = 1, .ret = .fixed_any, .avail = .sqlite },
    .{ .name = "json_quote", .min_args = 1, .max_args = 1, .ret = .fixed_any, .avail = .sqlite },
    .{ .name = "json_insert", .min_args = 1, .max_args = null, .ret = .fixed_any, .avail = .sqlite },
    .{ .name = "json_replace", .min_args = 1, .max_args = null, .ret = .fixed_any, .avail = .sqlite },
    .{ .name = "json_set", .min_args = 1, .max_args = null, .ret = .fixed_any, .avail = .sqlite },
    .{ .name = "json_remove", .min_args = 1, .max_args = null, .ret = .fixed_any, .avail = .sqlite },
    .{ .name = "json_patch", .min_args = 2, .max_args = 2, .ret = .fixed_any, .avail = .sqlite },
    .{ .name = "json_error_position", .min_args = 1, .max_args = 1, .ret = .fixed_integer, .avail = .sqlite },
    .{ .name = "json_group_array", .min_args = 1, .max_args = 1, .ret = .fixed_any, .nullable = .always, .aggregate = true, .avail = .sqlite },
    .{ .name = "json_group_object", .min_args = 2, .max_args = 2, .ret = .fixed_any, .nullable = .always, .aggregate = true, .avail = .sqlite },
    .{ .name = "jsonb_array", .min_args = 0, .max_args = null, .ret = .fixed_any, .avail = .sqlite },
    .{ .name = "jsonb_object", .min_args = 0, .max_args = null, .ret = .fixed_any, .avail = .sqlite },
    .{ .name = "jsonb_extract", .min_args = 0, .max_args = null, .ret = .fixed_any, .avail = .sqlite },
    .{ .name = "jsonb_insert", .min_args = 1, .max_args = null, .ret = .fixed_any, .avail = .sqlite },
    .{ .name = "jsonb_replace", .min_args = 1, .max_args = null, .ret = .fixed_any, .avail = .sqlite },
    .{ .name = "jsonb_set", .min_args = 1, .max_args = null, .ret = .fixed_any, .avail = .sqlite },
    .{ .name = "jsonb_remove", .min_args = 1, .max_args = null, .ret = .fixed_any, .avail = .sqlite },
    .{ .name = "jsonb_patch", .min_args = 2, .max_args = 2, .ret = .fixed_any, .avail = .sqlite },
    .{ .name = "jsonb_group_array", .min_args = 1, .max_args = 1, .ret = .fixed_any, .nullable = .always, .aggregate = true, .avail = .sqlite },
    .{ .name = "jsonb_group_object", .min_args = 2, .max_args = 2, .ret = .fixed_any, .nullable = .always, .aggregate = true, .avail = .sqlite },
};

/// Case-insensitive builtin lookup for callers holding
/// a written (unfolded) function name.
pub fn lookupBuiltinFolded(name: []const u8, dialect: Dialect) ?BuiltinFn {
    for (builtin_fns) |f| {
        if (!std.ascii.eqlIgnoreCase(f.name, name)) continue;
        const avail_ok = switch (f.avail) {
            .both => true,
            .sqlite => std.mem.eql(u8, dialect.name, "sqlite"),
            .postgres => std.mem.eql(u8, dialect.name, "postgres"),
        };
        if (avail_ok) return f;
    }
    return null;
}

pub fn lookupBuiltin(name: []const u8, dialect: Dialect) ?BuiltinFn {
    for (builtin_fns) |f| {
        if (!std.mem.eql(u8, f.name, name)) continue;
        const avail_ok = switch (f.avail) {
            .both => true,
            .sqlite => std.mem.eql(u8, dialect.name, "sqlite"),
            .postgres => std.mem.eql(u8, dialect.name, "postgres"),
        };
        if (avail_ok) return f;
    }
    return null;
}

// ---------------------------------------------------------------------
// Checker context, scopes, and resolution
// ---------------------------------------------------------------------

pub fn fnReturnClass(self: anytype, f: BuiltinFn, args: []const ExprInfo) TypeClass {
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

pub fn fnNullable(self: anytype, f: BuiltinFn, args: []const ExprInfo) bool {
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
