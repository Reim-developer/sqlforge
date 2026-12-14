//! Statement node types: DDL, DML, and transaction
//! statements.

const std = @import("std");
const span_mod = @import("span");
const interner_mod = @import("interner");
const mem = @import("mem");
const SmallVector = mem.SmallVector;
const ast = @import("ast.zig");
const Span = ast.Span;
const Name = ast.Name;
const QualifiedName = ast.QualifiedName;
const CollationName = ast.CollationName;

const Expr = ast.Expr;
const Query = ast.Query;
const SelectItem = ast.SelectItem;
const TableExpr = ast.TableExpr;
const With = ast.With;
const OrderItem = ast.OrderItem;
const Limit = ast.Limit;

/// A type name in DDL or CAST: one or more words, optional integer
/// parameters, and array dimensions (null dimension = unsized).
pub const TypeName = struct {
    span: Span,
    /// Type name words in order.
    names: SmallVector(Name, 2),
    /// Integer type parameters, for example the 10 in VARCHAR(10).
    params: SmallVector(i64, 2) = .{},
    /// Array dimensions; a null dimension is unsized.
    array_dims: SmallVector(?i64, 1) = .{},
    /// The name index after which the parameters
    /// print, for timestamp(3) with time zone.
    /// Null prints them after every name.
    params_at: ?usize = null,
    /// True for an anchored type reference
    /// (table.column%TYPE, PostgreSQL function
    /// arguments and returns): names are the
    /// schema, table, and column parts.
    anchored: bool = false,
    /// String type parameters (MySQL ENUM and
    /// SET member lists).
    string_params: SmallVector([]const u8, 4) = .{},
    /// UNSIGNED (MySQL numeric types).
    unsigned: bool = false,
    /// ZEROFILL (MySQL numeric types; implies
    /// UNSIGNED in MySQL, kept as written).
    zerofill: bool = false,
    /// BINARY suffix on a string type (MySQL).
    binary: bool = false,
};

/// One MySQL option in a table, index, or
/// partition option list: a name with an optional
/// value. The option vocabulary is open (ENGINE,
/// CHARSET, ROW_FORMAT, COMMENT, and the rest), so
/// the name and value are carried as written; the
/// checker validates names against the MySQL
/// option set.
pub const MysqlOption = struct {
    span: Span,
    name: Name,
    value: Value = .none,
    /// Print the value without "=" (partition
    /// options and multiword option names).
    no_equals: bool = false,
    /// Print the value parenthesized.
    paren_value: bool = false,

    pub const Value = union(enum) {
        none,
        name: Name,
        string: []const u8,
        number: []const u8,
        expr: *Expr,
    };
};

/// An index definition inside CREATE TABLE
/// (MySQL): KEY, INDEX, UNIQUE, FULLTEXT, or
/// SPATIAL, with an optional index type and
/// index options.
pub const IndexDef = struct {
    span: Span,
    kind: enum { index, unique, fulltext, spatial },
    name: ?Name = null,
    index_type: ?Name = null,
    columns: SmallVector(IndexedColumn, 2) = .{},
    options: []MysqlOption = &.{},
};

/// SQLite conflict-resolution algorithms.
pub const ConflictAlgo = enum { rollback, abort, fail, ignore, replace };

/// One indexed column or expression in an index or key constraint.
pub const IndexedColumn = struct {
    span: Span,
    /// The statement form.
    kind: Kind,
    collate: ?CollationName = null,
    opclass: ?QualifiedName = null,
    /// Operator class parameters, the parenthesized
    /// list after the operator class name
    /// (PostgreSQL).
    opclass_params: SmallVector(StorageParam, 2) = .{},
    /// True when the parameter list was written.
    opclass_params_present: bool = false,
    order: ?enum { asc, desc } = null,
    nulls: ?enum { first, last } = null,
    /// Index prefix length, col(n) (MySQL).
    prefix_len: ?i64 = null,

    pub const Kind = union(enum) {
        column: Name,
        expr: *Expr,
    };
};

/// A foreign key reference.
pub const ForeignKey = struct {
    span: Span,
    /// The indexed or owning table.
    table: QualifiedName,
    columns: SmallVector(Name, 4) = .{},
    on_delete: ?Action = null,
    on_update: ?Action = null,
    match: ?enum { full, partial, simple } = null,
    deferrable: ?Deferrable = null,

    /// One ON DELETE or ON UPDATE action. The
    /// column list is the PostgreSQL SET NULL
    /// (columns) or SET DEFAULT (columns) form,
    /// which PostgreSQL admits only for ON DELETE.
    pub const Action = struct {
        kind: Kind,
        columns: SmallVector(Name, 2) = .{},

        pub const Kind = enum { cascade, restrict, set_null, set_default, no_action };
    };
    pub const Deferrable = struct { initially_deferred: bool };
};

/// Sequence options for an IDENTITY column (the
/// parenthesized list after IDENTITY, and the SET
/// forms of ALTER COLUMN). Each field is null when
/// the option was not written. For `min_value` and
/// `max_value` the inner null is the NO MINVALUE /
/// NO MAXVALUE form; for `restart` the inner null is
/// a bare RESTART with no value.
pub const SequenceOptions = struct {
    span: Span,
    /// START [WITH] value.
    start: ?i64 = null,
    /// INCREMENT [BY] value.
    increment: ?i64 = null,
    /// MINVALUE value, or NO MINVALUE.
    min_value: ??i64 = null,
    /// MAXVALUE value, or NO MAXVALUE.
    max_value: ??i64 = null,
    /// CACHE value.
    cache: ?i64 = null,
    /// CYCLE (true) or NO CYCLE (false).
    cycle: ?bool = null,
    /// RESTART [[WITH] value].
    restart: ??i64 = null,
    /// OWNED BY table.column, or OWNED BY NONE.
    owned_by: ?OwnedBy = null,
    /// SEQUENCE NAME name.
    sequence_name: ?QualifiedName = null,

    /// The OWNED BY target of a sequence.
    pub const OwnedBy = union(enum) {
        /// OWNED BY NONE.
        none,
        /// OWNED BY table.column.
        column: QualifiedName,
    };
};

/// One column constraint.
pub const ColumnConstraint = struct {
    span: Span,
    name: ?Name = null,
    /// The statement form.
    kind: Kind,

    pub const Kind = union(enum) {
        primary_key: PrimaryKey,
        not_null: NotNull,
        null_,
        unique: Unique,
        check: Check,
        default: *Expr,
        references: ForeignKey,
        collate: CollationName,
        generated: Generated,
        deferrable: Deferrable,
        /// AUTO_INCREMENT (MySQL).
        auto_increment,
        /// COMMENT 'text' (MySQL).
        comment: []const u8,
        /// CHARACTER SET name (MySQL).
        character_set: Name,
        /// ON UPDATE expr (MySQL timestamp
        /// columns).
        on_update: *Expr,
        /// VISIBLE (true) or INVISIBLE (false)
        /// (MySQL).
        visibility: bool,
        /// SRID n (MySQL spatial columns).
        srid: i64,
        /// Inline KEY / INDEX (MySQL): the column
        /// is indexed; the optional name is the
        /// index name when written.
        key: ?Name,
        /// Inline UNIQUE KEY (MySQL).
        unique_key: ?Name,
        /// A bare CONSTRAINT name with no constraint
        /// body, which SQLite accepts.
        empty,
    };

    /// A DEFERRABLE column constraint. `initially` is
    /// null when no INITIALLY clause was written, true
    /// for INITIALLY DEFERRED, false for INITIALLY
    /// IMMEDIATE.
    pub const Deferrable = struct {
        not_deferrable: bool = false,
        initially: ?bool = null,
    };

    pub const PrimaryKey = struct {
        order: ?enum { asc, desc } = null,
        conflict: ?ConflictAlgo = null,
        autoincrement: bool = false,
        /// Storage parameters from WITH (...)
        /// (PostgreSQL).
        storage_params: SmallVector(StorageParam, 4) = .{},
        /// True when a WITH (...) clause was written.
        storage_present: bool = false,
        /// USING INDEX TABLESPACE name (PostgreSQL).
        tablespace: ?Name = null,
    };

    /// A CHECK constraint. `no_inherit` is the
    /// PostgreSQL NO INHERIT attribute.
    pub const Check = struct {
        expr: *Expr,
        no_inherit: bool = false,
        /// ENFORCED (true) or NOT ENFORCED
        /// (false), PostgreSQL; absent when
        /// neither was written.
        enforced: ?bool = null,
    };
    pub const NotNull = struct {
        conflict: ?ConflictAlgo = null,
        /// NO INHERIT (PostgreSQL).
        no_inherit: bool = false,
    };
    pub const Unique = struct {
        conflict: ?ConflictAlgo = null,
        /// NULLS NOT DISTINCT (true) or NULLS
        /// DISTINCT (false), PostgreSQL.
        nulls_not_distinct: ?bool = null,
        /// Storage parameters from WITH (...)
        /// (PostgreSQL).
        storage_params: SmallVector(StorageParam, 4) = .{},
        /// True when a WITH (...) clause was written.
        storage_present: bool = false,
        /// USING INDEX TABLESPACE name (PostgreSQL).
        tablespace: ?Name = null,
    };
    pub const Generated = union(enum) {
        stored: *Expr,
        virtual: *Expr,
        /// GENERATED ALWAYS AS IDENTITY, with the
        /// structured sequence options when written.
        identity_always: ?SequenceOptions,
        /// GENERATED BY DEFAULT AS IDENTITY, with the
        /// structured sequence options when written.
        identity_by_default: ?SequenceOptions,
    };
};

/// One column definition in CREATE TABLE or ADD COLUMN.
pub const ColumnDef = struct {
    span: Span,
    name: Name,
    type_name: ?TypeName,
    constraints: SmallVector(ColumnConstraint, 2) = .{},
    /// Foreign-data OPTIONS (...) after the
    /// type (PostgreSQL foreign table columns;
    /// the checker rejects them elsewhere).
    foreign_options: SmallVector(ForeignOption, 2) = .{},
    foreign_options_present: bool = false,
};

/// One table-level constraint.
pub const TableConstraint = struct {
    span: Span,
    name: ?Name = null,
    /// The statement form.
    kind: Kind,
    /// DEFERRABLE / INITIALLY attributes
    /// (PostgreSQL).
    deferrable: ?ColumnConstraint.Deferrable = null,
    /// True for NOT VALID (PostgreSQL).
    not_valid: bool = false,
    /// True for NO INHERIT (PostgreSQL).
    no_inherit: bool = false,
    /// ENFORCED (true) or NOT ENFORCED
    /// (false), PostgreSQL; absent when
    /// neither was written.
    enforced: ?bool = null,

    pub const Kind = union(enum) {
        primary_key: Key,
        unique: Key,
        check: Check,
        foreign_key: ForeignKeyConstraint,
        exclude: Exclude,
        /// NOT NULL column (PostgreSQL).
        not_null: Name,
        /// An index definition (MySQL). Boxed:
        /// the payload is larger than the other
        /// constraint forms.
        index: *IndexDef,
        /// A bare CONSTRAINT name with no constraint
        /// body, which SQLite accepts.
        empty,
    };

    pub const Check = struct {
        expr: *Expr,
        conflict: ?ConflictAlgo = null,
    };

    pub const Key = struct {
        columns: SmallVector(IndexedColumn, 2) = .{},
        conflict: ?ConflictAlgo = null,
        /// NULLS NOT DISTINCT (true) or NULLS
        /// DISTINCT (false), PostgreSQL UNIQUE.
        nulls_not_distinct: ?bool = null,
        /// INCLUDE columns (PostgreSQL).
        include: SmallVector(Name, 2) = .{},
        /// Storage parameters from WITH (...)
        /// (PostgreSQL).
        storage_params: SmallVector(StorageParam, 4) = .{},
        /// True when a WITH (...) clause was written.
        storage_present: bool = false,
        /// USING INDEX TABLESPACE name (PostgreSQL).
        tablespace: ?Name = null,
        /// USING INDEX name: the constraint takes an
        /// existing index (PostgreSQL ALTER TABLE).
        using_index: ?QualifiedName = null,
    };

    /// An EXCLUDE constraint (PostgreSQL).
    pub const Exclude = struct {
        /// Index access method (USING ...), if
        /// present.
        method: ?Name = null,
        elements: SmallVector(Element, 2),
        /// INCLUDE columns.
        include: SmallVector(Name, 2) = .{},
        /// Storage parameters from WITH (...).
        storage_params: SmallVector(StorageParam, 4) = .{},
        /// True when a WITH (...) clause was written.
        storage_present: bool = false,
        /// USING INDEX TABLESPACE name.
        tablespace: ?Name = null,
        /// Partial-index predicate, if present.
        where: ?*Expr = null,

        /// One exclusion element: an indexed column
        /// or expression WITH an operator.
        pub const Element = struct {
            column: IndexedColumn,
            op: OperatorName,
        };
    };

    pub const ForeignKeyConstraint = struct {
        columns: SmallVector(Name, 2),
        fk: ForeignKey,
    };
};

/// A PARTITION BY specification: the strategy and
/// the partition key columns or expressions, each
/// with an optional collation and operator class.
pub const PartitionSpec = struct {
    span: Span,
    /// The partitioning strategy. PostgreSQL rejects
    /// an unrecognized strategy name semantically, so
    /// the grammar carries it as a name.
    strategy: Strategy,
    /// Partition key items.
    keys: SmallVector(IndexedColumn, 2),

    /// The partitioning strategy.
    pub const Strategy = union(enum) {
        /// PARTITION BY RANGE.
        range,
        /// PARTITION BY LIST.
        list,
        /// PARTITION BY HASH.
        hash,
        /// Any other strategy name.
        other: Name,
    };
};

/// One bound value in a partition bound: an
/// expression, or MINVALUE / MAXVALUE in a range
/// bound.
pub const PartitionBoundItem = union(enum) {
    /// MINVALUE.
    minvalue,
    /// MAXVALUE.
    maxvalue,
    /// A bound expression.
    expr: *Expr,
};

/// A partition bound specification: the FOR VALUES
/// form of CREATE TABLE ... PARTITION OF and ALTER
/// TABLE ... ATTACH PARTITION, or DEFAULT.
pub const PartitionBound = union(enum) {
    /// DEFAULT partition.
    default,
    /// FOR VALUES IN (values).
    in_: SmallVector(*Expr, 4),
    /// FOR VALUES FROM (values) TO (values).
    range: Range,
    /// FOR VALUES WITH (MODULUS m, REMAINDER r).
    hash: Hash,

    /// A range bound.
    pub const Range = struct {
        /// The FROM values.
        from: SmallVector(PartitionBoundItem, 2),
        /// The TO values.
        to: SmallVector(PartitionBoundItem, 2),
    };

    /// A hash bound. Both values are present in a
    /// valid specification; the parser rejects a
    /// missing one, as PostgreSQL does.
    pub const Hash = struct {
        /// MODULUS value.
        modulus: i64,
        /// REMAINDER value.
        remainder: i64,
    };
};

/// One column element of CREATE TABLE ... PARTITION
/// OF: a column name, the optional WITH OPTIONS
/// marker, and column constraints.
pub const PartitionColumn = struct {
    span: Span,
    /// The column name.
    name: Name,
    /// True when WITH OPTIONS was written.
    with_options: bool = false,
    /// Column constraints written for the column.
    constraints: SmallVector(ColumnConstraint, 2) = .{},
};

/// The PARTITION OF form of CREATE TABLE.
pub const PartitionOf = struct {
    span: Span,
    /// The partitioned parent table.
    parent: QualifiedName,
    /// Column elements, when the parenthesized list
    /// was written.
    columns: SmallVector(PartitionColumn, 4) = .{},
    /// Table-level constraints from the same list.
    constraints: SmallVector(TableConstraint, 2) = .{},
    /// True when the parenthesized element list was
    /// written (it may be empty of columns).
    elements_present: bool = false,
    /// The partition bound.
    bound: PartitionBound,
};

/// The OF type form of CREATE TABLE: a composite
/// type name with optional column elements and
/// table constraints, as in PARTITION OF.
pub const OfType = struct {
    span: Span,
    type_name: QualifiedName,
    columns: SmallVector(PartitionColumn, 4) = .{},
    constraints: SmallVector(TableConstraint, 2) = .{},
    elements_present: bool = false,
};

/// One storage parameter in a WITH (...) clause.
pub const StorageParam = struct {
    span: Span,
    /// The parameter name, possibly dotted
    /// (toast.fillfactor).
    name: QualifiedName,
    /// The parameter value, when an = value part
    /// was written.
    value: ?*Expr = null,
};

/// CREATE TABLE.
pub const CreateTable = struct {
    span: Span,
    /// True for TEMP/TEMPORARY.
    temp: bool,
    /// True when IF NOT EXISTS was written.
    if_not_exists: bool,
    name: QualifiedName,
    /// Column definitions; empty for the AS query form.
    columns: SmallVector(ColumnDef, 8) = .{},
    /// Table-level constraints.
    constraints: SmallVector(TableConstraint, 2) = .{},
    /// LIKE source tables (PostgreSQL), in written
    /// order among themselves.
    like_sources: SmallVector(LikeSource, 1) = .{},

    /// True for WITHOUT ROWID.
    without_rowid: bool = false,
    /// True for STRICT tables.
    strict: bool = false,
    on_commit: ?enum { preserve_rows, delete_rows, drop } = null,
    tablespace: ?Name = null,
    /// CREATE TABLE ... AS source query, if present.
    as_query: ?*Query = null,
    as_columns: SmallVector(Name, 4) = .{},
    /// CREATE TABLE ... AS EXECUTE prepared
    /// statement (PostgreSQL), if present.
    as_execute: ?*ExecuteStmt = null,
    /// WITH DATA (true) or WITH NO DATA (false)
    /// after the AS query or EXECUTE form
    /// (PostgreSQL), when written.
    with_data: ?bool = null,
    /// CREATE TABLE ... OF type (PostgreSQL typed
    /// table), if present. Boxed: the payload is
    /// far larger than the other table forms.
    of_type: ?*OfType = null,
    /// True for UNLOGGED.
    unlogged: bool = false,
    /// INHERITS parent tables.
    inherits: SmallVector(QualifiedName, 2) = .{},
    /// PARTITION BY specification, if present.
    partition_by: ?*PartitionSpec = null,
    /// PARTITION OF specification, if present.
    partition_of: ?*PartitionOf = null,
    /// Access method (USING method), if present.
    access_method: ?Name = null,
    /// Storage parameters from WITH (...).
    storage_params: SmallVector(StorageParam, 4) = .{},
    /// True when a WITH (...) clause was written.
    storage_present: bool = false,
    /// True for WITHOUT OIDS.
    without_oids: bool = false,
    /// MySQL table options (ENGINE, CHARSET,
    /// AUTO_INCREMENT, COMMENT, and the rest), in
    /// written order. Empty in other dialects.
    mysql_options: []MysqlOption = &.{},
    /// MySQL partition options after PARTITION
    /// BY, in written order.
    mysql_partition_options: []MysqlOption = &.{},
    /// CREATE TABLE name LIKE source (MySQL).
    mysql_like: ?QualifiedName = null,

    /// One LIKE source_table element.
    pub const LikeSource = struct {
        span: Span,
        name: QualifiedName,
        options: SmallVector(Option, 2) = .{},

        pub const Option = struct {
            including: bool,
            what: enum {
                comments,
                constraints,
                defaults,
                generated,
                identity,
                indexes,
                statistics,
                storage,
                all,
            },
        };
    };
};

