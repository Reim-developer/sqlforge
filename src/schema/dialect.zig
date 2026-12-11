//! Dialect seam for schema checking.
//!
//! Everything that differs between SQL dialects for checking
//! purposes lives behind the `Dialect` value: how declared
//! types map to type classes, how names match, which
//! strictness rules apply, and which schema qualifiers exist.
//! The checker core never branches on a dialect name; it reads
//! this struct. Adding a dialect means adding a `Dialect`
//! value (and, for grammar differences, parser support), not
//! surgery in the checker.
//!
//! Two dialects ship in v0.2.0: `sqlite` (the default, using
//! SQLite type-affinity semantics) and `postgres`
//! (PostgreSQL-style strict typing).

const std = @import("std");
const dialect_mod = @import("dialect");

/// The main schema name (SQLite's permanent schema).
pub const main_schema_name = "main";
/// The temporary schema name (SQLite's temp schema).
pub const temp_schema_name = "temp";

/// The type-class lattice the checker reasons with. Declared
/// SQL types map onto these classes per dialect; expression
/// types are classes, never full SQL types.
pub const TypeClass = enum {
    integer,
    real,
    numeric,
    text,
    blob,
    boolean,
    datetime,
    any,

    /// True for the numeric family (integer, real, numeric),
    /// whose members are mutually comparable and assignable.
    pub fn isNumericFamily(class: TypeClass) bool {
        return class == .integer or class == .real or class == .numeric;
    }
};

/// A dialect definition: the seam between the checker core
/// and dialect-specific rules.
pub const Dialect = struct {
    /// Short dialect name, for messages.
    name: []const u8,
    /// The parse/print dialect mode this checking
    /// dialect corresponds to, so one dialect concept
    /// spans parsing, printing, and schema checking.
    mode: dialect_mod.Mode,
    /// Quoted identifiers match case-sensitively (PostgreSQL);
    /// otherwise all identifiers match ASCII-case-insensitively
    /// (SQLite).
    quoted_names_case_sensitive: bool,
    /// PostgreSQL-style strict typing: operators require
    /// compatible operand classes instead of applying affinity
    /// conversions, boolean operands must be boolean, and
    /// ungrouped columns in aggregate queries are errors.
    strict_types: bool,
    /// Output aliases are visible in HAVING as a fallback
    /// when no input column matches (SQLite extension).
    aliases_in_having: bool,
    /// Output aliases are visible in WHERE as a fallback
    /// when no input column matches (SQLite extension).
    aliases_in_where: bool,
    /// GROUP BY name resolution prefers input columns over
    /// output aliases; otherwise aliases win. Both shipped
    /// dialects prefer input columns (verified against
    /// SQLite: GROUP BY resolves a name matching both a
    /// column and an alias to the column).
    group_by_prefers_input: bool,
    /// GROUP BY accepts ordinal references to select items
    /// (both shipped dialects; an out-of-range ordinal is
    /// an error).
    group_by_ordinals: bool,
    /// A scalar subquery returning more than one column is
    /// an error (both shipped dialects; SQLite reports
    /// "row value misused").
    scalar_subquery_multi_col_error: bool,
    /// Tables expose implicit rowid columns (SQLite).
    rowid_columns: bool,
    /// A primary key implies NOT NULL for every column
    /// (PostgreSQL). SQLite implies it only for INTEGER
    /// PRIMARY KEY and STRICT tables.
    primary_key_implies_not_null: bool,
    /// Schema qualifiers that name the modeled schema, in
    /// match-key form.
    known_schemas: []const []const u8,
    /// Map a declared type (the type-name words joined by
    /// spaces, lowercased) to a type class. Returns null for
    /// a type name the dialect does not know.
    class_of_declared: *const fn (declared: []const u8) ?TypeClass,
    /// Type class of a numeric literal's raw text.
    class_of_number_literal: *const fn (text: []const u8) TypeClass,

    /// True when names in this dialect fold case for
    /// matching (all names except quoted names under a
    /// case-sensitive-quoting dialect).
    fn folds(self: Dialect, quoted: bool) bool {
        return !(quoted and self.quoted_names_case_sensitive);
    }

    /// The match key for a name written in SQL: the text used
    /// for all name comparisons under this dialect. Writes
    /// into `buf` when folding is needed; returns the key
    /// slice (either `text` itself or a slice of `buf`).
    /// A name longer than `buf` is returned unfolded, so
    /// production paths use `nameKeyAlloc`, which has no
    /// length cap; this form remains for bounded tests.
    pub fn nameKey(self: Dialect, text: []const u8, quoted: bool, buf: []u8) []const u8 {
        if (!self.folds(quoted)) return text;
        if (text.len > buf.len) return text;
        for (text, 0..) |c, i| buf[i] = std.ascii.toLower(c);
        return buf[0..text.len];
    }

    /// The match key for a name, allocated when folding
    /// changes the text. No length cap: names of any
    /// length fold identically on every path, so the
    /// schema builder and the checker cannot diverge
    /// on long names. Returns `text` itself when no
    /// folding applies or the text is already folded.
    pub fn nameKeyAlloc(self: Dialect, alloc: std.mem.Allocator, text: []const u8, quoted: bool) std.mem.Allocator.Error![]const u8 {
        if (!self.folds(quoted)) return text;
        for (text) |c| {
            if (std.ascii.isUpper(c)) return std.ascii.allocLowerString(alloc, text);
        }
        return text;
    }

    /// True when `text` (a written name) matches `key`
    /// (already in match-key form), folding `text` per
    /// this dialect without allocating.
    pub fn nameKeyEql(self: Dialect, text: []const u8, quoted: bool, key: []const u8) bool {
        if (text.len != key.len) return false;
        if (!self.folds(quoted)) return std.mem.eql(u8, text, key);
        for (text, key) |c, k| {
            if (std.ascii.toLower(c) != k) return false;
        }
        return true;
    }

    /// True when two written names match under this
    /// dialect, folding each side per its quoted flag.
    pub fn foldedEql(self: Dialect, a: []const u8, a_quoted: bool, b: []const u8, b_quoted: bool) bool {
        if (a.len != b.len) return false;
        const fa = self.folds(a_quoted);
        const fb = self.folds(b_quoted);
        for (a, b) |ca, cb| {
            const ka = if (fa) std.ascii.toLower(ca) else ca;
            const kb = if (fb) std.ascii.toLower(cb) else cb;
            if (ka != kb) return false;
        }
        return true;
    }

    /// True when `key` (already in match-key form) names the
    /// modeled schema.
    pub fn isKnownSchema(self: Dialect, key: []const u8) bool {
        for (self.known_schemas) |s| {
            if (std.mem.eql(u8, s, key)) return true;
        }
        return false;
    }
};

