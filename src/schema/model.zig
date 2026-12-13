//! Schema data model: tables, columns, diagnostics, and
//! check reports. Derivation (derive.zig) builds schemas;
//! the checker (check.zig) validates statements against
//! them; both share these types.

const std = @import("std");
const span_mod = @import("span");
const mem = @import("mem");
const dialect_mod = @import("dialect.zig");

pub const Dialect = dialect_mod.Dialect;
pub const TypeClass = dialect_mod.TypeClass;
pub const Span = span_mod.Span;
pub const SmallVector = mem.SmallVector;

/// How a column is generated, when it is.
pub const GeneratedKind = enum {
    none,
    stored,
    virtual,
    identity_always,
    identity_by_default,
};

/// One column of a table or view.
pub const Column = struct {
    /// Display name as written in the DDL.
    name: []const u8,
    /// Match key under the schema's dialect (see
    /// `Dialect.nameKey`).
    key: []const u8,
    /// Declared type text (type-name words joined by spaces,
    /// lowercased), empty when no type was declared.
    declared: []const u8 = "",
    class: TypeClass = .any,
    nullable: bool = true,
    primary_key: bool = false,
    /// Generated columns (GENERATED ... AS, IDENTITY) reject
    /// direct writes of non-DEFAULT values.
    generated: bool = false,
    /// The generation form, when generated.
    generated_kind: GeneratedKind = .none,
    /// False for view columns that are not simple base-table
    /// column references (PostgreSQL auto-updatable views).
    updatable: bool = true,
    /// Element class when `class` is array.
    element_class: TypeClass = .any,
    has_default: bool = false,
    /// Hidden columns (virtual-table auxiliary columns)
    /// do not appear in star expansion or implicit
    /// INSERT target lists.
    hidden: bool = false,
    /// Source text of the generated-column expression,
    /// for ALTER DROP COLUMN dependency checks.
    generated_expr: []const u8 = "",
    /// Generated with STORED storage. Loops through
    /// stored columns are rejected at INSERT/UPDATE
    /// prepare, not at CREATE.
    generated_stored: bool = false,
    /// Declared collation sequence name as written,
    /// empty when none was declared (the effective
    /// collation is then BINARY).
    collation: []const u8 = "",
    /// Schema key of a schema-qualified column
    /// collation; empty when unqualified.
    collation_schema_key: []const u8 = "",
    /// Match key of the user-defined type or domain
    /// this column is declared with (PostgreSQL);
    /// empty for a catalog type. `type_schema_key`
    /// is its schema match key, empty for the main
    /// schema.
    type_key: []const u8 = "",
    type_schema_key: []const u8 = "",
    /// Foreign-data options of a foreign table
    /// column (PostgreSQL OPTIONS (...)).
    foreign_options: []const ForeignOption = &.{},
};

/// A column identity: a table match key and a column
/// match key as separate fields, so keys containing
/// '.' cannot collide the way a joined
/// "tablekey.colkey" string could.
pub const Identity = struct {
    table: []const u8,
    column: []const u8,
    /// Match key of the table's schema; empty for
    /// the main schema.
    schema: []const u8 = "",

    pub fn eql(self: Identity, other: Identity) bool {
        return std.mem.eql(u8, self.table, other.table) and
            std.mem.eql(u8, self.column, other.column) and
            std.mem.eql(u8, self.schema, other.schema);
    }
};

/// One table or view.
pub const Table = struct {
    name: []const u8,
    key: []const u8,
    /// Match key of the owning role when
    /// derivation recorded one (SET ROLE);
    /// empty for the default session owner.
    owner_key: []const u8 = "",
    columns: []const Column,
    without_rowid: bool = false,
    strict: bool = false,
    is_view: bool = false,
    /// True for a virtual table. Columns of the modeled
    /// modules (fts3, fts4, fts5, rtree, dbstat) are
    /// derived from the module arguments; other modules
    /// leave `columns` empty and column references
    /// resolve as unchecked.
    virtual: bool = false,
    /// The virtual table module name, when virtual.
    module: ?[]const u8 = null,
    /// Unique column sets (column match keys) declared
    /// by UNIQUE constraints and unique indexes. The
    /// primary key is derived from column flags.
    uniques: []const []const []const u8 = &.{},
    /// The relation's columns could not be determined
    /// (a view over an unresolvable body): references
    /// resolve as unchecked.
    unknown_columns: bool = false,
    /// The view body failed validation. SQLite accepts
    /// the CREATE VIEW and reports the error when the
    /// view is used, so uses of this relation fail.
    view_error: bool = false,
    /// The root diagnostic the view body failed with,
    /// kept so a use of the view reports the actual
    /// body error (SQLite: "error in view v: no such
    /// table: x"), not a generic placeholder.
    view_error_diag: ?Diagnostic = null,
    /// The relation lives in the temp schema and
    /// shadows a main-schema relation of the same name.
    temp: bool = false,
    /// CHECK constraint source texts, for ALTER DROP
    /// COLUMN dependency checks.
    checks: []const []const u8 = &.{},
    /// Column references of a view body, for ALTER
    /// DROP COLUMN dependency checks.
    view_refs: []const Identity = &.{},
    /// Foreign-key target references, for ALTER DROP
    /// COLUMN dependency checks.
    fk_refs: []const Identity = &.{},
    /// The relation rejects modification (dbstat).
    read_only: bool = false,
    /// Named constraints (primary key, unique, check,
    /// foreign key), for ON CONFLICT ON CONSTRAINT and
    /// DROP CONSTRAINT resolution.
    constraints: []const Constraint = &.{},
    /// True for a partitioned table (PARTITION BY).
    partitioned: bool = false,
    /// The partitioning strategy, when partitioned.
    partition_strategy: PartitionStrategy = .none,
    /// Partition key column match keys, in key order.
    /// Empty when a key item is an expression.
    partition_key_cols: []const []const u8 = &.{},
    /// Match key of the partitioned parent, when this
    /// table is a partition of one.
    partition_parent_key: []const u8 = "",
    /// True for a PostgreSQL auto-updatable view: DML is
    /// permitted, subject to per-column updatability.
    view_updatable: bool = false,
    /// True when the view carries a check
    /// option (PostgreSQL WITH CHECK OPTION or
    /// the check_option storage parameter).
    check_option: bool = false,
    /// Match key of the schema the relation lives in
    /// (PostgreSQL user schemas); empty for the main
    /// schema. Temporary relations carry `temp` and
    /// an empty schema key.
    schema_key: []const u8 = "",
    /// True for a materialized view
    /// (PostgreSQL): readable and truncatable,
    /// never directly writable.
    is_materialized_view: bool = false,
    /// True for a sequence relation binding
    /// (PostgreSQL): readable, never writable.
    is_sequence: bool = false,
    /// Match key of the partitioned parent's
    /// schema; empty for the main schema.
    partition_parent_schema_key: []const u8 = "",
    /// User functions a view body calls, as
    /// `schema.key` identities, for DROP FUNCTION
    /// dependency checks.
    view_function_keys: []const []const u8 = &.{},
    /// True for a foreign table (PostgreSQL):
    /// a relation bound to a foreign server.
    is_foreign: bool = false,
    /// Match key of the foreign server, when
    /// foreign.
    foreign_server_key: []const u8 = "",
    /// Foreign-data options of a foreign table
    /// (PostgreSQL OPTIONS (...)).
    foreign_options: []const ForeignOption = &.{},
    /// Match key of the table access method
    /// (PostgreSQL USING); empty for the
    /// default method.
    access_method_key: []const u8 = "",
    /// Match key of the tablespace the
    /// relation lives in (PostgreSQL
    /// TABLESPACE); empty for the default
    /// tablespace.
    tablespace_key: []const u8 = "",

    /// The column with this match key, if any.
    pub fn column(self: *const Table, key: []const u8) ?*const Column {
        for (self.columns) |*c| {
            if (std.mem.eql(u8, c.key, key)) return c;
        }
        return null;
    }

    /// True when the table has an INTEGER PRIMARY KEY column
    /// (a rowid alias under SQLite).
    pub fn hasIntegerPrimaryKey(self: *const Table) bool {
        var pk_count: usize = 0;
        var int_pk = false;
        for (self.columns) |c| {
            if (c.primary_key) {
                pk_count += 1;
                if (c.class == .integer) int_pk = true;
            }
        }
        return pk_count == 1 and int_pk;
    }
};

