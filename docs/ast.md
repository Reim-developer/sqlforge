# AST reference

This document specifies the public abstract syntax tree
types in `sqlforge.ast`, field by field. The entry points
that produce and consume them are specified in
[api.md](api.md); the grammar they represent is specified
in [grammar.md](grammar.md).

Conventions:

- Every node struct carries `span: Span`, the byte range
  of source text the node was parsed from.
- Child lists use `mem.SmallVector(T, N)` (read with
  `constItems()`; `len` is a field) or plain slices for
  unbounded lists. Child expressions and queries are
  pointers (`*Expr`, `*Query`) into the parse arena.
- The AST is a superset across dialects: variants for
  constructs outside the SQLite grammar exist in the
  unions and are never produced by the SQLite parser.
  Such variants are marked "superset" below.
- Field defaults in the source are shown where they carry
  meaning; a field without a stated default is always set
  by the parser.

## Spans and names

### Span

| Field | Type | Meaning |
| --- | --- | --- |
| `start` | `u32` | Byte offset of the first byte. |
| `len` | `u32` | Length in bytes. |

Methods: `end()` (offset one past the last byte),
`join(a, b)` (smallest covering span), `slice(source)`.
`Span.empty` is the zero span. `sqlforge.span.lineCol`
and `Parsed.lineCol` convert a byte offset to a 1-based
`LineCol { line, col }`; CRLF, LF, and CR each count as
one break.

### Name

| Field | Type | Meaning |
| --- | --- | --- |
| `span` | `Span` | The written token, quoting included. |
| `id` | `InternedId` (`u32`) | Interned decoded text; resolve with `Parsed.nameText` or `Interner.str`. |

### QualifiedName

| Field | Type | Meaning |
| --- | --- | --- |
| `span` | `Span` | The whole dotted name. |
| `parts` | `SmallVector(Name, 2)` | The dotted components in order. `last()` returns the final component. |

## Expressions

### Literal

`union(enum)`: `null`, `true_`, `false_`,
`number: []const u8` (raw numeric text as written),
`string: []const u8` (decoded bytes),
`blob: []const u8` (decoded bytes),
`bit_string: []const u8` (digit text; superset),
`current_date`, `current_time: ?u32` (fractional-seconds
precision), `current_timestamp: ?u32`, `current_user`,
`session_user`.

### Parameter

`union(enum)`: `anonymous` (`?`), `indexed: u32`
(`?NNN`), `dollar: u32` (`$n`; superset),
`named: Named` where `Named { sigil: u8, name: InternedId }`
and `sigil` is `':'`, `'@'`, or `'$'`.

### BinaryOp

`union(enum)` with variants `add`, `sub`, `mul`, `div`,
`mod`, `concat`, `eq`, `ne`, `lt`, `le`, `gt`, `ge`,
`and_`, `or_`, `bit_and`, `bit_or`, `shift_left`,
`shift_right`, `pow`, `json_arrow`, `json_arrow_text`,
`json_path`, `json_path_text`, `contains`,
`contained_by`, `key_exists`, `key_exists_any`,
`key_exists_all`, `regex_match`, `regex_imatch`,
`regex_not_match`, `regex_not_imatch`, `starts_with`,
`at_at`, and `custom: []const u8` (raw operator text;
superset). Methods: `bindingPower()` returns the Pratt
binding power; `isComparison()` is true for the six
comparison operators. The SQLite parser produces only
the operators listed in [grammar.md](grammar.md).

### UnaryOp

`enum`: `neg`, `pos`, `not_`, `bit_not`, `abs`, `sqrt`,
`cbrt`. The last three are superset variants.

### Expr

| Field | Type | Meaning |
| --- | --- | --- |
| `span` | `Span` | Source range of the expression. |
| `kind` | `Kind` | The expression form (below). |
| `depth` | `u32` | Expression-tree depth of this node (a leaf is 1), computed at construction. |
| `wheight` | `u32` | Effective height under SQLite's expression-height accounting (see [grammar.md](grammar.md), "Limitations"). |

`Expr.Kind` variants and payloads:

