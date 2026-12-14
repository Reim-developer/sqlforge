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
//! Two dialects ship: `sqlite` (type-affinity semantics,
//! mirroring SQLite prepare verdicts) and `postgres`
//! (PostgreSQL prepare-stage semantics: parse analysis decides
//! types and names, so the checker mirrors those verdicts).
//! Each behavior that differs is its own field, so a rule can
//! be verified against its engine independently of the rest.

const std = @import("std");
const dialect_mod = @import("dialect");
const mysql_charsets = @import("mysql_charsets.zig");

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
    /// JSON and JSONB values (PostgreSQL).
    json,
    /// UUID values (PostgreSQL).
    uuid,
    /// Array values; the element class travels separately
    /// where the model knows it.
    array,
    /// Interval values (PostgreSQL).
    interval,
    /// Money values (PostgreSQL): assignable with the
    /// numeric family, comparable only with money.
    money,
    /// A valid type outside the modeled classes (point,
    /// inet, bit, and the rest of pg_catalog). Matches
    /// only itself, any, parameters, and literals.
    other,
    any,

    /// True for the numeric family (integer, real, numeric),
    /// whose members are mutually comparable and assignable.
    pub fn isNumericFamily(class: TypeClass) bool {
        return class == .integer or class == .real or class == .numeric;
    }
};

/// How one typing surface is decided: at execution by
/// affinity conversion (SQLite), or at prepare time by
/// operator and cast resolution (PostgreSQL).
pub const TypingMode = enum { affinity, strict };

/// Which function catalog resolves function calls.
pub const FunctionCatalog = enum {
    /// The hand-maintained SQLite registry table.
    sqlite,
    /// The generated pg_catalog table (PostgreSQL 19.0).
    pg_catalog,
    /// The generated help-table catalog (MySQL 9.7).
    mysql_catalog,
};

/// How table-position function calls bind.
pub const TableFunctionMode = enum {
    /// Only the registered SQLite table-valued functions.
    sqlite_registry,
    /// Any pg_catalog function, with its return shape.
    pg_catalog,
    /// MySQL table functions are not modeled yet;
    /// calls bind unchecked.
    mysql_unchecked,
};

/// How ON CONFLICT targets are matched.
pub const UpsertTargetMode = enum {
    /// SQLite structural matching against unique indexes.
    sqlite_structural,
    /// PostgreSQL unique-index inference.
    pg_inference,
};

/// When foreign-key targets are validated.
pub const FkValidation = enum {
    /// At DML execution (SQLite).
    deferred,
    /// At CREATE/ALTER time (PostgreSQL).
    immediate,
};

/// When view bodies are validated.
pub const ViewBodyValidation = enum {
    /// At first use (SQLite).
    deferred,
    /// At CREATE VIEW time (PostgreSQL).
    immediate,
};

/// Which expressions count as deterministic in generated
/// columns, index expressions, and index predicates.
pub const DeterminismMode = enum {
    /// SQLite SQLITE_DETERMINISTIC classification.
    sqlite,
    /// PostgreSQL IMMUTABLE volatility only.
    immutable,
};

/// Generated-column and identity rules.
pub const GeneratedRules = enum {
    /// SQLite generated columns; loops follow SQLite timing.
    sqlite,
    /// PostgreSQL generated stored and identity columns.
    postgres,
};

/// How collation names are validated.
pub const CollationMode = enum {
    /// SQLite: resolved only where the collation is used.
    sqlite_at_use,
    /// PostgreSQL: resolved where written, against the
    /// pg_catalog collation set.
    pg_catalog_immediate,
    /// MySQL: resolved where written, against the
    /// server character set and collation catalog.
    mysql_catalog,
};

/// How unnamed result columns are named.
pub const ResultNaming = enum {
    /// The expression source text (SQLite).
    source_text,
    /// Column name, function name, or ?column? (PostgreSQL).
    postgres,
};

/// Which columns an INSERT without a column list targets.
pub const InsertTargets = enum {
    /// The non-generated columns, exactly (SQLite).
    non_generated,
    /// A positional prefix of all columns (PostgreSQL).
    positional,
};