/// The partitioning strategy of a partitioned table.
pub const PartitionStrategy = enum { none, range, list, hash };

/// One named table constraint.
/// The kind of a named table constraint.
pub const ConstraintKind = enum { primary_key, unique, check, foreign_key, not_null };

pub const Constraint = struct {
    name: []const u8,
    key: []const u8,
    kind: ConstraintKind,
    /// Column match keys, for key constraints.
    columns: []const []const u8 = &.{},
    deferrable: bool = false,
    /// False for a NOT ENFORCED check
    /// constraint (PostgreSQL).
    enforced: bool = true,
};

/// One simple bound extracted from a partial-index or
/// inference predicate: `column op constant`, for
/// PostgreSQL predicate-implication matching.
/// The operator of a predicate bound.
pub const PredicateBoundOp = enum { lt, le, gt, ge, eq, is_not_null };

pub const PredicateBound = struct {
    column_key: []const u8,
    op: PredicateBoundOp,
    /// Constant text (numeric or quoted string content).
    value: []const u8 = "",
};

/// One modeled index: its name, owning table, and
/// column match keys (empty for expression indexes).
pub const Index = struct {
    name: []const u8,
    key: []const u8,
    table_key: []const u8,
    unique: bool = false,
    columns: []const []const u8 = &.{},
    /// Normalized partial-index predicate text, empty
    /// for non-partial indexes. Retained for ALTER
    /// dependency checks.
    where_text: []const u8 = "",
    /// Structural comparison key of the partial-index
    /// predicate (see predkey.zig), empty for
    /// non-partial indexes. UPSERT conflict-target
    /// matching compares the inference predicate's
    /// key against it, mirroring SQLite's
    /// sqlite3ExprCompare.
    where_key: []const u8 = "",
    /// The predicate could not be encoded into a
    /// comparison key; UPSERT matching against this
    /// index defers to unchecked.
    where_unknown: bool = false,
    /// Per-position expression source texts for
    /// expression index columns (empty for plain
    /// column positions, parallel to `columns`).
    expr_texts: []const []const u8 = &.{},
    /// Per-position structural comparison keys for
    /// expression index columns (empty for plain
    /// column positions and for expressions the
    /// encoder could not map, parallel to
    /// `columns`).
    expr_keys: []const []const u8 = &.{},
    /// Per-position explicit collation names from
    /// the index definition (empty when none was
    /// written, parallel to `columns`).
    collates: []const []const u8 = &.{},
    /// Per-position operator class names (empty when
    /// none was written, parallel to `columns`).
    opclasses: []const []const u8 = &.{},
    /// The index access method name, empty for the
    /// default method.
    method: []const u8 = "",
    /// Simple bounds of the partial-index predicate,
    /// for PostgreSQL inference implication.
    predicate_bounds: []const PredicateBound = &.{},
    /// The predicate is a conjunction of exactly the
    /// extracted bounds (no other conjuncts).
    predicate_bounds_complete: bool = false,
    /// Match key of the schema the index lives in
    /// (the owning table's schema); empty for the
    /// main schema.
    schema_key: []const u8 = "",
    /// Match key of the tablespace the index
    /// lives in (PostgreSQL TABLESPACE); empty
    /// for the default tablespace.
    tablespace_key: []const u8 = "",
};

/// One modeled trigger: its name, owning table,
/// timing, and events. INSTEAD OF triggers make
/// their view writable for the covered events.
pub const Trigger = struct {
    name: []const u8,
    key: []const u8,
    table_key: []const u8,
    instead_of: bool = false,
    on_insert: bool = false,
    on_update: bool = false,
    on_delete: bool = false,
    /// Match key of the owning table's schema;
    /// empty for the main schema.
    table_schema_key: []const u8 = "",
};

/// One user schema (PostgreSQL `CREATE SCHEMA`).
/// The modeled schemas `public` and `pg_temp`, and
/// the catalog schemas, are dialect constants and
/// are not listed here.
pub const UserSchema = struct {
    name: []const u8,
    key: []const u8,
    /// Match key of the owning role when
    /// derivation recorded one (SET ROLE);
    /// empty for the default session owner.
    owner_key: []const u8 = "",
};

/// One installed extension (PostgreSQL
/// `CREATE EXTENSION`).
pub const Extension = struct {
    name: []const u8,
    key: []const u8,
    /// Match key of the owning role when
    /// derivation recorded one (SET ROLE);
    /// empty for the default session owner.
    owner_key: []const u8 = "",
    /// Match key of the schema its objects were
    /// installed into; empty for the main schema.
    schema_key: []const u8 = "",
    /// Member object identities added with
    /// ALTER EXTENSION ... ADD, as
    /// "kind:schema:key" strings.
    members: []const []const u8 = &.{},
};

/// One sequence (PostgreSQL `CREATE SEQUENCE`, and
/// the sequences `serial` and identity columns
/// create implicitly). Sequences share the
/// relation namespace with tables, views, and
/// indexes.
pub const Sequence = struct {
    name: []const u8,
    key: []const u8,
    /// Match key of the owning role when
    /// derivation recorded one (SET ROLE);
    /// empty for the default session owner.
    owner_key: []const u8 = "",
    /// Match key of its schema; empty for the main
    /// schema. Temporary sequences carry `temp`.
    schema_key: []const u8 = "",
    temp: bool = false,
    /// The `OWNED BY` column, when one is recorded:
    /// dropping that table drops the sequence.
    owned_by_table_key: []const u8 = "",
    owned_by_table_schema_key: []const u8 = "",
    owned_by_column_key: []const u8 = "",
};

