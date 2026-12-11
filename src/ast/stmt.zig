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
};

/// SQLite conflict-resolution algorithms.
pub const ConflictAlgo = enum { rollback, abort, fail, ignore, replace };

/// One indexed column or expression in an index or key constraint.
pub const IndexedColumn = struct {
    span: Span,
    /// The statement form.
    kind: Kind,
    collate: ?Name = null,
    opclass: ?QualifiedName = null,
    order: ?enum { asc, desc } = null,
    nulls: ?enum { first, last } = null,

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

    pub const Action = enum { cascade, restrict, set_null, set_default, no_action };
    pub const Deferrable = struct { initially_deferred: bool };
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
        check: *Expr,
        default: *Expr,
        references: ForeignKey,
        collate: Name,
        generated: Generated,
        deferrable: Deferrable,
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
    };
    pub const NotNull = struct { conflict: ?ConflictAlgo = null };
    pub const Unique = struct { conflict: ?ConflictAlgo = null };
    pub const Generated = union(enum) {
        stored: *Expr,
        virtual: *Expr,
        /// Raw sequence-option text inside the parentheses, when present.
        identity_always: ?[]const u8,
        identity_by_default: ?[]const u8,
    };
};

/// One column definition in CREATE TABLE or ADD COLUMN.
pub const ColumnDef = struct {
    span: Span,
    name: Name,
    type_name: ?TypeName,
    constraints: SmallVector(ColumnConstraint, 2) = .{},
};

/// One table-level constraint.
pub const TableConstraint = struct {
    span: Span,
    name: ?Name = null,
    /// The statement form.
    kind: Kind,

    pub const Kind = union(enum) {
        primary_key: Key,
        unique: Key,
        check: Check,
        foreign_key: ForeignKeyConstraint,
        /// A bare CONSTRAINT name with no constraint
        /// body, which SQLite accepts.
        empty,
    };

    pub const Check = struct {
        expr: *Expr,
        conflict: ?ConflictAlgo = null,
    };

    pub const Key = struct {
        columns: SmallVector(IndexedColumn, 2),
        conflict: ?ConflictAlgo = null,
    };

    pub const ForeignKeyConstraint = struct {
        columns: SmallVector(Name, 2),
        fk: ForeignKey,
    };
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
    /// True for WITHOUT ROWID.
    without_rowid: bool = false,
    /// True for STRICT tables.
    strict: bool = false,
    on_commit: ?enum { preserve_rows, delete_rows, drop } = null,
    tablespace: ?Name = null,
    /// CREATE TABLE ... AS source query, if present.
    as_query: ?*Query = null,
    as_columns: SmallVector(Name, 4) = .{},
};

/// CREATE INDEX.
pub const CreateIndex = struct {
    span: Span,
    /// True for CREATE UNIQUE INDEX.
    unique: bool,
    /// True when IF NOT EXISTS was written.
    if_not_exists: bool,
    name: ?QualifiedName,
    /// The indexed or owning table.
    table: QualifiedName,
    /// Index access method (USING ...), if present.
    method: ?Name = null,
    columns: SmallVector(IndexedColumn, 2),
    /// INCLUDE columns.
    include: SmallVector(Name, 2) = .{},
    /// Partial-index predicate, if present.
    where: ?*Expr = null,
};