fn sqliteClassOfDeclared(declared: []const u8) ?TypeClass {
    // SQLite affinity rules (datatype3.html section 3.4.2):
    // substring matching on the declared type, in order.
    if (declared.len == 0) return .any;
    if (contains(declared, "int")) return .integer;
    if (contains(declared, "char") or contains(declared, "clob") or
        contains(declared, "text")) return .text;
    if (contains(declared, "blob")) return .blob;
    if (contains(declared, "real") or contains(declared, "floa") or
        contains(declared, "doub")) return .real;
    if (contains(declared, "bool")) return .boolean;
    if (contains(declared, "date") or contains(declared, "time")) return .datetime;
    return .numeric;
}

fn postgresClassOfDeclared(declared: []const u8) ?TypeClass {
    const Map = struct { name: []const u8, class: TypeClass };
    const table = [_]Map{
        .{ .name = "smallint", .class = .integer },
        .{ .name = "int2", .class = .integer },
        .{ .name = "integer", .class = .integer },
        .{ .name = "int", .class = .integer },
        .{ .name = "int4", .class = .integer },
        .{ .name = "bigint", .class = .integer },
        .{ .name = "int8", .class = .integer },
        .{ .name = "smallserial", .class = .integer },
        .{ .name = "serial", .class = .integer },
        .{ .name = "bigserial", .class = .integer },
        .{ .name = "oid", .class = .integer },
        .{ .name = "real", .class = .real },
        .{ .name = "float4", .class = .real },
        .{ .name = "double precision", .class = .real },
        .{ .name = "float8", .class = .real },
        .{ .name = "float", .class = .real },
        .{ .name = "numeric", .class = .numeric },
        .{ .name = "decimal", .class = .numeric },
        .{ .name = "money", .class = .numeric },
        .{ .name = "boolean", .class = .boolean },
        .{ .name = "bool", .class = .boolean },
        .{ .name = "text", .class = .text },
        .{ .name = "varchar", .class = .text },
        .{ .name = "character varying", .class = .text },
        .{ .name = "char", .class = .text },
        .{ .name = "character", .class = .text },
        .{ .name = "bpchar", .class = .text },
        .{ .name = "name", .class = .text },
        .{ .name = "uuid", .class = .text },
        .{ .name = "bytea", .class = .blob },
        .{ .name = "date", .class = .datetime },
        .{ .name = "time", .class = .datetime },
        .{ .name = "time with time zone", .class = .datetime },
        .{ .name = "time without time zone", .class = .datetime },
        .{ .name = "timetz", .class = .datetime },
        .{ .name = "timestamp", .class = .datetime },
        .{ .name = "timestamp with time zone", .class = .datetime },
        .{ .name = "timestamp without time zone", .class = .datetime },
        .{ .name = "timestamptz", .class = .datetime },
        .{ .name = "interval", .class = .any },
        .{ .name = "json", .class = .any },
        .{ .name = "jsonb", .class = .any },
        .{ .name = "xml", .class = .any },
    };
    for (table) |entry| {
        if (std.mem.eql(u8, declared, entry.name)) return entry.class;
    }
    return null;
}