/// One parameter of a user function or procedure.
pub const FunctionParam = struct {
    /// Display name, empty when unnamed.
    name: []const u8 = "",
    /// Match key of the name, empty when unnamed.
    key: []const u8 = "",
    mode: enum { in, out, inout, variadic } = .in,
    class: TypeClass = .any,
    element_class: TypeClass = .any,
    /// Declared type text (words joined, lowercased).
    declared: []const u8 = "",
    /// Canonical type identity for signature
    /// matching: the catalog type name for a catalog
    /// type, or `schema.key` for a user type, with
    /// one `[]` suffix per array dimension.
    type_id: []const u8 = "",
    has_default: bool = false,
};

/// One user function or procedure (PostgreSQL
/// `CREATE FUNCTION` / `CREATE PROCEDURE`).
/// Overloads share a name and differ by the
/// identity argument types (IN, INOUT, and
/// VARIADIC parameters).
pub const UserFunction = struct {
    name: []const u8,
    key: []const u8,
    /// Match key of the owning role when
    /// derivation recorded one (SET ROLE);
    /// empty for the default session owner.
    owner_key: []const u8 = "",
    /// Match key of its schema; empty for the main
    /// schema.
    schema_key: []const u8 = "",
    procedure: bool = false,
    params: []const FunctionParam = &.{},
    return_class: TypeClass = .any,
    return_element_class: TypeClass = .any,
    /// Declared return type text; `void`, `trigger`,
    /// and `record` keep their spellings.
    return_declared: []const u8 = "",
    return_type_id: []const u8 = "",
    returns_setof: bool = false,
    /// Result columns of a `RETURNS TABLE` function,
    /// or of OUT parameters; empty otherwise.
    returns_table: []const Column = &.{},
    /// STRICT / RETURNS NULL ON NULL INPUT.
    strict: bool = false,
    volatility: enum { immutable, stable, volatile_ } = .volatile_,
    /// Language match key (`sql`, `plpgsql`, and
    /// the rest), for extension dependency checks.
    language_key: []const u8 = "",
    /// True for a CREATE AGGREGATE record, which
    /// is callable like a function.
    aggregate: bool = false,
};

/// One user-defined type or domain (PostgreSQL
/// `CREATE TYPE` / `CREATE DOMAIN`).
pub const UserType = struct {
    name: []const u8,
    key: []const u8,
    /// Match key of the owning role when
    /// derivation recorded one (SET ROLE);
    /// empty for the default session owner.
    owner_key: []const u8 = "",
    /// Match key of its schema; empty for the main
    /// schema.
    schema_key: []const u8 = "",
    kind: enum { composite, enum_, range, domain, shell, base, extension },
    /// The type class of values of this type: the
    /// base class for a domain, `other` otherwise.
    class: TypeClass = .other,
    element_class: TypeClass = .any,
    /// Base type text of a domain, or subtype text
    /// of a range.
    base_declared: []const u8 = "",
    base_type_id: []const u8 = "",
    /// Composite attributes, in declaration order.
    attrs: []const Column = &.{},
    /// Enum labels, in declaration order.
    labels: []const []const u8 = &.{},
    /// A domain declared NOT NULL.
    not_null: bool = false,
    /// A domain with a DEFAULT expression.
    has_default: bool = false,
    /// Match keys of named domain constraints.
    constraint_keys: []const []const u8 = &.{},
    /// The type accepts type parameters, as the
    /// `vector` extension type does.
    type_params: bool = false,
    /// Physical storage properties, as a base-type
    /// definition declares them and a LIKE option
    /// copies them: internal length (-1 variable,
    /// -2 a null-terminated string), passed by
    /// value, alignment (c, s, i, or d), storage
    /// (p, e, x, or m), and collatability.
    internal_length: i16 = -1,
    passed_by_value: bool = false,
    alignment: u8 = 'i',
    storage: u8 = 'p',
    collatable: bool = false,
};

/// One operator class or family (PostgreSQL
/// `CREATE OPERATOR CLASS` / `FAMILY`).
pub const OperatorClass = struct {
    name: []const u8,
    key: []const u8,
    /// Match key of the owning role when
    /// derivation recorded one (SET ROLE);
    /// empty for the default session owner.
    owner_key: []const u8 = "",
    schema_key: []const u8 = "",
    /// Access method match key (`btree`, `hash`,
    /// and the rest).
    method_key: []const u8 = "",
    /// True for an operator family.
    family: bool = false,
    /// True for a DEFAULT operator class.
    is_default: bool = false,
    /// Family members added with ALTER
    /// OPERATOR FAMILY ... ADD, as
    /// "operator:strategy:type,type" or
    /// "function:strategy:type,type" strings.
    members: []const []const u8 = &.{},
};

/// One role (PostgreSQL `CREATE ROLE` / `USER` /
/// `GROUP`). The bootstrap superuser and the
/// predefined roles are catalog constants and are
/// not listed here.
pub const Role = struct {
    name: []const u8,
    key: []const u8,
    login: bool = false,
    superuser: bool = false,
};

/// One row-level-security policy (PostgreSQL
/// `CREATE POLICY`), bound to its table.
pub const Policy = struct {
    name: []const u8,
    key: []const u8,
    table_key: []const u8,
    table_schema_key: []const u8 = "",
};

/// One rewrite rule (PostgreSQL `CREATE RULE`),
/// bound to its relation.
pub const Rule = struct {
    name: []const u8,
    key: []const u8,
    table_key: []const u8,
    table_schema_key: []const u8 = "",
    event: enum { select, insert, update, delete } = .insert,
    instead: bool = false,
};

/// One user cast (PostgreSQL `CREATE CAST`).
/// Type identities are canonical type ids:
/// internal pg_type names for catalog types,
/// `schema.key` for user types, with one `[]`
/// suffix per array dimension.
pub const Cast = struct {
    source_id: []const u8,
    target_id: []const u8,
};

/// One user operator (PostgreSQL
/// `CREATE OPERATOR`). Operand identities are
/// canonical type ids as on `Cast`; an empty
/// left identity is a prefix operator.
pub const Operator = struct {
    schema_key: []const u8 = "",
    text: []const u8,
    left_id: []const u8 = "",
    right_id: []const u8,
};

/// One user aggregate (PostgreSQL
/// `CREATE AGGREGATE`). Argument identities are
/// canonical type ids; `ordered_ids` are the
/// WITHIN GROUP argument types of an
/// ordered-set aggregate.
pub const Aggregate = struct {
    name: []const u8,
    key: []const u8,
    /// Match key of the owning role when
    /// derivation recorded one (SET ROLE);
    /// empty for the default session owner.
    owner_key: []const u8 = "",
    schema_key: []const u8 = "",
    arg_ids: []const []const u8 = &.{},
    ordered_ids: []const []const u8 = &.{},
    star: bool = false,
};

/// One publication (PostgreSQL
/// `CREATE PUBLICATION`). Table members carry
/// their column lists; schema members are schema
/// match keys (empty for the main schema).
pub const Publication = struct {
    name: []const u8,
    key: []const u8,
    owner_key: []const u8 = "",
    all_tables: bool = false,
    all_sequences: bool = false,
    tables: []const TableMember = &.{},
    schemas: []const []const u8 = &.{},
    except_tables: []const Identity = &.{},

    pub const TableMember = struct {
        table_key: []const u8,
        schema_key: []const u8 = "",
        columns: []const []const u8 = &.{},
    };
};