/// Which object kinds share one schema namespace.
pub const ObjectNamespace = enum {
    /// Tables, views, indexes, and triggers share (SQLite).
    shared,
    /// Relations share; trigger names are per-table
    /// (PostgreSQL).
    postgres,
};

/// How EXTRACT is validated.
pub const ExtractMode = enum {
    /// Not a construct of the dialect; reported unchecked.
    unchecked,
    /// Source type checked; field validity is a runtime
    /// matter (PostgreSQL).
    postgres,
};

/// What the REGEXP operator resolves to.
pub const RegexpMode = enum {
    /// A user function a vanilla connection lacks (SQLite).
    user_function,
    /// A built-in operator (PostgreSQL).
    builtin_operator,
};

/// How duplicate result column names in a created relation
/// (view or CREATE TABLE AS) are handled.
pub const RelationColumnNaming = enum {
    /// Renamed with a :N suffix (SQLite).
    sqlite_rename,
    /// Rejected; a short column list renames a prefix and a
    /// long one is an arity error (PostgreSQL views).
    postgres,
};

/// How declared type names are resolved.
pub const TypeCatalog = enum {
    /// Every name classifies by affinity (SQLite).
    affinity,
    /// Names resolve against the pg_catalog type set;
    /// unknown names are rejected (PostgreSQL).
    pg_catalog,
    /// Names resolve against the MySQL type set;
    /// unknown names are rejected.
    mysql_catalog,
};