| Variant | Payload | Meaning |
| --- | --- | --- |
| `literal` | `Literal` | A literal value. |
| `column` | `QualifiedName` | A column reference. |
| `parameter` | `Parameter` | A parameter placeholder. |
| `unary` | `Unary { op, expr }` | Prefix operation. |
| `binary` | `Binary { op, left, right }` | Binary operation. |
| `is_null` | `IsNull { expr, negated }` | `IS [NOT] NULL`, `ISNULL`, `NOTNULL`. |
| `is_truth` | `IsTruth { expr, negated, value }` | `IS [NOT] TRUE / FALSE / UNKNOWN`; `value` is `true_`, `false_`, or `unknown`. |
| `is_distinct_from` | `IsDistinctFrom { left, right, negated }` | `IS [NOT] DISTINCT FROM`. |
| `between` | `Between { expr, negated, low, high }` | `BETWEEN`. |
| `in_` | `In { expr, negated, source }` | `IN`; `source` is `InSource`. |
| `like` | `Like { expr, negated, op, pattern, escape }` | `op` is `like`, `ilike`, `glob`, `regexp`, `match`, or `similar`; `escape` is `?*Expr`. |
| `case_` | `Case { operand, whens, else_ }` | `operand` and `else_` are `?*Expr`; `whens` is `SmallVector(When, 4)`, `When { condition, result }`. |
| `cast` | `Cast { expr, type_name }` | `CAST(expr AS type)`. |
| `function_call` | `FunctionCall` | A function call. |
| `extract` | `Extract { field, source }` | Superset. |
| `substring` | `Substring { string, from, for_ }` | Superset; `from` and `for_` are `?*Expr`. |
| `trim` | `Trim { mode, chars, source }` | Superset; `mode` is `both`, `leading`, or `trailing`. |
| `position` | `Position { substring, string }` | Superset. |
| `overlay` | `Overlay { string, placing, from, for_ }` | Superset. |
| `subquery` | `*Query` | Scalar subquery. |
| `exists` | `*Query` | `EXISTS (query)`. |
| `row` | `SmallVector(*Expr, 4)` | Row value `(a, b, ...)`. |
| `array` | `Array` | Superset; `elements: SmallVector(*Expr, 4)` or `query: *Query`. |
| `subscript` | `Subscript { base, index, slice }` | Superset; `slice` is `?Slice { lower, upper }`. |
| `field` | `Field { base, name }` | Superset (composite field access). |
| `collate` | `Collate { expr, name }` | `expr COLLATE name`. |
| `typed_literal` | `TypedLiteral { type_name, value }` | Superset. |
| `quantified` | `Quantified { op, quantifier, left, right }` | Superset; `quantifier` is `any`, `some`, or `all`. |
| `default` | - | The `DEFAULT` keyword in VALUES rows and SET assignments. |

`InSource` is `list: SmallVector(*Expr, 4)`,
`query: *Query`, `table: QualifiedName`, or
`table_function: FunctionCall`.

### FunctionCall

| Field | Type | Meaning |
| --- | --- | --- |
| `span` | `Span` | |
| `name` | `QualifiedName` | Function name. |
| `args` | `SmallVector(Arg, 4)` | Arguments. `Arg` is `expr: *Expr` or `named: Named { name, value, fat_arrow }` (`fat_arrow` distinguishes `=>` from `:=`). |
| `star` | `bool` | `count(*)` form. |
| `distinct` | `bool` | `DISTINCT` argument mode. |
| `order_by` | `SmallVector(OrderItem, 2)` | Aggregate `ORDER BY`. |
| `filter` | `?*Expr` | `FILTER (WHERE ...)` predicate. |
| `over` | `?Window` | Window specification. |
| `within_group` | `?SmallVector(OrderItem, 2)` | `WITHIN GROUP` ordering; superset. |

### Window

| Field | Type | Meaning |
| --- | --- | --- |
| `span` | `Span` | |
| `name` | `?Name` | Referenced window name, if any. |
| `partition_by` | `SmallVector(*Expr, 2)` | |
| `order_by` | `SmallVector(OrderItem, 2)` | |
| `frame` | `?Frame` | `Frame { unit, start, end, exclude }`; `unit` is `rows`, `range`, or `groups`; `end` and `exclude` are optional. |

`Window.Bound` is `unbounded_preceding`,
`unbounded_following`, `current_row`,
`preceding: *Expr`, or `following: *Expr`.

### WindowDef

`{ span, name: Name, window: Window }` - one `WINDOW`
clause definition.

### OrderItem

| Field | Type | Meaning |
| --- | --- | --- |
| `span` | `Span` | |
| `expr` | `*Expr` | |
| `order` | `?enum { asc, desc }` | Null when unwritten. |
| `nulls` | `?enum { first, last }` | Null when unwritten. |