/// CREATE INDEX.
pub const CreateIndex = struct {
    span: Span,
    /// True for CREATE UNIQUE INDEX.
    unique: bool,
    /// True for CONCURRENTLY (PostgreSQL).
    concurrently: bool = false,
    /// True when IF NOT EXISTS was written.
    if_not_exists: bool,
    name: ?QualifiedName,
    /// True for ON ONLY table (PostgreSQL).
    only: bool = false,
    /// The indexed or owning table.
    table: QualifiedName,
    /// Index access method (USING ...), if present.
    method: ?Name = null,
    columns: SmallVector(IndexedColumn, 2),
    /// INCLUDE columns.
    include: SmallVector(Name, 2) = .{},
    /// NULLS NOT DISTINCT (true) or NULLS DISTINCT
    /// (false), PostgreSQL.
    nulls_not_distinct: ?bool = null,
    /// Storage parameters from WITH (...)
    /// (PostgreSQL).
    storage_params: SmallVector(StorageParam, 4) = .{},
    /// True when a WITH (...) clause was written.
    storage_present: bool = false,
    /// TABLESPACE name (PostgreSQL).
    tablespace: ?Name = null,
    /// Partial-index predicate, if present.
    where: ?*Expr = null,
    /// MySQL index options (ALGORITHM, LOCK,
    /// COMMENT, and the rest), in written order.
    mysql_options: []MysqlOption = &.{},
    /// FULLTEXT or SPATIAL (MySQL); plain otherwise.
    kind: enum { plain, fulltext, spatial } = .plain,
};

/// CREATE VIEW.
/// SQL SECURITY DEFINER or INVOKER (MySQL).
pub const MysqlSqlSecurity = enum { definer, invoker };

/// WITH [LOCAL | CASCADED] CHECK OPTION.
pub const MysqlCheckOption = enum { plain, local, cascaded };

pub const CreateView = struct {
    span: Span,
    /// True for TEMP/TEMPORARY.
    temp: bool,
    /// True for CREATE OR REPLACE (PostgreSQL).
    or_replace: bool = false,
    /// True when IF NOT EXISTS was written.
    if_not_exists: bool,
    name: QualifiedName,
    columns: SmallVector(Name, 4) = .{},
    /// Storage parameters from WITH (...)
    /// (PostgreSQL security_barrier,
    /// security_invoker, and check_option).
    storage_params: SmallVector(StorageParam, 2) = .{},
    /// True when a WITH (...) clause was written.
    storage_present: bool = false,
    /// A query statement.
    /// The view query.
    query: *Query,
    /// True for CREATE RECURSIVE VIEW (PostgreSQL).
    recursive: bool = false,
    /// WITH [LOCAL | CASCADED] CHECK OPTION
    /// (PostgreSQL), if present.
    check_option: ?MysqlCheckOption = null,
    /// ALGORITHM = UNDEFINED, MERGE, or TEMPTABLE
    /// (MySQL).
    algorithm: ?Name = null,
    /// DEFINER = account (MySQL); a null user is
    /// CURRENT_USER.
    definer: ?MysqlAccount = null,
    /// SQL SECURITY DEFINER or INVOKER (MySQL).
    sql_security: ?MysqlSqlSecurity = null,
};

/// CREATE VIRTUAL TABLE. The module arguments are an
/// arbitrary token sequence in SQLite, passed as strings to
/// the module; each argument is stored as its raw source
/// text (the slice from its first token to its last token)
/// with its span.
pub const CreateVirtualTable = struct {
    span: Span,
    /// True when IF NOT EXISTS was written.
    if_not_exists: bool,
    name: QualifiedName,
    /// Virtual-table module name.
    module: Name,
    /// True when the parenthesized argument list was present.
    /// True when the parenthesized argument list was written.
    args_present: bool = false,
    args: SmallVector(Arg, 4) = .{},

    pub const Arg = struct {
        span: Span,
        text: []const u8,
    };
};

/// CREATE TRIGGER.
pub const CreateTrigger = struct {
    span: Span,
    /// True for TEMP/TEMPORARY.
    temp: bool,
    /// True for CREATE OR REPLACE (PostgreSQL).
    or_replace: bool = false,
    /// True when IF NOT EXISTS was written.
    if_not_exists: bool,
    name: QualifiedName,
    /// Trigger timing.
    timing: enum { before, after, instead_of },
    /// Trigger events.
    events: SmallVector(Event, 2),
    /// The indexed or owning table.
    table: QualifiedName,
    /// REFERENCING transition table names
    /// (PostgreSQL), in written order.
    referencing: SmallVector(Referencing, 2) = .{},
    for_each: ?enum { row, statement } = null,
    /// WHEN predicate, if present.
    when: ?*Expr = null,
    body: Body,

    pub const Event = union(enum) {
        insert,
        update: SmallVector(Name, 2),
        delete,
        /// TRUNCATE (PostgreSQL, statement-level
        /// only).
        truncate,
    };

    /// One REFERENCING element: OLD or NEW, TABLE
    /// or ROW, AS name. PostgreSQL parses the ROW
    /// form and rejects it semantically.
    pub const Referencing = struct {
        span: Span,
        old: bool,
        row: bool = false,
        name: Name,
    };

    pub const Body = union(enum) {
        statements: []Statement,
        execute: Execute,
    };

    pub const Execute = struct {
        procedure: bool,
        name: QualifiedName,
        args: SmallVector(*Expr, 2),
    };
};

/// DROP TABLE / INDEX / VIEW / TRIGGER.
pub const Drop = struct {
    span: Span,
    /// The object kind. Kinds past `trigger` are
    /// PostgreSQL forms.
    kind: enum {
        table,
        index,
        view,
        trigger,
        function,
        procedure,
        type,
        domain,
        schema,
        sequence,
        extension,
        cast,
        operator,
        aggregate,
        operator_class,
        operator_family,
        materialized_view,
        rule,
        policy,
        role,
        user,
        group,
        publication,
        subscription,
        foreign_data_wrapper,
        server,
        foreign_table,
        access_method,
        language,
        tablespace,
        collation,
        conversion,
        database,
        event_trigger,
        event,
        statistics,
        routine,
        text_search_configuration,
        text_search_dictionary,
        text_search_parser,
        text_search_template,
        transform,
    },
    /// True when IF EXISTS was written.
    if_exists: bool,
    /// True for DROP INDEX CONCURRENTLY
    /// (PostgreSQL).
    concurrently: bool = false,
    /// True for DROP DATABASE ... WITH (FORCE)
    /// (PostgreSQL).
    force: bool = false,
    /// Names being dropped: the name-list kinds
    /// (table, index, view, trigger, type, domain,
    /// schema, sequence, extension, operator class,
    /// operator family). Schema and extension names
    /// are unqualified.
    names: SmallVector(QualifiedName, 2) = .{},
    /// For DROP TRIGGER: the table the trigger belongs to.
    on_table: ?QualifiedName = null,
    behavior: ?enum { cascade, restrict } = null,
    /// DROP FUNCTION / PROCEDURE signatures.
    signatures: SmallVector(FunctionSignature, 1) = .{},
    /// DROP AGGREGATE signatures.
    aggregates: SmallVector(AggregateSignature, 1) = .{},
    /// DROP CAST (source AS target).
    cast: ?CastTarget = null,
    /// DROP OPERATOR signatures.
    operators: SmallVector(OperatorSignature, 1) = .{},
    /// DROP OPERATOR CLASS / FAMILY USING method.
    method: ?Name = null,
    /// DROP TRANSFORM FOR type LANGUAGE language.
    transform: ?Comment.Transform = null,

    /// A function or procedure signature. The
    /// argument list is absent when no parentheses
    /// were written.
    pub const FunctionSignature = struct {
        name: QualifiedName,
        args: ?SmallVector(FunctionArg, 2) = null,
    };

    /// An aggregate signature: `agg(*)`, or direct
    /// arguments, an optional ORDER BY separator,
    /// and ordered arguments.
    pub const AggregateSignature = struct {
        name: QualifiedName,
        args: union(enum) {
            star,
            list: List,
        },

        pub const List = struct {
            direct: SmallVector(FunctionArg, 2) = .{},
            ordered: SmallVector(FunctionArg, 2) = .{},
            /// True when ORDER BY was written.
            order_by_present: bool = false,
        };
    };

    /// A cast identity: (source AS target).
    pub const CastTarget = struct {
        source: TypeName,
        target: TypeName,
    };

    /// An operator signature. The left type is
    /// absent for a prefix operator (NONE).
    pub const OperatorSignature = struct {
        op: OperatorName,
        left: ?TypeName = null,
        right: TypeName,
    };
};

/// ALTER TABLE.
pub const AlterTable = struct {
    span: Span,
    /// True when IF EXISTS was written.
    if_exists: bool,
    /// True when ONLY preceded the table name.
    only: bool = false,
    /// True when the inheritance star followed
    /// the table name (PostgreSQL): the action
    /// applies to the table and its descendants.
    star: bool = false,
    /// ALL IN TABLESPACE name (PostgreSQL); the
    /// table name is then absent (empty parts).
    all_in_tablespace: ?Name = null,
    /// OWNED BY roles of the ALL form.
    owned_by: SmallVector(Name, 2) = .{},
    /// True for NOWAIT in the ALL form.
    nowait: bool = false,
    name: QualifiedName,
    /// ALTER TABLE actions.
    actions: SmallVector(Action, 1),

    pub const Action = union(enum) {
        add_column: AddColumn,
        drop_column: DropColumn,
        rename_to: Name,
        rename_column: RenameColumn,
        alter_column: AlterColumn,
        add_constraint: TableConstraint,
        drop_constraint: DropConstraint,
        attach_partition: AttachPartition,
        detach_partition: DetachPartition,
        /// VALIDATE CONSTRAINT name (PostgreSQL).
        validate_constraint: Name,
        /// RENAME CONSTRAINT from TO to
        /// (PostgreSQL).
        rename_constraint: RenameConstraint,
        /// ALTER CONSTRAINT name deferrability
        /// (PostgreSQL).
        alter_constraint: AlterConstraint,
        /// OWNER TO role (PostgreSQL).
        owner_to: Name,
        /// SET SCHEMA name (PostgreSQL).
        set_schema: Name,
        /// ENABLE, DISABLE, FORCE, or NO FORCE ROW
        /// LEVEL SECURITY (PostgreSQL).
        row_level_security: enum { enable, disable, force, no_force },
        /// CLUSTER ON index (PostgreSQL).
        cluster_on: Name,
        /// SET WITHOUT CLUSTER (PostgreSQL).
        set_without_cluster,
        /// SET TABLESPACE name (PostgreSQL).
        set_tablespace: Name,
        /// SET (storage parameters) (PostgreSQL).
        set_storage_params: SmallVector(StorageParam, 4),
        /// RESET (storage parameters)
        /// (PostgreSQL).
        reset_storage_params: SmallVector(QualifiedName, 4),
        /// SET LOGGED (true) or SET UNLOGGED
        /// (false), PostgreSQL.
        set_logged: bool,
        /// SET ACCESS METHOD name (PostgreSQL).
        set_access_method: Name,
        /// REPLICA IDENTITY ... (PostgreSQL).
        replica_identity: ReplicaIdentity,
        /// ENABLE or DISABLE TRIGGER
        /// (PostgreSQL).
        trigger_state: TriggerState,
        /// ENABLE or DISABLE RULE (PostgreSQL).
        rule_state: RuleState,
        /// INHERIT parent (PostgreSQL).
        inherit: QualifiedName,
        /// NO INHERIT parent (PostgreSQL).
        no_inherit: QualifiedName,
        /// OF type (PostgreSQL).
        of_type: QualifiedName,
        /// NOT OF (PostgreSQL).
        not_of,
        /// OPTIONS (...) foreign-data options
        /// (PostgreSQL foreign tables).
        fdw_options: SmallVector(FdwOption, 2),
        /// ADD (column definitions) (MySQL).
        mysql_add_columns: SmallVector(ColumnDef, 2),
        /// ADD INDEX, UNIQUE, FULLTEXT, or SPATIAL
        /// (MySQL).
        mysql_add_index: IndexDef,
        /// ALTER COLUMN SET or DROP DEFAULT, SET
        /// VISIBLE or INVISIBLE (MySQL).
        mysql_alter_column: MysqlAlterColumn,
        /// CHANGE COLUMN old new definition
        /// (MySQL).
        mysql_change_column: MysqlChangeColumn,
        /// MODIFY COLUMN definition (MySQL).
        mysql_modify_column: MysqlModifyColumn,
        /// DROP INDEX or KEY (MySQL).
        mysql_drop_index: Name,
        /// DROP PRIMARY KEY (MySQL).
        mysql_drop_primary_key,
        /// DROP FOREIGN KEY (MySQL).
        mysql_drop_foreign_key: Name,
        /// DROP CHECK (MySQL).
        mysql_drop_check: Name,
        /// RENAME TO qualified name (MySQL).
        mysql_rename_to: QualifiedName,
        /// RENAME INDEX or KEY (MySQL).
        mysql_rename_index: RenameColumn,
        /// CONVERT TO CHARACTER SET (MySQL).
        mysql_convert_charset: MysqlConvertCharset,
        /// Table options as an action: ENGINE,
        /// CHARACTER SET, COLLATE, COMMENT, and
        /// the rest (MySQL).
        mysql_table_options: []MysqlOption,
        /// FORCE (MySQL).
        mysql_force,
        /// ORDER BY columns (MySQL).
        mysql_order_by: SmallVector(Name, 2),
        /// DISCARD TABLESPACE (MySQL).
        mysql_discard_tablespace,
        /// IMPORT TABLESPACE (MySQL).
        mysql_import_tablespace,
        /// ALGORITHM = name (MySQL).
        mysql_algorithm: Name,
        /// LOCK = name (MySQL).
        mysql_lock: Name,
        /// Partition actions (MySQL).
        mysql_partition: MysqlPartitionAction,
        /// REMOVE PARTITIONING (MySQL).
        mysql_remove_partitioning,
        /// PARTITION BY ... (MySQL).
        mysql_partition_by: []MysqlOption,
        /// ALTER INDEX name VISIBLE or INVISIBLE
        /// (MySQL).
        mysql_alter_index: MysqlAlterIndex,
        /// SECONDARY_LOAD or SECONDARY_UNLOAD
        /// (MySQL).
        mysql_secondary: enum { load, unload },
        /// SET WITHOUT OIDS (PostgreSQL).
        set_without_oids,
    };

    /// RENAME CONSTRAINT from TO to.
    pub const RenameConstraint = struct { from: Name, to: Name };

    /// ALTER CONSTRAINT name with DEFERRABLE,
    /// NOT DEFERRABLE, INITIALLY DEFERRED, or
    /// INITIALLY IMMEDIATE attributes. A repeated
    /// identical attribute collapses; conflicting
    /// attributes are a parse error, as in
    /// PostgreSQL.
    pub const AlterConstraint = struct {
        name: Name,
        deferrable: ?bool = null,
        initially: ?enum { deferred, immediate } = null,
    };

    /// A REPLICA IDENTITY specification.
    pub const ReplicaIdentity = union(enum) {
        default,
        nothing,
        full,
        using_index: Name,
    };

    /// The mode of an ENABLE or DISABLE TRIGGER
    /// or RULE action.
    pub const EnableMode = enum {
        enable,
        disable,
        enable_replica,
        enable_always,
    };

    /// ENABLE or DISABLE TRIGGER target.
    pub const TriggerState = struct {
        mode: EnableMode,
        target: union(enum) {
            name: Name,
            all,
            user,
        },
    };

    /// ENABLE or DISABLE RULE name.
    pub const RuleState = struct {
        mode: EnableMode,
        name: Name,
    };

    /// ATTACH PARTITION name bound.
    pub const AttachPartition = struct {
        /// The partition table being attached.
        name: QualifiedName,
        /// The partition bound.
        bound: PartitionBound,
    };

    /// DETACH PARTITION name [CONCURRENTLY|FINALIZE].
    pub const DetachPartition = struct {
        /// The partition table being detached.
        name: QualifiedName,
        /// The detach mode.
        mode: enum { plain, concurrently, finalize } = .plain,
    };

    pub const MysqlAlterColumn = struct {
        name: Name,
        action: union(enum) {
            set_default: *Expr,
            drop_default,
            set_visible,
            set_invisible,
        },
    };

    pub const MysqlChangeColumn = struct {
        from: Name,
        column: ColumnDef,
        position: ?ColumnPosition = null,
    };

    pub const MysqlModifyColumn = struct {
        column: ColumnDef,
        position: ?ColumnPosition = null,
    };

    pub const MysqlConvertCharset = struct {
        charset: Name,
        collate: ?Name = null,
    };

    pub const MysqlPartitionAction = struct {
        kind: enum {
            add,
            drop,
            coalesce,
            reorganize,
            analyze,
            check,
            optimize,
            rebuild,
            repair,
            truncate,
            exchange,
        },
        names: SmallVector(Name, 2) = .{},
        all: bool = false,
        count: ?*Expr = null,
        /// Partition definitions for ADD and
        /// REORGANIZE, as option entries.
        definitions: []MysqlOption = &.{},
        table: ?QualifiedName = null,
        validation: ?bool = null,
    };

    pub const MysqlAlterIndex = struct {
        name: Name,
        visible: bool,
    };

    pub const AddColumn = struct {
        if_not_exists: bool,
        column: ColumnDef,
        /// FIRST or AFTER name (MySQL).
        position: ?ColumnPosition = null,
    };

    pub const ColumnPosition = union(enum) {
        first,
        after: Name,
    };
    pub const DropColumn = struct {
        /// True when IF EXISTS was written.
        if_exists: bool,
        name: Name,
        behavior: ?enum { cascade, restrict },
    };
    pub const RenameColumn = struct { from: Name, to: Name };
    pub const AlterColumn = struct { name: Name, action: ColumnAction };
    pub const ColumnAction = union(enum) {
        set_type: SetType,
        set_default: *Expr,
        drop_default,
        set_not_null,
        drop_not_null,
        add_identity: AddIdentity,
        drop_identity: DropIdentity,
        set_identity: SetIdentity,
        /// SET STORAGE name (PostgreSQL).
        set_storage: Name,
        /// SET STATISTICS value (PostgreSQL).
        set_statistics: i64,
        /// SET (attribute options) (PostgreSQL).
        set_options: SmallVector(StorageParam, 4),
        /// RESET (attribute options)
        /// (PostgreSQL).
        reset_options: SmallVector(QualifiedName, 4),
        /// DROP EXPRESSION [IF EXISTS]
        /// (PostgreSQL).
        drop_expression: DropExpression,
        /// SET EXPRESSION AS (expr) on a
        /// generated column (PostgreSQL).
        set_expression: *Expr,
        /// OPTIONS (...) foreign-data-wrapper
        /// options (PostgreSQL).
        fdw_options: SmallVector(FdwOption, 2),
    };

    /// DROP EXPRESSION [IF EXISTS].
    pub const DropExpression = struct {
        if_exists: bool = false,
    };

    /// One OPTIONS (...) element. The bare
    /// spelling (no ADD, SET, or DROP) is `none`
    /// and means ADD in an ALTER list.
    pub const FdwOption = struct {
        op: enum { none, add, set, drop },
        name: Name,
        /// The string value; absent for DROP.
        value: ?[]const u8 = null,
    };

    /// ADD GENERATED {ALWAYS|BY DEFAULT} AS IDENTITY.
    pub const AddIdentity = struct {
        /// True for GENERATED ALWAYS, false for
        /// GENERATED BY DEFAULT.
        always: bool,
        /// Sequence options, when written.
        options: ?SequenceOptions = null,
    };

    /// DROP IDENTITY [IF EXISTS].
    pub const DropIdentity = struct {
        /// True when IF EXISTS was written.
        if_exists: bool = false,
    };

    /// The identity SET clause: an optional SET
    /// GENERATED {ALWAYS|BY DEFAULT}, SET sequence
    /// options, and an optional RESTART, in one
    /// ALTER COLUMN action.
    pub const SetIdentity = struct {
        /// True for SET GENERATED ALWAYS, false for
        /// SET GENERATED BY DEFAULT, null when no
        /// SET GENERATED part was written.
        generated_always: ?bool = null,
        /// The SET sequence options and RESTART.
        options: SequenceOptions,
    };
    pub const SetType = struct {
        type_name: TypeName,
        collate: ?CollationName = null,
        using: ?*Expr,
    };
    pub const DropConstraint = struct {
        /// True when IF EXISTS was written.
        if_exists: bool,
        name: Name,
        behavior: ?enum { cascade, restrict },
    };
};

