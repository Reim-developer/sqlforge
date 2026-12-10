//! Typed SQL abstract syntax tree.
//!
//! Every node carries a source span. Names and literal values are
//! stored decoded (quotes and escapes resolved) in arena-owned
//! memory. Name resolution and type checking belong to a later
//! layer; the AST records syntax only.

const std = @import("std");
const span_mod = @import("span");
const interner_mod = @import("interner");
const mem = @import("mem");
const SmallVector = mem.SmallVector;
pub const Span = span_mod.Span;
pub const InternedId = interner_mod.InternedId;
pub const walk = @import("walk.zig");

/// An identifier. The decoded text (quotes removed, escapes
/// resolved, case preserved) lives in the parse's interner;
/// resolve it with `Interner.str(name.id)`.
pub const Name = struct {
    span: Span,
    id: InternedId,
};

/// A dotted name such as `t.col` or `schema.t.col`.
pub const QualifiedName = struct {
    span: Span,
    parts: SmallVector(Name, 2),

    /// The final component.
    pub fn last(qn: QualifiedName) Name {
        return qn.parts.constItems()[qn.parts.len - 1];
    }
};

/// A literal value.
pub const Literal = union(enum) {
    null,
    true_,
    false_,
    /// Raw numeric text as written (for example "1.5e3" or "0x1F").
    number: []const u8,
    /// Decoded string bytes.
    string: []const u8,
    /// Decoded blob bytes.
    blob: []const u8,
    /// Bit string digits ("0" and "1" characters).
    bit_string: []const u8,
    current_date,
    /// Optional fractional-seconds precision.
    current_time: ?u32,
    /// Optional fractional-seconds precision.
    current_timestamp: ?u32,
    current_user,
    session_user,
};

/// A parameter placeholder.
pub const Parameter = union(enum) {
    /// Bare `?`.
    anonymous,
    /// `?NNN`.
    indexed: u32,
    /// `$n`.
    dollar: u32,
    /// `:name` or `@name`.
    named: Named,

    pub const Named = struct {
        sigil: u8, // ':', '@', or '$'
        name: InternedId,
    };
};

/// Binary operators. `custom` carries the raw operator text for
/// operators outside the built-in set.
pub const BinaryOp = union(enum) {
    add,
    sub,
    mul,
    div,
    mod,
    concat,
    eq,
    ne,
    lt,
    le,
    gt,
    ge,
    and_,
    or_,
    bit_and,
    bit_or,
    shift_left,
    shift_right,
    pow,
    json_arrow,
    json_arrow_text,
    json_path,
    json_path_text,
    contains,
    contained_by,
    key_exists,
    key_exists_any,
    key_exists_all,
    regex_match,
    regex_imatch,
    regex_not_match,
    regex_not_imatch,
    starts_with,
    at_at,
    custom: []const u8,

    const Tag = std.meta.Tag(BinaryOp);

    /// Binding powers (higher binds tighter), indexed by tag.
    /// The parser's Pratt loop and the printer's parenthesization
    /// share this table so the two cannot drift apart.
    const binding_powers = blk: {
        var table: [@typeInfo(Tag).@"enum".field_names.len]u8 = undefined;
        for (@typeInfo(Tag).@"enum".field_names, 0..) |name, i| {
            table[i] = switch (@field(Tag, name)) {
                .or_ => 10,
                .and_ => 20,
                .eq, .ne => 30,
                .lt, .le, .gt, .ge => 40,
                .contains,
                .contained_by,
                .json_path,
                .json_path_text,
                .key_exists,
                .key_exists_any,
                .key_exists_all,
                .regex_match,
                .regex_imatch,
                .regex_not_match,
                .regex_not_imatch,
                .starts_with,
                .at_at,
                .custom,
                => 45,
                .bit_and, .bit_or, .shift_left, .shift_right => 50,
                .add, .sub => 60,
                .mul, .div, .mod => 70,
                .pow => 75,
                .concat, .json_arrow, .json_arrow_text => 80,
            };
        }
        break :blk table;
    };

    const comparisons = blk: {
        var table: [@typeInfo(Tag).@"enum".field_names.len]bool = @splat(false);
        for ([_]Tag{ .eq, .ne, .lt, .le, .gt, .ge }) |tag| {
            table[@backingInt(tag)] = true;
        }
        break :blk table;
    };

    /// Pratt binding power of this operator.
    pub fn bindingPower(op: BinaryOp) u8 {
        return binding_powers[@backingInt(std.meta.activeTag(op))];
    }

    /// True for the six comparison operators (the ones that may
    /// take ANY/ALL/SOME quantifiers).
    pub fn isComparison(op: BinaryOp) bool {
        return comparisons[@backingInt(std.meta.activeTag(op))];
    }
};

