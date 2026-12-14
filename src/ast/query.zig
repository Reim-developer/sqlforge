//! Query node types: WITH clauses, query bodies,
//! select cores, and table expressions.

const std = @import("std");
const span_mod = @import("span");
const interner_mod = @import("interner");
const mem = @import("mem");
const SmallVector = mem.SmallVector;
const ast = @import("ast.zig");
const Span = ast.Span;
const Name = ast.Name;
const TypeName = ast.TypeName;
const QualifiedName = ast.QualifiedName;

const Expr = ast.Expr;
const FunctionCall = ast.FunctionCall;
const OrderItem = ast.OrderItem;
const Limit = ast.Limit;
const WindowDef = ast.WindowDef;
const Insert = ast.Insert;
const Update = ast.Update;
const Delete = ast.Delete;
const Merge = ast.Merge;
const JsonExpr = ast.JsonExpr;
const XmlExpr = ast.XmlExpr;

/// A WITH clause.
pub const With = struct {
    span: Span,
    /// True for WITH RECURSIVE.
    recursive: bool,
    /// Common table expressions in order.
    ctes: SmallVector(Cte, 2),
};

/// One common table expression. The body is a superset
/// union: dialects whose grammar has data-modifying CTEs
/// (PostgreSQL) produce the DML variants; other dialects
/// produce only the query variant.
pub const Cte = struct {
    span: Span,
    name: Name,
    /// Explicit column list; empty when unwritten.
    columns: SmallVector(Name, 4) = .{},
    /// MATERIALIZED hint; null when unwritten.
    materialized: ?bool = null,
    /// Recursive SEARCH clause (PostgreSQL);
    /// boxed. Null when unwritten.
    search: ?*SearchClause = null,
    /// Recursive CYCLE clause (PostgreSQL);
    /// boxed. Null when unwritten.
    cycle: ?*CycleClause = null,
    /// The CTE body.
    body: Body,

    // DML variants are pointers: Insert/Update/Delete
    // carry an optional With, so by-value storage would
    // make Cte infinitely sized.
    pub const Body = union(enum) {
        query: *Query,
        insert: *Insert,
        update: *Update,
        delete: *Delete,
        /// MERGE in WITH: PostgreSQL parses the
        /// form and rejects it semantically, so
        /// the grammar carries it and the checker
        /// reports the verdict.
        merge: *Merge,
    };

    /// The query body, or null for a data-modifying body.
    pub fn asQuery(self: *const Cte) ?*Query {
        return switch (self.body) {
            .query => |q| q,
            else => null,
        };
    }
};

/// A recursive CTE SEARCH clause (PostgreSQL):
/// `SEARCH BREADTH|DEPTH FIRST BY columns SET name`.
pub const SearchClause = struct {
    span: Span,
    /// True for DEPTH FIRST, false for BREADTH FIRST.
    depth: bool,
    columns: SmallVector(Name, 2),
    set_name: Name,
};

/// A recursive CTE CYCLE clause (PostgreSQL):
/// `CYCLE columns SET name [TO mark DEFAULT
/// default] USING path`. The mark and default
/// values are literals as written.
pub const CycleClause = struct {
    span: Span,
    columns: SmallVector(Name, 2),
    set_name: Name,
    mark: ?*Expr = null,
    default_mark: ?*Expr = null,
    using_name: Name,
};

/// One locking clause (PostgreSQL): `FOR strength
/// [OF tables] [NOWAIT | SKIP LOCKED]`.
pub const LockingClause = struct {
    span: Span,
    strength: enum { update, no_key_update, share, key_share },
    /// OF table list; empty when unwritten.
    of: SmallVector(Name, 2) = .{},
    wait: enum { blocking, nowait, skip_locked } = .blocking,
};