/// ALTER INDEX (a PostgreSQL form). The ALL IN
/// TABLESPACE form carries `all_in_tablespace`
/// and no index name.
pub const AlterIndex = struct {
    span: Span,
    /// True when IF EXISTS was written.
    if_exists: bool = false,
    name: ?QualifiedName = null,
    /// ALL IN TABLESPACE name, when written.
    all_in_tablespace: ?Name = null,
    /// OWNED BY roles of the ALL form.
    owned_by: SmallVector(Name, 2) = .{},
    /// True for NOWAIT in the ALL form.
    nowait: bool = false,
    action: Action,

    pub const Action = union(enum) {
        rename_to: Name,
        set_tablespace: Name,
        set_storage_params: SmallVector(StorageParam, 4),
        reset_storage_params: SmallVector(QualifiedName, 4),
        attach_partition: QualifiedName,
        owner_to: Name,
        depends_on_extension: DependsOnExtension,
        alter_column: AlterColumn,
    };

    /// DEPENDS ON EXTENSION name, or NO DEPENDS
    /// ON EXTENSION name when negated.
    pub const DependsOnExtension = struct {
        name: Name,
        negated: bool = false,
    };

    /// ALTER COLUMN column-or-number action.
    pub const AlterColumn = struct {
        column: union(enum) {
            name: Name,
            number: i64,
        },
        action: union(enum) {
            set_statistics: i64,
            set_options: SmallVector(StorageParam, 4),
            reset_options: SmallVector(QualifiedName, 4),
        },
    };
};

/// ALTER SEQUENCE (a PostgreSQL form).
pub const AlterSequence = struct {
    span: Span,
    /// True when IF EXISTS was written.
    if_exists: bool = false,
    name: QualifiedName,
    action: Action,

    pub const Action = union(enum) {
        /// [AS type] sequence options.
        options: Options,
        rename_to: Name,
        owner_to: Name,
        set_schema: Name,
        /// SET LOGGED (true) or SET UNLOGGED
        /// (false).
        set_logged: bool,
    };

    pub const Options = struct {
        /// AS data type, when written.
        data_type: ?TypeName = null,
        options: SequenceOptions,
    };
};

/// ALTER TYPE (a PostgreSQL form).
pub const AlterType = struct {
    span: Span,
    name: QualifiedName,
    action: Action,

    pub const Action = union(enum) {
        add_value: AddValue,
        rename_value: RenameValue,
        rename_to: Name,
        set_schema: Name,
        owner_to: Name,
        rename_attribute: RenameAttribute,
        /// ADD, ALTER, and DROP ATTRIBUTE actions,
        /// comma-separated.
        attribute_actions: SmallVector(AttributeAction, 2),
    };

    /// ADD VALUE [IF NOT EXISTS] label
    /// [BEFORE|AFTER label].
    pub const AddValue = struct {
        if_not_exists: bool = false,
        value: []const u8,
        position: ?Position = null,

        pub const Position = struct {
            before: bool,
            value: []const u8,
        };
    };

    pub const RenameValue = struct {
        from: []const u8,
        to: []const u8,
    };

    pub const RenameAttribute = struct { from: Name, to: Name };

    pub const AttributeAction = union(enum) {
        add: AddAttribute,
        alter: AlterAttribute,
        drop: DropAttribute,
    };

    /// ADD ATTRIBUTE [IF NOT EXISTS] name type
    /// [COLLATE collation] [CASCADE|RESTRICT].
    pub const AddAttribute = struct {
        if_not_exists: bool = false,
        name: Name,
        type_name: TypeName,
        collate: ?CollationName = null,
        behavior: ?enum { cascade, restrict } = null,
    };

    /// ALTER ATTRIBUTE name [SET DATA] TYPE type
    /// [COLLATE collation] [CASCADE|RESTRICT].
    pub const AlterAttribute = struct {
        name: Name,
        type_name: TypeName,
        collate: ?CollationName = null,
        behavior: ?enum { cascade, restrict } = null,
    };

    /// DROP ATTRIBUTE [IF EXISTS] name
    /// [CASCADE|RESTRICT].
    pub const DropAttribute = struct {
        if_exists: bool = false,
        name: Name,
        behavior: ?enum { cascade, restrict } = null,
    };
};

/// ALTER DOMAIN (a PostgreSQL form).
pub const AlterDomain = struct {
    span: Span,
    name: QualifiedName,
    action: Action,

    pub const Action = union(enum) {
        set_default: *Expr,
        drop_default,
        set_not_null,
        drop_not_null,
        add_constraint: AddConstraint,
        drop_constraint: DropConstraint,
        validate_constraint: Name,
        rename_to: Name,
        rename_constraint: RenameConstraint,
        owner_to: Name,
        set_schema: Name,
    };

    pub const AddConstraint = struct {
        constraint: CreateDomain.DomainConstraint,
        /// True for NOT VALID.
        not_valid: bool = false,
    };

    pub const DropConstraint = struct {
        if_exists: bool = false,
        name: Name,
        behavior: ?enum { cascade, restrict } = null,
    };

    pub const RenameConstraint = struct { from: Name, to: Name };
};

/// ALTER FUNCTION or ALTER PROCEDURE (a
/// PostgreSQL form).
pub const AlterFunction = struct {
    span: Span,
    /// True for ALTER PROCEDURE.
    procedure: bool = false,
    /// True for ALTER ROUTINE, which admits a
    /// function or a procedure.
    routine: bool = false,
    signature: Drop.FunctionSignature,
    action: Action,

    pub const Action = union(enum) {
        /// Option actions (volatility, security,
        /// SET clauses, RESET clauses, and the
        /// rest), space-separated.
        options: Options,
        rename_to: Name,
        owner_to: Name,
        set_schema: Name,
        depends_on_extension: AlterIndex.DependsOnExtension,
    };

    pub const Options = struct {
        options: FunctionOptions = .{},
        resets: SmallVector(Reset, 2) = .{},
    };

    /// RESET parameter, or RESET ALL.
    pub const Reset = union(enum) {
        all,
        parameter: QualifiedName,
    };
};

/// INSERT (or REPLACE).
/// One INSERT target column: a column name with an
/// optional indirection path of field selections
/// and subscripts (PostgreSQL). A plain target has
/// an empty path.
pub const InsertTarget = struct {
    span: Span,
    name: Name,
    path: []Step = &.{},

    /// One indirection step.
    pub const Step = union(enum) {
        field: Name,
        /// A trailing .* step. PostgreSQL parses
        /// it in a target list and rejects it at
        /// prepare ("row expansion via \"*\" is
        /// not supported here").
        star,
        /// [index] or [lower:upper]; a null bound
        /// is an omitted slice bound.
        subscript: Subscript,
    };

    /// A subscript or slice step.
    pub const Subscript = struct {
        lower: ?*Expr = null,
        upper: ?*Expr = null,
        /// True for the slice form [lower:upper].
        slice: bool = false,
    };
};

/// A RETURNING clause: the select items and,
/// in PostgreSQL, the optional WITH (OLD AS
/// name, NEW AS name) alias clause. The old
/// and new row images are visible in the items
/// under the written aliases, or under the
/// default names old and new for a side the
/// clause does not rename.
pub const Returning = struct {
    aliases: SmallVector(Alias, 2) = .{},
    items: SmallVector(SelectItem, 4) = .{},

    /// One WITH alias entry: OLD AS name
    /// (old true) or NEW AS name.
    pub const Alias = struct {
        span: Span,
        old: bool,
        name: Name,
    };
};

pub const Insert = struct {
    span: Span,
    with: ?With,
    /// True for the REPLACE form.
    replace: bool,
    /// OR <algorithm> clause, if present.
    or_conflict: ?ConflictAlgo,
    /// The indexed or owning table.
    table: QualifiedName,
    /// Target alias for UPSERT references, if present.
    alias: ?Name = null,
    columns: SmallVector(InsertTarget, 4) = .{},
    /// OVERRIDING SYSTEM VALUE (true) or
    /// OVERRIDING USER VALUE (false), PostgreSQL.
    overriding_system: ?bool = null,
    /// VALUES rows, a query, or DEFAULT VALUES.
    source: Source,
    /// ON CONFLICT clauses.
    on_conflicts: SmallVector(OnConflict, 1) = .{},
    /// RETURNING items.
    returning: Returning = .{},
    /// IGNORE (MySQL).
    ignore: bool = false,
    /// LOW_PRIORITY, HIGH_PRIORITY, or DELAYED
    /// (MySQL).
    priority: enum { none, low, high, delayed } = .none,
    /// Row alias of a VALUES source (MySQL
    /// INSERT ... VALUES (...) AS new).
    values_alias: ?Name = null,
    /// ON DUPLICATE KEY UPDATE clause (MySQL).
    /// Boxed like the other clause payloads.
    on_duplicate: ?*OnDuplicate = null,

    pub const Source = union(enum) {
        values: []SmallVector(*Expr, 4),
        /// A query statement.
        /// The view query.
        query: *Query,
        default_values,
        /// SET assignments (MySQL INSERT ... SET).
        /// Boxed: the assignment list is larger
        /// than the other source forms.
        set: *SetSource,
    };

    pub const SetSource = struct {
        assignments: SmallVector(Assignment, 4),
    };

    /// ON DUPLICATE KEY UPDATE assignments
    /// (MySQL).
    pub const OnDuplicate = struct {
        assignments: SmallVector(Assignment, 4),
    };

    pub const OnConflict = struct {
        target: ?Target,
        action: Action,
    };

    pub const Target = struct {
        columns: SmallVector(IndexedColumn, 2) = .{},
        constraint_name: ?Name = null,
        /// Partial-index predicate, if present.
        where: ?*Expr = null,
    };

    pub const Action = union(enum) {
        nothing,
        update: UpdateAction,
    };

    pub const UpdateAction = struct {
        /// SET assignments.
        assignments: SmallVector(Assignment, 4),
        where: ?*Expr,
    };
};

/// One SET assignment. The target columns
/// carry indirection paths in PostgreSQL
/// (field selections and subscripts, as in an
/// INSERT target list); a qualified target
/// reads as a column name with a field path,
/// which the checker rejects when no such
/// column exists, as PostgreSQL does.
pub const Assignment = struct {
    span: Span,
    columns: SmallVector(InsertTarget, 4),
    value: Value,

    pub const Value = union(enum) {
        expr: *Expr,
        /// A query statement.
        /// The view query.
        query: *Query,
        default,
    };
};

/// MERGE (a PostgreSQL form). The WHEN clauses
/// keep written order. The BY SOURCE and BY
/// TARGET match kinds are the PostgreSQL 17
/// forms.
pub const Merge = struct {
    span: Span,
    with: ?With,
    /// Target table reference. The inheritance
    /// star does not parse here.
    target: TableExpr.TableRef,
    /// Source table reference.
    source: TableExpr,
    /// Join condition.
    on: *Expr,
    actions: SmallVector(Action, 2),
    /// RETURNING items (a PostgreSQL 17 form).
    returning: Returning = .{},

    /// One WHEN clause.
    pub const Action = struct {
        span: Span,
        match: Match,
        /// AND condition, if present.
        condition: ?*Expr = null,
        action: Kind,
    };

    /// The match kind of a WHEN clause.
    pub const Match = enum {
        matched,
        not_matched,
        not_matched_by_source,
        not_matched_by_target,
    };

    /// The action of a WHEN clause. UPDATE and
    /// DELETE actions belong to matched clauses
    /// (and NOT MATCHED BY SOURCE), INSERT to
    /// not-matched clauses; the parser rejects
    /// the other combinations, as PostgreSQL
    /// does with a syntax error.
    pub const Kind = union(enum) {
        do_nothing,
        update: SmallVector(Assignment, 4),
        delete,
        insert: InsertAction,
    };

    /// INSERT [(columns)] [OVERRIDING ...]
    /// VALUES (expressions).
    pub const InsertAction = struct {
        columns: SmallVector(InsertTarget, 4) = .{},
        /// OVERRIDING SYSTEM VALUE (true) or
        /// OVERRIDING USER VALUE (false).
        overriding_system: ?bool = null,
        /// True for INSERT DEFAULT VALUES.
        default_values: bool = false,
        values: SmallVector(*Expr, 4) = .{},
    };
};

/// UPDATE.
pub const Update = struct {
    span: Span,
    with: ?With,
    /// OR <algorithm> clause, if present.
    or_conflict: ?ConflictAlgo,
    /// Target table reference.
    table: TableExpr.TableRef,
    /// SET assignments.
    assignments: SmallVector(Assignment, 4),
    from: SmallVector(TableExpr, 2) = .{},
    /// Partial-index predicate, if present.
    where: ?*Expr = null,
    /// WHERE CURRENT OF cursor (PostgreSQL).
    current_of: ?Name = null,
    /// RETURNING items.
    returning: Returning = .{},
    order_by: SmallVector(OrderItem, 2) = .{},
    limit: ?Limit = null,
    /// IGNORE (MySQL).
    ignore: bool = false,
    /// LOW_PRIORITY (MySQL).
    low_priority: bool = false,
    /// Further tables of a multi-table UPDATE
    /// (MySQL UPDATE t1, t2 SET ...); empty for
    /// the single-table form.
    extra_tables: SmallVector(TableExpr, 2) = .{},
    /// The full table expression of a join-form
    /// multi-table UPDATE (MySQL), boxed. Null for
    /// the single-table and comma forms, which
    /// `table` and `extra_tables` carry.
    table_expr: ?*TableExpr = null,
};

/// DELETE.
pub const Delete = struct {
    span: Span,
    with: ?With,
    /// Target table reference.
    table: TableExpr.TableRef,
    using: SmallVector(TableExpr, 2) = .{},
    /// Partial-index predicate, if present.
    where: ?*Expr = null,
    /// WHERE CURRENT OF cursor (PostgreSQL).
    current_of: ?Name = null,
    /// RETURNING items.
    returning: Returning = .{},
    order_by: SmallVector(OrderItem, 2) = .{},
    limit: ?Limit = null,
    /// IGNORE (MySQL).
    ignore: bool = false,
    /// LOW_PRIORITY (MySQL).
    low_priority: bool = false,
    /// QUICK (MySQL).
    quick: bool = false,
    /// Further tables of a multi-table DELETE
    /// (MySQL DELETE t1 FROM t1 JOIN t2 ...):
    /// the delete targets and the extra FROM
    /// tables. Both empty for the single-table
    /// form.
    targets: SmallVector(QualifiedName, 2) = .{},
    extra_tables: SmallVector(TableExpr, 2) = .{},
    /// The full table expression of a join-form
    /// multi-table DELETE (MySQL), boxed.
    table_expr: ?*TableExpr = null,
};

/// BEGIN.
pub const Begin = struct {
    span: Span,
    /// Optional transaction name (SQLite form:
    /// BEGIN TRANSACTION name).
    name: ?Name = null,
    mode: ?enum { deferred, immediate, exclusive } = null,
    isolation: ?enum { read_uncommitted, read_committed, repeatable_read, serializable } = null,
    access: ?enum { read_only, read_write } = null,
    deferrable: ?bool = null,
};

/// COMMIT or END.
pub const Commit = struct {
    span: Span,
    name: ?Name = null,
    chain: bool = false,
    /// [NO] RELEASE (MySQL); null when unwritten.
    release: ?bool = null,
};

/// ROLLBACK.
pub const Rollback = struct {
    span: Span,
    name: ?Name = null,
    to_savepoint: ?Name = null,
    chain: bool = false,
    /// [NO] RELEASE (MySQL); null when unwritten.
    release: ?bool = null,
};

/// EXPLAIN.
pub const Explain = struct {
    span: Span,
    /// True for EXPLAIN ANALYZE (explains the ANALYZE statement in SQLite mode).
    analyze: bool = false,
    /// True for EXPLAIN QUERY PLAN.
    query_plan: bool = false,
    /// True for the EXPLAIN VERBOSE and EXPLAIN
    /// ANALYZE VERBOSE keyword forms
    /// (PostgreSQL).
    verbose: bool = false,
    /// EXPLAIN FORMAT = JSON, TREE, or
    /// TRADITIONAL (MySQL).
    format: ?enum { json, tree, traditional } = null,
    options: SmallVector(Option, 2) = .{},
    /// The explained statement.
    statement: *Statement,

    pub const Option = struct {
        name: Name,
        value: ?[]const u8,
    };
};

/// PRAGMA.
pub const Pragma = struct {
    span: Span,
    /// Schema qualifier, if present.
    schema: ?Name,
    name: Name,
    /// Pragma argument form.
    arg: Arg,

    pub const Arg = union(enum) {
        none,
        eq: *Expr,
        paren: *Expr,
    };
};

/// One argument of a function or procedure
/// definition, or of a DROP signature.
pub const FunctionArg = struct {
    span: Span,
    /// The argument mode. An absent mode and an
    /// explicit IN are the same value.
    mode: enum { in, out, inout, variadic } = .in,
    /// The argument name, when written.
    name: ?Name = null,
    /// The argument type.
    type_name: TypeName,
    /// The default expression (DEFAULT or = form),
    /// when written. DROP signatures carry none.
    default: ?*Expr = null,
};