/// Prefix operators.
pub const UnaryOp = enum {
    neg,
    pos,
    not_,
    bit_not,
    abs,
    sqrt,
    cbrt,
};

/// One expression node.
pub const Expr = struct {
    span: Span,
    kind: Kind,

    pub const Kind = union(enum) {
        literal: Literal,
        column: QualifiedName,
        parameter: Parameter,
        unary: Unary,
        binary: Binary,
        is_null: IsNull,
        is_truth: IsTruth,
        is_distinct_from: IsDistinctFrom,
        between: Between,
        in_: In,
        like: Like,
        case_: Case,
        cast: Cast,
        function_call: FunctionCall,
        extract: Extract,
        substring: Substring,
        trim: Trim,
        position: Position,
        overlay: Overlay,
        subquery: *Query,
        exists: *Query,
        row: SmallVector(*Expr, 4),
        array: Array,
        subscript: Subscript,
        field: Field,
        collate: Collate,
        typed_literal: TypedLiteral,
        quantified: Quantified,
        /// The DEFAULT keyword in VALUES rows and SET assignments.
        default,
    };

    pub const Unary = struct { op: UnaryOp, expr: *Expr };
    pub const Binary = struct { op: BinaryOp, left: *Expr, right: *Expr };
    pub const IsNull = struct { expr: *Expr, negated: bool };
    pub const IsTruth = struct {
        expr: *Expr,
        negated: bool,
        value: enum { true_, false_, unknown },
    };
    pub const IsDistinctFrom = struct { left: *Expr, right: *Expr, negated: bool };
    pub const Between = struct { expr: *Expr, negated: bool, low: *Expr, high: *Expr };
    pub const In = struct { expr: *Expr, negated: bool, source: InSource };
    pub const InSource = union(enum) {
        list: SmallVector(*Expr, 4),
        query: *Query,
        table: QualifiedName,
        table_function: FunctionCall,
    };
    pub const Like = struct {
        expr: *Expr,
        negated: bool,
        op: enum { like, ilike, glob, regexp, match, similar },
        pattern: *Expr,
        escape: ?*Expr,
    };
    pub const Case = struct {
        operand: ?*Expr,
        whens: SmallVector(When, 4),
        else_: ?*Expr,
    };
    pub const When = struct { condition: *Expr, result: *Expr };
    pub const Cast = struct { expr: *Expr, type_name: TypeName };
    pub const Extract = struct { field: Name, source: *Expr };
    pub const Substring = struct { string: *Expr, from: ?*Expr, for_: ?*Expr };
    pub const Trim = struct {
        mode: enum { both, leading, trailing },
        chars: ?*Expr,
        source: *Expr,
    };
    pub const Position = struct { substring: *Expr, string: *Expr };
    pub const Overlay = struct {
        string: *Expr,
        placing: *Expr,
        from: *Expr,
        for_: ?*Expr,
    };
    pub const Array = union(enum) {
        elements: SmallVector(*Expr, 4),
        query: *Query,
    };
    pub const Subscript = struct {
        base: *Expr,
        index: ?*Expr,
        slice: ?Slice,
    };
    pub const Slice = struct { lower: ?*Expr, upper: ?*Expr };
    pub const Field = struct { base: *Expr, name: Name };
    pub const Collate = struct { expr: *Expr, name: Name };
    pub const TypedLiteral = struct { type_name: TypeName, value: []const u8 };
    /// `left op ANY|ALL|SOME (right)` quantified comparison.
    pub const Quantified = struct {
        op: BinaryOp,
        quantifier: enum { any, some, all },
        left: *Expr,
        right: *Expr,
    };
};