/// One subscription (PostgreSQL
/// `CREATE SUBSCRIPTION`). Publication names are
/// remote and unchecked; the modeled state is
/// the local enabled and slot state and the
/// foreign server, when the SERVER form was
/// used.
pub const Subscription = struct {
    name: []const u8,
    key: []const u8,
    owner_key: []const u8 = "",
    publications: []const []const u8 = &.{},
    enabled: bool = true,
    has_slot: bool = true,
    server_key: []const u8 = "",
};

/// One foreign-data option: a name and its
/// string value, as modeled on a wrapper,
/// server, user mapping, foreign table, or
/// foreign column.
pub const ForeignOption = struct {
    name: []const u8,
    key: []const u8,
    value: []const u8,
};

/// One foreign data wrapper (PostgreSQL
/// `CREATE FOREIGN DATA WRAPPER`).
pub const ForeignDataWrapper = struct {
    name: []const u8,
    key: []const u8,
    owner_key: []const u8 = "",
    options: []const ForeignOption = &.{},
};

/// One foreign server (PostgreSQL
/// `CREATE SERVER`), bound to its wrapper.
pub const ForeignServer = struct {
    name: []const u8,
    key: []const u8,
    owner_key: []const u8 = "",
    fdw_key: []const u8,
    options: []const ForeignOption = &.{},
};

/// One user mapping (PostgreSQL
/// `CREATE USER MAPPING`). An empty role key
/// is the PUBLIC mapping.
pub const UserMapping = struct {
    role_key: []const u8,
    server_key: []const u8,
    options: []const ForeignOption = &.{},
};

/// One access method (PostgreSQL
/// `CREATE ACCESS METHOD`). The built-in
/// methods are catalog constants and are not
/// listed here.
pub const AccessMethod = struct {
    name: []const u8,
    key: []const u8,
    /// Access methods carry no owner in
    /// PostgreSQL; the field keeps the
    /// owned-object sweeps uniform and stays
    /// empty.
    owner_key: []const u8 = "",
    kind: Kind = .index,

    pub const Kind = enum { index, table };
};

/// One procedural language (PostgreSQL
/// `CREATE LANGUAGE`). The built-in languages
/// are catalog constants and are not listed
/// here.
pub const Language = struct {
    name: []const u8,
    key: []const u8,
    owner_key: []const u8 = "",
    trusted: bool = false,
};

/// One tablespace (PostgreSQL
/// `CREATE TABLESPACE`). The built-in
/// tablespaces are catalog constants and are
/// not listed here.
pub const Tablespace = struct {
    name: []const u8,
    key: []const u8,
    owner_key: []const u8 = "",
};

/// One collation (PostgreSQL
/// `CREATE COLLATION`). The catalog collations
/// are constants and are not listed here.
pub const Collation = struct {
    name: []const u8,
    key: []const u8,
    owner_key: []const u8 = "",
    schema_key: []const u8 = "",
    provider: Provider = .libc,
    deterministic: bool = true,

    pub const Provider = enum { libc, icu };
};

/// One conversion (PostgreSQL
/// `CREATE CONVERSION`). The catalog
/// conversions are constants and are not
/// listed here.
pub const Conversion = struct {
    name: []const u8,
    key: []const u8,
    owner_key: []const u8 = "",
    schema_key: []const u8 = "",
    is_default: bool = false,
    source_encoding: []const u8 = "",
    target_encoding: []const u8 = "",
};

/// One database (PostgreSQL
/// `CREATE DATABASE`). The preinstalled
/// databases are catalog constants and are not
/// listed here.
pub const Database = struct {
    name: []const u8,
    key: []const u8,
    owner_key: []const u8 = "",
    is_template: bool = false,
    allow_connections: bool = true,
    connection_limit: i64 = -1,
    tablespace_key: []const u8 = "",
};

/// One event trigger (PostgreSQL
/// `CREATE EVENT TRIGGER`).
pub const EventTrigger = struct {
    name: []const u8,
    key: []const u8,
    owner_key: []const u8 = "",
    function_key: []const u8 = "",
    function_schema_key: []const u8 = "",
    event: []const u8 = "",
};

/// One extended statistics object
/// (PostgreSQL `CREATE STATISTICS`).
pub const Statistics = struct {
    name: []const u8,
    key: []const u8,
    owner_key: []const u8 = "",
    schema_key: []const u8 = "",
    table_key: []const u8 = "",
    table_schema_key: []const u8 = "",
};

/// One text search object (PostgreSQL CREATE
/// TEXT SEARCH CONFIGURATION, DICTIONARY,
/// PARSER, or TEMPLATE). The catalog objects
/// are constants and are not listed here. A
/// configuration records its parser identity
/// and its token mappings; a dictionary
/// records its template identity. Identities
/// are schema match keys (empty for the main
/// schema, "pg_catalog" for a catalog object)
/// paired with the object match key.
pub const TextSearchObject = struct {
    kind: Kind,
    name: []const u8,
    key: []const u8,
    owner_key: []const u8 = "",
    schema_key: []const u8 = "",
    /// Parser identity of a configuration, or
    /// template identity of a dictionary.
    bound_key: []const u8 = "",
    bound_schema_key: []const u8 = "",
    mappings: []const Mapping = &.{},

    pub const Kind = enum {
        configuration,
        dictionary,
        parser,
        template,
    };

    /// One token mapping of a configuration:
    /// the token type and the dictionary
    /// identities in written order, each
    /// "schema.key" with an empty schema part
    /// for the main schema.
    pub const Mapping = struct {
        token: []const u8,
        dictionaries: []const []const u8 = &.{},
    };
};

/// One transform (PostgreSQL CREATE
/// TRANSFORM): a type identity and a language
/// match key.
pub const Transform = struct {
    type_id: []const u8,
    language_key: []const u8,
};

/// One prepared statement (PostgreSQL
/// `PREPARE`), with its parameter type
/// identities and result columns.
pub const Prepared = struct {
    name: []const u8,
    key: []const u8,
    param_ids: []const []const u8 = &.{},
    /// Parameter classes parallel to
    /// `param_ids`.
    param_classes: []const TypeClass = &.{},
    /// Parameter count: the declared types, or
    /// the highest $n the statement uses when
    /// more.
    param_count: usize = 0,
    result_columns: []const ResultColumn = &.{},
};

/// One declared cursor (PostgreSQL
/// `DECLARE CURSOR`), with its result columns.
pub const Cursor = struct {
    name: []const u8,
    key: []const u8,
    hold: bool = false,
    result_columns: []const ResultColumn = &.{},
};