/// The RETURNS clause of CREATE FUNCTION.
pub const FunctionReturns = union(enum) {
    /// RETURNS type (including void, trigger,
    /// event_trigger, and record).
    type: TypeName,
    /// RETURNS SETOF type.
    setof: TypeName,
    /// RETURNS TABLE (name type, ...).
    table: SmallVector(TableColumn, 4),

    /// One RETURNS TABLE column.
    pub const TableColumn = struct {
        span: Span,
        name: Name,
        type_name: TypeName,
    };
};

/// The option clauses of CREATE FUNCTION and
/// CREATE PROCEDURE, in any written order. Each
/// option kind occurs at most once, except SET
/// clauses, which repeat; PostgreSQL rejects a
/// repeated option with a syntax-class error
/// (42601 conflicting or redundant options).
pub const FunctionOptions = struct {
    /// LANGUAGE name (the string form carries the
    /// same decoded name).
    language: ?Name = null,
    /// The function body, when written.
    body: ?Body = null,
    /// IMMUTABLE, STABLE, or VOLATILE.
    volatility: ?enum { immutable, stable, volatile_ } = null,
    /// STRICT, RETURNS NULL ON NULL INPUT (the
    /// same value), or CALLED ON NULL INPUT.
    strictness: ?enum { strict, called_on_null_input } = null,
    /// SECURITY DEFINER or SECURITY INVOKER.
    security: ?enum { definer, invoker } = null,
    /// True when the EXTERNAL SECURITY spelling
    /// was written. The two spellings conflict in
    /// one option list, as in PostgreSQL.
    security_external: bool = false,
    /// LEAKPROOF (true) or NOT LEAKPROOF (false).
    leakproof: ?bool = null,
    /// PARALLEL SAFE, RESTRICTED, or UNSAFE.
    parallel: ?enum { safe, restricted, unsafe_ } = null,
    /// COST value, as written (a signed numeric
    /// literal; PostgreSQL checks positivity
    /// semantically).
    cost: ?[]const u8 = null,
    /// ROWS value, as written.
    rows: ?[]const u8 = null,
    /// SUPPORT function name.
    support: ?QualifiedName = null,
    /// True for the WINDOW option.
    window: bool = false,
    /// TRANSFORM FOR TYPE types, in written order.
    transform: SmallVector(TypeName, 2) = .{},
    /// SET configuration clauses, in written order.
    set_clauses: SmallVector(SetClause, 2) = .{},

    /// A function body. String bodies are opaque:
    /// the decoded text is carried verbatim and
    /// never parsed, whatever the language. The
    /// second string is the C-language link symbol.
    pub const Body = union(enum) {
        /// AS 'body' [, 'link symbol'].
        strings: SmallVector([]const u8, 2),
        /// BEGIN ATOMIC statement; ... END (the
        /// SQL-standard body).
        atomic: []Statement,
        /// RETURN expression (the SQL-standard
        /// body).
        return_: *Expr,
    };

    /// One SET clause of a function definition:
    /// SET parameter { TO | = } value [, ...],
    /// SET parameter TO DEFAULT, or SET parameter
    /// FROM CURRENT.
    pub const SetClause = struct {
        span: Span,
        /// The configuration parameter name,
        /// possibly dotted (a custom variable class).
        name: QualifiedName,
        /// The clause form.
        value: Value,

        pub const Value = union(enum) {
            /// A value list.
            values: SmallVector(SetValue, 2),
            /// TO DEFAULT or = DEFAULT.
            default_,
            /// FROM CURRENT.
            from_current,
        };

        /// One SET value: a string, a bare word, or
        /// a signed numeric literal, as written.
        pub const SetValue = union(enum) {
            string: []const u8,
            /// A bare or quoted word, decoded.
            word: []const u8,
            number: []const u8,
        };
    };
};

/// CREATE FUNCTION or CREATE PROCEDURE (a
/// PostgreSQL form). A procedure carries no
/// RETURNS clause; a function may omit it, which
/// PostgreSQL rejects semantically, so the grammar
/// carries the absence.
pub const CreateFunction = struct {
    span: Span,
    /// True for CREATE OR REPLACE.
    or_replace: bool = false,
    /// True for CREATE PROCEDURE.
    procedure: bool = false,
    name: QualifiedName,
    args: SmallVector(FunctionArg, 4) = .{},
    /// The RETURNS clause, when written.
    returns: ?FunctionReturns = null,
    /// The option clauses.
    options: FunctionOptions = .{},
};

/// CREATE TYPE (a PostgreSQL form): composite,
/// enum, range, shell, and base types. The
/// base-type form completes a shell type created
/// earlier under the same name.
pub const CreateType = struct {
    span: Span,
    name: QualifiedName,
    /// The type form.
    kind: Kind,

    pub const Kind = union(enum) {
        /// CREATE TYPE name (a shell type).
        shell,
        /// CREATE TYPE name AS (attr type, ...).
        composite: SmallVector(CompositeAttr, 4),
        /// CREATE TYPE name AS ENUM (label, ...).
        enum_: SmallVector([]const u8, 4),
        /// CREATE TYPE name AS RANGE (options).
        range: RangeOptions,
        /// CREATE TYPE name (options): a base type.
        /// Boxed so CreateType stays the size of its
        /// other forms.
        base: *BaseOptions,
    };

    /// Base-type options. Each recognized option
    /// occurs at most once; PostgreSQL rejects a
    /// repeat with a syntax-class error (42601) and
    /// ignores an unrecognized generic option.
    /// Unrecognized options are kept in
    /// generic_options so printing reproduces a
    /// non-empty option list: PostgreSQL rejects
    /// CREATE TYPE name ().
    /// A field is null when its option was not
    /// written. Function options carry the function
    /// name; a parenthesized argument list written
    /// after the name is ignored by PostgreSQL and
    /// is not represented.
    pub const BaseOptions = struct {
        span: Span,
        /// INPUT = function.
        input: ?QualifiedName = null,
        /// OUTPUT = function.
        output: ?QualifiedName = null,
        /// RECEIVE = function.
        receive: ?QualifiedName = null,
        /// SEND = function.
        send: ?QualifiedName = null,
        /// TYPMOD_IN = function.
        typmod_in: ?QualifiedName = null,
        /// TYPMOD_OUT = function.
        typmod_out: ?QualifiedName = null,
        /// ANALYZE = function.
        analyze: ?QualifiedName = null,
        /// SUBSCRIPT = function.
        subscript: ?QualifiedName = null,
        /// INTERNALLENGTH = length or VARIABLE.
        internal_length: ?InternalLength = null,
        /// PASSEDBYVALUE, with its Boolean value
        /// when one was written.
        passed_by_value: ?bool = null,
        /// ALIGNMENT = alignment name as written,
        /// folded when unquoted.
        alignment: ?[]const u8 = null,
        /// STORAGE = storage name as written,
        /// folded when unquoted.
        storage: ?[]const u8 = null,
        /// LIKE = type.
        like: ?TypeName = null,
        /// CATEGORY = category text. PostgreSQL
        /// uses its first byte.
        category: ?[]const u8 = null,
        /// PREFERRED, with its Boolean value when
        /// one was written.
        preferred: ?bool = null,
        /// DEFAULT = default text: the string,
        /// number, or name PostgreSQL stores as the
        /// type default.
        default_value: ?[]const u8 = null,
        /// ELEMENT = type.
        element: ?TypeName = null,
        /// DELIMITER = delimiter text. PostgreSQL
        /// uses its first byte.
        delimiter: ?[]const u8 = null,
        /// COLLATABLE, with its Boolean value when
        /// one was written.
        collatable: ?bool = null,
        /// Unrecognized generic options, in written
        /// order. PostgreSQL ignores them; they are
        /// represented so the printed form re-parses
        /// to the same statement.
        generic_options: SmallVector(GenericOption, 2) = .{},

        /// One unrecognized generic option: a name
        /// with an optional string, number, or name
        /// value.
        pub const GenericOption = struct {
            span: Span,
            name: Name,
            value: ?Value = null,

            /// A generic option value.
            pub const Value = struct {
                kind: enum { string, number, name },
                text: []const u8,
            };
        };

        /// An INTERNALLENGTH value.
        pub const InternalLength = union(enum) {
            /// VARIABLE.
            variable,
            /// A fixed length as written.
            fixed: i32,
        };
    };

    /// One composite-type attribute.
    pub const CompositeAttr = struct {
        span: Span,
        name: Name,
        type_name: TypeName,
        collate: ?CollationName = null,
    };

    /// Range-type options. Each option occurs at
    /// most once; PostgreSQL rejects an unknown or
    /// repeated attribute with a syntax-class error
    /// (42601).
    pub const RangeOptions = struct {
        span: Span,
        /// SUBTYPE = type.
        subtype: ?TypeName = null,
        /// SUBTYPE_OPCLASS = operator class.
        subtype_opclass: ?QualifiedName = null,
        /// COLLATION = collation.
        collation: ?CollationName = null,
        /// CANONICAL = function.
        canonical: ?QualifiedName = null,
        /// SUBTYPE_DIFF = function.
        subtype_diff: ?QualifiedName = null,
        /// MULTIRANGE_TYPE_NAME = type name.
        multirange_type_name: ?QualifiedName = null,
    };
};

/// CREATE DOMAIN (a PostgreSQL form). Constraints
/// keep written order.
pub const CreateDomain = struct {
    span: Span,
    name: QualifiedName,
    /// The base type.
    base: TypeName,
    constraints: SmallVector(DomainConstraint, 2) = .{},

    /// One domain constraint.
    pub const DomainConstraint = struct {
        span: Span,
        name: ?Name = null,
        /// The constraint form.
        kind: Kind,

        pub const Kind = union(enum) {
            not_null,
            null_,
            check: ColumnConstraint.Check,
            default: *Expr,
            collate: CollationName,
            deferrable: ColumnConstraint.Deferrable,
        };
    };
};

/// CREATE SCHEMA (a PostgreSQL form). The name
/// is absent only in the AUTHORIZATION form,
/// where the schema takes the role name.
/// Embedded elements are the CREATE TABLE, VIEW,
/// INDEX, SEQUENCE, and TRIGGER statements and
/// the privilege GRANT statements the PostgreSQL
/// grammar admits there.
pub const CreateSchema = struct {
    span: Span,
    /// True when IF NOT EXISTS was written.
    if_not_exists: bool = false,
    name: ?Name = null,
    /// AUTHORIZATION role, when written.
    authorization: ?Name = null,
    /// Embedded schema elements.
    elements: []Statement = &.{},
};

/// CREATE SEQUENCE (a PostgreSQL form). The
/// SEQUENCE NAME identity option is not a
/// CREATE SEQUENCE option; PostgreSQL rejects it
/// with a syntax-class error (42601), so the
/// parser never sets it here.
pub const CreateSequence = struct {
    span: Span,
    /// True for TEMP/TEMPORARY.
    temp: bool = false,
    /// True for UNLOGGED.
    unlogged: bool = false,
    /// True when IF NOT EXISTS was written.
    if_not_exists: bool = false,
    name: QualifiedName,
    /// AS data type, when written.
    data_type: ?TypeName = null,
    options: SequenceOptions,
};

/// CREATE EXTENSION (a PostgreSQL form). Each
/// option occurs at most once; PostgreSQL rejects
/// a repeat with a syntax-class error (42601).
pub const CreateExtension = struct {
    span: Span,
    /// True when IF NOT EXISTS was written.
    if_not_exists: bool = false,
    name: Name,
    /// SCHEMA schema, when written.
    schema: ?Name = null,
    /// VERSION version, when written.
    version: ?[]const u8 = null,
    /// FROM old_version, when written.
    from_version: ?[]const u8 = null,
    /// True for CASCADE.
    cascade: bool = false,
};

/// An operator name, optionally schema-qualified:
/// the operator text as written.
pub const OperatorName = struct {
    span: Span,
    schema: ?Name = null,
    text: []const u8,
};

/// CREATE OPERATOR CLASS (a PostgreSQL form).
pub const CreateOperatorClass = struct {
    span: Span,
    name: QualifiedName,
    /// True for the DEFAULT marker.
    default: bool = false,
    /// FOR TYPE type.
    type_name: TypeName,
    /// USING access method.
    method: Name,
    elements: SmallVector(Element, 4) = .{},

    pub const Element = union(enum) {
        operator: Operator,
        function: Function,
        /// STORAGE type.
        storage: TypeName,
    };

    /// OPERATOR strategy operator [(types)]
    /// [FOR SEARCH | FOR ORDER BY family].
    pub const Operator = struct {
        strategy: i64,
        op: OperatorName,
        /// Operand types, when the parenthesized
        /// list was written.
        args: ?SmallVector(TypeName, 2) = null,
        purpose: ?Purpose = null,

        pub const Purpose = union(enum) {
            /// FOR SEARCH.
            search,
            /// FOR ORDER BY operator family.
            order_by: QualifiedName,
        };
    };

    /// FUNCTION number name [(types)].
    pub const Function = struct {
        number: i64,
        name: QualifiedName,
        args: SmallVector(TypeName, 2) = .{},
        /// True when the parenthesized list was
        /// written.
        args_present: bool = false,
    };
};

/// CREATE OPERATOR FAMILY (a PostgreSQL form).
pub const CreateOperatorFamily = struct {
    span: Span,
    name: QualifiedName,
    /// USING access method.
    method: Name,
};

/// SET (a PostgreSQL form): a configuration
/// parameter, ROLE, SESSION AUTHORIZATION,
/// CONSTRAINTS, TRANSACTION modes, SESSION
/// CHARACTERISTICS, or TIME ZONE.
pub const SetStmt = struct {
    span: Span,
    scope: enum { session, local, transaction } = .session,
    kind: Kind,

    pub const Kind = union(enum) {
        /// SET parameter {TO|=} values, TO
        /// DEFAULT, or FROM CURRENT. The shared
        /// clause form of function definitions.
        parameter: FunctionOptions.SetClause,
        /// SET ROLE role, or SET ROLE NONE
        /// (null).
        role: ?Name,
        /// SET SESSION AUTHORIZATION role, or
        /// DEFAULT (null).
        session_authorization: ?Name,
        constraints: Constraints,
        /// SET TRANSACTION modes.
        transaction: TransactionModes,
        /// SET SESSION CHARACTERISTICS AS
        /// TRANSACTION modes.
        session_characteristics: TransactionModes,
        /// SET TRANSACTION SNAPSHOT 'snapshot'.
        transaction_snapshot: []const u8,
        time_zone: TimeZone,
        /// SET SCHEMA 'name', the legacy spelling
        /// of SET search_path. The schema need not
        /// exist, as in PostgreSQL.
        schema: []const u8,
        /// SET NAMES 'encoding', the legacy
        /// spelling of SET client_encoding; null
        /// is SET NAMES DEFAULT.
        names: ?[]const u8,
    };

    /// SET CONSTRAINTS {ALL | name [, ...]}
    /// {DEFERRED | IMMEDIATE}.
    pub const Constraints = struct {
        all: bool = false,
        names: SmallVector(QualifiedName, 2) = .{},
        deferred: bool,
    };

    /// Transaction mode clauses, as in BEGIN.
    pub const TransactionModes = struct {
        isolation: ?enum { read_uncommitted, read_committed, repeatable_read, serializable } = null,
        access: ?enum { read_only, read_write } = null,
        deferrable: ?bool = null,
    };

    /// SET TIME ZONE value, LOCAL, or DEFAULT.
    pub const TimeZone = union(enum) {
        value: FunctionOptions.SetClause.SetValue,
        interval: *Expr,
        local,
        default_,
    };
};

/// SHOW (a PostgreSQL form).
pub const ShowStmt = struct {
    span: Span,
    kind: Kind,

    pub const Kind = union(enum) {
        parameter: QualifiedName,
        all,
        time_zone,
        transaction_isolation_level,
        session_authorization,
        role,
    };
};

/// RESET (a PostgreSQL form).
pub const ResetStmt = struct {
    span: Span,
    kind: Kind,

    pub const Kind = union(enum) {
        parameter: QualifiedName,
        all,
        time_zone,
        session_authorization,
        role,
    };
};

/// TRUNCATE (a PostgreSQL form).
pub const Truncate = struct {
    span: Span,
    tables: SmallVector(TableExpr.TableRef, 2),
    /// RESTART IDENTITY (true) or CONTINUE
    /// IDENTITY (false), when written.
    restart_identity: ?bool = null,
    behavior: ?enum { cascade, restrict } = null,
};

/// PREPARE (a PostgreSQL form). The prepared
/// statement is a query, INSERT, UPDATE,
/// DELETE, or MERGE.
pub const Prepare = struct {
    span: Span,
    name: Name,
    param_types: SmallVector(TypeName, 2) = .{},
    statement: *Statement,
};

/// EXECUTE (a PostgreSQL form).
pub const ExecuteStmt = struct {
    span: Span,
    name: Name,
    args: SmallVector(*Expr, 2) = .{},
};

/// DEALLOCATE (a PostgreSQL form). A null name
/// is DEALLOCATE ALL.
pub const Deallocate = struct {
    span: Span,
    name: ?Name = null,
    /// True when the PREPARE word was written.
    prepare_word: bool = false,
};

/// GRANT and REVOKE (PostgreSQL forms): either a
/// privilege grant on an object or a role
/// membership grant.
pub const Grant = struct {
    span: Span,
    revoke: bool = false,
    kind: Kind,
    /// REVOKE {GRANT|ADMIN|INHERIT|SET} OPTION
    /// FOR: the option kind being revoked.
    option_for: ?OptionKind = null,
    grantees: SmallVector(Grantee, 2),
    /// WITH GRANT OPTION on a privilege grant.
    with_option: bool = false,
    /// WITH ADMIN/INHERIT/SET options on a role
    /// membership grant, in written order.
    role_options: SmallVector(RoleOption, 3) = .{},
    /// GRANTED BY role.
    granted_by: ?Grantee = null,
    behavior: ?enum { cascade, restrict } = null,

    pub const Kind = union(enum) {
        privileges: Privileges,
        /// Role membership: the roles granted.
        roles: SmallVector(Name, 2),
    };

    /// A grant option kind. GRANT applies to
    /// privileges; ADMIN, INHERIT, and SET apply
    /// to role membership.
    pub const OptionKind = enum { grant, admin, inherit, set };

    /// One WITH option on a role membership
    /// grant: ADMIN OPTION (value null), INHERIT
    /// TRUE, SET FALSE, and so on.
    pub const RoleOption = struct {
        kind: enum { admin, inherit, set },
        /// Null for the OPTION spelling.
        value: ?bool = null,
    };

    pub const Privileges = struct {
        /// ALL [PRIVILEGES], with optional column
        /// list.
        all: ?SmallVector(Name, 2) = null,
        /// True when the PRIVILEGES word was
        /// written after ALL.
        privileges_word: bool = false,
        list: SmallVector(Privilege, 2) = .{},
        target: Target,
    };

    pub const Privilege = struct {
        name: Name,
        columns: SmallVector(Name, 2) = .{},
    };

    /// The object a privilege grant applies to.
    pub const Target = union(enum) {
        table: SmallVector(QualifiedName, 2),
        sequence: SmallVector(QualifiedName, 2),
        database: SmallVector(Name, 2),
        domain: SmallVector(QualifiedName, 2),
        foreign_data_wrapper: SmallVector(Name, 2),
        foreign_server: SmallVector(Name, 2),
        function: SmallVector(FunctionSignature, 2),
        procedure: SmallVector(FunctionSignature, 2),
        routine: SmallVector(FunctionSignature, 2),
        language: SmallVector(Name, 2),
        large_object: SmallVector([]const u8, 2),
        parameter: SmallVector(QualifiedName, 2),
        schema: SmallVector(Name, 2),
        tablespace: SmallVector(Name, 2),
        type: SmallVector(QualifiedName, 2),
        all_tables_in_schema: SmallVector(Name, 2),
        all_sequences_in_schema: SmallVector(Name, 2),
        all_functions_in_schema: SmallVector(Name, 2),
        all_procedures_in_schema: SmallVector(Name, 2),
        all_routines_in_schema: SmallVector(Name, 2),
    };

    pub const FunctionSignature = struct {
        name: QualifiedName,
        /// Argument types; null when no argument
        /// list was written.
        args: ?SmallVector(TypeName, 2) = null,
    };

    /// A grantee: a role, PUBLIC, or a
    /// current-role form.
    pub const Grantee = struct {
        span: Span,
        group: bool = false,
        kind: union(enum) {
            role: Name,
            public,
            current_role,
            current_user,
            session_user,
        },
    };
};