/// A TABLESAMPLE clause (PostgreSQL):
/// `TABLESAMPLE method (arguments)
/// [REPEATABLE (seed)]`.
pub const TableSample = struct {
    span: Span,
    method: QualifiedName,
    args: SmallVector(*Expr, 2),
    repeatable: ?*Expr = null,
};

/// A query: optional WITH, a body, and trailing ORDER BY / LIMIT.
pub const Query = struct {
    span: Span,
    /// WITH clause, if present.
    with: ?With,
    /// The query body.
    body: *QueryBody,
    order_by: SmallVector(OrderItem, 2) = .{},
    /// Trailing LIMIT, if present.
    limit: ?Limit = null,
    /// Locking clauses (PostgreSQL), in written
    /// order. A slice, not an inline vector:
    /// Query already carries the order list.
    locking: []LockingClause = &.{},
    /// Internal height accounting, not grammar
    /// structure: expression heights under the
    /// dialect descriptor's height mode, computed by
    /// the parser at construction.
    /// `qheight` is the height a subquery node over
    /// this query reports to its parent expression
    /// (the maximum expression depth among the
    /// query's result, WHERE, GROUP BY, HAVING,
    /// ORDER BY, LIMIT, and VALUES expressions).
    /// `wheight` is the largest effective height of
    /// any expression inside the query at base zero,
    /// including FROM-subquery and CTE-body
    /// expressions and join ON contributions.
    /// `side_height` is the largest height SQLite
    /// checks at base zero regardless of subquery
    /// accumulation (row-comparison elements in
    /// WHERE/HAVING/ON positions, table-function
    /// arguments). The parser rejects a query whose
    /// `wheight` or `side_height` exceeds the
    /// dialect expression-depth limit.
    qheight: u32 = 0,
    wheight: u32 = 0,
    side_height: u32 = 0,
};

/// The body of a query.
pub const QueryBody = struct {
    span: Span,
    /// The table expression form.
    kind: Kind,
    /// Internal height accounting, not grammar
    /// structure: expression heights of this body
    /// alone, under the same accounting as Query's
    /// fields.
    qheight: u32 = 0,
    wheight: u32 = 0,
    side_height: u32 = 0,

    pub const Kind = union(enum) {
        /// A SELECT core.
        select: SelectCore,
        /// VALUES rows; one entry per row.
        values: []SmallVector(*Expr, 4),
        /// A set operation (`UNION`, `INTERSECT`, `EXCEPT`).
        set_op: SetOp,
        /// A parenthesized query.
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
    /// ALL, DISTINCT, or DISTINCT ON (superset).
    distinct: Distinct,
    /// Select list.
    items: SmallVector(SelectItem, 4),
    /// SELECT INTO target (PostgreSQL). Null in dialects
    /// without the construct.
    into: ?IntoTarget = null,
    /// FROM table expressions.
    from: SmallVector(TableExpr, 2) = .{},
    /// WHERE predicate, if present.
    where: ?*Expr = null,
    /// GROUP BY items.
    group_by: SmallVector(GroupItem, 2) = .{},
    /// GROUP BY DISTINCT (PostgreSQL): duplicate
    /// grouping sets are removed. GROUP BY ALL is
    /// the default and canonicalizes away.
    group_by_distinct: bool = false,
    /// HAVING predicate, if present.
    having: ?*Expr = null,
    /// Named window definitions.
    windows: SmallVector(WindowDef, 1) = .{},
    /// GROUP BY ... WITH ROLLUP (MySQL).
    group_by_rollup: bool = false,
    /// MySQL SELECT modifiers and INTO clause.
    /// Boxed: the payload is larger than the
    /// other core fields. Null in other
    /// dialects and when no modifier was
    /// written.
    mysql: ?*MysqlSelectOptions = null,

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
        /// GLOBAL or LOCAL before TEMP/TEMPORARY
        /// (PostgreSQL).
        scope: enum { none, global, local } = .none,
        name: QualifiedName,
    };
};