### Limit

`{ span, count: ?*Expr, offset: ?*Expr }`. A null `count`
means `ALL` or offset-only; the SQLite parser never
produces a null `count`.

## Queries

### With and Cte

`With { span, recursive: bool, ctes: SmallVector(Cte, 2) }`.

| Cte field | Type | Meaning |
| --- | --- | --- |
| `span` | `Span` | |
| `name` | `Name` | |
| `columns` | `SmallVector(Name, 4)` | Explicit column list, possibly empty. |
| `materialized` | `?bool` | Null when unwritten. |
| `body` | `Body` | `query: *Query`; `insert`, `update`, `delete` variants are superset. `asQuery()` returns the query body or null. |

### Query

| Field | Type | Meaning |
| --- | --- | --- |
| `span` | `Span` | |
| `with` | `?With` | |
| `body` | `*QueryBody` | |
| `order_by` | `SmallVector(OrderItem, 2)` | Trailing `ORDER BY`. |
| `limit` | `?Limit` | |
| `qheight`, `wheight`, `side_height` | `u32` | Expression heights under SQLite's accounting, computed at construction (see [grammar.md](grammar.md), "Limitations"). |

### QueryBody

`{ span, kind, qheight, wheight, side_height }` where the
height fields carry the same accounting as `Query`.
`Kind` is `select: SelectCore`,
`values: []SmallVector(*Expr, 4)` (one entry per row),
`set_op: SetOp { op, all, left, right }` (`op` is
`union_`, `intersect`, or `except`; `left` and `right`
are `*QueryBody`), or `paren: *Query`.

### SelectCore

| Field | Type | Meaning |
| --- | --- | --- |
| `span` | `Span` | |
| `distinct` | `Distinct` | `all`, `distinct`, or `distinct_on: SmallVector(*Expr, 2)` (superset). |
| `items` | `SmallVector(SelectItem, 4)` | |
| `into` | `?IntoTarget` | `SELECT INTO` target; superset, always null in SQLite mode. |
| `from` | `SmallVector(TableExpr, 2)` | |
| `where` | `?*Expr` | |
| `group_by` | `SmallVector(GroupItem, 2)` | |
| `having` | `?*Expr` | |
| `windows` | `SmallVector(WindowDef, 1)` | |

`GroupItem` is `expr: *Expr`,
`rollup: SmallVector(*Expr, 4)`,
`cube: SmallVector(*Expr, 4)`,
`grouping_sets: []GroupItem`, or `empty`; all but `expr`
are superset variants.

### SelectItem

`{ span, kind }`; `Kind` is `star`,
`qualified_star: QualifiedName`, or
`expr: AliasedExpr { expr, alias: ?Name }`.

### TableAlias

`{ span, name: Name, columns: SmallVector(Name, 4) }`.

### TableExpr

`{ span, lateral: bool, kind }`. `Kind` variants:

| Variant | Payload | Meaning |
| --- | --- | --- |
| `table` | `TableRef { name, alias, indexed_by, not_indexed }` | `alias` is `?TableAlias`; `indexed_by` is `?Name`. |
| `subquery` | `Subquery { query, alias }` | |
| `function` | `Function { call, alias, with_ordinality }` | `with_ordinality` is superset. |
| `values` | `Values { rows, alias }` | `rows` is `[]SmallVector(*Expr, 4)`. |
| `join` | `Join { left, kind, natural, right, constraint }` | `kind` is `cross`, `inner`, `left`, `right`, or `full`; `constraint` is `?Constraint`: `on: *Expr` or `using: SmallVector(Name, 2)`. |
| `paren` | `Paren { inner, alias }` | Parenthesized table expression. |

## Statements

### TypeName

`{ span, names: SmallVector(Name, 2),
params: SmallVector(i64, 2),
array_dims: SmallVector(?i64, 1) }`. A null array
dimension is unsized. Type names are stored as written;
no validation against a type catalog occurs.

### ConflictAlgo

`enum`: `rollback`, `abort`, `fail`, `ignore`, `replace`.

### IndexedColumn

`{ span, kind, collate: ?Name, opclass: ?QualifiedName,
order: ?enum { asc, desc }, nulls: ?enum { first, last } }`;
`Kind` is `column: Name` or `expr: *Expr`. `opclass` is
superset.

### ForeignKey