/// A dialect definition: the seam between the checker core
/// and dialect-specific rules. Every field is one behavior,
/// verified against the modeled engine on its own.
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
    /// Comparison operand typing.
    comparison_typing: TypingMode,
    /// Assignment (INSERT/UPDATE/DEFAULT) typing.
    assignment_typing: TypingMode,
    /// Arithmetic, LIKE, and pattern operator typing.
    operator_typing: TypingMode,
    /// LIMIT/OFFSET/FETCH expression typing.
    limit_typing: TypingMode,
    /// Explicit CAST compatibility typing.
    cast_typing: TypingMode,
    /// Boolean contexts (WHERE, HAVING, ON, NOT, AND/OR,
    /// CASE WHEN, CHECK, FILTER, IS TRUE) require boolean.
    boolean_operands_strict: bool,
    /// Ungrouped columns in aggregate queries are errors.
    grouped_columns_required: bool,
    /// HAVING requires an aggregate query (SQLite).
    having_requires_aggregate: bool,
    /// Unknown declared/cast type names are rejected.
    unknown_type_reject: bool,
    /// A column definition must declare a type.
    column_type_required: bool,
    /// String literals coerced to a typed context are
    /// validated against that type at prepare time.
    literal_validation_strict: bool,
    /// A column named twice in an INSERT list or assigned
    /// twice in one UPDATE is rejected.
    duplicate_dml_targets_reject: bool,
    /// ON CONFLICT DO UPDATE requires a conflict target.
    upsert_do_update_requires_target: bool,
    /// DISTINCT in a function call requires an aggregate.
    distinct_requires_aggregate: bool,
    /// min/max with several arguments are scalar (SQLite);
    /// otherwise they are aggregates at any arity.
    minmax_scalar_multi_arg: bool,
    /// A subquery in FROM must have an alias.
    subquery_alias_required: bool,
    /// ORDER BY/LIMIT on a compound arm are misplaced.
    compound_arm_clauses_reject: bool,
    /// A double-quoted name matching no column reads as a
    /// string literal (SQLite fallback).
    double_quoted_string_fallback: bool,
    /// DEFAULT expressions are type-checked against the
    /// column at CREATE/ALTER time.
    default_type_checked: bool,
    /// Dropping a table or view with dependents is rejected
    /// unless CASCADE is written.
    drop_dependent_reject: bool,
    /// SELECT INTO target creation is validated (the target
    /// must not already exist).
    select_into_validation: bool,
    /// A data-modifying CTE must have RETURNING.
    dml_cte_returning_required: bool,
    /// DISTINCT ON expressions must match the initial
    /// ORDER BY expressions.
    distinct_on_order_rule: bool,
    /// A gap in $n parameter numbering is rejected because
    /// the missing parameter type cannot be determined.
    param_gap_reject: bool,
    /// Two FROM bindings with the same name are rejected.
    duplicate_from_binding_reject: bool,
    /// A table must keep at least one non-generated column.
    stored_column_required: bool,
    /// ADD COLUMN may not declare UNIQUE.
    alter_add_unique_reject: bool,
    /// ADD COLUMN may not declare PRIMARY KEY.
    alter_add_pk_reject: bool,
    /// DROP COLUMN may not drop the only column.
    drop_only_column_reject: bool,
    /// DROP COLUMN may not drop a primary-key column.
    drop_pk_column_reject: bool,
    /// VACUUM names a table whose existence is validated.
    vacuum_target_validation: bool,
    /// Trigger UPDATE OF columns are validated at CREATE.
    trigger_update_of_validation: bool,
    /// Trigger WHEN expressions are validated at CREATE.
    trigger_when_validation: bool,
    /// Simple views are auto-updatable (PostgreSQL).
    view_updatable_dml: bool,
    /// Tables expose the PostgreSQL system columns (ctid,
    /// xmin, xmax, cmin, cmax, tableoid).
    pg_system_columns: bool,
    /// Catalog schema relations (pg_catalog,
    /// information_schema) bind with unknown columns and
    /// an unchecked note instead of an unknown-table error.
    catalog_schemas_unchecked: bool,
    /// A schema-qualified function call resolves only in
    /// the catalog schema; other schemas name user
    /// functions outside the modeled catalog.
    function_qualifier_catalog_only: bool,
    /// A recursive CTE's explicit column list takes its
    /// classes from the anchor branch.
    cte_recursive_anchor_types: bool,
    /// Locking clauses (FOR UPDATE and kin) are
    /// validated: target relations, OF names, and
    /// the aggregate/distinct/grouping exclusions.
    locking_validation: bool,
    /// Recursive SEARCH and CYCLE clauses are
    /// validated and their added columns modeled.
    recursive_search_cycle_validation: bool,
    /// TABLESAMPLE methods, arity, argument scope,
    /// and target kind are validated.
    tablesample_validation: bool,
    /// ORDER BY USING operators are validated as
    /// ordering operators for the ordered type.
    order_using_validation: bool,
    /// A qualified star names one FROM binding:
    /// `schema.table.*` is not a binding reference.
    qualified_star_single_name: bool,
    /// STRICT-table datatype rules apply (SQLite).
    strict_table_rules: bool,
    /// Output aliases are visible in HAVING as a fallback
    /// when no input column matches (SQLite extension).
    aliases_in_having: bool,
    /// Output aliases are visible in WHERE as a fallback
    /// when no input column matches (SQLite extension).
    aliases_in_where: bool,
    /// GROUP BY name resolution prefers input columns over
    /// output aliases; otherwise aliases win. Both shipped
    /// dialects prefer input columns.
    group_by_prefers_input: bool,
    /// GROUP BY accepts ordinal references to select items.
    group_by_ordinals: bool,
    /// A scalar subquery returning more than one column is
    /// an error.
    scalar_subquery_multi_col_error: bool,
    /// Tables expose implicit rowid columns (SQLite).
    rowid_columns: bool,
    /// A primary key implies NOT NULL for every column
    /// (PostgreSQL). SQLite implies it only for INTEGER
    /// PRIMARY KEY and STRICT tables.
    primary_key_implies_not_null: bool,
    /// Which function catalog resolves calls.
    function_catalog: FunctionCatalog,
    /// How table-position function calls bind.
    table_function_mode: TableFunctionMode,
    /// How ON CONFLICT targets are matched.
    upsert_target_mode: UpsertTargetMode,
    /// When foreign-key targets are validated.
    fk_validation: FkValidation,
    /// When view bodies are validated.
    view_body_validation: ViewBodyValidation,
    /// Deterministic-expression classification.
    determinism_mode: DeterminismMode,
    /// Generated-column and identity rules.
    generated_rules: GeneratedRules,
    /// Collation name validation.
    collation_mode: CollationMode,
    /// Result column naming.
    result_naming: ResultNaming,
    /// INSERT implicit target columns.
    insert_targets: InsertTargets,
    /// Object namespace sharing.
    object_namespace: ObjectNamespace,
    /// EXTRACT validation.
    extract_mode: ExtractMode,
    /// REGEXP operator resolution.
    regexp_mode: RegexpMode,
    /// Duplicate column naming in created relations.
    relation_column_naming: RelationColumnNaming,
    /// Declared type name resolution.
    type_catalog: TypeCatalog,
    /// Most columns in one table; null for no modeled bound.
    max_table_columns: ?u32,
    /// Most columns in one result set; null for no bound.
    max_result_columns: ?u32,
    /// Most counted arms in one compound query.
    max_compound_arms: ?u32,
    /// Most leaf terms in one FROM clause.
    max_from_terms: ?u32,
    /// Most tables in one join.
    max_join_tables: ?u32,
    /// Most arguments in one function call.
    max_function_args: ?u32,
    /// Most columns in one index, INCLUDE columns
    /// counted; null for no modeled bound.
    max_index_columns: ?u32,
    /// Schema qualifiers that name modeled relations, in
    /// match-key form.
    known_schemas: []const []const u8,
    /// The permanent schema qualifier, in match-key form.
    main_schema: []const u8,
    /// The temporary schema qualifier, in match-key form.
    temp_schema: []const u8,
    /// Catalog schema qualifiers whose relations are not
    /// modeled, in match-key form.
    catalog_schemas: []const []const u8,
    /// Known collation names. Matching folds case unless
    /// `collation_case_sensitive` is set.
    known_collations: []const []const u8,
    /// Known character set names (MySQL); empty where
    /// the dialect has no character set catalog.
    known_charsets: []const []const u8 = &.{},
    /// Collation names match case-sensitively after the
    /// written name's own folding (PostgreSQL).
    collation_case_sensitive: bool,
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

    /// True when `key` (already in match-key form) names a
    /// modeled schema.
    pub fn isKnownSchema(self: Dialect, key: []const u8) bool {
        for (self.known_schemas) |s| {
            if (std.mem.eql(u8, s, key)) return true;
        }
        return false;
    }

    /// True when `key` (already in match-key form) names a
    /// catalog schema whose relations are not modeled.
    pub fn isCatalogSchema(self: Dialect, key: []const u8) bool {
        for (self.catalog_schemas) |s| {
            if (std.mem.eql(u8, s, key)) return true;
        }
        return false;
    }

    /// True when `name` is a known collation under this
    /// dialect. The caller passes the name after the
    /// written form's own folding (unquoted names fold to
    /// the match key; quoted names keep their case).
    pub fn isKnownCollation(self: Dialect, name: []const u8) bool {
        for (self.known_collations) |c| {
            if (self.collation_case_sensitive) {
                if (std.mem.eql(u8, c, name)) return true;
            } else if (std.ascii.eqlIgnoreCase(c, name)) return true;
        }
        return false;
    }

    /// True when a character set name resolves.
    pub fn isKnownCharset(self: Dialect, name: []const u8) bool {
        for (self.known_charsets) |c| {
            if (std.ascii.eqlIgnoreCase(c, name)) return true;
        }
        return false;
    }

    /// The character set a collation belongs to, when
    /// the dialect catalogs collations (MySQL).
    pub fn collationCharset(self: Dialect, name: []const u8) ?[]const u8 {
        if (self.collation_mode != .mysql_catalog) return null;
        for (mysql_charsets.collations) |c| {
            if (std.ascii.eqlIgnoreCase(c.name, name))
                return c.charset;
        }
        return null;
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

/// PostgreSQL core type mapping. The full pg_catalog type
/// set lives in the generated catalog (pg_catalog.zig);
/// this table covers the types whose class is more specific
/// than `any`, plus multiword spellings the catalog lists
/// under their internal names.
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
        .{ .name = "serial2", .class = .integer },
        .{ .name = "serial4", .class = .integer },
        .{ .name = "serial8", .class = .integer },
        .{ .name = "oid", .class = .integer },
        .{ .name = "xid", .class = .integer },
        .{ .name = "cid", .class = .integer },
        .{ .name = "tid", .class = .any },
        .{ .name = "real", .class = .real },
        .{ .name = "float4", .class = .real },
        .{ .name = "double precision", .class = .real },
        .{ .name = "float8", .class = .real },
        .{ .name = "float", .class = .real },
        .{ .name = "numeric", .class = .numeric },
        .{ .name = "decimal", .class = .numeric },
        .{ .name = "money", .class = .money },
        .{ .name = "boolean", .class = .boolean },
        .{ .name = "bool", .class = .boolean },
        .{ .name = "text", .class = .text },
        .{ .name = "varchar", .class = .text },
        .{ .name = "character varying", .class = .text },
        .{ .name = "char", .class = .text },
        .{ .name = "character", .class = .text },
        .{ .name = "bpchar", .class = .text },
        .{ .name = "name", .class = .text },
        .{ .name = "uuid", .class = .uuid },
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
        .{ .name = "interval", .class = .interval },
        .{ .name = "json", .class = .json },
        .{ .name = "jsonb", .class = .json },
        .{ .name = "xml", .class = .any },
    };
    for (table) |entry| {
        if (std.mem.eql(u8, declared, entry.name)) return entry.class;
    }
    return null;
}

