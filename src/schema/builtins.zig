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

/// The run of same-name entries in `builtin_sorted`.
/// A name repeats only across dialects (trunc), so a
/// run holds at most one entry per dialect.
const BuiltinRange = struct { start: u16, len: u8 };

/// Indices into `builtin_fns` sorted by name, stable
/// in table order within one name. The table itself
/// stays grouped by family; only this index sorts.
const builtin_sorted = blk: {
    @setEvalBranchQuota(100_000);
    var order: [builtin_fns.len]u16 = undefined;
    for (&order, 0..) |*slot, i| slot.* = @intCast(i);
    // Insertion sort: stable, and the table is small.
    for (1..order.len) |i| {
        var j = i;
        while (j > 0 and std.mem.order(
            u8,
            builtin_fns[order[j - 1]].name,
            builtin_fns[order[j]].name,
        ) == .gt) : (j -= 1) {
            std.mem.swap(u16, &order[j - 1], &order[j]);
        }
    }
    break :blk order;
};

const builtin_map = std.StaticStringMap(BuiltinRange).initComptime(kv: {
    @setEvalBranchQuota(100_000);
    var pairs: [builtin_fns.len]struct { []const u8, BuiltinRange } = undefined;
    var count: usize = 0;
    var start: usize = 0;
    while (start < builtin_sorted.len) {
        var end = start + 1;
        while (end < builtin_sorted.len and std.mem.eql(
            u8,
            builtin_fns[builtin_sorted[end]].name,
            builtin_fns[builtin_sorted[start]].name,
        )) : (end += 1) {}
        pairs[count] = .{
            builtin_fns[builtin_sorted[start]].name,
            .{ .start = @intCast(start), .len = @intCast(end - start) },
        };
        count += 1;
        start = end;
    }
    break :kv pairs[0..count];
});

/// The longest builtin name, bounding the fold
/// buffer of `lookupBuiltinFolded`.
const builtin_name_max = blk: {
    var longest: usize = 0;
    for (builtin_fns) |f| longest = @max(longest, f.name.len);
    break :blk longest;
};

/// Case-insensitive builtin lookup for callers holding
/// a written (unfolded) function name.
pub fn lookupBuiltinFolded(name: []const u8, dialect: Dialect) ?BuiltinFn {
    if (name.len > builtin_name_max) return null;
    var buf: [builtin_name_max]u8 = undefined;
    return lookupBuiltin(std.ascii.lowerString(&buf, name), dialect);
}