/// CREATE VIEW.
pub const CreateView = struct {
    span: Span,
    /// True for TEMP/TEMPORARY.
    temp: bool,
    /// True when IF NOT EXISTS was written.
    if_not_exists: bool,
    name: QualifiedName,
    columns: SmallVector(Name, 4) = .{},
    /// A query statement.
    /// The view query.
    query: *Query,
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
    /// True when IF NOT EXISTS was written.
    if_not_exists: bool,
    name: QualifiedName,
    /// Trigger timing.
    timing: enum { before, after, instead_of },
    /// Trigger events.
    events: SmallVector(Event, 2),
    /// The indexed or owning table.
    table: QualifiedName,
    for_each: ?enum { row, statement } = null,
    /// WHEN predicate, if present.
    when: ?*Expr = null,
    body: Body,

    pub const Event = union(enum) {
        insert,
        update: SmallVector(Name, 2),
        delete,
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
    kind: enum { table, index, view, trigger },
    /// True when IF EXISTS was written.
    if_exists: bool,
    /// Names being dropped.
    names: SmallVector(QualifiedName, 2),
    /// For DROP TRIGGER: the table the trigger belongs to.
    on_table: ?QualifiedName = null,
    behavior: ?enum { cascade, restrict } = null,
};

/// ALTER TABLE.
pub const AlterTable = struct {
    span: Span,
    /// True when IF EXISTS was written.
    if_exists: bool,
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
    };

    pub const AddColumn = struct { if_not_exists: bool, column: ColumnDef };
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
    };
    pub const SetType = struct { type_name: TypeName, using: ?*Expr };
    pub const DropConstraint = struct {
        /// True when IF EXISTS was written.
        if_exists: bool,
        name: Name,
        behavior: ?enum { cascade, restrict },
    };
};

/// INSERT (or REPLACE).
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
    columns: SmallVector(Name, 4) = .{},
    /// VALUES rows, a query, or DEFAULT VALUES.
    source: Source,
    /// ON CONFLICT clauses.
    on_conflicts: SmallVector(OnConflict, 1) = .{},
    /// RETURNING items.
    returning: SmallVector(SelectItem, 4) = .{},

    pub const Source = union(enum) {
        values: []SmallVector(*Expr, 4),
        /// A query statement.
        /// The view query.
        query: *Query,
        default_values,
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

/// One SET assignment.
pub const Assignment = struct {
    span: Span,
    columns: SmallVector(Name, 4),
    value: Value,

    pub const Value = union(enum) {
        expr: *Expr,
        /// A query statement.
        /// The view query.
        query: *Query,
        default,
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
    /// RETURNING items.
    returning: SmallVector(SelectItem, 4) = .{},
    order_by: SmallVector(OrderItem, 2) = .{},
    limit: ?Limit = null,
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
    /// RETURNING items.
    returning: SmallVector(SelectItem, 4) = .{},
    order_by: SmallVector(OrderItem, 2) = .{},
    limit: ?Limit = null,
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
};

/// ROLLBACK.
pub const Rollback = struct {
    span: Span,
    name: ?Name = null,
    to_savepoint: ?Name = null,
    chain: bool = false,
};

/// EXPLAIN.
pub const Explain = struct {
    span: Span,
    /// True for EXPLAIN ANALYZE (explains the ANALYZE statement in SQLite mode).
    analyze: bool = false,
    /// True for EXPLAIN QUERY PLAN.
    query_plan: bool = false,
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

/// One statement.
pub const Statement = struct {
    span: Span,
    /// The statement form.
    kind: Kind,

    pub const Kind = union(enum) {
        /// A query statement.
        /// The view query.
        query: *Query,
        /// INSERT or REPLACE.
        insert: Insert,
        /// UPDATE.
        update: Update,
        /// DELETE.
        delete: Delete,
        /// CREATE TABLE.
        create_table: CreateTable,
        /// CREATE INDEX.
        create_index: CreateIndex,
        /// CREATE VIEW.
        create_view: CreateView,
        /// CREATE VIRTUAL TABLE.
        create_virtual_table: CreateVirtualTable,
        /// CREATE TRIGGER.
        create_trigger: CreateTrigger,
        /// DROP TABLE, INDEX, VIEW, or TRIGGER.
        drop: Drop,
        /// ALTER TABLE.
        alter_table: AlterTable,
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
    };

    pub const Vacuum = struct { schema: ?Name, into: ?*Expr };
    pub const Analyze = struct { name: ?QualifiedName };
    pub const Reindex = struct { name: ?QualifiedName };
    pub const Attach = struct { expr: *Expr, name: Name, key: ?*Expr };
};