/// MySQL core type mapping. The declared name is the
/// type-name words joined by spaces, lowercased, with
/// UNSIGNED and ZEROFILL carried as flags on the type
/// name rather than words. Unknown names return null;
/// the checker rejects them, as MySQL does.
fn mysqlClassOfDeclared(declared: []const u8) ?TypeClass {
    const Map = struct { name: []const u8, class: TypeClass };
    const table = [_]Map{
        .{ .name = "tinyint", .class = .integer },
        .{ .name = "smallint", .class = .integer },
        .{ .name = "mediumint", .class = .integer },
        .{ .name = "int", .class = .integer },
        .{ .name = "integer", .class = .integer },
        .{ .name = "bigint", .class = .integer },
        .{ .name = "int1", .class = .integer },
        .{ .name = "int2", .class = .integer },
        .{ .name = "int3", .class = .integer },
        .{ .name = "int4", .class = .integer },
        .{ .name = "int8", .class = .integer },
        .{ .name = "middleint", .class = .integer },
        .{ .name = "serial", .class = .integer },
        .{ .name = "bool", .class = .boolean },
        .{ .name = "boolean", .class = .boolean },
        .{ .name = "decimal", .class = .numeric },
        .{ .name = "dec", .class = .numeric },
        .{ .name = "numeric", .class = .numeric },
        .{ .name = "fixed", .class = .numeric },
        .{ .name = "float", .class = .real },
        .{ .name = "float4", .class = .real },
        .{ .name = "double", .class = .real },
        .{ .name = "double precision", .class = .real },
        .{ .name = "float8", .class = .real },
        .{ .name = "real", .class = .real },
        .{ .name = "bit", .class = .other },
        .{ .name = "date", .class = .datetime },
        .{ .name = "datetime", .class = .datetime },
        .{ .name = "timestamp", .class = .datetime },
        .{ .name = "time", .class = .datetime },
        .{ .name = "year", .class = .integer },
        .{ .name = "char", .class = .text },
        .{ .name = "character", .class = .text },
        .{ .name = "varchar", .class = .text },
        .{ .name = "character varying", .class = .text },
        .{ .name = "national varchar", .class = .text },
        .{ .name = "national character varying", .class = .text },
        .{ .name = "nchar", .class = .text },
        .{ .name = "national char", .class = .text },
        .{ .name = "national character", .class = .text },
        .{ .name = "nvarchar", .class = .text },
        .{ .name = "binary", .class = .blob },
        .{ .name = "varbinary", .class = .blob },
        .{ .name = "tinyblob", .class = .blob },
        .{ .name = "blob", .class = .blob },
        .{ .name = "mediumblob", .class = .blob },
        .{ .name = "longblob", .class = .blob },
        .{ .name = "tinytext", .class = .text },
        .{ .name = "text", .class = .text },
        .{ .name = "mediumtext", .class = .text },
        .{ .name = "longtext", .class = .text },
        .{ .name = "enum", .class = .text },
        .{ .name = "set", .class = .text },
        .{ .name = "json", .class = .json },
        .{ .name = "geometry", .class = .other },
        .{ .name = "point", .class = .other },
        .{ .name = "linestring", .class = .other },
        .{ .name = "polygon", .class = .other },
        .{ .name = "multipoint", .class = .other },
        .{ .name = "multilinestring", .class = .other },
        .{ .name = "multipolygon", .class = .other },
        .{ .name = "geometrycollection", .class = .other },
        .{ .name = "long", .class = .text },
        .{ .name = "long varchar", .class = .text },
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
    if (std.mem.startsWith(u8, text, "0o") or std.mem.startsWith(u8, text, "0O")) return .integer;
    if (std.mem.startsWith(u8, text, "0b") or std.mem.startsWith(u8, text, "0B")) return .integer;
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
    .comparison_typing = .affinity,
    .assignment_typing = .affinity,
    .operator_typing = .affinity,
    .limit_typing = .affinity,
    .cast_typing = .affinity,
    .boolean_operands_strict = false,
    .grouped_columns_required = false,
    .having_requires_aggregate = true,
    .unknown_type_reject = false,
    .column_type_required = false,
    .literal_validation_strict = false,
    .duplicate_dml_targets_reject = false,
    .upsert_do_update_requires_target = false,
    .distinct_requires_aggregate = false,
    .minmax_scalar_multi_arg = true,
    .subquery_alias_required = false,
    .compound_arm_clauses_reject = true,
    .double_quoted_string_fallback = true,
    .default_type_checked = false,
    .drop_dependent_reject = false,
    .select_into_validation = false,
    .dml_cte_returning_required = false,
    .distinct_on_order_rule = false,
    .param_gap_reject = false,
    .duplicate_from_binding_reject = false,
    .stored_column_required = true,
    .alter_add_unique_reject = true,
    .alter_add_pk_reject = true,
    .drop_only_column_reject = true,
    .drop_pk_column_reject = true,
    .vacuum_target_validation = false,
    .trigger_update_of_validation = false,
    .trigger_when_validation = false,
    .view_updatable_dml = false,
    .pg_system_columns = false,
    .catalog_schemas_unchecked = false,
    .function_qualifier_catalog_only = false,
    .cte_recursive_anchor_types = false,
    .locking_validation = false,
    .recursive_search_cycle_validation = false,
    .tablesample_validation = false,
    .order_using_validation = false,
    .qualified_star_single_name = false,
    .strict_table_rules = true,
    .aliases_in_having = true,
    .aliases_in_where = true,
    .group_by_prefers_input = true,
    .group_by_ordinals = true,
    .scalar_subquery_multi_col_error = true,
    .rowid_columns = true,
    .primary_key_implies_not_null = false,
    .function_catalog = .sqlite,
    .table_function_mode = .sqlite_registry,
    .upsert_target_mode = .sqlite_structural,
    .fk_validation = .deferred,
    .view_body_validation = .deferred,
    .determinism_mode = .sqlite,
    .generated_rules = .sqlite,
    .collation_mode = .sqlite_at_use,
    .result_naming = .source_text,
    .insert_targets = .non_generated,
    .object_namespace = .shared,
    .extract_mode = .unchecked,
    .regexp_mode = .user_function,
    .relation_column_naming = .sqlite_rename,
    .type_catalog = .affinity,
    .max_table_columns = 2000,
    .max_result_columns = 2000,
    .max_compound_arms = 500,
    .max_from_terms = 200,
    .max_join_tables = 64,
    .max_function_args = 127,
    .max_index_columns = null,
    .known_schemas = &.{ main_schema_name, temp_schema_name },
    .main_schema = main_schema_name,
    .temp_schema = temp_schema_name,
    .catalog_schemas = &.{},
    .known_collations = &.{ "binary", "nocase", "rtrim" },
    .collation_case_sensitive = false,
    .class_of_declared = sqliteClassOfDeclared,
    .class_of_number_literal = sqliteNumberClass,
};

/// MySQL semantics (partial): coercive typing under
/// the default sql_mode, ONLY_FULL_GROUP_BY grouped
/// columns, derived tables require an alias, primary
/// keys imply NOT NULL, and the generated 9.7 function
/// catalog resolves calls. Charset and collation
/// validation, table functions, and several strictness
/// rules are not modeled yet; see docs/grammar.md.
pub const mysql: Dialect = .{
    .name = "mysql",
    .mode = .mysql,
    .quoted_names_case_sensitive = false,
    .comparison_typing = .affinity,
    .assignment_typing = .affinity,
    .operator_typing = .affinity,
    .limit_typing = .affinity,
    .cast_typing = .affinity,
    .boolean_operands_strict = false,
    .grouped_columns_required = true,
    .having_requires_aggregate = false,
    .unknown_type_reject = true,
    .column_type_required = true,
    .literal_validation_strict = false,
    .duplicate_dml_targets_reject = false,
    .upsert_do_update_requires_target = false,
    .distinct_requires_aggregate = true,
    .minmax_scalar_multi_arg = false,
    .subquery_alias_required = true,
    .compound_arm_clauses_reject = true,
    .double_quoted_string_fallback = false,
    .default_type_checked = false,
    .drop_dependent_reject = false,
    .select_into_validation = false,
    .dml_cte_returning_required = false,
    .distinct_on_order_rule = false,
    .param_gap_reject = false,
    .duplicate_from_binding_reject = true,
    .stored_column_required = false,
    .alter_add_unique_reject = false,
    .alter_add_pk_reject = false,
    .drop_only_column_reject = false,
    .drop_pk_column_reject = false,
    .vacuum_target_validation = false,
    .trigger_update_of_validation = false,
    .trigger_when_validation = false,
    .view_updatable_dml = false,
    .pg_system_columns = false,
    .catalog_schemas_unchecked = false,
    .function_qualifier_catalog_only = false,
    .cte_recursive_anchor_types = false,
    .locking_validation = false,
    .recursive_search_cycle_validation = false,
    .tablesample_validation = false,
    .order_using_validation = false,
    .qualified_star_single_name = false,
    .strict_table_rules = false,
    .aliases_in_having = true,
    .aliases_in_where = false,
    .group_by_prefers_input = true,
    .group_by_ordinals = true,
    .scalar_subquery_multi_col_error = true,
    .rowid_columns = false,
    .primary_key_implies_not_null = true,
    .function_catalog = .mysql_catalog,
    .table_function_mode = .mysql_unchecked,
    .upsert_target_mode = .sqlite_structural,
    .fk_validation = .immediate,
    .view_body_validation = .immediate,
    .determinism_mode = .sqlite,
    .generated_rules = .sqlite,
    .collation_mode = .mysql_catalog,
    .result_naming = .source_text,
    .insert_targets = .non_generated,
    .object_namespace = .shared,
    .extract_mode = .unchecked,
    .regexp_mode = .builtin_operator,
    .relation_column_naming = .sqlite_rename,
    .type_catalog = .mysql_catalog,
    .max_table_columns = 4096,
    .max_result_columns = null,
    .max_compound_arms = null,
    .max_from_terms = null,
    .max_join_tables = 61,
    .max_function_args = null,
    .max_index_columns = 16,
    .known_schemas = &.{ "information_schema", "mysql", "performance_schema", "sys" },
    .main_schema = "",
    .temp_schema = "",
    .catalog_schemas = &.{ "information_schema", "mysql", "performance_schema", "sys" },
    .known_collations = &mysql_charsets.collation_names,
    .known_charsets = &mysql_charsets.charset_names,
    .collation_case_sensitive = false,
    .class_of_declared = mysqlClassOfDeclared,
    .class_of_number_literal = sqliteNumberClass,
};

/// PostgreSQL semantics: prepare-stage typing, quoted
/// identifiers are case-sensitive, no rowid, primary keys
/// imply NOT NULL. The modeled environment is PostgreSQL
/// 19.0 with the public schema as the search-path head and
/// pg_temp for temporary relations; the function, type, and
/// collation catalogs are the pg_catalog sets of that
/// version (see pg_catalog.zig).
pub const postgres: Dialect = .{
    .name = "postgres",
    .mode = .postgres,
    .quoted_names_case_sensitive = true,
    .comparison_typing = .strict,
    .assignment_typing = .strict,
    .operator_typing = .strict,
    .limit_typing = .strict,
    .cast_typing = .strict,
    .boolean_operands_strict = true,
    .grouped_columns_required = true,
    .having_requires_aggregate = false,
    .unknown_type_reject = true,
    .column_type_required = true,
    .literal_validation_strict = true,
    .duplicate_dml_targets_reject = true,
    .upsert_do_update_requires_target = true,
    .distinct_requires_aggregate = true,
    .minmax_scalar_multi_arg = false,
    .subquery_alias_required = false,
    .compound_arm_clauses_reject = false,
    .double_quoted_string_fallback = false,
    .default_type_checked = true,
    .drop_dependent_reject = true,
    .select_into_validation = true,
    .dml_cte_returning_required = true,
    .distinct_on_order_rule = true,
    .param_gap_reject = true,
    .duplicate_from_binding_reject = true,
    .stored_column_required = false,
    .alter_add_unique_reject = false,
    .alter_add_pk_reject = false,
    .drop_only_column_reject = false,
    .drop_pk_column_reject = false,
    .vacuum_target_validation = true,
    .trigger_update_of_validation = true,
    .trigger_when_validation = true,
    .view_updatable_dml = true,
    .pg_system_columns = true,
    .catalog_schemas_unchecked = true,
    .function_qualifier_catalog_only = true,
    .cte_recursive_anchor_types = true,
    .locking_validation = true,
    .recursive_search_cycle_validation = true,
    .tablesample_validation = true,
    .order_using_validation = true,
    .qualified_star_single_name = true,
    .strict_table_rules = false,
    .aliases_in_having = false,
    .aliases_in_where = false,
    .group_by_prefers_input = true,
    .group_by_ordinals = true,
    .scalar_subquery_multi_col_error = true,
    .rowid_columns = false,
    .primary_key_implies_not_null = true,
    .function_catalog = .pg_catalog,
    .table_function_mode = .pg_catalog,
    .upsert_target_mode = .pg_inference,
    .fk_validation = .immediate,
    .view_body_validation = .immediate,
    .determinism_mode = .immutable,
    .generated_rules = .postgres,
    .collation_mode = .pg_catalog_immediate,
    .result_naming = .postgres,
    .insert_targets = .positional,
    .object_namespace = .postgres,
    .extract_mode = .postgres,
    .regexp_mode = .builtin_operator,
    .relation_column_naming = .postgres,
    .type_catalog = .pg_catalog,
    .max_table_columns = 1600,
    .max_result_columns = 1664,
    .max_compound_arms = null,
    .max_from_terms = null,
    .max_join_tables = null,
    .max_function_args = 100,
    .max_index_columns = 32,
    .known_schemas = &.{ "public", "pg_temp" },
    .main_schema = "public",
    .temp_schema = "pg_temp",
    .catalog_schemas = &.{ "pg_catalog", "information_schema" },
    .known_collations = &.{ "C", "C.utf8", "POSIX", "default", "ucs_basic", "unicode" },
    .collation_case_sensitive = true,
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
    try std.testing.expectEqual(TypeClass.json, postgres.class_of_declared("jsonb").?);
    try std.testing.expectEqual(TypeClass.uuid, postgres.class_of_declared("uuid").?);
    try std.testing.expectEqual(TypeClass.interval, postgres.class_of_declared("interval").?);
    try std.testing.expectEqual(@as(?TypeClass, null), postgres.class_of_declared("nosuchtype"));
}

test "name keys fold per dialect" {
    var buf: [64]u8 = undefined;
    try std.testing.expectEqualStrings("people", sqlite.nameKey("People", true, &buf));
    try std.testing.expectEqualStrings("people", postgres.nameKey("People", false, &buf));
    try std.testing.expectEqualStrings("People", postgres.nameKey("People", true, &buf));
}