/// COMMENT ON (a PostgreSQL form).
pub const Comment = struct {
    span: Span,
    target: Target,
    /// The comment text, or null for IS NULL.
    text: ?[]const u8,

    pub const Target = union(enum) {
        access_method: Name,
        aggregate: Drop.AggregateSignature,
        cast: Drop.CastTarget,
        collation: QualifiedName,
        column: QualifiedName,
        constraint_on_table: NamedOnTable,
        constraint_on_domain: NamedOnDomain,
        conversion: QualifiedName,
        database: Name,
        domain: QualifiedName,
        event_trigger: Name,
        extension: Name,
        foreign_data_wrapper: Name,
        foreign_table: QualifiedName,
        function: Drop.FunctionSignature,
        index: QualifiedName,
        language: Name,
        large_object: []const u8,
        materialized_view: QualifiedName,
        operator: Drop.OperatorSignature,
        operator_class: OperatorClassName,
        operator_family: OperatorClassName,
        policy_on_table: NamedOnTable,
        procedure: Drop.FunctionSignature,
        publication: Name,
        role: Name,
        routine: Drop.FunctionSignature,
        rule_on_table: NamedOnTable,
        schema: Name,
        sequence: QualifiedName,
        server: Name,
        statistics: QualifiedName,
        subscription: Name,
        table: QualifiedName,
        tablespace: Name,
        text_search_configuration: QualifiedName,
        text_search_dictionary: QualifiedName,
        text_search_parser: QualifiedName,
        text_search_template: QualifiedName,
        transform: Transform,
        trigger_on_table: NamedOnTable,
        type: QualifiedName,
        view: QualifiedName,
    };

    pub const OperatorClassName = struct {
        name: QualifiedName,
        method: Name,
    };

    pub const NamedOnTable = struct {
        name: Name,
        table: QualifiedName,
    };

    pub const NamedOnDomain = struct {
        name: Name,
        domain: QualifiedName,
    };

    pub const Transform = struct {
        type_name: TypeName,
        language: Name,
    };
};

/// CREATE RULE (a PostgreSQL form).
pub const CreateRule = struct {
    span: Span,
    or_replace: bool = false,
    name: Name,
    event: enum { select, insert, update, delete },
    table: QualifiedName,
    where: ?*Expr = null,
    instead: bool = false,
    /// Rule actions; empty is DO NOTHING.
    actions: SmallVector(Action, 2) = .{},

    pub const Action = union(enum) {
        statement: *Statement,
        notify: Notify,
    };

    pub const Notify = struct {
        channel: Name,
        payload: ?[]const u8 = null,
    };
};

/// ALTER RULE name ON table RENAME TO new_name
/// (a PostgreSQL form).
pub const AlterRule = struct {
    span: Span,
    name: Name,
    table: QualifiedName,
    rename_to: Name,
};

/// CREATE POLICY (a PostgreSQL form).
pub const CreatePolicy = struct {
    span: Span,
    name: Name,
    table: QualifiedName,
    /// AS PERMISSIVE (true) or AS RESTRICTIVE
    /// (false), when written.
    permissive: ?bool = null,
    command: enum { all, select, insert, update, delete } = .all,
    /// Roles the policy applies to; empty is the
    /// PUBLIC default.
    roles: SmallVector(Grant.Grantee, 2) = .{},
    using: ?*Expr = null,
    with_check: ?*Expr = null,
};

/// ALTER POLICY (a PostgreSQL form).
pub const AlterPolicy = struct {
    span: Span,
    name: Name,
    table: QualifiedName,
    action: Action,

    pub const Action = union(enum) {
        rename_to: Name,
        alter: Alter,
    };

    pub const Alter = struct {
        roles: SmallVector(Grant.Grantee, 2) = .{},
        using: ?*Expr = null,
        with_check: ?*Expr = null,
    };
};

/// Role options shared by CREATE ROLE, CREATE
/// USER, CREATE GROUP, and ALTER ROLE forms.
pub const RoleOptions = struct {
    superuser: ?bool = null,
    createdb: ?bool = null,
    createrole: ?bool = null,
    inherit: ?bool = null,
    login: ?bool = null,
    replication: ?bool = null,
    bypassrls: ?bool = null,
    connection_limit: ?i64 = null,
    password: Password = .unspecified,
    valid_until: ?[]const u8 = null,
    in_role: SmallVector(Name, 2) = .{},
    role_members: SmallVector(Name, 2) = .{},
    admin: SmallVector(Name, 2) = .{},
    sysid: ?i64 = null,

    pub const Password = union(enum) {
        unspecified,
        null,
        value: []const u8,
    };
};

/// CREATE ROLE, CREATE USER, and CREATE GROUP
/// (PostgreSQL forms).
pub const CreateRole = struct {
    span: Span,
    kind: enum { role, user, group } = .role,
    name: Name,
    with_word: bool = false,
    options: RoleOptions = .{},
};

/// ALTER ROLE, ALTER USER, and ALTER GROUP
/// (PostgreSQL forms).
pub const AlterRole = struct {
    span: Span,
    kind: enum { role, user, group } = .role,
    /// The role name; null is ALTER ROLE ALL.
    name: ?Name,
    action: Action,

    pub const Action = union(enum) {
        options: Options,
        rename_to: Name,
        set_parameter: SetParameter,
        reset_parameter: ResetParameter,
        add_user: SmallVector(Name, 2),
        drop_user: SmallVector(Name, 2),
    };

    pub const Options = struct {
        with_word: bool = false,
        options: RoleOptions = .{},
    };

    pub const SetParameter = struct {
        database: ?Name = null,
        clause: FunctionOptions.SetClause,
    };

    pub const ResetParameter = struct {
        database: ?Name = null,
        /// Null is RESET ALL.
        parameter: ?QualifiedName = null,
    };
};

/// CREATE MATERIALIZED VIEW (a PostgreSQL form).
pub const CreateMaterializedView = struct {
    span: Span,
    /// True for CREATE UNLOGGED MATERIALIZED
    /// VIEW, which PostgreSQL parses and
    /// rejects semantically.
    unlogged: bool = false,
    if_not_exists: bool = false,
    name: QualifiedName,
    columns: SmallVector(Name, 4) = .{},
    access_method: ?Name = null,
    storage_params: SmallVector(StorageParam, 2) = .{},
    /// True when WITH (...) was written.
    storage_present: bool = false,
    tablespace: ?Name = null,
    query: *Query,
    /// WITH DATA (true) or WITH NO DATA (false),
    /// when written.
    with_data: ?bool = null,
};

/// ALTER MATERIALIZED VIEW (a PostgreSQL form).
pub const AlterMaterializedView = struct {
    span: Span,
    if_exists: bool = false,
    /// The relation name; empty parts for the
    /// ALL IN TABLESPACE form.
    name: QualifiedName,
    /// ALL IN TABLESPACE tablespace, when
    /// written; the action is then SET
    /// TABLESPACE.
    all_in_tablespace: ?Name = null,
    /// OWNED BY roles of the ALL IN TABLESPACE
    /// form.
    owned_by: SmallVector(Name, 2) = .{},
    action: Action,

    pub const Action = union(enum) {
        rename_to: Name,
        set_schema: Name,
        owner_to: Name,
        alter_column: AlterColumn,
        set_storage_params: SmallVector(StorageParam, 2),
        reset_storage_params: SmallVector(QualifiedName, 2),
        set_tablespace: Name,
        set_access_method: Name,
        depends_on_extension: Name,
        no_depends_on_extension: Name,
        cluster_on: Name,
        set_without_cluster,
        rename_column: RenameColumn,
    };

    pub const RenameColumn = struct {
        from: Name,
        to: Name,
    };

    pub const AlterColumn = struct {
        column: Name,
        action: union(enum) {
            set_statistics: i64,
            set_options: SmallVector(StorageParam, 2),
            reset_options: SmallVector(QualifiedName, 2),
            set_storage: Name,
        },
    };
};

/// REFRESH MATERIALIZED VIEW (a PostgreSQL
/// form).
pub const RefreshMaterializedView = struct {
    span: Span,
    concurrently: bool = false,
    name: QualifiedName,
    with_data: ?bool = null,
};

/// CREATE CAST (a PostgreSQL form).
pub const CreateCast = struct {
    span: Span,
    source: TypeName,
    target: TypeName,
    method: Method,
    context: enum { explicit, assignment, implicit } = .explicit,

    pub const Method = union(enum) {
        function: Grant.FunctionSignature,
        inout,
        without_function,
    };
};

/// CREATE OPERATOR (a PostgreSQL form).
pub const CreateOperator = struct {
    span: Span,
    name: OperatorName,
    function: ?QualifiedName = null,
    /// True when PROCEDURE spelled the function
    /// option.
    procedure_word: bool = false,
    leftarg: ?TypeName = null,
    rightarg: ?TypeName = null,
    commutator: ?OperatorName = null,
    negator: ?OperatorName = null,
    restrict: ?QualifiedName = null,
    join: ?QualifiedName = null,
    hashes: bool = false,
    merges: bool = false,
};

/// ALTER OPERATOR (a PostgreSQL form).
pub const AlterOperator = struct {
    span: Span,
    signature: Drop.OperatorSignature,
    action: union(enum) {
        owner_to: Name,
        set_schema: Name,
    },
};

/// CREATE AGGREGATE (a PostgreSQL form).
pub const CreateAggregate = struct {
    span: Span,
    or_replace: bool = false,
    name: QualifiedName,
    args: Drop.AggregateSignature.List = .{},
    star: bool = false,
    options: Options = .{},

    pub const Options = struct {
        sfunc: ?QualifiedName = null,
        stype: ?TypeName = null,
        sspace: ?i64 = null,
        finalfunc: ?QualifiedName = null,
        finalfunc_extra: bool = false,
        finalfunc_modify: ?Name = null,
        combinefunc: ?QualifiedName = null,
        serialfunc: ?QualifiedName = null,
        deserialfunc: ?QualifiedName = null,
        initcond: ?[]const u8 = null,
        msfunc: ?QualifiedName = null,
        minvfunc: ?QualifiedName = null,
        mstype: ?TypeName = null,
        msspace: ?i64 = null,
        mfinalfunc: ?QualifiedName = null,
        mfinalfunc_extra: bool = false,
        mfinalfunc_modify: ?Name = null,
        minitcond: ?[]const u8 = null,
        sortop: ?OperatorName = null,
        parallel: ?Name = null,
        hypothetical: bool = false,
        /// Unrecognized options, which PostgreSQL
        /// accepts with a warning.
        unknown: []Unknown = &.{},

        pub const Unknown = struct {
            name: Name,
            value: ?[]const u8 = null,
        };
    };
};

/// ALTER AGGREGATE (a PostgreSQL form).
pub const AlterAggregate = struct {
    span: Span,
    signature: Drop.AggregateSignature,
    action: union(enum) {
        rename_to: Name,
        owner_to: Name,
        set_schema: Name,
    },
};

/// One entry of a publication object list
/// (PostgreSQL CREATE and ALTER PUBLICATION).
/// The list is flat: a TABLE entry carries one
/// table, a TABLES IN SCHEMA entry one schema,
/// and the ALL forms stand alone or together.
pub const PublicationEntry = union(enum) {
    /// ALL TABLES, with the EXCEPT table list
    /// when written (empty without EXCEPT; the
    /// flag distinguishes an empty EXCEPT list,
    /// which PostgreSQL rejects at parse).
    all_tables: AllTables,
    /// ALL SEQUENCES.
    all_sequences,
    /// TABLE [ONLY] name [*] [(columns)]
    /// [WHERE (expression)].
    table: TableEntry,
    /// TABLES IN SCHEMA name, or CURRENT_SCHEMA
    /// when the name is absent.
    schema: ?Name,

    pub const AllTables = struct {
        except_present: bool = false,
        except: SmallVector(TableEntry, 1) = .{},
    };

    pub const TableEntry = struct {
        only: bool = false,
        /// True for the ONLY (name) spelling.
        only_paren: bool = false,
        star: bool = false,
        name: QualifiedName,
        columns: SmallVector(Name, 2) = .{},
        where: ?*Expr = null,
    };
};

/// CREATE PUBLICATION (a PostgreSQL form).
/// Options are generic name and value pairs the
/// checker validates against the publication
/// parameter table.
pub const CreatePublication = struct {
    span: Span,
    name: Name,
    entries: SmallVector(PublicationEntry, 2) = .{},
    options: SmallVector(Utility.Option, 2) = .{},
    /// True when WITH (...) was written.
    options_present: bool = false,
};

/// ALTER PUBLICATION (a PostgreSQL form).
pub const AlterPublication = struct {
    span: Span,
    name: Name,
    action: Action,

    pub const Action = union(enum) {
        add: SmallVector(PublicationEntry, 2),
        drop: SmallVector(PublicationEntry, 2),
        set_entries: SmallVector(PublicationEntry, 2),
        set_options: SmallVector(Utility.Option, 2),
        owner_to: Name,
        rename_to: Name,
    };
};

/// CREATE SUBSCRIPTION (a PostgreSQL form).
/// Options are generic name and value pairs the
/// checker validates against the subscription
/// parameter table.
pub const CreateSubscription = struct {
    span: Span,
    name: Name,
    source: Source,
    publications: SmallVector(Name, 2),
    options: SmallVector(Utility.Option, 2) = .{},
    /// True when WITH (...) was written.
    options_present: bool = false,

    pub const Source = union(enum) {
        /// CONNECTION 'conninfo'.
        connection: []const u8,
        /// SERVER server_name.
        server: Name,
    };
};

/// ALTER SUBSCRIPTION (a PostgreSQL form).
pub const AlterSubscription = struct {
    span: Span,
    name: Name,
    action: Action,

    pub const Action = union(enum) {
        connection: []const u8,
        server: Name,
        set_publication: PublicationChange,
        add_publication: PublicationChange,
        drop_publication: PublicationChange,
        refresh_publication: Refresh,
        refresh_sequences,
        enable,
        disable,
        set_options: SmallVector(Utility.Option, 2),
        skip: SmallVector(Utility.Option, 2),
        owner_to: Name,
        rename_to: Name,
    };

    /// SET, ADD, or DROP PUBLICATION with its
    /// optional WITH (...) option list.
    pub const PublicationChange = struct {
        publications: SmallVector(Name, 2),
        options: SmallVector(Utility.Option, 2) = .{},
        options_present: bool = false,
    };

    /// REFRESH PUBLICATION with its optional
    /// WITH (...) option list.
    pub const Refresh = struct {
        options: SmallVector(Utility.Option, 2) = .{},
        options_present: bool = false,
    };
};

/// One OPTIONS (...) element of a foreign-data
/// object: the shared shape of the wrapper,
/// server, user mapping, and foreign table
/// option lists.
pub const ForeignOption = AlterTable.FdwOption;

/// A HANDLER, VALIDATOR, or CONNECTION clause
/// of a foreign data wrapper: a function name,
/// or the explicit NO form.
pub const ForeignFunctionClause = union(enum) {
    none,
    function: QualifiedName,
};

/// CREATE FOREIGN DATA WRAPPER (a PostgreSQL
/// form).
pub const CreateForeignDataWrapper = struct {
    span: Span,
    name: Name,
    handler: ?ForeignFunctionClause = null,
    validator: ?ForeignFunctionClause = null,
    connection: ?ForeignFunctionClause = null,
    options: SmallVector(ForeignOption, 2) = .{},
    /// True when OPTIONS (...) was written.
    options_present: bool = false,
};

/// ALTER FOREIGN DATA WRAPPER (a PostgreSQL
/// form).
pub const AlterForeignDataWrapper = struct {
    span: Span,
    name: Name,
    action: Action,

    pub const Action = union(enum) {
        clauses: Clauses,
        owner_to: Name,
        rename_to: Name,
    };

    /// The clause list form: any of HANDLER,
    /// VALIDATOR, CONNECTION, and OPTIONS, in
    /// that order, at least one present.
    pub const Clauses = struct {
        handler: ?ForeignFunctionClause = null,
        validator: ?ForeignFunctionClause = null,
        connection: ?ForeignFunctionClause = null,
        options: SmallVector(ForeignOption, 2) = .{},
        options_present: bool = false,
    };
};

/// CREATE SERVER (a PostgreSQL form).
pub const CreateServer = struct {
    span: Span,
    if_not_exists: bool = false,
    name: Name,
    /// TYPE 'server_type', when written.
    type_: ?[]const u8 = null,
    /// VERSION 'server_version', when written.
    version: ?[]const u8 = null,
    fdw: Name,
    options: SmallVector(ForeignOption, 2) = .{},
    options_present: bool = false,
};

/// ALTER SERVER (a PostgreSQL form).
pub const AlterServer = struct {
    span: Span,
    name: Name,
    action: Action,

    pub const Action = union(enum) {
        clauses: Clauses,
        owner_to: Name,
        rename_to: Name,
    };

    /// The clause list form: VERSION and
    /// OPTIONS, at least one present.
    pub const Clauses = struct {
        version: ?[]const u8 = null,
        options: SmallVector(ForeignOption, 2) = .{},
        options_present: bool = false,
    };
};

/// The role a user mapping binds: a named role,
/// PUBLIC, or a session role specification.
pub const UserMappingRole = union(enum) {
    role: Name,
    public,
    current_role,
    current_user,
    session_user,
    user,
};

/// CREATE USER MAPPING (a PostgreSQL form).
pub const CreateUserMapping = struct {
    span: Span,
    if_not_exists: bool = false,
    role: UserMappingRole,
    server: Name,
    options: SmallVector(ForeignOption, 2) = .{},
    options_present: bool = false,
};

/// ALTER USER MAPPING (a PostgreSQL form).
pub const AlterUserMapping = struct {
    span: Span,
    role: UserMappingRole,
    server: Name,
    options: SmallVector(ForeignOption, 2),
};