/// A function call.
pub const FunctionCall = struct {
    span: Span,
    name: QualifiedName,
    args: SmallVector(Arg, 4),
    star: bool = false,
    distinct: bool = false,
    order_by: SmallVector(OrderItem, 2) = .{},
    filter: ?*Expr = null,
    over: ?Window = null,
    within_group: ?SmallVector(OrderItem, 2) = null,

    pub const Arg = union(enum) {
        expr: *Expr,
        named: Named,

        pub const Named = struct {
            name: Name,
            value: *Expr,
            /// True for `=>`, false for `:=`.
            fat_arrow: bool,
        };
    };
};

/// A window specification for OVER.
pub const Window = struct {
    span: Span,
    name: ?Name,
    partition_by: SmallVector(*Expr, 2) = .{},
    order_by: SmallVector(OrderItem, 2) = .{},
    frame: ?Frame = null,

    pub const Frame = struct {
        unit: enum { rows, range, groups },
        start: Bound,
        end: ?Bound,
        exclude: ?enum { current_row, group, ties, no_others },
    };

    pub const Bound = union(enum) {
        unbounded_preceding,
        unbounded_following,
        current_row,
        preceding: *Expr,
        following: *Expr,
    };
};

/// A named window definition in a WINDOW clause.
pub const WindowDef = struct {
    span: Span,
    name: Name,
    window: Window,
};

/// One ORDER BY item.
pub const OrderItem = struct {
    span: Span,
    expr: *Expr,
    order: ?enum { asc, desc } = null,
    nulls: ?enum { first, last } = null,
};

/// A LIMIT/OFFSET pair. A null count means ALL (or OFFSET only).
pub const Limit = struct {
    span: Span,
    count: ?*Expr,
    offset: ?*Expr,
};

/// A WITH clause.
pub const With = struct {
    span: Span,
    recursive: bool,
    ctes: SmallVector(Cte, 2),
};

/// One common table expression. The body is a superset
/// union: dialects whose grammar has data-modifying CTEs
/// (PostgreSQL) produce the DML variants; other dialects
/// produce only the query variant.
pub const Cte = struct {
    span: Span,
    name: Name,
    columns: SmallVector(Name, 4) = .{},
    materialized: ?bool = null,
    body: Body,

    // DML variants are pointers: Insert/Update/Delete
    // carry an optional With, so by-value storage would
    // make Cte infinitely sized.
    pub const Body = union(enum) {
        query: *Query,
        insert: *Insert,
        update: *Update,
        delete: *Delete,
    };

    /// The query body, or null for a data-modifying body.
    pub fn asQuery(self: *const Cte) ?*Query {
        return switch (self.body) {
            .query => |q| q,
            else => null,
        };
    }
};

/// A query: optional WITH, a body, and trailing ORDER BY / LIMIT.
pub const Query = struct {
    span: Span,
    with: ?With,
    body: *QueryBody,
    order_by: SmallVector(OrderItem, 2) = .{},
    limit: ?Limit = null,
};

/// The body of a query.
pub const QueryBody = struct {
    span: Span,
    kind: Kind,

    pub const Kind = union(enum) {
        select: SelectCore,
        values: []SmallVector(*Expr, 4),
        set_op: SetOp,
        paren: *Query,
    };

    pub const SetOp = struct {
        op: enum { union_, intersect, except },
        all: bool,
        left: *QueryBody,
        right: *QueryBody,
    };
};