fn sqliteNumberClass(text: []const u8) TypeClass {
    if (std.mem.startsWith(u8, text, "0x") or std.mem.startsWith(u8, text, "0X")) return .integer;
    for (text) |c| {
        if (c == '.' or c == 'e' or c == 'E') return .real;
    }
    return .integer;
}

fn postgresNumberClass(text: []const u8) TypeClass {
    if (std.mem.startsWith(u8, text, "0x") or std.mem.startsWith(u8, text, "0X")) return .integer;
    var has_dot = false;
    for (text) |c| {
        if (c == 'e' or c == 'E') return .real;
        if (c == '.') has_dot = true;
    }
    return if (has_dot) .numeric else .integer;
}

fn contains(haystack: []const u8, needle: []const u8) bool {
    return std.mem.indexOf(u8, haystack, needle) != null;
}

/// SQLite semantics: type affinity, case-insensitive names,
/// rowid columns, bare columns allowed in aggregate queries.
pub const sqlite: Dialect = .{
    .name = "sqlite",
    .mode = .sqlite,
    .quoted_names_case_sensitive = false,
    .strict_types = false,
    .aliases_in_having = true,
    .aliases_in_where = true,
    .group_by_prefers_input = true,
    .group_by_ordinals = true,
    .scalar_subquery_multi_col_error = true,
    .rowid_columns = true,
    .primary_key_implies_not_null = false,
    .known_schemas = &.{ main_schema_name, temp_schema_name },
    .class_of_declared = sqliteClassOfDeclared,
    .class_of_number_literal = sqliteNumberClass,
};

/// PostgreSQL semantics: strict operator typing, quoted
/// identifiers are case-sensitive, no rowid, primary keys
/// imply NOT NULL.
pub const postgres: Dialect = .{
    .name = "postgres",
    .mode = .postgres,
    .quoted_names_case_sensitive = true,
    .strict_types = true,
    .aliases_in_having = false,
    .aliases_in_where = false,
    .group_by_prefers_input = true,
    .group_by_ordinals = true,
    .scalar_subquery_multi_col_error = true,
    .rowid_columns = false,
    .primary_key_implies_not_null = true,
    .known_schemas = &.{"public"},
    .class_of_declared = postgresClassOfDeclared,
    .class_of_number_literal = postgresNumberClass,
};

test "sqlite affinity mapping follows the documented rules" {
    const cases = [_]struct { declared: []const u8, class: TypeClass }{
        .{ .declared = "integer", .class = .integer },
        .{ .declared = "bigint", .class = .integer },
        .{ .declared = "varchar", .class = .text },
        .{ .declared = "text", .class = .text },
        .{ .declared = "blob", .class = .blob },
        .{ .declared = "", .class = .any },
        .{ .declared = "double precision", .class = .real },
        .{ .declared = "numeric", .class = .numeric },
        .{ .declared = "boolean", .class = .boolean },
        .{ .declared = "datetime", .class = .datetime },
        .{ .declared = "point", .class = .integer }, // contains "int": affinity quirk, by design
    };
    for (cases) |c| {
        try std.testing.expectEqual(c.class, sqlite.class_of_declared(c.declared).?);
    }
}

test "postgres type mapping knows core types and rejects others" {
    try std.testing.expectEqual(TypeClass.integer, postgres.class_of_declared("bigint").?);
    try std.testing.expectEqual(TypeClass.text, postgres.class_of_declared("character varying").?);
    try std.testing.expectEqual(TypeClass.datetime, postgres.class_of_declared("timestamp with time zone").?);
    try std.testing.expectEqual(@as(?TypeClass, null), postgres.class_of_declared("point"));
}

test "name keys fold per dialect" {
    var buf: [64]u8 = undefined;
    try std.testing.expectEqualStrings("people", sqlite.nameKey("People", true, &buf));
    try std.testing.expectEqualStrings("people", postgres.nameKey("People", false, &buf));
    try std.testing.expectEqualStrings("People", postgres.nameKey("People", true, &buf));
}