/// Every modeled object of a schema, bundled for
/// the checker and derivation cores.
pub const Objects = struct {
    tables: []const Table = &.{},
    indexes: []const Index = &.{},
    triggers: []const Trigger = &.{},
    functions: []const UserFunction = &.{},
    sequences: []const Sequence = &.{},
    types: []const UserType = &.{},
    schemas: []const UserSchema = &.{},
    extensions: []const Extension = &.{},
    opclasses: []const OperatorClass = &.{},
    roles: []const Role = &.{},
    policies: []const Policy = &.{},
    rules: []const Rule = &.{},
    casts: []const Cast = &.{},
    operators: []const Operator = &.{},
    aggregates: []const Aggregate = &.{},
    prepared: []const Prepared = &.{},
    cursors: []const Cursor = &.{},
    publications: []const Publication = &.{},
    subscriptions: []const Subscription = &.{},
    foreign_data_wrappers: []const ForeignDataWrapper = &.{},
    foreign_servers: []const ForeignServer = &.{},
    user_mappings: []const UserMapping = &.{},
    access_methods: []const AccessMethod = &.{},
    languages: []const Language = &.{},
    tablespaces: []const Tablespace = &.{},
    collations: []const Collation = &.{},
    conversions: []const Conversion = &.{},
    databases: []const Database = &.{},
    event_triggers: []const EventTrigger = &.{},
    statistics: []const Statistics = &.{},
    text_search: []const TextSearchObject = &.{},
    transforms: []const Transform = &.{},
};

/// A schema: the tables a checker validates against, under
/// one dialect. Runtime-built schemas own an arena; comptime
/// schemas point at comptime data and own nothing.
pub const Schema = struct {
    tables: []const Table,
    dialect: Dialect,
    /// Modeled indexes, for REINDEX, DROP INDEX, and
    /// UPSERT conflict-target validation.
    indexes: []const Index = &.{},
    /// Modeled triggers, for DROP TRIGGER and
    /// duplicate-name validation.
    triggers: []const Trigger = &.{},
    /// Modeled user functions and procedures
    /// (PostgreSQL), for call resolution.
    functions: []const UserFunction = &.{},
    /// Modeled sequences (PostgreSQL), for
    /// `nextval` family and relation resolution.
    sequences: []const Sequence = &.{},
    /// Modeled user types and domains
    /// (PostgreSQL), for type-name resolution.
    types: []const UserType = &.{},
    /// Modeled user schemas (PostgreSQL), beyond
    /// the dialect's modeled schemas.
    schemas: []const UserSchema = &.{},
    /// Modeled installed extensions (PostgreSQL).
    extensions: []const Extension = &.{},
    /// Modeled operator classes and families
    /// (PostgreSQL).
    opclasses: []const OperatorClass = &.{},
    /// Modeled roles (PostgreSQL).
    roles: []const Role = &.{},
    /// Modeled row-level-security policies
    /// (PostgreSQL).
    policies: []const Policy = &.{},
    /// Modeled rewrite rules (PostgreSQL).
    rules: []const Rule = &.{},
    /// Modeled user casts (PostgreSQL).
    casts: []const Cast = &.{},
    /// Modeled user operators (PostgreSQL).
    operators: []const Operator = &.{},
    /// Modeled user aggregates (PostgreSQL).
    aggregates: []const Aggregate = &.{},
    /// Modeled prepared statements
    /// (PostgreSQL).
    prepared: []const Prepared = &.{},
    /// Modeled declared cursors (PostgreSQL).
    cursors: []const Cursor = &.{},
    /// Modeled publications (PostgreSQL).
    publications: []const Publication = &.{},
    /// Modeled subscriptions (PostgreSQL).
    subscriptions: []const Subscription = &.{},
    /// Modeled foreign data wrappers
    /// (PostgreSQL).
    foreign_data_wrappers: []const ForeignDataWrapper = &.{},
    /// Modeled foreign servers (PostgreSQL).
    foreign_servers: []const ForeignServer = &.{},
    /// Modeled user mappings (PostgreSQL).
    user_mappings: []const UserMapping = &.{},
    /// Modeled access methods (PostgreSQL).
    access_methods: []const AccessMethod = &.{},
    /// Modeled procedural languages
    /// (PostgreSQL).
    languages: []const Language = &.{},
    /// Modeled tablespaces (PostgreSQL).
    tablespaces: []const Tablespace = &.{},
    /// Modeled collations (PostgreSQL).
    collations: []const Collation = &.{},
    /// Modeled conversions (PostgreSQL).
    conversions: []const Conversion = &.{},
    /// Modeled databases (PostgreSQL).
    databases: []const Database = &.{},
    /// Modeled event triggers (PostgreSQL).
    event_triggers: []const EventTrigger = &.{},
    /// Modeled extended statistics
    /// (PostgreSQL).
    statistics: []const Statistics = &.{},
    /// Modeled text search objects
    /// (PostgreSQL).
    text_search: []const TextSearchObject = &.{},
    /// Modeled transforms (PostgreSQL).
    transforms: []const Transform = &.{},
    arena: ?*std.heap.ArenaAllocator = null,

    /// Every modeled object, bundled for the
    /// checker core.
    pub fn objects(self: *const Schema) Objects {
        return .{
            .tables = self.tables,
            .indexes = self.indexes,
            .triggers = self.triggers,
            .functions = self.functions,
            .sequences = self.sequences,
            .types = self.types,
            .schemas = self.schemas,
            .extensions = self.extensions,
            .opclasses = self.opclasses,
            .roles = self.roles,
            .policies = self.policies,
            .rules = self.rules,
            .casts = self.casts,
            .operators = self.operators,
            .aggregates = self.aggregates,
            .prepared = self.prepared,
            .cursors = self.cursors,
            .publications = self.publications,
            .subscriptions = self.subscriptions,
            .foreign_data_wrappers = self.foreign_data_wrappers,
            .foreign_servers = self.foreign_servers,
            .user_mappings = self.user_mappings,
            .access_methods = self.access_methods,
            .languages = self.languages,
            .tablespaces = self.tablespaces,
            .collations = self.collations,
            .conversions = self.conversions,
            .databases = self.databases,
            .event_triggers = self.event_triggers,
            .statistics = self.statistics,
            .text_search = self.text_search,
            .transforms = self.transforms,
        };
    }

    pub fn deinit(self: *Schema) void {
        if (self.arena) |arena| {
            const backing = arena.child_allocator;
            arena.deinit();
            backing.destroy(arena);
            self.arena = null;
        }
    }

    /// The table with this match key, if any.
    pub fn table(self: *const Schema, key: []const u8) ?*const Table {
        // Temp relations shadow main relations.
        var main_match: ?*const Table = null;
        for (self.tables) |*t| {
            if (!std.mem.eql(u8, t.key, key)) continue;
            if (t.temp) return t;
            main_match = t;
        }
        return main_match;
    }
};