/// A SELECT core without trailing ORDER BY / LIMIT.
pub const SelectCore = struct {
    span: Span,
    distinct: Distinct,
    items: SmallVector(SelectItem, 4),
    /// SELECT INTO target (PostgreSQL). Null in dialects
    /// without the construct.
    into: ?IntoTarget = null,
    from: SmallVector(TableExpr, 2) = .{},
    where: ?*Expr = null,
    group_by: SmallVector(GroupItem, 2) = .{},
    having: ?*Expr = null,
    windows: SmallVector(WindowDef, 1) = .{},

    pub const Distinct = union(enum) {
        all,
        distinct,
        distinct_on: SmallVector(*Expr, 2),
    };

    /// The table a SELECT INTO creates.
    pub const IntoTarget = struct {
        span: Span,
        temp: bool = false,
        unlogged: bool = false,
        name: QualifiedName,
    };
};

/// One GROUP BY element.
pub const GroupItem = union(enum) {
    expr: *Expr,
    rollup: SmallVector(*Expr, 4),
    cube: SmallVector(*Expr, 4),
    // A slice, not a SmallVector: GroupItem is recursive, so
    // inline storage would make the type infinitely sized.
    grouping_sets: []GroupItem,
    empty,
};

/// One item of a select list.
pub const SelectItem = struct {
    span: Span,
    kind: Kind,

    pub const Kind = union(enum) {
        star,
        qualified_star: QualifiedName,
        expr: AliasedExpr,
    };

    pub const AliasedExpr = struct {
        expr: *Expr,
        alias: ?Name,
    };
};

/// A table alias with optional column aliases.
pub const TableAlias = struct {
    span: Span,
    name: Name,
    columns: SmallVector(Name, 4) = .{},
};

/// One FROM-clause table expression.
pub const TableExpr = struct {
    span: Span,
    lateral: bool = false,
    kind: Kind,

    pub const Kind = union(enum) {
        table: TableRef,
        subquery: Subquery,
        function: Function,
        values: Values,
        join: Join,
        paren: *TableExpr,
    };

    pub const TableRef = struct {
        name: QualifiedName,
        alias: ?TableAlias,
        indexed_by: ?Name = null,
        not_indexed: bool = false,
    };

    pub const Subquery = struct {
        query: *Query,
        alias: ?TableAlias,
    };

    pub const Function = struct {
        call: FunctionCall,
        alias: ?TableAlias,
        with_ordinality: bool = false,
    };

    pub const Values = struct {
        rows: []SmallVector(*Expr, 4),
        alias: ?TableAlias,
    };

    pub const Join = struct {
        left: *TableExpr,
        kind: JoinKind,
        natural: bool,
        right: *TableExpr,
        constraint: ?Constraint,
    };

    pub const JoinKind = enum { cross, inner, left, right, full };

    pub const Constraint = union(enum) {
        on: *Expr,
        using: SmallVector(Name, 2),
    };
};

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
    on_conflict: ?OnConflict = null,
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
    mode: ?enum { deferred, immediate, exclusive } = null,
    isolation: ?enum { read_uncommitted, read_committed, repeatable_read, serializable } = null,
    access: ?enum { read_only, read_write } = null,
    deferrable: ?bool = null,
};

/// COMMIT or END.
pub const Commit = struct {
    span: Span,
    chain: bool = false,
};

/// ROLLBACK.
pub const Rollback = struct {
    span: Span,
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
        detach: Name,
    };

    pub const Vacuum = struct { schema: ?Name, into: ?*Expr };
    pub const Analyze = struct { name: ?QualifiedName };
    pub const Reindex = struct { name: ?QualifiedName };
    pub const Attach = struct { expr: *Expr, name: Name, key: ?*Expr };
};

