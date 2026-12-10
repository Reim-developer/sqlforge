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
    names: SmallVector(Name, 2),
    params: SmallVector(i64, 2) = .{},
    array_dims: SmallVector(?i64, 1) = .{},
};

/// SQLite conflict-resolution algorithms.
pub const ConflictAlgo = enum { rollback, abort, fail, ignore, replace };

/// One indexed column or expression in an index or key constraint.
pub const IndexedColumn = struct {
    span: Span,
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
    temp: bool,
    if_not_exists: bool,
    name: QualifiedName,
    columns: SmallVector(ColumnDef, 8) = .{},
    constraints: SmallVector(TableConstraint, 2) = .{},
    without_rowid: bool = false,
    strict: bool = false,
    on_commit: ?enum { preserve_rows, delete_rows, drop } = null,
    tablespace: ?Name = null,
    as_query: ?*Query = null,
    as_columns: SmallVector(Name, 4) = .{},
};

/// CREATE INDEX.
pub const CreateIndex = struct {
    span: Span,
    unique: bool,
    if_not_exists: bool,
    name: ?QualifiedName,
    table: QualifiedName,
    method: ?Name = null,
    columns: SmallVector(IndexedColumn, 2),
    include: SmallVector(Name, 2) = .{},
    where: ?*Expr = null,
};

/// CREATE VIEW.
pub const CreateView = struct {
    span: Span,
    temp: bool,
    if_not_exists: bool,
    name: QualifiedName,
    columns: SmallVector(Name, 4) = .{},
    query: *Query,
};

/// CREATE VIRTUAL TABLE. The module arguments are an
/// arbitrary token sequence in SQLite, passed as strings to
/// the module; each argument is stored as its raw source
/// text (the slice from its first token to its last token)
/// with its span.
pub const CreateVirtualTable = struct {
    span: Span,
    if_not_exists: bool,
    name: QualifiedName,
    module: Name,
    /// True when the parenthesized argument list was present.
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
    temp: bool,
    if_not_exists: bool,
    name: QualifiedName,
    timing: enum { before, after, instead_of },
    events: SmallVector(Event, 2),
    table: QualifiedName,
    for_each: ?enum { row, statement } = null,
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
    if_exists: bool,
    names: SmallVector(QualifiedName, 2),
    /// For DROP TRIGGER: the table the trigger belongs to.
    on_table: ?QualifiedName = null,
    behavior: ?enum { cascade, restrict } = null,
};

/// ALTER TABLE.
pub const AlterTable = struct {
    span: Span,
    if_exists: bool,
    name: QualifiedName,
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
        if_exists: bool,
        name: Name,
        behavior: ?enum { cascade, restrict },
    };
};

/// INSERT (or REPLACE).
pub const Insert = struct {
    span: Span,
    with: ?With,
    replace: bool,
    or_conflict: ?ConflictAlgo,
    table: QualifiedName,
    alias: ?Name = null,
    columns: SmallVector(Name, 4) = .{},
    source: Source,
    on_conflicts: SmallVector(OnConflict, 1) = .{},
    returning: SmallVector(SelectItem, 4) = .{},

    pub const Source = union(enum) {
        values: []SmallVector(*Expr, 4),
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
        where: ?*Expr = null,
    };

    pub const Action = union(enum) {
        nothing,
        update: UpdateAction,
    };

    pub const UpdateAction = struct {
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
        query: *Query,
        default,
    };
};

/// UPDATE.
pub const Update = struct {
    span: Span,
    with: ?With,
    or_conflict: ?ConflictAlgo,
    table: TableExpr.TableRef,
    assignments: SmallVector(Assignment, 4),
    from: SmallVector(TableExpr, 2) = .{},
    where: ?*Expr = null,
    returning: SmallVector(SelectItem, 4) = .{},
    order_by: SmallVector(OrderItem, 2) = .{},
    limit: ?Limit = null,
};

/// DELETE.
pub const Delete = struct {
    span: Span,
    with: ?With,
    table: TableExpr.TableRef,
    using: SmallVector(TableExpr, 2) = .{},
    where: ?*Expr = null,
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
    analyze: bool = false,
    query_plan: bool = false,
    options: SmallVector(Option, 2) = .{},
    statement: *Statement,

    pub const Option = struct {
        name: Name,
        value: ?[]const u8,
    };
};

/// PRAGMA.
pub const Pragma = struct {
    span: Span,
    schema: ?Name,
    name: Name,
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
    kind: Kind,

    pub const Kind = union(enum) {
        query: *Query,
        insert: Insert,
        update: Update,
        delete: Delete,
        create_table: CreateTable,
        create_index: CreateIndex,
        create_view: CreateView,
        create_virtual_table: CreateVirtualTable,
        create_trigger: CreateTrigger,
        drop: Drop,
        alter_table: AlterTable,
        begin: Begin,
        commit: Commit,
        rollback: Rollback,
        savepoint: Name,
        release: Name,
        explain: Explain,
        pragma: Pragma,
        vacuum: Vacuum,
        analyze: Analyze,
        reindex: Reindex,
        attach: Attach,
        detach: *Expr,
    };

    pub const Vacuum = struct { schema: ?Name, into: ?*Expr };
    pub const Analyze = struct { name: ?QualifiedName };
    pub const Reindex = struct { name: ?QualifiedName };
    pub const Attach = struct { expr: *Expr, name: Name, key: ?*Expr };
};