/// Classification of a schema-checking failure.
pub const DiagnosticKind = enum {
    /// The statement did not parse.
    parse_error,
    /// A referenced table or view does not exist.
    unknown_table,
    /// A referenced column does not exist, or its qualifier names no table in scope.
    unknown_column,
    /// A referenced index does not exist, or does not belong to the named table.
    unknown_index,
    /// A referenced trigger does not exist.
    unknown_trigger,
    /// An unqualified column matches more than one table in scope.
    ambiguous_column,
    /// A schema qualifier is not one the dialect resolves.
    unknown_schema,
    /// A table or view name is defined twice.
    duplicate_table,
    /// A column name is defined twice.
    duplicate_column,
    /// A value list, row, or subquery has the wrong number of columns.
    arity_mismatch,
    /// Operand or assigned types are incompatible. Never emitted under SQLite.
    type_mismatch,
    /// An INSERT or UPDATE writes a generated column.
    generated_column_write,
    /// A function is not in the built-in set (see `Options.unknown_functions`).
    unknown_function,
    /// A built-in function receives the wrong number of arguments.
    function_arity,
    /// An aggregate or window function appears where aggregates are not permitted, aggregates nest, or a window-only function lacks OVER.
    aggregate_misuse,
    /// A selected column is neither grouped nor aggregated. Never emitted under SQLite.
    ungrouped_column,
    /// A date or time literal is not a valid date. Never emitted under SQLite.
    invalid_literal,
    /// A declared or cast type is not known to the dialect. Never emitted under SQLite.
    unknown_type,
    /// An ORDER BY or GROUP BY ordinal names no result column.
    ordinal_out_of_range,
    /// A scalar subquery returns more than one column.
    subquery_arity,
    /// A subquery in FROM or a table function has no alias where the dialect requires one.
    missing_alias,
    /// A DDL or DML statement violates a structural constraint; the message names it.
    constraint_violation,
    /// A collation name is not a collation the dialect knows.
    unknown_collation,
    /// Generated columns depend on each other in a cycle.
    generated_column_loop,
    /// An index or trigger name is already taken by an index or trigger.
    duplicate_object,
    /// A table definition exceeds the column-count bound.
    too_many_columns,
    /// A clause appears where the dialect forbids it (for example ORDER BY on a compound arm).
    misplaced_clause,
    /// The FROM clause exceeds the dialect bound (`max_from_terms`; `max_join_tables` per join). One diagnostic per FROM clause.
    too_many_from_terms,
    /// The compound query exceeds the dialect arm bound (`max_compound_arms` under SQLite counting).
    too_many_compound_terms,
};

/// One schema-checking failure. `message` is the fully
/// rendered description (allocated by the checker); `name`
/// is the offending identifier text when one exists.
pub const Diagnostic = struct {
    span: Span,
    kind: DiagnosticKind,
    name: []const u8 = "",
    message: []const u8 = "",

    /// Render as `line:col: message` against the source text.
    pub fn render(self: Diagnostic, source: []const u8, writer: *std.Io.Writer) !void {
        const lc = span_mod.lineCol(source, self.span.start);
        try writer.print("{d}:{d}: {s}", .{ lc.line, lc.col, self.message });
    }
};

/// A construct the checker deliberately does not validate.
/// Unchecked constructs are reported, never silently passed.
pub const Unchecked = struct {
    span: Span,
    construct: []const u8,
};

/// One result column of a checked query.
pub const ResultColumn = struct {
    name: []const u8,
    class: TypeClass,
    nullable: bool,
    /// An explicit COLLATE on the producing expression,
    /// validated where the result is ordered or
    /// deduplicated.
    collation: ?[]const u8 = null,
    collation_span: Span = .{ .start = 0, .len = 0 },
    /// Element class when `class` is array.
    element_class: TypeClass = .any,
    /// Declared type of the producing expression,
    /// where the class lattice is too coarse for
    /// operator rules (timestamptz, bigint); empty
    /// when no declared type survives.
    declared: []const u8 = "",
    /// User type or domain identity of the result,
    /// as on `Column`; empty for a catalog type.
    type_key: []const u8 = "",
    type_schema_key: []const u8 = "",
    /// The producing expression was a string literal with
    /// this decoded text, so a typed join (set operation)
    /// can validate the literal against the other side.
    string_literal: ?[]const u8 = null,
};

/// Outcome classification of a check.
pub const Status = enum { ok, ok_with_unchecked, failed };

/// The kind of statement that was checked.
pub const StatementKind = enum { query, insert, update, delete, ddl, other };

/// The result of checking one statement.
pub const Report = struct {
    status: Status,
    diagnostics: []Diagnostic,
    unchecked: []Unchecked,
    result_columns: []ResultColumn,
    statement_kind: StatementKind,
    arena: ?*std.heap.ArenaAllocator = null,

    pub fn deinit(self: *Report) void {
        if (self.arena) |arena| {
            const backing = arena.child_allocator;
            arena.deinit();
            backing.destroy(arena);
            self.arena = null;
        }
    }
};

/// Checker options.
pub const Options = struct {
    /// How to treat calls to functions outside the built-in
    /// table. The default mirrors a vanilla SQLite
    /// connection, whose prepare rejects unknown
    /// functions. Choose `unchecked` when the modeled
    /// connection registers user-defined functions the
    /// schema does not describe.
    unknown_functions: enum { unchecked, @"error" } = .@"error",
};

/// Deep-copy a model value: every string and slice is
/// duplicated with `alloc`, structs and optionals are
/// copied field by field, and scalars (enums, booleans,
/// numbers, function pointers, spans) copy by value. One
/// `@typeInfo`-driven implementation serves derivation,
/// the schema builder, and any future model copy, so a
/// new model field is copied everywhere by construction
/// instead of depending on three hand-written copies
/// staying in sync.
pub fn deepCopy(alloc: std.mem.Allocator, comptime T: type, value: T) std.mem.Allocator.Error!T {
    switch (@typeInfo(T)) {
        .pointer => |ptr| {
            if (ptr.size != .slice) return value;
            if (ptr.child == u8) return try alloc.dupe(u8, value);
            if (@inComptime()) {
                // Typed storage carves from a pool at
                // comptime, as in `mem.finishSlice`:
                // allocator byte memory cannot be
                // dereferenced as an arbitrary struct.
                comptime var storage: [mem.max_comptime_elements]ptr.child = undefined;
                if (value.len > storage.len) return error.OutOfMemory;
                for (value, 0..) |item, i| storage[i] = try deepCopy(alloc, ptr.child, item);
                return storage[0..value.len];
            }
            const out = try alloc.alloc(ptr.child, value.len);
            for (value, 0..) |item, i| out[i] = try deepCopy(alloc, ptr.child, item);
            return out;
        },
        .optional => |opt| {
            if (value) |v| return try deepCopy(alloc, opt.child, v);
            return null;
        },
        .@"struct" => |info| {
            var out: T = undefined;
            inline for (info.field_names, info.field_types) |name, F| {
                @field(out, name) = try deepCopy(alloc, F, @field(value, name));
            }
            return out;
        },
        .array => |arr| {
            var out: T = undefined;
            for (value, 0..) |item, i| out[i] = try deepCopy(alloc, arr.child, item);
            return out;
        },
        else => return value,
    }
}