/// DROP USER MAPPING (a PostgreSQL form). Its
/// own payload: the mapping is named by role
/// and server, not by an object name.
pub const DropUserMapping = struct {
    span: Span,
    if_exists: bool = false,
    role: UserMappingRole,
    server: Name,
};

/// CREATE FOREIGN TABLE (a PostgreSQL form).
/// The relation definition reuses the CREATE
/// TABLE payload: column definitions (with
/// foreign OPTIONS), table constraints, LIKE
/// sources, INHERITS parents, and the PARTITION
/// OF form.
pub const CreateForeignTable = struct {
    span: Span,
    table: CreateTable,
    server: Name,
    options: SmallVector(ForeignOption, 2) = .{},
    options_present: bool = false,
};

/// CREATE ACCESS METHOD (a PostgreSQL form).
pub const CreateAccessMethod = struct {
    span: Span,
    name: Name,
    /// TYPE INDEX or TYPE TABLE.
    kind: enum { index, table },
    /// HANDLER handler_function.
    handler: QualifiedName,
};

/// CREATE LANGUAGE (a PostgreSQL form). The
/// handler-less form installs the language from
/// the extension of the same name.
pub const CreateLanguage = struct {
    span: Span,
    /// True for CREATE OR REPLACE.
    or_replace: bool = false,
    /// True when TRUSTED was written.
    trusted: bool = false,
    /// True when PROCEDURAL was written.
    procedural: bool = false,
    name: Name,
    /// HANDLER handler_function, when written.
    handler: ?QualifiedName = null,
    /// INLINE inline_function, when written.
    inline_handler: ?QualifiedName = null,
    /// VALIDATOR validator_function, when
    /// written.
    validator: ?QualifiedName = null,
};

/// ALTER LANGUAGE (a PostgreSQL form).
pub const AlterLanguage = struct {
    span: Span,
    name: Name,
    action: Action,

    pub const Action = union(enum) {
        rename_to: Name,
        owner_to: Name,
    };
};

/// One tablespace option: a name and the value
/// text as written (a signed numeric literal or
/// a string literal, decoded).
pub const TablespaceOption = struct {
    span: Span,
    name: Name,
    value: []const u8,
    /// True when the value was a string literal.
    string: bool = false,
};

/// CREATE TABLESPACE (a PostgreSQL form).
pub const CreateTablespace = struct {
    span: Span,
    name: Name,
    /// OWNER role, when written.
    owner: ?Name = null,
    /// LOCATION 'directory'.
    location: []const u8,
    /// WITH (option = value, ...), when written.
    options: SmallVector(TablespaceOption, 2) = .{},
    options_present: bool = false,
};

/// ALTER TABLESPACE (a PostgreSQL form).
pub const AlterTablespace = struct {
    span: Span,
    name: Name,
    action: Action,

    pub const Action = union(enum) {
        rename_to: Name,
        owner_to: Name,
        /// SET (option = value, ...).
        set_options: SmallVector(TablespaceOption, 2),
        /// RESET (option, ...).
        reset_options: SmallVector(Name, 2),
    };
};

/// One CREATE COLLATION option (a PostgreSQL
/// form): `name = value`, where the value is a
/// string literal, a boolean, or a bare name.
pub const CollationOption = struct {
    span: Span,
    name: Name,
    value: Value,

    pub const Value = union(enum) {
        string: []const u8,
        boolean: bool,
        name: Name,
    };
};

/// CREATE COLLATION (a PostgreSQL form): the
/// option-list form or the FROM form.
pub const CreateCollation = struct {
    span: Span,
    name: QualifiedName,
    options: SmallVector(CollationOption, 4) = .{},
    /// FROM existing collation, when written.
    from: ?CollationName = null,
};

/// ALTER COLLATION (a PostgreSQL form).
pub const AlterCollation = struct {
    span: Span,
    name: CollationName,
    action: Action,

    pub const Action = union(enum) {
        rename_to: Name,
        owner_to: Name,
        set_schema: Name,
        refresh_version,
    };
};

/// CREATE CONVERSION (a PostgreSQL form).
pub const CreateConversion = struct {
    span: Span,
    is_default: bool = false,
    name: QualifiedName,
    /// FOR 'source_encoding'.
    source_encoding: []const u8,
    /// TO 'target_encoding'.
    target_encoding: []const u8,
    /// FROM conversion function.
    function: QualifiedName,
};

/// ALTER CONVERSION (a PostgreSQL form).
pub const AlterConversion = struct {
    span: Span,
    name: QualifiedName,
    action: Action,

    pub const Action = union(enum) {
        rename_to: Name,
        owner_to: Name,
        set_schema: Name,
    };
};

/// One CREATE DATABASE or ALTER DATABASE WITH
/// option: `name [=] value`.
pub const DatabaseOption = struct {
    span: Span,
    name: Name,
    /// True when `=` was written.
    equals: bool = false,
    value: Value,

    pub const Value = union(enum) {
        string: []const u8,
        /// Signed numeric text as written.
        number: []const u8,
        name: Name,
        boolean: bool,
    };
};

/// CREATE DATABASE (a PostgreSQL form).
pub const CreateDatabase = struct {
    span: Span,
    name: Name,
    /// True when WITH was written.
    with_word: bool = false,
    options: SmallVector(DatabaseOption, 4) = .{},
};

/// ALTER DATABASE (a PostgreSQL form).
pub const AlterDatabase = struct {
    span: Span,
    name: Name,
    action: Action,

    pub const Action = union(enum) {
        rename_to: Name,
        owner_to: Name,
        set_tablespace: Name,
        set_parameter: FunctionOptions.SetClause,
        /// Null is RESET ALL.
        reset_parameter: ?QualifiedName,
        with_options: SmallVector(DatabaseOption, 2),
        refresh_collation_version,
    };
};

/// ALTER SYSTEM (a PostgreSQL form).
pub const AlterSystem = struct {
    span: Span,
    action: Action,

    pub const Action = union(enum) {
        set_parameter: FunctionOptions.SetClause,
        /// Null is RESET ALL.
        reset_parameter: ?QualifiedName,
    };
};

/// CREATE EVENT TRIGGER (a PostgreSQL form).
pub const CreateEventTrigger = struct {
    span: Span,
    name: Name,
    event: Name,
    /// WHEN TAG IN (...) values as written.
    tags: SmallVector([]const u8, 4) = .{},
    tags_present: bool = false,
    function: QualifiedName,
    /// True when EXECUTE PROCEDURE was written.
    procedure_word: bool = false,
};

/// ALTER EVENT TRIGGER (a PostgreSQL form).
pub const AlterEventTrigger = struct {
    span: Span,
    name: Name,
    action: Action,

    pub const Action = union(enum) {
        rename_to: Name,
        owner_to: Name,
        enable: enum { enable, disable, enable_replica, enable_always },
    };
};

/// CREATE STATISTICS (a PostgreSQL form).
pub const CreateStatistics = struct {
    span: Span,
    name: QualifiedName,
    /// Statistics kinds in parentheses, when
    /// written.
    kinds: SmallVector(Name, 2) = .{},
    kinds_present: bool = false,
    items: SmallVector(Item, 2) = .{},
    table: QualifiedName,

    pub const Item = union(enum) {
        column: Name,
        expression: *Expr,
    };
};

/// ALTER STATISTICS (a PostgreSQL form).
pub const AlterStatistics = struct {
    span: Span,
    name: QualifiedName,
    action: Action,

    pub const Action = union(enum) {
        rename_to: Name,
        owner_to: Name,
        set_schema: Name,
        /// SET STATISTICS value text as written.
        set_statistics: []const u8,
    };
};

/// ALTER EXTENSION (a PostgreSQL form).
pub const AlterExtension = struct {
    span: Span,
    name: Name,
    action: Action,

    pub const Action = union(enum) {
        /// UPDATE [TO 'version'].
        update: ?[]const u8,
        set_schema: Name,
        add_member: Member,
        drop_member: Member,
    };

    /// One ADD/DROP member object.
    pub const Member = struct {
        kind: Kind,
        name: QualifiedName,
        /// Signature types for aggregate,
        /// function, procedure, and routine;
        /// operand types for operator; source
        /// and target for cast.
        types: SmallVector(TypeName, 2) = .{},
        /// Access method for operator class and
        /// family; language for transform.
        extra: ?Name = null,
        /// Operator symbol text, for operator.
        operator: []const u8 = "",

        pub const Kind = enum {
            access_method,
            aggregate,
            cast,
            collation,
            conversion,
            domain,
            event_trigger,
            foreign_data_wrapper,
            foreign_table,
            function,
            materialized_view,
            operator,
            operator_class,
            operator_family,
            procedure,
            publication,
            routine,
            schema,
            sequence,
            server,
            statistics,
            table,
            tablespace,
            text_search_configuration,
            text_search_dictionary,
            text_search_parser,
            text_search_template,
            transform,
            type,
            view,
        };
    };
};

/// ALTER OPERATOR CLASS / FAMILY (a
/// PostgreSQL form).
pub const AlterOperatorClass = struct {
    span: Span,
    family: bool = false,
    name: QualifiedName,
    method: Name,
    action: Action,

    pub const Action = union(enum) {
        rename_to: Name,
        owner_to: Name,
        set_schema: Name,
        add_member: Member,
        drop_member: Member,
    };

    /// One family member: ADD OPERATOR strategy
    /// op (types), ADD FUNCTION strategy
    /// name(types), DROP OPERATOR strategy
    /// (types), DROP FUNCTION strategy (types).
    pub const Member = struct {
        function: bool = false,
        strategy: []const u8,
        /// Operator symbol text for ADD OPERATOR;
        /// empty for the DROP forms.
        operator: []const u8 = "",
        /// Function name for ADD FUNCTION.
        name: ?QualifiedName = null,
        types: SmallVector(TypeName, 2) = .{},
    };
};

/// ALTER SCHEMA (a PostgreSQL form).
pub const AlterSchema = struct {
    span: Span,
    name: Name,
    action: Action,

    pub const Action = union(enum) {
        rename_to: Name,
        owner_to: Name,
    };
};

/// The kind of a text search object
/// (PostgreSQL).
pub const TextSearchKind = enum {
    configuration,
    dictionary,
    parser,
    template,
};

/// One option of a CREATE TEXT SEARCH or ALTER
/// TEXT SEARCH DICTIONARY statement: a name and
/// a value, which PostgreSQL's grammar admits
/// as a qualified name, a string literal, or a
/// boolean.
pub const TextSearchOption = struct {
    span: Span,
    name: Name,
    value: Value,

    pub const Value = union(enum) {
        name: QualifiedName,
        string: []const u8,
        boolean: bool,
    };
};

/// CREATE TEXT SEARCH CONFIGURATION, DICTIONARY,
/// PARSER, or TEMPLATE (PostgreSQL forms). The
/// option list is the parenthesized list as
/// written; the checker validates it against
/// the kind.
pub const CreateTextSearch = struct {
    span: Span,
    kind: TextSearchKind,
    name: QualifiedName,
    options: SmallVector(TextSearchOption, 4) = .{},
};

/// ALTER TEXT SEARCH CONFIGURATION, DICTIONARY,
/// PARSER, or TEMPLATE (PostgreSQL forms).
pub const AlterTextSearch = struct {
    span: Span,
    kind: TextSearchKind,
    name: QualifiedName,
    action: Action,

    pub const Action = union(enum) {
        rename_to: Name,
        owner_to: Name,
        set_schema: Name,
        /// ALTER TEXT SEARCH DICTIONARY name
        /// (options).
        dictionary_options: SmallVector(TextSearchOption, 2),
        mapping: Mapping,
    };

    /// One configuration mapping action: ADD
    /// MAPPING FOR tokens WITH dictionaries,
    /// ALTER MAPPING FOR tokens WITH
    /// dictionaries, ALTER MAPPING [FOR tokens]
    /// REPLACE old WITH new, or DROP MAPPING
    /// [IF EXISTS] FOR tokens.
    pub const Mapping = struct {
        mode: enum { add, alter, drop },
        if_exists: bool = false,
        tokens: SmallVector(Name, 2) = .{},
        dictionaries: SmallVector(QualifiedName, 2) = .{},
        replace_from: ?QualifiedName = null,
    };
};

/// CREATE [OR REPLACE] TRANSFORM FOR type
/// LANGUAGE language (PostgreSQL form).
pub const CreateTransform = struct {
    span: Span,
    or_replace: bool = false,
    type_name: TypeName,
    language: Name,
    from_function: ?Grant.FunctionSignature = null,
    to_function: ?Grant.FunctionSignature = null,
};

/// ALTER TRIGGER name ON table (a PostgreSQL
/// form).
pub const AlterTrigger = struct {
    span: Span,
    name: Name,
    table: QualifiedName,
    action: Action,

    pub const Action = union(enum) {
        rename_to: Name,
        depends_on_extension: Name,
        no_depends_on_extension: Name,
    };
};

/// ALTER VIEW (a PostgreSQL form).
pub const AlterView = struct {
    span: Span,
    if_exists: bool = false,
    name: QualifiedName,
    action: Action,

    pub const Action = union(enum) {
        rename_to: Name,
        owner_to: Name,
        set_schema: Name,
        set_storage_params: SmallVector(StorageParam, 2),
        reset_storage_params: SmallVector(QualifiedName, 2),
        alter_column: AlterColumn,
        rename_column: AlterMaterializedView.RenameColumn,
    };

    pub const AlterColumn = struct {
        column: Name,
        /// SET DEFAULT expression, or null for
        /// DROP DEFAULT.
        set_default: ?*Expr,
    };
};

/// ALTER LARGE OBJECT oid OWNER TO role (a
/// PostgreSQL form). Large objects are
/// installation state; the checker validates
/// the role and reports the object unchecked.
pub const AlterLargeObject = struct {
    span: Span,
    oid: []const u8,
    owner: Name,
};

/// ALTER DEFAULT PRIVILEGES (a PostgreSQL
/// form): a privilege grant or revoke over an
/// object kind, for future objects.
pub const AlterDefaultPrivileges = struct {
    span: Span,
    revoke: bool = false,
    /// REVOKE GRANT OPTION FOR.
    grant_option_for: bool = false,
    /// FOR ROLE / FOR USER roles; empty is the
    /// current role.
    for_roles: SmallVector(Name, 2) = .{},
    /// IN SCHEMA schemas; empty is global.
    schemas: SmallVector(Name, 2) = .{},
    /// ALL [PRIVILEGES], with the column list
    /// PostgreSQL rejects semantically.
    all: ?SmallVector(Name, 2) = null,
    privileges_word: bool = false,
    privileges: SmallVector(Grant.Privilege, 2) = .{},
    target: Target,
    grantees: SmallVector(Grant.Grantee, 2),
    with_grant_option: bool = false,
    behavior: ?enum { cascade, restrict } = null,

    pub const Target = enum {
        tables,
        sequences,
        functions,
        routines,
        types,
        schemas,
        large_objects,
    };
};

/// A PostgreSQL utility statement: transaction
/// control beyond BEGIN, CALL, DO, cursors, COPY,
/// LOCK, notifications, maintenance, and the
/// owned-object and foreign-schema forms. Each
/// variant carries the typed payload its checker
/// validates; option lists are generic name and
/// value pairs the checker validates against the
/// statement's option table, as PostgreSQL
/// validates them at parse analysis.
pub const Utility = struct {
    span: Span,
    kind: Kind,

    pub const Kind = union(enum) {
        /// ABORT [WORK | TRANSACTION]
        /// [AND [NO] CHAIN].
        abort: struct { chain: bool = false },
        /// START TRANSACTION [modes].
        start_transaction: SetStmt.TransactionModes,
        /// COMMIT PREPARED 'identifier'.
        commit_prepared: []const u8,
        /// ROLLBACK PREPARED 'identifier'.
        rollback_prepared: []const u8,
        /// PREPARE TRANSACTION 'identifier'.
        prepare_transaction: []const u8,
        /// CALL procedure (arguments).
        call: Call,
        /// DO [LANGUAGE language] body.
        do_: Do,
        /// DECLARE name cursor options CURSOR
        /// [WITH | WITHOUT HOLD] FOR query.
        declare_cursor: DeclareCursor,
        /// FETCH or MOVE direction FROM cursor.
        fetch: Fetch,
        /// CLOSE cursor, or CLOSE ALL (null).
        close_cursor: ?Name,
        /// COPY table or query TO or FROM an
        /// endpoint with options.
        copy: Copy,
        /// LOCK tables in a lock mode.
        lock: Lock,
        /// LISTEN channel.
        listen: Name,
        /// NOTIFY channel [, payload].
        notify: Notify,
        /// UNLISTEN channel, or UNLISTEN *
        /// (null).
        unlisten: ?Name,
        /// DISCARD target.
        discard: Discard,
        /// CHECKPOINT.
        checkpoint,
        /// LOAD library.
        load: []const u8,
        /// CLUSTER [(options)] [table [USING
        /// index]].
        cluster: Cluster,
        /// REPACK [(options)] [table [USING
        /// INDEX index]].
        repack: Cluster,
        /// WAIT FOR LSN lsn [WITH (options)].
        wait_for_lsn: Wait,
        /// SECURITY LABEL [FOR provider] ON
        /// object IS label.
        security_label: SecurityLabel,
        /// REASSIGN OWNED BY roles TO role.
        reassign_owned: ReassignOwned,
        /// DROP OWNED BY roles [CASCADE].
        drop_owned: DropOwned,
        /// IMPORT FOREIGN SCHEMA remote FROM
        /// SERVER server INTO local.
        import_foreign_schema: ImportForeignSchema,
    };

    /// SECURITY LABEL.
    pub const SecurityLabel = struct {
        provider: ?Name = null,
        target: Comment.Target,
        label: ?[]const u8,
    };

    /// REASSIGN OWNED BY.
    pub const ReassignOwned = struct {
        from: SmallVector(Grant.Grantee, 2),
        to: Grant.Grantee,
    };

    /// DROP OWNED BY.
    pub const DropOwned = struct {
        roles: SmallVector(Grant.Grantee, 2),
        cascade: bool = false,
    };

    /// IMPORT FOREIGN SCHEMA.
    pub const ImportForeignSchema = struct {
        remote: Name,
        limit: enum { none, limit_to, except } = .none,
        tables: SmallVector(Name, 2) = .{},
        server: Name,
        local: Name,
        options: SmallVector(Option, 2) = .{},
    };

    /// LOCK.
    pub const Lock = struct {
        tables: SmallVector(TableExpr.TableRef, 2),
        mode: ?Mode = null,
        nowait: bool = false,

        pub const Mode = enum {
            access_share,
            row_share,
            row_exclusive,
            share_update_exclusive,
            share,
            share_row_exclusive,
            exclusive,
            access_exclusive,
        };
    };

    /// NOTIFY.
    pub const Notify = struct {
        channel: Name,
        payload: ?[]const u8 = null,
    };

    /// The DISCARD target.
    pub const Discard = enum { all, plans, sequences, temp };

    /// CLUSTER and REPACK share one shape.
    pub const Cluster = struct {
        options: SmallVector(Option, 2) = .{},
        table: ?QualifiedName = null,
        index: ?Name = null,
    };

    /// WAIT FOR LSN.
    pub const Wait = struct {
        lsn: []const u8,
        options: SmallVector(Option, 2) = .{},
    };

    /// One name-value option of a parenthesized
    /// option list (COPY, VACUUM, ANALYZE, WAIT,
    /// REPACK, IMPORT FOREIGN SCHEMA).
    pub const Option = struct {
        name: Name,
        value: ?Value = null,

        pub const Value = union(enum) {
            /// A bare word (true, csv, match).
            word: []const u8,
            /// A string literal, unescaped.
            string: []const u8,
            /// A numeric literal, with sign.
            number: []const u8,
            /// A parenthesized column list.
            columns: SmallVector(Name, 2),
            /// The `*` form.
            star,
        };
    };

    /// COPY.
    pub const Copy = struct {
        target: Target,
        direction: enum { to, from },
        endpoint: Endpoint,
        options: SmallVector(Option, 2) = .{},
        /// The COPY FROM row filter.
        where: ?*Expr = null,

        pub const Target = union(enum) {
            table: Table,
            /// COPY (statement) TO.
            statement: *Statement,
        };

        pub const Table = struct {
            name: QualifiedName,
            columns: SmallVector(Name, 2) = .{},
        };

        pub const Endpoint = union(enum) {
            stdin,
            stdout,
            file: []const u8,
            program: []const u8,
        };
    };

    /// DECLARE CURSOR.
    pub const DeclareCursor = struct {
        name: Name,
        binary: bool = false,
        insensitive: bool = false,
        /// SCROLL (true) or NO SCROLL (false).
        scroll: ?bool = null,
        /// WITH HOLD (true) or WITHOUT HOLD
        /// (false).
        hold: ?bool = null,
        query: *Query,
    };

    /// FETCH and MOVE.
    pub const Fetch = struct {
        /// True for MOVE, false for FETCH.
        move: bool = false,
        direction: Direction = .next,
        /// The row count of ABSOLUTE, RELATIVE,
        /// FORWARD, BACKWARD, and bare-count forms.
        count: ?i64 = null,
        /// True for the ALL count form.
        all: bool = false,
        cursor: Name,

        pub const Direction = enum {
            next,
            prior,
            first,
            last,
            absolute,
            relative,
            forward,
            backward,
        };
    };

    /// CALL: a procedure name and call arguments
    /// in positional, named, and VARIADIC form.
    pub const Call = struct {
        name: QualifiedName,
        args: SmallVector(ast.FunctionCall.Arg, 4) = .{},
    };

    /// DO: an optional language name and the
    /// opaque body string, never parsed.
    pub const Do = struct {
        language: ?Name = null,
        body: []const u8,
    };
};