pub fn lookupBuiltin(name: []const u8, dialect: Dialect) ?BuiltinFn {
    const range = builtin_map.get(name) orelse return null;
    for (builtin_sorted[range.start..][0..range.len]) |index| {
        const f = builtin_fns[index];
        const avail_ok = switch (f.avail) {
            .both => true,
            .sqlite => dialect.mode == .sqlite,
            .postgres => dialect.mode == .postgres,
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
                .integer => if (self.dialect.function_catalog == .pg_catalog) .numeric else .integer,
                .real => .real,
                .numeric => .numeric,
                else => .any,
            };
        },
        .dialect_random => return if (self.dialect.function_catalog == .pg_catalog) .real else .integer,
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

// ---- PostgreSQL catalog matching ----

const pg_catalog = @import("pg_catalog.zig");

/// A matched pg_catalog signature and its result shape.
pub const PgFnMatch = struct {
    sig: *const pg_catalog.PgFn,
    class: TypeClass,
    element_class: TypeClass = .any,
    nullable: bool = true,
    /// Declared result type where the class lattice
    /// is too coarse for cast rules (count returns
    /// bigint, which does not cast to boolean).
    declared: []const u8 = "",
    /// Overload score, comparable with the user
    /// function matcher's score.
    score: i32 = 0,
};

/// Which kinds of pg_catalog signature share a name.
/// The function frame needs the aggregate/window
/// determination before argument expressions are
/// checked, because it decides their context.
pub const PgFnKinds = struct {
    exists: bool = false,
    aggregate: bool = false,
    normal: bool = false,
    window_only: bool = false,
    ordered_set: bool = false,
};

pub fn pgFunctionKinds(self: anytype, name: []const u8, arg_count: usize, within_group: bool) PgFnKinds {
    _ = self;
    var kinds = PgFnKinds{};
    var any_window = false;
    var any_non_window = false;
    for (pg_catalog.lookupFunctions(name)) |*sig| {
        kinds.exists = true;
        switch (sig.kind) {
            .aggregate => {
                any_non_window = true;
                if (arityPlausible(sig, arg_count)) kinds.aggregate = true;
            },
            .ordered_set, .hypothetical => {
                any_non_window = true;
                kinds.ordered_set = true;
                if (within_group) kinds.aggregate = true;
            },
            .normal => {
                any_non_window = true;
                if (arityPlausible(sig, arg_count)) kinds.normal = true;
            },
            .window => any_window = true,
        }
    }
    kinds.window_only = any_window and !any_non_window;
    // A name with both aggregate and normal signatures
    // at this arity is read as scalar; aggregate-only
    // names put their arguments in row context.
    if (kinds.normal and !within_group) kinds.aggregate = false;
    return kinds;
}

fn arityPlausible(sig: *const pg_catalog.PgFn, arg_count: usize) bool {
    const fixed = directParams(sig).len;
    if (arg_count < sig.min_args) return false;
    if (sig.variadic_element != null) return true;
    return arg_count <= fixed;
}

fn directParams(sig: *const pg_catalog.PgFn) []const TypeClass {
    if (sig.kind == .ordered_set and sig.arg_classes.len > 0) {
        return sig.arg_classes[0 .. sig.arg_classes.len - 1];
    }
    return sig.arg_classes;
}

fn argScore(param: TypeClass, arg: ExprInfo) i32 {
    if (param == .any) return 0;
    if (arg.class == .any or arg.is_param or isNullLiteral(arg)) return 1;
    if (arg.literal != null and arg.literal.?.is_string) return 2;
    if (arg.class == param) return 4;
    if (arg.class.isNumericFamily() and param.isNumericFamily()) return 3;
    if ((param == .money and arg.class.isNumericFamily()) or
        (arg.class == .money and param.isNumericFamily())) return 3;
    return 2;
}

/// Match a call against the pg_catalog signatures of
/// `name` (already folded). `arg_names` is parallel to
/// `args`: null for a positional argument, the folded
/// parameter name for named notation. `wg_args` is
/// null without WITHIN GROUP, else the ORDER BY
/// expression infos inside it. Null means no signature
/// matches: PostgreSQL reports that uniformly as
/// "function does not exist".
pub fn matchPgFunction(
    self: anytype,
    name: []const u8,
    args: []const ExprInfo,
    arg_names: []const ?[]const u8,
    wg_args: ?[]const ExprInfo,
    variadic_last: bool,
) ?PgFnMatch {
    var best: ?PgFnMatch = null;
    var best_score: i32 = -1;
    // The catalog parameter classes do not split
    // integer widths. round(numeric, integer) is
    // the one common signature whose integer
    // parameter is int4 only: a bigint second
    // argument (a count result, a bigint column)
    // does not resolve, while smallint and int do.
    if (std.mem.eql(u8, name, "round") and args.len == 2 and
        std.mem.eql(u8, args[1].declared, "bigint"))
    {
        return null;
    }
    for (pg_catalog.lookupFunctions(name)) |*sig| {
        if (wg_args != null) {
            if (sig.kind != .ordered_set and sig.kind != .hypothetical) continue;
        } else if (sig.kind == .ordered_set or sig.kind == .hypothetical) continue;
        const params = directParams(sig);
        const variadic = sig.variadic_element;
        // Map each supplied argument to a parameter
        // index. Indices at or past params.len are
        // variadic positions.
        var seen: [128]bool = @splat(false);
        var positional: usize = 0;
        var score: i32 = 0;
        var ok = true;
        for (args, 0..) |arg, i| {
            var idx: usize = undefined;
            if (arg_names[i]) |aname| {
                idx = params.len + 1;
                for (sig.arg_names, 0..) |pname, pi| {
                    if (pname.len > 0 and std.mem.eql(u8, pname, aname)) {
                        idx = pi;
                        break;
                    }
                }
                if (idx == params.len + 1) {
                    ok = false;
                    break;
                }
            } else {
                idx = positional;
                positional += 1;
            }
            if (variadic_last and i == args.len - 1 and variadic != null and
                idx >= params.len)
            {
                // VARIADIC array argument: the array
                // itself fills the variadic parameter,
                // so its element class must match the
                // variadic element class.
                const velem = variadic.?;
                const elem_info: ExprInfo = if (arg.class == .array)
                    .{ .class = arg.element_class, .nullable = true }
                else
                    arg;
                if (arg.class != .array and !arg.is_param and
                    !isNullLiteral(arg) and
                    !(arg.literal != null and arg.literal.?.is_string))
                {
                    ok = false;
                    break;
                }
                if (!self.argCompat(velem, .any, elem_info)) {
                    ok = false;
                    break;
                }
                score += argScore(velem, elem_info);
            } else if (idx < params.len) {
                if (seen[idx]) {
                    ok = false;
                    break;
                }
                seen[idx] = true;
                if (!self.argCompat(params[idx], sig.arg_elements[idx], arg)) {
                    ok = false;
                    break;
                }
                score += argScore(params[idx], arg);
            } else if (variadic) |velem| {
                // The variadic parameter itself is named
                // at index params.len; a named supply of
                // it still counts as one element here.
                if (!self.argCompat(velem, .any, arg)) {
                    ok = false;
                    break;
                }
                score += argScore(velem, arg);
            } else {
                ok = false;
                break;
            }
        }
        if (!ok) continue;
        // Every required parameter must be supplied.
        // Defaults cover only the trailing parameters.
        var req: usize = 0;
        while (req < sig.min_args and req < params.len) : (req += 1) {
            if (!seen[req]) {
                ok = false;
                break;
            }
        }
        if (!ok) continue;
        if (wg_args) |wg| {
            if (sig.kind == .hypothetical) {
                // Hypothetical-set aggregates: the direct
                // arguments are the hypothetical row and
                // must match the ordering columns in count
                // and type.
                if (args.len != wg.len) continue;
                var pair_ok = true;
                for (args, wg) |arg, ord| {
                    if (!self.compareCompat(arg, ord)) pair_ok = false;
                }
                if (!pair_ok) continue;
            } else {
                // Ordered-set aggregates: the aggregated
                // type is the last listed parameter; the
                // first ORDER BY expression must be
                // assignable to it.
                if (sig.arg_classes.len == 0 or wg.len == 0) continue;
                const agg_param = sig.arg_classes[sig.arg_classes.len - 1];
                const agg_elem = sig.arg_elements[sig.arg_elements.len - 1];
                if (!self.argCompat(agg_param, agg_elem, wg[0])) continue;
                score += argScore(agg_param, wg[0]);
            }
        }
        if (score <= best_score) continue;
        var class = sig.ret_class;
        var element = sig.ret_element;
        switch (sig.ret) {
            .fixed => {},
            .first_arg => {
                if (args.len > 0) {
                    if (sig.ret_set and args[0].class == .array) {
                        class = args[0].element_class;
                        element = .any;
                    } else {
                        class = args[0].class;
                        element = args[0].element_class;
                    }
                } else if (wg_args != null and wg_args.?.len > 0) {
                    class = wg_args.?[0].class;
                    element = wg_args.?[0].element_class;
                }
            },
            .array_of_first => {
                class = .array;
                if (args.len > 0) {
                    element = if (args[0].class == .array) args[0].element_class else args[0].class;
                }
            },
        }
        var nullable = true;
        if (sig.kind == .aggregate or sig.kind == .ordered_set or sig.kind == .hypothetical) {
            nullable = !std.mem.eql(u8, name, "count");
        } else if (sig.strict) {
            nullable = false;
            for (args) |arg| {
                if (arg.nullable) nullable = true;
            }
        } else {
            nullable = false;
        }
        // Declared result types the class lattice
        // cannot express, for cast rules: count is
        // bigint, abs keeps its argument's integer
        // width, and length is integer.
        var declared: []const u8 = "";
        if (std.mem.eql(u8, name, "count")) {
            declared = "bigint";
        } else if (std.mem.eql(u8, name, "length")) {
            declared = "int";
        } else if (std.mem.eql(u8, name, "abs") and args.len > 0 and
            class == .integer)
        {
            declared = args[0].declared;
        } else if (sig.ret == .first_arg and !sig.ret_set and
            args.len > 0 and class == args[0].class)
        {
            // Polymorphic return keeps the argument's
            // declared type.
            declared = args[0].declared;
        } else if ((std.mem.eql(u8, name, "max") or
            std.mem.eql(u8, name, "min")) and args.len > 0 and
            class == args[0].class)
        {
            // max(created_at) is timestamptz, not bare
            // datetime; max(id) is bigint.
            declared = args[0].declared;
        }
        best = .{ .sig = sig, .class = class, .element_class = element, .nullable = nullable, .declared = declared, .score = score };
        best_score = score;
    }
    return best;
}