| Field | Type | Meaning |
| --- | --- | --- |
| `span` | `Span` | |
| `table` | `QualifiedName` | Referenced table. |
| `columns` | `SmallVector(Name, 4)` | Referenced columns; empty means the parent key. |
| `on_delete`, `on_update` | `?Action` | `cascade`, `restrict`, `set_null`, `set_default`, `no_action`. |
| `match` | `?enum { full, partial, simple }` | |
| `deferrable` | `?Deferrable { initially_deferred: bool }` | |

### ColumnConstraint

`{ span, name: ?Name, kind }`. `Kind` variants:
`primary_key: PrimaryKey { order, conflict, autoincrement }`,
`not_null: NotNull { conflict }`, `null_`,
`unique: Unique { conflict }`, `check: *Expr`,
`default: *Expr`, `references: ForeignKey`,
`collate: Name`, `generated: Generated`,
`deferrable: Deferrable { not_deferrable, initially }`
(`initially` is null when unwritten, true for
`INITIALLY DEFERRED`, false for `INITIALLY IMMEDIATE`),
and `empty` (a bare `CONSTRAINT name` with no body, which
SQLite accepts). `Generated` is `stored: *Expr`,
`virtual: *Expr`, `identity_always: ?[]const u8`, or
`identity_by_default: ?[]const u8` (identity variants are
superset; the payload is raw sequence-option text).

### ColumnDef

`{ span, name: Name, type_name: ?TypeName,
constraints: SmallVector(ColumnConstraint, 2) }`.

### TableConstraint

`{ span, name: ?Name, kind }`. `Kind` variants:
`primary_key: Key`, `unique: Key`, `check: Check`,
`foreign_key: ForeignKeyConstraint`, `empty`.
`Key { columns: SmallVector(IndexedColumn, 2),
conflict: ?ConflictAlgo }`;
`Check { expr, conflict }`;
`ForeignKeyConstraint { columns: SmallVector(Name, 2),
fk: ForeignKey }`.

### CreateTable

| Field | Type | Meaning |
| --- | --- | --- |
| `span` | `Span` | |
| `temp` | `bool` | |
| `if_not_exists` | `bool` | |
| `name` | `QualifiedName` | |
| `columns` | `SmallVector(ColumnDef, 8)` | Empty for `AS query` form. |
| `constraints` | `SmallVector(TableConstraint, 2)` | |
| `without_rowid` | `bool` | |
| `strict` | `bool` | |
| `on_commit` | `?enum { preserve_rows, delete_rows, drop }` | Superset. |
| `tablespace` | `?Name` | Superset. |
| `as_query` | `?*Query` | `CREATE TABLE ... AS` source. |
| `as_columns` | `SmallVector(Name, 4)` | Column list of the `AS` form. |

### CreateIndex

`{ span, unique: bool, if_not_exists: bool,
name: ?QualifiedName, table: QualifiedName,
method: ?Name, columns: SmallVector(IndexedColumn, 2),
include: SmallVector(Name, 2), where: ?*Expr }`. A null
`name` is an unnamed index (rejected by the SQLite
parser; the field exists for the superset grammar).

### CreateView

`{ span, temp: bool, if_not_exists: bool,
name: QualifiedName, columns: SmallVector(Name, 4),
query: *Query }`.

### CreateVirtualTable

`{ span, if_not_exists: bool, name: QualifiedName,
module: Name, args_present: bool,
args: SmallVector(Arg, 4) }`. `Arg { span, text }`:
module arguments are arbitrary token sequences, stored as
raw source text. `args_present` records whether the
parenthesized list was written.

### CreateTrigger

| Field | Type | Meaning |
| --- | --- | --- |
| `span` | `Span` | |
| `temp`, `if_not_exists` | `bool` | |
| `name` | `QualifiedName` | |
| `timing` | `enum { before, after, instead_of }` | |
| `events` | `SmallVector(Event, 2)` | `insert`, `update: SmallVector(Name, 2)` (OF columns), `delete`. |
| `table` | `QualifiedName` | |
| `for_each` | `?enum { row, statement }` | |
| `when` | `?*Expr` | |
| `body` | `Body` | `statements: []Statement`, or `execute: Execute { procedure, name, args }` (superset). |

### Drop

`{ span, kind: enum { table, index, view, trigger },
if_exists: bool, names: SmallVector(QualifiedName, 2),
on_table: ?QualifiedName, behavior: ?enum { cascade, restrict } }`.
`on_table` is set for `DROP TRIGGER ... ON` forms
(superset); `behavior` is superset.