/// A MySQL account name: user[@host], each part a
/// bare name or a string literal, or CURRENT_USER
/// (user null) with an optional host part.
pub const MysqlAccount = struct {
    span: Span,
    user: ?Part = null,
    host: ?Part = null,

    pub const Part = union(enum) {
        name: Name,
        string: []const u8,
    };
};

/// A MySQL utility or administrative statement.
/// The modeled version is MySQL 9.7; forms removed
/// by 9.7 (SHOW MASTER STATUS, RESET MASTER,
/// CHANGE MASTER, and the rest of the SLAVE and
/// MASTER spellings) are not represented and fail
/// to parse, as on the oracle.
pub const MysqlUtility = struct {
    span: Span,
    kind: Kind,

    pub const Kind = union(enum) {
        show: MysqlUtility.Show,
        describe: MysqlUtility.Describe,
        set: MysqlUtility.Set,
        start_transaction: MysqlUtility.StartTransaction,
        lock_tables: MysqlUtility.LockTables,
        lock_instance,
        unlock: MysqlUtility.Unlock,
        call: MysqlUtility.Call,
        prepare: MysqlUtility.Prepare,
        execute: MysqlUtility.Execute,
        deallocate: MysqlUtility.Deallocate,
        use_database: Name,
        create_database: MysqlUtility.CreateDatabase,
        drop_database: MysqlUtility.DropDatabase,
        alter_database: MysqlUtility.AlterDatabase,
        flush: MysqlUtility.Flush,
        reset: MysqlUtility.Reset,
        kill: MysqlUtility.Kill,
        do_: MysqlUtility.Do,
        help: []const u8,
        checksum: MysqlUtility.Checksum,
        table_maintenance: MysqlUtility.TableMaintenance,
        handler: MysqlUtility.Handler,
        xa: MysqlUtility.Xa,
        rename_table: MysqlUtility.RenameTable,
        binlog: []const u8,
        change_replication: MysqlUtility.ChangeReplication,
        replica_control: MysqlUtility.ReplicaControl,
        install: MysqlUtility.Install,
        uninstall: MysqlUtility.Uninstall,
        clone: MysqlUtility.Clone,
        shutdown,
        restart,
        cache_index: MysqlUtility.CacheIndex,
        load_index: MysqlUtility.LoadIndex,
        explain_for_connection: *Expr,
        grant: MysqlUtility.Grant,
        revoke: MysqlUtility.Revoke,
        create_user: MysqlUtility.CreateUser,
        alter_user: MysqlUtility.AlterUser,
        drop_user: MysqlUtility.DropAccount,
        create_role: MysqlUtility.CreateRole,
        drop_role: MysqlUtility.DropAccount,
        rename_user: MysqlUtility.RenameUser,
        alter_view: MysqlUtility.AlterView,
        create_routine: MysqlUtility.CreateRoutine,
        create_udf: MysqlUtility.CreateUdf,
        create_trigger: MysqlUtility.CreateTrigger,
        create_event: MysqlUtility.CreateEvent,
        alter_routine: MysqlUtility.AlterRoutine,
        alter_event: MysqlUtility.AlterEvent,
    };

    /// A LIMIT clause in SHOW and HANDLER forms:
    /// LIMIT count, LIMIT offset, count, or
    /// LIMIT count OFFSET offset, normalized to
    /// offset and count.
    pub const LimitClause = struct {
        offset: ?*Expr = null,
        count: *Expr,
    };

    pub const LikeWhere = struct {
        like: ?*Expr = null,
        where: ?*Expr = null,
    };

    pub const LikeWhereDb = struct {
        database: ?Name = null,
        like: ?*Expr = null,
        where: ?*Expr = null,
    };

    pub const Channel = struct {
        channel: ?[]const u8 = null,
    };

    /// SHOW.
    pub const Show = struct {
        full: bool = false,
        scope: enum { none, global, session } = .none,
        form: Form,

        pub const Form = union(enum) {
            tables: LikeWhereDb,
            table_status: LikeWhereDb,
            open_tables: LikeWhereDb,
            columns: Columns,
            create: Create,
            create_user: MysqlAccount,
            databases: LikeWhere,
            schemas: LikeWhere,
            variables: LikeWhere,
            status: LikeWhere,
            warnings: ?LimitClause,
            errors: ?LimitClause,
            count_warnings,
            count_errors,
            processlist,
            grants: Grants,
            character_set: LikeWhere,
            collation: LikeWhere,
            engines,
            storage_engines,
            plugins,
            privileges,
            profiles,
            profile: Profile,
            procedure_status: LikeWhere,
            function_status: LikeWhere,
            events: LikeWhereDb,
            triggers: LikeWhereDb,
            binary_logs,
            binary_log_status,
            replicas,
            replica_status: Channel,
            binlog_events: LogEvents,
            relaylog_events: LogEvents,
            engine_status: Name,
            engine_mutex: Name,
            function_code: QualifiedName,
            procedure_code: QualifiedName,
        };

        pub const Columns = struct {
            kind: enum { columns, fields, index, indexes, keys },
            table: QualifiedName,
            database: ?Name = null,
            like: ?*Expr = null,
            where: ?*Expr = null,
        };

        pub const Create = struct {
            object: enum {
                database,
                schema,
                table,
                view,
                procedure,
                function,
                trigger,
                event,
            },
            name: QualifiedName,
        };

        pub const Grants = struct {
            user: ?MysqlAccount = null,
            using_roles: SmallVector(MysqlAccount, 2) = .{},
        };

        pub const Profile = struct {
            types: SmallVector(Name, 2) = .{},
            for_query: ?*Expr = null,
            limit: ?LimitClause = null,
        };

        pub const LogEvents = struct {
            channel: ?[]const u8 = null,
            log_name: ?[]const u8 = null,
            from_pos: ?*Expr = null,
            limit: ?LimitClause = null,
        };
    };

    /// DESCRIBE, DESC, or EXPLAIN table [column].
    pub const Describe = struct {
        table: QualifiedName,
        column: ?Column = null,

        pub const Column = union(enum) {
            name: Name,
            string: []const u8,
        };
    };

    /// SET assignment list.
    pub const Set = struct {
        assignments: SmallVector(Set.Assignment, 2),

        pub const Assignment = union(enum) {
            variable: Variable,
            user_variable: UserVariable,
            names: Names,
            character_set: Names,
            password: Password,
            transaction: Transaction,
            role: Role,
            default_role: DefaultRole,
        };

        pub const Variable = struct {
            scope: enum {
                none,
                global,
                session,
                local,
                persist,
                persist_only,
            } = .none,
            /// True for the @@ spelling.
            at_at: bool = false,
            name: QualifiedName,
            value: Value,
        };

        pub const Value = union(enum) {
            expr: *Expr,
            default,
            on,
            off,
        };

        pub const UserVariable = struct {
            /// The variable name without the @.
            name: []const u8,
            value: *Expr,
        };

        /// SET NAMES charset [COLLATE collation] and
        /// SET CHARACTER SET charset; a null charset
        /// is DEFAULT.
        pub const Names = struct {
            charset: ?Name = null,
            collate: ?Name = null,
        };

        pub const Password = struct {
            user: ?MysqlAccount = null,
            value: *Expr,
        };

        pub const Transaction = struct {
            scope: enum { none, global, session } = .none,
            isolation: ?enum {
                read_uncommitted,
                read_committed,
                repeatable_read,
                serializable,
            } = null,
            access: ?enum { read_only, read_write } = null,
        };

        pub const Role = struct {
            kind: enum { none, default, all, all_except, list },
            roles: SmallVector(MysqlAccount, 2) = .{},
        };

        pub const DefaultRole = struct {
            kind: enum { none, all, list },
            roles: SmallVector(MysqlAccount, 2) = .{},
            users: SmallVector(MysqlAccount, 2) = .{},
        };
    };

    /// START TRANSACTION.
    pub const StartTransaction = struct {
        consistent_snapshot: bool = false,
        access: ?enum { read_only, read_write } = null,
    };

    /// LOCK TABLES.
    pub const LockTables = struct {
        tables: SmallVector(Table, 2),

        pub const Table = struct {
            name: QualifiedName,
            alias: ?Name = null,
            mode: enum { read, read_local, write },
        };
    };

    /// UNLOCK TABLES or UNLOCK INSTANCE.
    pub const Unlock = struct {
        kind: enum { tables, instance },
    };

    /// CALL procedure (arguments).
    pub const Call = struct {
        name: QualifiedName,
        args: SmallVector(*Expr, 2) = .{},
    };

    /// PREPARE name FROM source.
    pub const Prepare = struct {
        name: Name,
        source: *Expr,
    };

    /// EXECUTE name [USING @var, ...].
    pub const Execute = struct {
        name: Name,
        /// User variable names without the @.
        using: SmallVector([]const u8, 2) = .{},
    };

    /// DEALLOCATE PREPARE name or DROP PREPARE name.
    pub const Deallocate = struct {
        name: Name,
        drop_word: bool = false,
    };

    /// CREATE DATABASE or CREATE SCHEMA.
    pub const CreateDatabase = struct {
        schema_word: bool = false,
        if_not_exists: bool = false,
        name: Name,
        options: []MysqlOption = &.{},
    };

    /// DROP DATABASE or DROP SCHEMA.
    pub const DropDatabase = struct {
        schema_word: bool = false,
        if_exists: bool = false,
        name: Name,
    };

    /// ALTER DATABASE or ALTER SCHEMA.
    pub const AlterDatabase = struct {
        schema_word: bool = false,
        name: ?Name = null,
        options: []MysqlOption = &.{},
    };

    /// FLUSH.
    pub const Privilege = struct {
        /// Canonical privilege words, e.g.
        /// "CREATE TEMPORARY TABLES".
        name: []const u8,
        columns: SmallVector(Name, 2) = .{},
    };

    pub const GrantObject = union(enum) {
        /// * or *.* or db.* or db.table or table.
        name: QualifiedName,
        star,
        db_star: Name,
        table: QualifiedName,
        procedure: QualifiedName,
        function: QualifiedName,
        proxy: MysqlAccount,
    };

    pub const Grant = struct {
        privileges: SmallVector(Privilege, 2) = .{},
        /// Role grant form: GRANT roles TO users.
        roles: SmallVector(MysqlAccount, 2) = .{},
        object: ?GrantObject = null,
        accounts: SmallVector(MysqlAccount, 2) = .{},
        grant_option: bool = false,
        admin_option: bool = false,
        as_account: ?MysqlAccount = null,
        with_role: ?Set.Role = null,
    };

    pub const Revoke = struct {
        privileges: SmallVector(Privilege, 2) = .{},
        roles: SmallVector(MysqlAccount, 2) = .{},
        object: ?GrantObject = null,
        accounts: SmallVector(MysqlAccount, 2) = .{},
    };

    pub const AuthFactor = struct {
        plugin: ?Name = null,
        /// IDENTIFIED BY 'password' or WITH plugin
        /// BY 'password'.
        password: ?[]const u8 = null,
        random_password: bool = false,
        /// IDENTIFIED WITH plugin AS 'hash'.
        hash: ?[]const u8 = null,
        replace: ?[]const u8 = null,
        retain_current: bool = false,
    };

    pub const AccountSpec = struct {
        account: MysqlAccount,
        auth: SmallVector(AuthFactor, 1) = .{},
    };

    pub const AccountOptions = struct {
        require: ?Require = null,
        resource_limits: SmallVector(ResourceLimit, 2) = .{},
        password_expire: ?PasswordExpire = null,
        password_history: ?*Expr = null,
        password_reuse_interval: ?*Expr = null,
        password_require_current: ?enum {
            plain,
            default,
            optional,
        } = null,
        failed_login_attempts: ?*Expr = null,
        password_lock_time: ?PasswordLockTime = null,
        account_lock: ?bool = null,
        comment: ?[]const u8 = null,
        attribute: ?[]const u8 = null,
        default_role: ?Set.Role = null,

        pub const Require = union(enum) {
            none,
            ssl,
            x509,
            options: SmallVector(RequireOption, 2),
        };

        pub const RequireOption = struct {
            kind: enum { subject, issuer, cipher },
            value: []const u8,
        };

        pub const ResourceLimit = struct {
            name: []const u8,
            value: *Expr,
        };

        pub const PasswordExpire = union(enum) {
            plain,
            default,
            never,
            interval_days: *Expr,
        };

        pub const PasswordLockTime = union(enum) {
            days: *Expr,
            unbounded,
        };
    };

    pub const CreateUser = struct {
        if_not_exists: bool = false,
        accounts: SmallVector(AccountSpec, 2) = .{},
        options: AccountOptions = .{},
    };

    pub const AlterUser = struct {
        if_exists: bool = false,
        /// USER() / CURRENT_USER() form.
        current: bool = false,
        accounts: SmallVector(AccountSpec, 2) = .{},
        options: AccountOptions = .{},
        discard_old_password: bool = false,
    };

    pub const DropAccount = struct {
        if_exists: bool = false,
        accounts: SmallVector(MysqlAccount, 2) = .{},
    };

    pub const CreateRole = struct {
        if_not_exists: bool = false,
        accounts: SmallVector(MysqlAccount, 2) = .{},
    };

    pub const RenameUser = struct {
        pairs: SmallVector(Pair, 2) = .{},

        pub const Pair = struct {
            from: MysqlAccount,
            to: MysqlAccount,
        };
    };

    pub const AlterView = struct {
        algorithm: ?Name = null,
        definer: ?MysqlAccount = null,
        sql_security: ?MysqlSqlSecurity = null,
        name: QualifiedName,
        columns: SmallVector(Name, 4) = .{},
        query: *Query,
        check_option: ?MysqlCheckOption = null,
    };

    pub const MysqlEventState = enum {
        enable,
        disable,
        disable_on_slave,
    };

    pub const RoutineParam = struct {
        mode: enum { in, out, inout } = .in,
        column: ColumnDef,
    };

    pub const RoutineCharacteristics = struct {
        language_sql: bool = false,
        deterministic: ?bool = null,
        data_access: ?enum {
            contains_sql,
            no_sql,
            reads_sql_data,
            modifies_sql_data,
        } = null,
        sql_security: ?MysqlSqlSecurity = null,
        comment: ?[]const u8 = null,
    };

    pub const CreateRoutine = struct {
        kind: enum { procedure, function },
        definer: ?MysqlAccount = null,
        name: QualifiedName,
        params: SmallVector(RoutineParam, 2) = .{},
        /// RETURNS type for functions, carried as a
        /// column definition without a name.
        returns: ?ColumnDef = null,
        characteristics: RoutineCharacteristics = .{},
        body: *RoutineBody,
    };

    pub const CreateUdf = struct {
        aggregate: bool = false,
        name: Name,
        returns: Name,
        soname: []const u8,
    };

    pub const CreateTrigger = struct {
        definer: ?MysqlAccount = null,
        name: QualifiedName,
        timing: enum { before, after },
        event: enum { insert, update, delete },
        table: QualifiedName,
        order: ?Order = null,
        body: *RoutineBody,

        pub const Order = struct {
            kind: enum { follows, precedes },
            name: Name,
        };
    };

    pub const EventSchedule = struct {
        kind: enum { at, every },
        /// AT timestamp expression, or EVERY
        /// interval quantity.
        value: *Expr,
        /// Interval unit for EVERY, and for the
        /// AT ... + INTERVAL form.
        unit: ?Name = null,
        starts: ?*Expr = null,
        ends: ?*Expr = null,
    };

    pub const CreateEvent = struct {
        definer: ?MysqlAccount = null,
        if_not_exists: bool = false,
        name: QualifiedName,
        schedule: EventSchedule,
        on_completion_preserve: ?bool = null,
        state: ?MysqlEventState = null,
        comment: ?[]const u8 = null,
        body: *RoutineBody,
    };

    pub const AlterRoutine = struct {
        kind: enum { procedure, function },
        name: QualifiedName,
        characteristics: RoutineCharacteristics = .{},
    };

    pub const AlterEvent = struct {
        definer: ?MysqlAccount = null,
        name: QualifiedName,
        schedule: ?EventSchedule = null,
        on_completion_preserve: ?bool = null,
        rename_to: ?QualifiedName = null,
        state: ?MysqlEventState = null,
        comment: ?[]const u8 = null,
        body: ?*RoutineBody = null,
    };

    /// One stored-program body statement. Plain SQL
    /// statements ride as ordinary statements; the
    /// compound forms are modeled here.
    pub const RoutineBody = struct {
        span: Span,
        kind: RoutineBody.Kind,

        pub const Kind = union(enum) {
            statement: *Statement,
            block: Block,
            if_: If,
            case_: Case,
            while_: While,
            repeat_: Repeat,
            loop_: Loop,
            return_: ?*Expr,
            leave: Name,
            iterate: Name,
            declare_var: DeclareVar,
            declare_condition: DeclareCondition,
            declare_cursor: DeclareCursor,
            declare_handler: DeclareHandler,
            signal: Signal,
            resignal: Signal,
            diagnostics: Diagnostics,
            open_cursor: Name,
            fetch: Fetch,
            close_cursor: Name,
        };

        pub const Block = struct {
            label: ?Name = null,
            statements: SmallVector(*RoutineBody, 2) = .{},
        };

        pub const If = struct {
            branches: SmallVector(Branch, 2) = .{},
            else_statements: SmallVector(*RoutineBody, 2) = .{},

            pub const Branch = struct {
                condition: *Expr,
                statements: SmallVector(*RoutineBody, 2) = .{},
            };
        };

        pub const Case = struct {
            operand: ?*Expr = null,
            branches: SmallVector(Branch, 2) = .{},
            else_statements: SmallVector(*RoutineBody, 2) = .{},

            pub const Branch = struct {
                condition: *Expr,
                statements: SmallVector(*RoutineBody, 2) = .{},
            };
        };

        pub const While = struct {
            label: ?Name = null,
            condition: *Expr,
            statements: SmallVector(*RoutineBody, 2) = .{},
        };

        pub const Repeat = struct {
            label: ?Name = null,
            statements: SmallVector(*RoutineBody, 2) = .{},
            condition: *Expr,
        };

        pub const Loop = struct {
            label: ?Name = null,
            statements: SmallVector(*RoutineBody, 2) = .{},
        };

        pub const DeclareVar = struct {
            names: SmallVector(Name, 2) = .{},
            column: ColumnDef,
            default: ?*Expr = null,
        };

        pub const DeclareCondition = struct {
            name: Name,
            sqlstate: ?[]const u8 = null,
            code: ?*Expr = null,
        };

        pub const DeclareCursor = struct {
            name: Name,
            query: *Query,
        };

        pub const ConditionValue = union(enum) {
            sqlstate: []const u8,
            code: *Expr,
            sqlwarning,
            not_found,
            sqlexception,
            name: Name,
        };

        pub const DeclareHandler = struct {
            kind: enum { continue_, exit, undo },
            conditions: SmallVector(ConditionValue, 2) = .{},
            body: *RoutineBody,
        };

        pub const Signal = struct {
            sqlstate: ?[]const u8 = null,
            assignments: SmallVector(Signal.Assignment, 2) = .{},

            pub const Assignment = struct {
                name: Name,
                value: *Expr,
            };
        };

        pub const Diagnostics = struct {
            stacked: bool = false,
            current: bool = false,
            condition: ?*Expr = null,
            assignments: SmallVector(Diagnostics.Assignment, 2) = .{},

            pub const Assignment = struct {
                target: *Expr,
                item: Name,
            };
        };

        pub const Fetch = struct {
            cursor: Name,
            targets: SmallVector(Name, 2) = .{},
        };
    };

    pub const Flush = struct {
        /// LOCAL or NO_WRITE_TO_BINLOG was written.
        local: bool = false,
        targets: SmallVector(Target, 2),

        pub const Target = union(enum) {
            binary_logs: Channel,
            relay_logs: Channel,
            tables: Tables,
            simple: enum {
                engine_logs,
                error_logs,
                general_log,
                logs,
                optimizer_costs,
                privileges,
                slow_log,
                status,
                user_resources,
                des_key_file,
            },
        };

        pub const Tables = struct {
            names: SmallVector(QualifiedName, 2) = .{},
            with_read_lock: bool = false,
            for_export: bool = false,
        };
    };

    /// RESET.
    pub const Reset = struct {
        kind: union(enum) {
            binary_logs_and_gtids: ?*Expr,
            replica: Replica,
            persist: ?Name,
        },

        pub const Replica = struct {
            all: bool = false,
            channel: ?[]const u8 = null,
        };
    };

    /// KILL [CONNECTION | QUERY] id.
    pub const Kill = struct {
        kind: enum { none, connection, query } = .none,
        id: *Expr,
    };

    /// DO expression, ...
    pub const Do = struct {
        exprs: SmallVector(*Expr, 2),
    };

    /// CHECKSUM TABLE.
    pub const Checksum = struct {
        tables: SmallVector(QualifiedName, 2),
        mode: enum { none, quick, extended } = .none,
    };

    /// CHECK, ANALYZE, OPTIMIZE, or REPAIR TABLE.
    pub const TableMaintenance = struct {
        kind: enum { check, analyze, optimize, repair },
        /// LOCAL or NO_WRITE_TO_BINLOG was written.
        local: bool = false,
        tables: SmallVector(QualifiedName, 2),
        options: SmallVector(Option, 2) = .{},

        pub const Option = union(enum) {
            word: enum {
                for_upgrade,
                quick,
                fast,
                medium,
                extended,
                changed,
                use_frm,
            },
            update_histogram: Histogram,
            drop_histogram: Histogram,
        };

        pub const Histogram = struct {
            columns: SmallVector(Name, 2),
            buckets: ?*Expr = null,
        };
    };

    /// HANDLER.
    pub const Handler = struct {
        action: union(enum) {
            open: Open,
            read: Read,
            close: QualifiedName,
        },

        pub const Open = struct {
            table: QualifiedName,
            alias: ?Name = null,
        };

        pub const Read = struct {
            table: QualifiedName,
            index: ?Name = null,
            direction: ?enum { first, next, prev, last } = null,
            comparison: ?Comparison = null,
            where: ?*Expr = null,
            limit: ?LimitClause = null,
        };

        pub const Comparison = struct {
            op: enum { eq, lt, le, gt, ge },
            values: SmallVector(*Expr, 2),
        };
    };

    /// XA transaction control.
    pub const Xa = struct {
        action: enum {
            start,
            begin,
            end,
            prepare,
            commit,
            rollback,
            recover,
        },
        xid: ?Xid = null,
        join_or_resume: ?enum { join, @"resume" } = null,
        suspended: bool = false,
        for_migrate: bool = false,
        one_phase: bool = false,
        convert_xid: bool = false,

        pub const Xid = struct {
            gtrid: *Expr,
            bqual: ?*Expr = null,
            format_id: ?*Expr = null,
        };
    };

    /// RENAME TABLE.
    pub const RenameTable = struct {
        pairs: SmallVector(Pair, 2),

        pub const Pair = struct {
            from: QualifiedName,
            to: QualifiedName,
        };
    };

    /// One name = value option of CHANGE REPLICATION
    /// and START REPLICA connection options.
    pub const ReplicationOption = struct {
        name: Name,
        value: Value,

        pub const Value = union(enum) {
            expr: *Expr,
            names: SmallVector(Name, 2),
        };
    };

    /// CHANGE REPLICATION SOURCE or FILTER.
    pub const ChangeReplication = struct {
        kind: enum { source, filter },
        options: SmallVector(ReplicationOption, 2),
        channel: ?[]const u8 = null,
    };

    /// START or STOP REPLICA or GROUP_REPLICATION.
    pub const ReplicaControl = struct {
        action: enum { start, stop },
        kind: enum { replica, group_replication },
        threads: SmallVector(Name, 2) = .{},
        until: ?Until = null,
        channel: ?[]const u8 = null,
        options: SmallVector(ReplicationOption, 2) = .{},

        pub const Until = union(enum) {
            sql_before_gtids: []const u8,
            sql_after_gtids: []const u8,
            sql_after_mts_gaps,
            master_log: LogPos,
            relay_log: LogPos,
        };

        pub const LogPos = struct {
            file: []const u8,
            pos: *Expr,
        };
    };

    /// INSTALL PLUGIN or COMPONENT.
    pub const Install = struct {
        kind: union(enum) {
            plugin: Plugin,
            component: Component,
        },

        pub const Plugin = struct {
            name: Name,
            soname: []const u8,
        };

        pub const Component = struct {
            urns: SmallVector([]const u8, 2),
            set_options: []MysqlOption = &.{},
        };
    };

    /// UNINSTALL PLUGIN or COMPONENT.
    pub const Uninstall = struct {
        kind: union(enum) {
            plugin: Name,
            component: SmallVector([]const u8, 2),
        },
    };

    /// CLONE.
    pub const Clone = struct {
        kind: union(enum) {
            local: []const u8,
            instance: Instance,
        },

        pub const Instance = struct {
            user: Name,
            host: Name,
            port: *Expr,
            password: []const u8,
            directory: []const u8,
            require_ssl: ?bool = null,
        };
    };

    /// CACHE INDEX.
    pub const CacheIndex = struct {
        tables: SmallVector(Table, 2),
        cache: Name,

        pub const Table = struct {
            name: QualifiedName,
            /// Null when no INDEX clause was written.
            indexes: ?SmallVector(Name, 2) = null,
        };
    };

    /// LOAD INDEX INTO CACHE.
    pub const LoadIndex = struct {
        tables: SmallVector(Table, 2),

        pub const Table = struct {
            name: QualifiedName,
            indexes: ?SmallVector(Name, 2) = null,
            ignore_leaves: bool = false,
        };
    };
};