/// Structural equality of two AST values, ignoring source spans.
/// Works for any AST type: pointers are followed, slices compare
/// elementwise, and span-typed fields are skipped. Interned
/// names compare by resolved text, so values from two parses
/// (with different interners) compare correctly.
pub fn eql(
    comptime T: type,
    a_interner: *const interner_mod.Interner,
    a: T,
    b_interner: *const interner_mod.Interner,
    b: T,
) bool {
    if (T == Name) {
        return std.mem.eql(u8, a_interner.str(a.id), b_interner.str(b.id));
    }
    if (T == Parameter.Named) {
        return a.sigil == b.sigil and
            std.mem.eql(u8, a_interner.str(a.name), b_interner.str(b.name));
    }
    switch (@typeInfo(T)) {
        .@"struct" => |info| {
            if (comptime @hasDecl(T, "is_small_vector")) {
                if (a.len != b.len) return false;
                for (a.constItems(), b.constItems()) |x, y| {
                    if (!eql(T.Element, a_interner, x, b_interner, y)) return false;
                }
                return true;
            }
            inline for (info.field_names) |field_name| {
                // Spans are positions, not structure: skip fields
                // by type so a span field is excluded whatever it
                // is named.
                if (comptime @FieldType(T, field_name) == Span) continue;
                if (comptime @FieldType(T, field_name) == ?Span) continue;
                if (!eql(@FieldType(T, field_name), a_interner, @field(a, field_name), b_interner, @field(b, field_name)))
                    return false;
            }
            return true;
        },
        .@"union" => |info| {
            if (std.meta.activeTag(a) != std.meta.activeTag(b)) return false;
            inline for (info.field_names) |field_name| {
                if (std.meta.activeTag(a) == @field(std.meta.Tag(T), field_name)) {
                    return eql(@FieldType(T, field_name), a_interner, @field(a, field_name), b_interner, @field(b, field_name));
                }
            }
            unreachable;
        },
        .optional => |info| {
            if (a == null and b == null) return true;
            if (a == null or b == null) return false;
            return eql(info.child, a_interner, a.?, b_interner, b.?);
        },
        .pointer => |info| {
            switch (info.size) {
                .one => return eql(info.child, a_interner, a.*, b_interner, b.*),
                .slice => {
                    if (info.child == u8) return std.mem.eql(u8, a, b);
                    if (a.len != b.len) return false;
                    for (a, b) |x, y| {
                        if (!eql(info.child, a_interner, x, b_interner, y)) return false;
                    }
                    return true;
                },
                else => return a == b,
            }
        },
        .array => |info| {
            for (a, b) |x, y| {
                if (!eql(info.child, a_interner, x, b_interner, y)) return false;
            }
            return true;
        },
        else => return a == b,
    }
}

/// Structural equality of two statements, ignoring spans.
pub fn eqlStatement(
    a_interner: *const interner_mod.Interner,
    a: *const Statement,
    b_interner: *const interner_mod.Interner,
    b: *const Statement,
) bool {
    return eql(Statement, a_interner, a.*, b_interner, b.*);
}

/// Structural equality of two expressions, ignoring spans.
pub fn eqlExpr(
    a_interner: *const interner_mod.Interner,
    a: *const Expr,
    b_interner: *const interner_mod.Interner,
    b: *const Expr,
) bool {
    return eql(Expr, a_interner, a.*, b_interner, b.*);
}

test "ast eql ignores spans and resolves interned names" {
    var interner_a = interner_mod.Interner.init(std.testing.allocator);
    defer interner_a.deinit();
    var interner_b = interner_mod.Interner.init(std.testing.allocator);
    defer interner_b.deinit();
    const x_a = try interner_a.intern("x");
    const x_b = try interner_b.intern("x");
    const y_b = try interner_b.intern("y");
    const a: Name = .{ .span = .{ .start = 0, .len = 1 }, .id = x_a };
    const b: Name = .{ .span = .{ .start = 9, .len = 1 }, .id = x_b };
    try std.testing.expect(eql(Name, &interner_a, a, &interner_b, b));
    const c: Name = .{ .span = .{ .start = 0, .len = 1 }, .id = y_b };
    try std.testing.expect(!eql(Name, &interner_a, a, &interner_b, c));
}