/// MySQL SELECT modifiers: the priority and
/// result-size hints written after SELECT, and
/// the INTO clause written after the select list
/// or after the table references.
pub const MysqlSelectOptions = struct {
    high_priority: bool = false,
    straight_join: bool = false,
    sql_big_result: bool = false,
    sql_small_result: bool = false,
    sql_buffer_result: bool = false,
    sql_calc_found_rows: bool = false,
    sql_no_cache: bool = false,
    into: ?*MysqlSelectInto = null,
};

/// A MySQL SELECT ... INTO clause: variables, an
/// outfile, or a dumpfile.
pub const MysqlSelectInto = struct {
    span: Span,
    kind: Kind,

    pub const Kind = union(enum) {
        /// INTO @var [, @var ...] (names without
        /// the @ sigil).
        variables: []ast.Name,
        outfile: Outfile,
        /// INTO DUMPFILE 'path'.
        dumpfile: []const u8,
    };

    /// INTO OUTFILE 'path' with its CHARACTER
    /// SET and FIELDS / LINES options, carried
    /// as a flat option list in written order
    /// (fields_terminated_by, lines_starting_by,
    /// and the rest).
    pub const Outfile = struct {
        path: []const u8,
        charset: ?ast.Name = null,
        options: []ast.MysqlOption = &.{},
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
    /// The table expression form.
    kind: Kind,

    pub const Kind = union(enum) {
        /// `*`.
        star,
        /// `table.*`.
        qualified_star: QualifiedName,
        /// An expression with an optional alias.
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
    /// Explicit column list; empty when unwritten.
    columns: SmallVector(Name, 4) = .{},
    /// Column definition types parallel to
    /// `columns`, for record-returning table
    /// functions (`AS t(a int, b text)`); null
    /// entries are plain column aliases.
    column_types: []const ?TypeName = &.{},
};

/// One FROM-clause table expression.
pub const TableExpr = struct {
    span: Span,
    /// True for LATERAL table expressions.
    lateral: bool = false,
    /// The table expression form.
    kind: Kind,

    pub const Kind = union(enum) {
        /// A named table or view.
        table: TableRef,
        /// A subquery in FROM.
        subquery: Subquery,
        /// A table-valued function call.
        function: Function,
        /// A VALUES list in FROM.
        values: Values,
        /// A join of two table expressions.
        join: Join,
        /// A parenthesized table expression.
        paren: Paren,
        /// JSON_TABLE (PostgreSQL 17 form).
        /// Boxed: the payload is far larger than
        /// the other table forms.
        json_table: *JsonTable,
        /// ROWS FROM (f(...), g(...))
        /// [WITH ORDINALITY] (PostgreSQL).
        rows_from: RowsFrom,
        /// XMLTABLE (PostgreSQL). Boxed like
        /// `json_table`.
        xml_table: *XmlTable,
    };

    pub const RowsFrom = struct {
        calls: []FunctionCall,
        alias: ?TableAlias = null,
        with_ordinality: bool = false,
    };

    pub const Paren = struct {
        inner: *TableExpr,
        alias: ?TableAlias = null,
    };

    pub const TableRef = struct {
        /// True for PostgreSQL ONLY (exclude partitions
        /// and inheritance children).
        only: bool = false,
        /// True for the ONLY (table) spelling.
        only_paren: bool = false,
        /// True for the inheritance star
        /// (PostgreSQL `table *`).
        star: bool = false,
        name: QualifiedName,
        /// Table alias, if present.
        alias: ?TableAlias,
        /// INDEXED BY index name, if present.
        indexed_by: ?Name = null,
        /// True for NOT INDEXED.
        not_indexed: bool = false,
        /// TABLESAMPLE clause (PostgreSQL);
        /// boxed. Null when unwritten.
        tablesample: ?*TableSample = null,
        /// MySQL index hints (USE/IGNORE/FORCE
        /// INDEX ...), as options whose values are
        /// the index list rendered by the printer
        /// from `mysql_hint_indexes`.
        mysql_hints: []ast.MysqlOption = &.{},
        /// MySQL PARTITION (name, ...) selection.
        mysql_partitions: []Name = &.{},
    };

    pub const Subquery = struct {
        query: *Query,
        /// Table alias, if present.
        alias: ?TableAlias,
    };

    pub const Function = struct {
        call: FunctionCall,
        /// Table alias, if present.
        alias: ?TableAlias,
        with_ordinality: bool = false,
    };

    pub const Values = struct {
        rows: []SmallVector(*Expr, 4),
        /// Table alias, if present.
        alias: ?TableAlias,
    };

    pub const Join = struct {
        left: *TableExpr,
        kind: JoinKind,
        /// True for NATURAL joins.
        natural: bool,
        right: *TableExpr,
        /// ON or USING constraint, if present.
        constraint: ?Constraint,
        /// The USING (...) AS alias merged-column
        /// alias (PostgreSQL).
        using_alias: ?Name = null,
    };

    /// Join kind. `NATURAL` is recorded separately on `Join`.
    pub const JoinKind = enum { cross, inner, left, right, full, straight };

    pub const Constraint = union(enum) {
        on: *Expr,
        using: SmallVector(Name, 2),
    };
};

/// XMLTABLE: an optional XMLNAMESPACES list, a
/// row expression, a PASSING operand, and a
/// COLUMNS list.
pub const XmlTable = struct {
    span: Span,
    namespaces: []XmlExpr.Namespace = &.{},
    row: *Expr,
    passing: XmlExpr.Passing,
    columns: []Column = &.{},
    alias: ?TableAlias = null,

    pub const Column = struct {
        name: Name,
        /// Null for a FOR ORDINALITY column.
        type_name: ?TypeName = null,
        ordinality: bool = false,
        path: ?*Expr = null,
        default: ?*Expr = null,
        not_null: bool = false,
    };
};

/// JSON_TABLE: a context item, a row path, and
/// a COLUMNS list. Column clauses share the
/// SQL/JSON clause types of JsonExpr.
pub const JsonTable = struct {
    span: Span,
    context: *Expr,
    context_format: ?JsonExpr.Format = null,
    path: *Expr,
    /// The row path name (AS name), if written.
    path_name: ?Name = null,
    passing: []JsonExpr.Passing = &.{},
    columns: []Column = &.{},
    on_error: ?JsonExpr.Behavior = null,
    alias: ?TableAlias = null,
    with_ordinality: bool = false,

    /// One COLUMNS element.
    pub const Column = union(enum) {
        regular: Regular,
        exists: Exists,
        /// name FOR ORDINALITY.
        ordinality: Name,
        nested: *Nested,
    };

    /// name type [FORMAT JSON] [PATH path]
    /// [wrapper] [quotes] [ON EMPTY behavior]
    /// [ON ERROR behavior].
    pub const Regular = struct {
        name: Name,
        type_name: TypeName,
        format: ?JsonExpr.Format = null,
        path: ?*Expr = null,
        wrapper: ?JsonExpr.Wrapper = null,
        quotes: ?JsonExpr.Quotes = null,
        on_empty: ?JsonExpr.Behavior = null,
        on_error: ?JsonExpr.Behavior = null,
    };

    /// name type EXISTS [PATH path]
    /// [ON ERROR behavior].
    pub const Exists = struct {
        name: Name,
        type_name: TypeName,
        path: ?*Expr = null,
        on_error: ?JsonExpr.Behavior = null,
    };

    /// NESTED [PATH] path [AS name]
    /// COLUMNS (columns).
    pub const Nested = struct {
        span: Span,
        path: *Expr,
        /// True when the PATH word was written.
        path_word: bool = false,
        path_name: ?Name = null,
        columns: []Column = &.{},
    };
};