/// One statement.
pub const Statement = struct {
    span: Span,
    /// The statement form.
    kind: Kind,

    pub const Kind = union(enum) {
        /// A query statement.
        /// The view query.
        query: *Query,
        /// INSERT or REPLACE. Boxed: the payload
        /// carries several inline vectors, and
        /// Statement values travel by copy through
        /// the parser call chain.
        insert: *Insert,
        /// UPDATE. Boxed like INSERT.
        update: *Update,
        /// DELETE. Boxed like INSERT.
        delete: *Delete,
        /// MERGE. Boxed like the other
        /// PostgreSQL statement payloads.
        merge: *Merge,
        /// CREATE TABLE. Boxed: the payload is an
        /// order of magnitude larger than the other
        /// core forms, and Statement values travel
        /// by copy through the parser call chain.
        create_table: *CreateTable,
        /// CREATE INDEX.
        create_index: CreateIndex,
        /// CREATE VIEW.
        create_view: CreateView,
        /// CREATE VIRTUAL TABLE.
        create_virtual_table: CreateVirtualTable,
        /// CREATE TRIGGER.
        create_trigger: CreateTrigger,
        /// CREATE FUNCTION or CREATE PROCEDURE.
        /// The object-definition payloads are boxed
        /// so Statement stays the size of its
        /// largest core form.
        create_function: *CreateFunction,
        /// CREATE TYPE.
        create_type: *CreateType,
        /// CREATE DOMAIN.
        create_domain: *CreateDomain,
        /// CREATE SCHEMA.
        create_schema: *CreateSchema,
        /// CREATE SEQUENCE.
        create_sequence: *CreateSequence,
        /// CREATE EXTENSION.
        create_extension: *CreateExtension,
        /// CREATE OPERATOR CLASS.
        create_operator_class: *CreateOperatorClass,
        /// CREATE OPERATOR FAMILY.
        create_operator_family: *CreateOperatorFamily,
        /// DROP TABLE, INDEX, VIEW, or TRIGGER.
        drop: Drop,
        /// ALTER TABLE.
        alter_table: AlterTable,
        /// ALTER INDEX.
        alter_index: *AlterIndex,
        /// ALTER SEQUENCE.
        alter_sequence: *AlterSequence,
        /// ALTER TYPE.
        alter_type: *AlterType,
        /// ALTER DOMAIN.
        alter_domain: *AlterDomain,
        /// ALTER FUNCTION or PROCEDURE.
        alter_function: *AlterFunction,
        /// BEGIN.
        begin: Begin,
        /// COMMIT or END.
        commit: Commit,
        /// ROLLBACK.
        rollback: Rollback,
        /// SAVEPOINT name.
        savepoint: Name,
        /// RELEASE name.
        release: Name,
        /// EXPLAIN.
        explain: Explain,
        /// PRAGMA.
        pragma: Pragma,
        /// VACUUM.
        vacuum: Vacuum,
        /// ANALYZE.
        analyze: Analyze,
        /// REINDEX.
        reindex: Reindex,
        /// ATTACH.
        attach: Attach,
        /// DETACH expression.
        detach: *Expr,
        /// SET. Boxed like the other PostgreSQL
        /// statement payloads.
        set_stmt: *SetStmt,
        /// SHOW.
        show_stmt: *ShowStmt,
        /// RESET.
        reset_stmt: *ResetStmt,
        /// TRUNCATE.
        truncate: *Truncate,
        /// PREPARE.
        prepare: *Prepare,
        /// EXECUTE.
        execute_stmt: *ExecuteStmt,
        /// DEALLOCATE.
        deallocate: *Deallocate,
        /// GRANT and REVOKE.
        grant: *Grant,
        /// COMMENT ON.
        comment: *Comment,
        /// CREATE RULE.
        create_rule: *CreateRule,
        /// ALTER RULE.
        alter_rule: *AlterRule,
        /// CREATE POLICY.
        create_policy: *CreatePolicy,
        /// ALTER POLICY.
        alter_policy: *AlterPolicy,
        /// CREATE ROLE, USER, or GROUP.
        create_role: *CreateRole,
        /// ALTER ROLE, USER, or GROUP.
        alter_role: *AlterRole,
        /// CREATE MATERIALIZED VIEW.
        create_materialized_view: *CreateMaterializedView,
        /// ALTER MATERIALIZED VIEW.
        alter_materialized_view: *AlterMaterializedView,
        /// REFRESH MATERIALIZED VIEW.
        refresh_materialized_view: *RefreshMaterializedView,
        /// CREATE CAST.
        create_cast: *CreateCast,
        /// CREATE OPERATOR.
        create_operator: *CreateOperator,
        /// ALTER OPERATOR.
        alter_operator: *AlterOperator,
        /// CREATE AGGREGATE.
        create_aggregate: *CreateAggregate,
        /// ALTER AGGREGATE.
        alter_aggregate: *AlterAggregate,
        /// CREATE PUBLICATION.
        create_publication: *CreatePublication,
        /// ALTER PUBLICATION.
        alter_publication: *AlterPublication,
        /// CREATE SUBSCRIPTION.
        create_subscription: *CreateSubscription,
        /// ALTER SUBSCRIPTION.
        alter_subscription: *AlterSubscription,
        /// CREATE FOREIGN DATA WRAPPER.
        create_foreign_data_wrapper: *CreateForeignDataWrapper,
        /// ALTER FOREIGN DATA WRAPPER.
        alter_foreign_data_wrapper: *AlterForeignDataWrapper,
        /// CREATE SERVER.
        create_server: *CreateServer,
        /// ALTER SERVER.
        alter_server: *AlterServer,
        /// CREATE USER MAPPING.
        create_user_mapping: *CreateUserMapping,
        /// ALTER USER MAPPING.
        alter_user_mapping: *AlterUserMapping,
        /// DROP USER MAPPING.
        drop_user_mapping: *DropUserMapping,
        /// CREATE FOREIGN TABLE.
        create_foreign_table: *CreateForeignTable,
        /// ALTER FOREIGN TABLE. The payload is
        /// the ALTER TABLE shape; the variant
        /// records the foreign form, whose
        /// target must be a foreign table.
        alter_foreign_table: AlterTable,
        /// CREATE ACCESS METHOD.
        create_access_method: *CreateAccessMethod,
        /// CREATE LANGUAGE.
        create_language: *CreateLanguage,
        /// ALTER LANGUAGE.
        alter_language: *AlterLanguage,
        /// CREATE TABLESPACE.
        create_tablespace: *CreateTablespace,
        /// ALTER TABLESPACE.
        alter_tablespace: *AlterTablespace,
        /// CREATE COLLATION.
        create_collation: *CreateCollation,
        /// ALTER COLLATION.
        alter_collation: *AlterCollation,
        /// CREATE CONVERSION.
        create_conversion: *CreateConversion,
        /// ALTER CONVERSION.
        alter_conversion: *AlterConversion,
        /// CREATE DATABASE.
        create_database: *CreateDatabase,
        /// ALTER DATABASE.
        alter_database: *AlterDatabase,
        /// ALTER SYSTEM.
        alter_system: *AlterSystem,
        /// CREATE EVENT TRIGGER.
        create_event_trigger: *CreateEventTrigger,
        /// ALTER EVENT TRIGGER.
        alter_event_trigger: *AlterEventTrigger,
        /// CREATE STATISTICS.
        create_statistics: *CreateStatistics,
        /// ALTER STATISTICS.
        alter_statistics: *AlterStatistics,
        /// ALTER EXTENSION.
        alter_extension: *AlterExtension,
        /// ALTER OPERATOR CLASS / FAMILY.
        alter_operator_class: *AlterOperatorClass,
        /// ALTER SCHEMA.
        alter_schema: *AlterSchema,
        /// CREATE TEXT SEARCH object.
        create_text_search: *CreateTextSearch,
        /// ALTER TEXT SEARCH object.
        alter_text_search: *AlterTextSearch,
        /// CREATE TRANSFORM.
        create_transform: *CreateTransform,
        /// ALTER TRIGGER.
        alter_trigger: *AlterTrigger,
        /// ALTER VIEW.
        alter_view: *AlterView,
        /// ALTER LARGE OBJECT.
        alter_large_object: *AlterLargeObject,
        /// ALTER DEFAULT PRIVILEGES.
        alter_default_privileges: *AlterDefaultPrivileges,
        /// A PostgreSQL utility statement. Boxed
        /// like the other PostgreSQL payloads.
        utility: *Utility,
        /// A MySQL utility or administrative
        /// statement. Boxed like the PostgreSQL
        /// utility payload.
        mysql_utility: *MysqlUtility,
    };

    /// One table of a VACUUM or ANALYZE table
    /// list (PostgreSQL).
    pub const MaintenanceTable = struct {
        only: bool = false,
        only_paren: bool = false,
        star: bool = false,
        name: QualifiedName,
        columns: SmallVector(Name, 2) = .{},
    };

    pub const Vacuum = struct {
        /// SQLite schema name.
        schema: ?Name = null,
        /// SQLite VACUUM INTO expression.
        into: ?*Expr = null,
        /// PostgreSQL option list.
        options: SmallVector(Utility.Option, 2) = .{},
        /// PostgreSQL table list.
        tables: SmallVector(MaintenanceTable, 2) = .{},
    };
    pub const Analyze = struct {
        /// SQLite table, index, or schema name.
        name: ?QualifiedName = null,
        /// PostgreSQL option list.
        options: SmallVector(Utility.Option, 2) = .{},
        /// PostgreSQL table list.
        tables: SmallVector(MaintenanceTable, 2) = .{},
    };
    /// REINDEX. The bare form (kind `bare`) is the
    /// SQLite form and the PostgreSQL legacy form;
    /// the remaining kinds and the options are
    /// PostgreSQL forms.
    pub const Reindex = struct {
        kind: enum { bare, index, table, schema, database, system } = .bare,
        /// True for CONCURRENTLY.
        concurrently: bool = false,
        /// True for the VERBOSE option.
        verbose: bool = false,
        /// TABLESPACE option name, when written.
        tablespace: ?Name = null,
        name: ?QualifiedName = null,
    };
    pub const Attach = struct { expr: *Expr, name: Name, key: ?*Expr };
};