### AlterTable

`{ span, if_exists: bool, name: QualifiedName,
actions: SmallVector(Action, 1) }`. `Action` variants:
`add_column: AddColumn { if_not_exists, column }`,
`drop_column: DropColumn { if_exists, name, behavior }`,
`rename_to: Name`, `rename_column: RenameColumn { from, to }`,
`alter_column: AlterColumn { name, action }` (superset),
`add_constraint: TableConstraint` (superset),
`drop_constraint: DropConstraint { if_exists, name, behavior }`
(superset). `ColumnAction` is `set_type: SetType { type_name, using }`,
`set_default: *Expr`, `drop_default`, `set_not_null`, or
`drop_not_null`.

### Insert

| Field | Type | Meaning |
| --- | --- | --- |
| `span` | `Span` | |
| `with` | `?With` | |
| `replace` | `bool` | `REPLACE` form. |
| `or_conflict` | `?ConflictAlgo` | `OR <algorithm>` clause. |
| `table` | `QualifiedName` | |
| `alias` | `?Name` | Target alias (for UPSERT references). |
| `columns` | `SmallVector(Name, 4)` | Possibly empty. |
| `source` | `Source` | `values: []SmallVector(*Expr, 4)`, `query: *Query`, or `default_values`. |
| `on_conflicts` | `SmallVector(OnConflict, 1)` | UPSERT clauses. |
| `returning` | `SmallVector(SelectItem, 4)` | |

`OnConflict { target: ?Target, action }`;
`Target { columns: SmallVector(IndexedColumn, 2),
constraint_name: ?Name, where: ?*Expr }`;
`Action` is `nothing` or
`update: UpdateAction { assignments, where }`.

### Assignment

`{ span, columns: SmallVector(Name, 4), value }`;
`value` is `expr: *Expr`, `query: *Query`, or `default`.
More than one column is the multi-column SET form.

### Update

`{ span, with: ?With, or_conflict: ?ConflictAlgo,
table: TableExpr.TableRef,
assignments: SmallVector(Assignment, 4),
from: SmallVector(TableExpr, 2), where: ?*Expr,
returning: SmallVector(SelectItem, 4),
order_by: SmallVector(OrderItem, 2), limit: ?Limit }`.

### Delete

`{ span, with: ?With, table: TableExpr.TableRef,
using: SmallVector(TableExpr, 2), where: ?*Expr,
returning: SmallVector(SelectItem, 4),
order_by: SmallVector(OrderItem, 2), limit: ?Limit }`.
`using` is superset (always empty in SQLite mode).

### Begin, Commit, Rollback

`Begin { span, name: ?Name, mode: ?enum { deferred, immediate, exclusive },
isolation: ?enum { read_uncommitted, read_committed, repeatable_read, serializable },
access: ?enum { read_only, read_write }, deferrable: ?bool }`.
`isolation`, `access`, and `deferrable` are superset.
`Commit { span, name: ?Name, chain: bool }` (`chain` is
superset). `Rollback { span, name: ?Name,
to_savepoint: ?Name, chain: bool }`.

### Explain and Pragma

`Explain { span, analyze: bool, query_plan: bool,
options: SmallVector(Option, 2), statement: *Statement }`;
`Option { name: Name, value: ?[]const u8 }` is superset.
`Pragma { span, schema: ?Name, name: Name, arg }`;
`arg` is `none`, `eq: *Expr`, or `paren: *Expr`.

### Statement

`{ span, kind }`. `Kind` variants: `query: *Query`,
`insert: Insert`, `update: Update`, `delete: Delete`,
`create_table: CreateTable`, `create_index: CreateIndex`,
`create_view: CreateView`,
`create_virtual_table: CreateVirtualTable`,
`create_trigger: CreateTrigger`, `drop: Drop`,
`alter_table: AlterTable`, `begin: Begin`,
`commit: Commit`, `rollback: Rollback`,
`savepoint: Name`, `release: Name`, `explain: Explain`,
`pragma: Pragma`, `vacuum: Vacuum { schema, into }`,
`analyze: Analyze { name: ?QualifiedName }`,
`reindex: Reindex { name: ?QualifiedName }`,
`attach: Attach { expr, name, key }`, `detach: *Expr`.

`Statement.span` covers the full statement extent, from
the first consumed token through the last.