/// The comptime counterpart of `deepCopy`: copy a model
/// value into const storage so it can be captured by type
/// declarations and runtime constants. Slices into
/// comptime vars (allocator buffers, typed pools) cannot
/// escape comptime evaluation directly, so every string
/// and slice is rebuilt in const arrays. Field-driven
/// like `deepCopy`, so no field is dropped.
pub fn constCopy(comptime T: type, comptime value: T) T {
    switch (@typeInfo(T)) {
        .pointer => |ptr| {
            if (ptr.size != .slice) return value;
            if (ptr.child == u8) {
                const arr: [value.len]u8 = value[0..value.len].*;
                return &arr;
            }
            comptime var out: [value.len]ptr.child = undefined;
            inline for (value, 0..) |item, i| out[i] = constCopy(ptr.child, item);
            const const_out: [value.len]ptr.child = out;
            return &const_out;
        },
        .optional => |opt| {
            if (value) |v| return constCopy(opt.child, v);
            return null;
        },
        .@"struct" => |info| {
            comptime var out: T = undefined;
            inline for (info.field_names, info.field_types) |name, F| {
                @field(out, name) = constCopy(F, @field(value, name));
            }
            return out;
        },
        .array => |arr| {
            comptime var out: T = undefined;
            inline for (value, 0..) |item, i| out[i] = constCopy(arr.child, item);
            return out;
        },
        else => return value,
    }
}

/// Programmatic schema construction.
pub const Builder = struct {
    alloc: std.mem.Allocator,
    dialect: Dialect,
    tables: SmallVector(TableBuilder, 4) = .{},
    indexes: SmallVector(Index, 2) = .{},
    triggers: SmallVector(Trigger, 2) = .{},
    functions: SmallVector(UserFunction, 2) = .{},
    sequences: SmallVector(Sequence, 2) = .{},
    types: SmallVector(UserType, 2) = .{},
    schemas: SmallVector(UserSchema, 2) = .{},
    extensions: SmallVector(Extension, 2) = .{},

    pub const TableBuilder = struct {
        name: []const u8,
        columns: SmallVector(Column, 8) = .{},
        without_rowid: bool = false,
        strict: bool = false,
        is_view: bool = false,
        virtual: bool = false,
        module: ?[]const u8 = null,
        uniques: []const []const []const u8 = &.{},
        temp: bool = false,
    };

    pub const ColumnSpec = struct {
        name: []const u8,
        declared: []const u8 = "",
        class: ?TypeClass = null,
        nullable: bool = true,
        primary_key: bool = false,
        generated: bool = false,
        generated_kind: GeneratedKind = .none,
        has_default: bool = false,
        hidden: bool = false,
        unique: bool = false,
        collation: []const u8 = "",
        /// Schema key of a schema-qualified column
        /// collation; empty when unqualified.
        collation_schema_key: []const u8 = "",
        element_class: TypeClass = .any,
    };

    pub const Error = error{ DuplicateTable, DuplicateColumn, OutOfMemory };

    pub fn init(alloc: std.mem.Allocator, dialect: Dialect) Builder {
        return .{ .alloc = alloc, .dialect = dialect };
    }

    /// An owned match key for `text` (unquoted), folded
    /// with no length cap so builder keys agree with
    /// checker keys at every name length.
    fn ownedKey(self: *Builder, alloc: std.mem.Allocator, text: []const u8) Error![]const u8 {
        const key = try self.dialect.nameKeyAlloc(alloc, text, false);
        if (key.ptr == text.ptr) return alloc.dupe(u8, key);
        return key;
    }

    pub fn deinit(self: *Builder) void {
        for (self.tables.items()) |*t| {
            for (t.columns.constItems()) |c| self.alloc.free(c.key);
            t.columns.deinit(self.alloc);
        }
        self.tables.deinit(self.alloc);
        self.indexes.deinit(self.alloc);
        self.triggers.deinit(self.alloc);
        self.functions.deinit(self.alloc);
        self.sequences.deinit(self.alloc);
        self.types.deinit(self.alloc);
        self.schemas.deinit(self.alloc);
        self.extensions.deinit(self.alloc);
    }

    /// Record a user schema (PostgreSQL), so
    /// schema-qualified names resolve against it.
    pub fn addSchema(self: *Builder, name: []const u8) Error!void {
        try self.schemas.append(self.alloc, .{
            .name = name,
            .key = try self.ownedKey(self.alloc, name),
        });
    }

    /// Record an installed extension (PostgreSQL).
    pub fn addExtension(self: *Builder, name: []const u8) Error!void {
        try self.extensions.append(self.alloc, .{
            .name = name,
            .key = try self.ownedKey(self.alloc, name),
        });
    }

    /// Record a sequence (PostgreSQL) in the main
    /// schema, so `nextval` family calls and
    /// relation references resolve against it.
    pub fn addSequence(self: *Builder, name: []const u8) Error!void {
        try self.sequences.append(self.alloc, .{
            .name = name,
            .key = try self.ownedKey(self.alloc, name),
        });
    }

    /// Record a user type or domain (PostgreSQL)
    /// in the main schema. `kind` and `class`
    /// describe its values; enum labels and
    /// composite attributes are recorded with
    /// `addEnumType` and `addCompositeType`.
    pub fn addType(self: *Builder, name: []const u8, kind: @FieldType(UserType, "kind"), class: TypeClass) Error!void {
        try self.types.append(self.alloc, .{
            .name = name,
            .key = try self.ownedKey(self.alloc, name),
            .kind = kind,
            .class = class,
        });
    }

    /// Record an enum type with its labels.
    pub fn addEnumType(self: *Builder, name: []const u8, labels: []const []const u8) Error!void {
        try self.types.append(self.alloc, .{
            .name = name,
            .key = try self.ownedKey(self.alloc, name),
            .kind = .enum_,
            .labels = labels,
        });
    }

    /// One parameter of a builder-recorded
    /// function: a name (empty for unnamed), a
    /// type class, and whether a default exists.
    pub const ParamSpec = struct {
        name: []const u8 = "",
        class: TypeClass = .any,
        element_class: TypeClass = .any,
        mode: @FieldType(FunctionParam, "mode") = .in,
        has_default: bool = false,
    };

    /// Record a user function (PostgreSQL) in the
    /// main schema, so calls resolve against its
    /// signature. Overloads are recorded by
    /// repeated calls with the same name.
    pub fn addFunction(self: *Builder, name: []const u8, params: []const ParamSpec, return_class: TypeClass) Error!void {
        var built: SmallVector(FunctionParam, 4) = .{};
        for (params) |spec| {
            try built.append(self.alloc, .{
                .name = spec.name,
                .key = if (spec.name.len > 0) try self.ownedKey(self.alloc, spec.name) else "",
                .mode = spec.mode,
                .class = spec.class,
                .element_class = spec.element_class,
                .has_default = spec.has_default,
            });
        }
        try self.functions.append(self.alloc, .{
            .name = name,
            .key = try self.ownedKey(self.alloc, name),
            .params = try mem.finishSlice(self.alloc, FunctionParam, built.constItems()),
            .return_class = return_class,
        });
    }

    /// Record a modeled index on a table added earlier.
    /// `columns` are column names; a unique index also
    /// registers a unique set for UPSERT validation.
    pub fn addIndex(self: *Builder, name: []const u8, table: []const u8, unique: bool, columns: []const []const u8) Error!void {
        const nkey = try self.ownedKey(self.alloc, name);
        const tkey = try self.ownedKey(self.alloc, table);
        var cols: SmallVector([]const u8, 4) = .{};
        for (columns) |c| {
            try cols.append(self.alloc, try self.ownedKey(self.alloc, c));
        }
        try self.indexes.append(self.alloc, .{
            .name = name,
            .key = nkey,
            .table_key = tkey,
            .unique = unique,
            .columns = try mem.finishSlice(self.alloc, []const u8, cols.constItems()),
        });
    }

    pub const TriggerSpec = struct {
        instead_of: bool = false,
        on_insert: bool = false,
        on_update: bool = false,
        on_delete: bool = false,
    };

    /// Record a modeled trigger on a table.
    pub fn addTrigger(self: *Builder, name: []const u8, table: []const u8, spec: TriggerSpec) Error!void {
        const key = try self.ownedKey(self.alloc, name);
        const tkey = try self.ownedKey(self.alloc, table);
        try self.triggers.append(self.alloc, .{
            .name = name,
            .key = key,
            .table_key = tkey,
            .instead_of = spec.instead_of,
            .on_insert = spec.on_insert,
            .on_update = spec.on_update,
            .on_delete = spec.on_delete,
        });
    }

    /// Add a table. Names are treated as unquoted
    /// identifiers for match-key purposes.
    pub fn addTable(self: *Builder, name: []const u8, columns: []const ColumnSpec) Error!void {
        for (self.tables.constItems()) |t| {
            if (self.dialect.foldedEql(t.name, false, name, false)) {
                return error.DuplicateTable;
            }
        }
        var tb: TableBuilder = .{ .name = name };
        errdefer tb.columns.deinit(self.alloc);
        var unique_sets: SmallVector([]const []const u8, 2) = .{};
        for (columns) |spec| {
            const ckey = try self.ownedKey(self.alloc, spec.name);
            for (tb.columns.constItems()) |c| {
                if (std.mem.eql(u8, c.key, ckey)) return error.DuplicateColumn;
            }
            const class = spec.class orelse
                self.dialect.class_of_declared(spec.declared) orelse .any;
            try tb.columns.append(self.alloc, .{
                .name = spec.name,
                .key = ckey,
                .declared = spec.declared,
                .class = class,
                .nullable = spec.nullable,
                .primary_key = spec.primary_key,
                .generated = spec.generated or spec.generated_kind != .none,
                .generated_kind = spec.generated_kind,
                .has_default = spec.has_default,
                .hidden = spec.hidden,
                .collation = spec.collation,
                .element_class = spec.element_class,
            });
            if (spec.unique) {
                const set = try mem.finishSlice(self.alloc, []const u8, &.{try self.alloc.dupe(u8, ckey)});
                try unique_sets.append(self.alloc, set);
            }
        }
        tb.uniques = try mem.finishSlice(self.alloc, []const []const u8, unique_sets.constItems());
        try self.tables.append(self.alloc, tb);
    }

    /// Add a virtual table. Its columns are defined by
    /// the module and are not modeled; column references
    /// against it resolve as unchecked.
    pub fn addVirtualTable(self: *Builder, name: []const u8, module: []const u8) Error!void {
        for (self.tables.constItems()) |t| {
            if (self.dialect.foldedEql(t.name, false, name, false)) {
                return error.DuplicateTable;
            }
        }
        try self.tables.append(self.alloc, .{
            .name = name,
            .virtual = true,
            .module = module,
        });
    }

    /// Finish the schema. The returned schema owns an arena
    /// holding deep copies of its tables, indexes, and
    /// triggers, so it does not borrow from the specs
    /// passed to `addTable`.
    pub fn build(self: *Builder) Error!Schema {
        const arena = try self.alloc.create(std.heap.ArenaAllocator);
        errdefer self.alloc.destroy(arena);
        arena.* = std.heap.ArenaAllocator.init(self.alloc);
        errdefer arena.deinit();
        const alloc = arena.allocator();
        var tables: SmallVector(Table, 4) = .{};
        for (self.tables.items()) |*tb| {
            const key = try self.ownedKey(alloc, tb.name);
            var uniques: SmallVector([]const []const u8, 2) = .{};
            for (tb.uniques) |set| try uniques.append(alloc, set);
            for (self.indexes.constItems()) |idx| {
                if (!idx.unique or !std.mem.eql(u8, idx.table_key, key)) continue;
                try uniques.append(alloc, idx.columns);
            }
            const borrowed: Table = .{
                .name = tb.name,
                .key = key,
                .columns = tb.columns.constItems(),
                .without_rowid = tb.without_rowid,
                .strict = tb.strict,
                .is_view = tb.is_view,
                .virtual = tb.virtual,
                .module = tb.module,
                .uniques = uniques.constItems(),
                .temp = tb.temp,
            };
            try tables.append(alloc, try deepCopy(alloc, Table, borrowed));
        }
        var indexes: SmallVector(Index, 2) = .{};
        for (self.indexes.constItems()) |idx| {
            try indexes.append(alloc, try deepCopy(alloc, Index, idx));
        }
        var triggers: SmallVector(Trigger, 2) = .{};
        for (self.triggers.constItems()) |t| {
            try triggers.append(alloc, try deepCopy(alloc, Trigger, t));
        }
        return .{
            .tables = try mem.finishSlice(alloc, Table, tables.constItems()),
            .dialect = self.dialect,
            .indexes = try mem.finishSlice(alloc, Index, indexes.constItems()),
            .triggers = try mem.finishSlice(alloc, Trigger, triggers.constItems()),
            .functions = try deepCopy(alloc, []const UserFunction, self.functions.constItems()),
            .sequences = try deepCopy(alloc, []const Sequence, self.sequences.constItems()),
            .types = try deepCopy(alloc, []const UserType, self.types.constItems()),
            .schemas = try deepCopy(alloc, []const UserSchema, self.schemas.constItems()),
            .extensions = try deepCopy(alloc, []const Extension, self.extensions.constItems()),
            .arena = arena,
        };
    }
};

test "builder produces a lookupable schema" {
    const alloc = std.testing.allocator;
    var builder = Builder.init(alloc, dialect_mod.sqlite);
    defer builder.deinit();
    try builder.addTable("People", &.{
        .{ .name = "id", .declared = "integer", .nullable = false, .primary_key = true },
        .{ .name = "name", .declared = "text", .nullable = false },
    });
    var schema = try builder.build();
    defer schema.deinit();
    const t = schema.table("people").?;
    try std.testing.expectEqual(@as(usize, 2), t.columns.len);
    try std.testing.expectEqual(TypeClass.integer, t.column("id").?.class);
    try std.testing.expect(t.hasIntegerPrimaryKey());
    try std.testing.expectError(error.DuplicateTable, builder.addTable("PEOPLE", &.{}));
}

test "identity keys containing dots do not collide" {
    const a: Identity = .{ .table = "a.b", .column = "c" };
    const b: Identity = .{ .table = "a", .column = "b.c" };
    try std.testing.expect(!a.eql(b));
    try std.testing.expect(a.eql(.{ .table = "a.b", .column = "c" }));
    try std.testing.expect(!a.eql(.{ .table = "a.b", .column = "c.d" }));
}
