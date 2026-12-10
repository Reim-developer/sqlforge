# Schema checking

The `sqlforge.schema` module validates SQL statements against
a schema derived from DDL. Validation runs at compile time
for string literals and at runtime for dynamic SQL; both
paths share one validation core, so a query receives the
same verdict and the same diagnostics either way.

A schema is a set of tables and views with typed columns.
Checking a statement verifies that referenced tables and
columns exist, that arities match, and that operand types
are compatible under the rules of a chosen dialect. A
checked query also yields its result columns: names, type
classes, and nullability.

Constructs the checker does not validate are reported as
unchecked. They are never silently treated as valid.

Examples: [examples/schema_check.zig](../examples/schema_check.zig)
(compile-time) and
[examples/schema_runtime.zig](../examples/schema_runtime.zig)
(runtime).

## Schema model

```zig
pub const Column = struct {
    name: []const u8,       // display name
    key: []const u8,        // match key under the dialect
    declared: []const u8,   // declared type text, "" if none
    class: TypeClass,
    nullable: bool,
    primary_key: bool,
    generated: bool,
    has_default: bool,
};

pub const Table = struct {
    name: []const u8,
    key: []const u8,
    columns: []const Column,
    without_rowid: bool,
    strict: bool,
    is_view: bool,
};

pub const Schema = struct {
    tables: []const Table,
    dialect: Dialect,
    // ...
};
```

`Schema.table(key)` looks a table up by match key;
`Table.column(key)` looks a column up by match key. A
`Schema` built by derivation or by `Builder` owns its
storage and is released with `deinit`.

### Derivation from DDL

`fromDdl(allocator, ddl, dialect)` parses DDL text and
applies its statements in order, producing a `Schema`.
`fromParsed(allocator, parsed, dialect)` does the same from
an existing `Parsed` handle. The `WithDiagnostic` variants
additionally return a `Report` describing derivation
diagnostics. Derivation fails with `error.DeriveFailed`
when the DDL is invalid; the report carries the reason.

Statements are applied sequentially, so later statements
see the effects of earlier ones:

| Statement | Effect on the schema |
| --- | --- |
| `CREATE TABLE` | Adds a table. Column types, nullability, primary keys, defaults, generated columns, and constraints are validated (see below). `CREATE TABLE AS` derives columns from the query result. |
| `CREATE VIEW` | Adds a view whose columns are the query's result columns. The query is validated at creation. |
| `CREATE VIRTUAL TABLE` | Adds a virtual table. Its columns are defined by the module and are not modeled (see below). |
| `CREATE INDEX` | Validated against the schema (table and columns exist, predicate is well-formed). Indexes are not stored in the model. |
| `CREATE TRIGGER` | Validated (table, `UPDATE OF` columns, `WHEN` expression). Trigger bodies are reported unchecked. |
| `ALTER TABLE` | Applies add/drop/rename column, rename table, set type, set/drop default, set/drop not null, and add constraint. |
| `DROP TABLE` / `DROP VIEW` | Removes the table or view. Existence is required unless `IF EXISTS` is present. Dropping a table as a view (or the reverse) is an error. |
| Other statements | Reported unchecked, except transaction control, which is a no-op. |

`CREATE TABLE IF NOT EXISTS` naming an existing table
skips body validation and reports the statement unchecked,
matching SQLite.

Virtual tables register as present tables whose columns
are defined by the module (`Table.virtual`, with the module
name in `Table.module`). Module columns cannot be derived
from the statement in general, so they are not modeled:
column references, star expansion, INSERT target lists and
arity, and assignments against a virtual table resolve as
unchecked and are reported in the unchecked list, never
silently passed. Table existence is still checked, source
expressions and query shapes still validate, and an alias
column-name list names the module columns directly. As in
SQLite, `CREATE INDEX` and `CREATE TRIGGER` on a virtual
table are rejected, `ALTER TABLE` permits only
`RENAME TO`, and `DROP TABLE` removes it.

### Programmatic construction

`Builder` constructs a schema without DDL text:

```zig
var builder = schema.Builder.init(allocator, schema.sqlite);
defer builder.deinit();
try builder.addTable("people", &.{
    .{ .name = "id", .class = .integer, .nullable = false, .primary_key = true },
    .{ .name = "name", .class = .text, .nullable = false },
});
var s = try builder.build();
defer s.deinit();
```

Duplicate tables and columns are errors. Names are treated
as unquoted for match-key purposes. `addVirtualTable(name,
module)` registers a virtual table with unmodeled columns,
as derivation from `CREATE VIRTUAL TABLE` does.

## Type classes

Every column and expression has a type class:

| Class | Meaning |
| --- | --- |
| `integer` | Integral numbers. |
| `real` | Floating-point numbers. |
| `numeric` | Exact or mixed-precision numbers. |
| `text` | Character data. |
| `blob` | Binary data. |
| `boolean` | Truth values. |
| `datetime` | Date and time values. |
| `any` | Unknown or unconstrained. |

`integer`, `real`, and `numeric` form the numeric family.
When two classes must join (CASE branches, set operations,
`coalesce`-style functions), the join is the least class
that holds both, or a type mismatch where no such class
exists. `any` joins with every class and yields the other
class: an unknown type adopts the known one.

### Dialect mapping

The mapping from declared type text to a class is part of
the dialect (see below), not of the checker core.

SQLite applies type affinity. The mapping follows the
SQLite rules in order: a declared type containing `INT`
maps to `integer`; containing `CHAR`, `CLOB`, or `TEXT`
maps to `text`; containing `BLOB` maps to `blob`;
containing `REAL`, `FLOA`, or `DOUB` maps to `real`;
`BOOL` maps to `boolean`; `DATE` or `TIME` maps to
`datetime`; everything else maps to `numeric`. An empty
declared type maps to `any`: SQLite assigns such columns
BLOB affinity, meaning no conversion preference, so every
value class is accepted. SQLite tables declared `STRICT`
are checked strictly, and their declared types must be one
of the types SQLite permits for `STRICT` tables.

PostgreSQL types map by name from a fixed table
(`bigint`, `integer`, `smallint`, and the serial family to
`integer`; `real`, `double precision` to `real`; `numeric`,
`decimal`, `money` to `numeric`; `text`, `varchar`, `char`,
`name`, `uuid`, and the JSON types to `text`; `bytea` to
`blob`; `boolean` to `boolean`; the date and time types
to `datetime`). A declared type outside the table is an
`unknown_type` diagnostic.

## Dialects

All dialect-specific rules live in one value, `Dialect`.
The checker core is generic over the dialect's answers and
contains no SQLite or PostgreSQL rules of its own. Two
dialects ship: `schema.sqlite` (the default) and
`schema.postgres`.

A `Dialect` carries:

- `strict_types`: when true, type mismatches that SQLite
  defers to execution (incompatible comparisons, assignments
  across classes, ungrouped columns, boolean misuse, invalid
  date literals, and similar) are errors. PostgreSQL sets
  this; SQLite does not, except that `STRICT` tables are
  always checked strictly.
- Name rules: whether quoted names are case-sensitive, and
  the match-key function. SQLite folds ASCII case for all
  names; PostgreSQL folds unquoted names and preserves
  quoted ones.
- Alias visibility: whether output aliases resolve in
  `WHERE`, `HAVING`, and `GROUP BY`, and whether `GROUP BY`
  ordinals are accepted. Name resolution prefers input
  columns over aliases in `GROUP BY`, `HAVING`, and `WHERE`
  in both dialects; `ORDER BY` prefers aliases.
- `rowid_columns`: whether `rowid`, `_rowid_`, and `oid`
  resolve as pseudo-columns. SQLite only, and not for
  `WITHOUT ROWID` tables. With an `INTEGER PRIMARY KEY`
  column, the pseudo-columns resolve to that column.
- `primary_key_implies_not_null`: PostgreSQL always;
  SQLite only for `INTEGER PRIMARY KEY`, `STRICT`, and
  `WITHOUT ROWID` tables.
- `known_schemas`: schema qualifiers that resolve to
  modeled tables (`main` for SQLite, `public` and
  `pg_catalog` for PostgreSQL). Other qualifiers are
  reported unchecked or as unknown, per position.
- `class_of_declared` and `class_of_number_literal`:
  function pointers mapping declared type text and number
  literals to type classes.

A future dialect is a new `Dialect` value supplying these
answers; the checker requires no changes. The dialect is
chosen once, when the schema is built, and travels with
the schema.

## Compile-time API

`comptimeSchema(ddl)` derives a schema at compile time
from a DDL string literal and returns a type:

```zig
const People = schema.comptimeSchema(
    "CREATE TABLE people (id INTEGER PRIMARY KEY, name TEXT NOT NULL);",
);
const Q = People.check("SELECT id, name FROM people WHERE id = 1");
```

`comptimeSchemaWith(ddl, options)` accepts
`ComptimeOptions`: a `dialect` (default `sqlite`), checker
`options`, and `reject_unchecked`, which makes unchecked
constructs compile errors instead of recorded notes.

`S.check(sql)` parses and validates the literal at compile
time. An invalid query is a compile error:

```
sqlforge: schema check failed
 1:8: no such column: nme
```

A valid query yields a `CheckedQuery` type with:

- `sql`: the query text.
- `result_columns`: `[]const ResultColumn`, known at
  comptime. Each entry has `name`, `class`, and `nullable`.
- `statement_kind`: query, insert, update, delete, or ddl.
- `unchecked`: the constructs that were not validated.
- `parse(allocator)`: re-parses the query at runtime,
  returning a `ParsedQuery` handle with the statements, an
  interner, `nameText`, and the same printing methods as
  `Parsed`. The comptime AST is not materialized as a
  runtime value; re-parsing is the bridge to execution.

`S.tryCheck(sql)` runs the same validation without a
compile error and returns the outcome (diagnostics,
unchecked constructs, result columns) as a comptime value.
It exists for tests and tooling that need to inspect
failures.

Compile-time derivation and checking run the ordinary
parser and checker in comptime evaluation. Inputs are
bounded: the comptime interner holds at most 1024 distinct
names (64 KiB of name text), and the comptime allocator is
sized from the input length. Exceeding a bound is a
compile error stating that the memory limit was exceeded,
not a silent truncation.

## Runtime API

`check(allocator, schema, sql, options)` validates one
statement and returns a `Report`:

```zig
pub const Report = struct {
    status: Status, // ok, ok_with_unchecked, failed
    diagnostics: []const Diagnostic,
    unchecked: []const Unchecked,
    result_columns: []const ResultColumn,
    statement_kind: StatementKind,
};
```

`checkStatement(allocator, schema, interner, source, stmt,
options)` validates an already-parsed statement. Parse
failures surface as a single `parse_error` diagnostic.

A `Diagnostic` carries a source `span`, a `kind`, the
offending `name` where applicable, and a rendered
`message`. `render(source, writer)` writes
`line:col: message`. Diagnostic kinds:

| Kind | Meaning |
| --- | --- |
| `parse_error` | The statement did not parse. |
| `unknown_table` | A referenced table or view does not exist. |
| `unknown_column` | A referenced column does not exist, or its qualifier names no table in scope. |
| `ambiguous_column` | An unqualified column matches more than one table in scope. |
| `unknown_schema` | A schema qualifier is not one the dialect resolves. |
| `duplicate_table` | A table or view name is defined twice. |
| `duplicate_column` | A column name is defined twice. |
| `duplicate_alias` | A table alias or output alias is defined twice. |
| `arity_mismatch` | A value list, row, or subquery has the wrong number of columns. |
| `type_mismatch` | Operand or assigned types are incompatible. |
| `not_null_violation` | A NULL is written to, or a value omitted from, a NOT NULL column without a default. |
| `generated_column_write` | An INSERT or UPDATE writes a generated column. |
| `unknown_function` | A function is not in the built-in set (only with `unknown_functions = .error`). |
| `function_arity` | A built-in function receives the wrong number of arguments. |
| `aggregate_misuse` | An aggregate or window function appears where aggregates are not permitted, aggregates nest, or a window-only function lacks `OVER`. |
| `ungrouped_column` | A selected column is neither grouped nor aggregated (strict dialects). |
| `invalid_literal` | A date or time literal is not a valid date (strict dialects). |
| `unknown_type` | A declared or cast type is not known to the dialect. |
| `ordinal_out_of_range` | An `ORDER BY` or `GROUP BY` ordinal names no result column. |
| `subquery_arity` | A scalar subquery returns more than one column. |
| `missing_alias` | A subquery in `FROM` or a table function has no alias (strict dialects). |
| `constraint_violation` | A DDL or DML statement violates a structural constraint (for example two primary keys, writing a view, dropping the only column). |
| `unsupported_ddl` | A DDL statement cannot be modeled. |

`Options.unknown_functions` selects whether calls to
functions outside the built-in set are reported unchecked
(the default) or as `unknown_function` errors.

## Checked coverage

The checker validates, for every statement kind:

- Table existence for `FROM`, `JOIN`, `INSERT INTO`,
  `UPDATE`, and `DELETE` targets, including schema
  qualifiers. CTE names shadow schema tables; CTEs are
  scoped, sequential, and may be recursive (the recursive
  reference resolves against the anchor's columns or the
  explicit column list).
- Column existence in select items, `WHERE`, `JOIN ON`,
  `GROUP BY`, `HAVING`, `ORDER BY`, `RETURNING`, and DML
  targets, with qualified names (`t.col`) and ambiguity
  detection. Output aliases resolve per the dialect rules.
  `USING` and `NATURAL` joins merge columns: merged columns
  resolve unqualified once and appear once in star
  expansion. Outer joins mark the nullable side.
- Star expansion against the schema, including qualified
  stars (`t.*`).
- Subqueries with scoped environments: scalar, `EXISTS`,
  and `IN` subqueries correlate with outer scopes; `FROM`
  subqueries correlate only when `LATERAL`.
- Grouping: aggregate placement follows SQL evaluation
  order. Aggregates are forbidden in `WHERE`, `GROUP BY`,
  join conditions, and `LIMIT`; aggregates do not nest
  inside aggregate arguments, `FILTER`, or `WITHIN GROUP`
  expressions. Aggregates inside scalar-function arguments
  (`coalesce(max(x), 0)`) and inside window-call arguments
  and specifications (`lag(sum(x)) OVER ()`,
  `PARTITION BY sum(y)`), which are evaluated after
  grouping, are permitted; window functions do not nest
  inside arguments. `FILTER` and `WITHIN GROUP` require
  aggregate functions. Under strict dialects, selected
  columns and window-specification columns must be
  grouped, aggregated, or functionally dependent on a
  grouped primary key. `ROLLUP`, `CUBE`, and
  `GROUPING SETS` group by the union of their columns.
- Set operations: branch arities must match; result
  classes join, with incompatibilities reported under
  strict dialects. `VALUES` rows must agree in arity.
- `INSERT`: column list existence, `VALUES` arity against
  the column list or the insertable columns (generated
  columns excluded), per-column type compatibility,
  `DEFAULT` handling, `INSERT ... SELECT` arity and types,
  `ON CONFLICT` targets and `DO UPDATE` (with the
  `excluded` pseudo-table), and `RETURNING`.
- `UPDATE` and `DELETE`: target and `FROM`/`USING`
  bindings, `SET` targets and types, `WHERE`, and
  `RETURNING`. Writing a generated column or a view is an
  error.
- DDL validation as listed under derivation: duplicate
  columns, multiple primary keys, `AUTOINCREMENT` rules,
  `WITHOUT ROWID` requires a primary key, foreign key
  targets and arities, `CHECK`/`DEFAULT`/generated-column
  expression rules (no subqueries; no column references in
  `DEFAULT`; no self-reference in generated columns),
  partial-index predicates, and `ALTER` constraints.
- Function calls against a built-in table of roughly 110
  functions: arity ranges, return classes, nullability
  rules, aggregate and window-only flags, and dialect
  availability. `count(*)` is the only starred call.
  `EXTRACT` field names are validated under strict
  dialects. Unknown collations are errors under SQLite.
- Result columns: names follow the dialect (aliases win;
  column references use the schema's display name; other
  expressions use source text under SQLite and the
  function name or `?column?` under PostgreSQL), classes
  join across set operations, and nullability propagates
  through expressions, outer joins, `CASE`, and function
  nullability rules.

### Type compatibility

Comparisons require compatible classes. Numeric classes
compare with each other. Text compares with `datetime`
when one side is a literal. A string literal that parses
as a number compares with numeric operands; other text
against numeric is a mismatch. Blob compares only with
blob, `any`, parameters, and NULL. Boolean compares with
integer only under non-strict dialects.

Assignments (INSERT values, UPDATE SET, DEFAULT) follow
the same classes with direction: numeric values assign to
text columns; text assigns to numeric columns when the
literal parses as a number, and under non-strict dialects
for other text expressions; blob assigns only to blob.
Writing NULL to a NOT NULL column, or omitting a NOT NULL
column that has no default and is not an integer primary
key or generated, is a `not_null_violation`.

Arithmetic requires numeric operands. Text operands that
parse as numbers are accepted; text columns are accepted
under non-strict dialects and rejected under strict ones.
Blob arithmetic is rejected under strict dialects.
Datetime arithmetic is special-cased under strict
dialects (date plus or minus an integer is a datetime;
datetime minus datetime is an integer). `LIMIT` and
`OFFSET` must be integer-class expressions without column
references.

Parameters (`?`, `$1`, `:name`, and the other forms) have
class `any` and are compatible with every context. Their
runtime values are the caller's responsibility.

## Unchecked constructs

The following are reported in `unchecked` rather than
validated:

- Calls to functions outside the built-in set (unless
  `unknown_functions = .error`), named-argument calls, and
  schema-qualified calls under unknown schemas.
- Table functions without an alias column list: their
  columns are unknown, so column references against them
  and star expansion over them are unchecked.
- Virtual table columns: defined by the module and not
  modeled, so column references, star expansion, INSERT
  targets and arity, and assignments against a virtual
  table are unchecked.
- Trigger bodies; `DROP INDEX` and `DROP TRIGGER` targets;
  index name uniqueness, index methods, and operator
  classes. Indexes and triggers are validated at creation
  but not stored in the model.
- Foreign keys whose target table is absent, under
  SQLite (SQLite resolves them lazily).
- `ADD COLUMN` with `NOT NULL` and no default: whether
  the table is empty is not known statically.
- Named window references, window frame exclusions, the
  restriction that frame-bound expressions contain no
  variables (frame bounds are name- and type-checked, but
  column references in them are accepted), the
  `DISTINCT ON` ordering rule, array types and values,
  composite field access, custom operators, and
  three-part names under unknown schemas.
- `PRAGMA` statements and temporary-table DDL.
- `EXTRACT` under SQLite, which has no such construct.

## Limitations

- PostgreSQL checking is verified against the dialect
  rules and unit tests, not against a live PostgreSQL
  server. SQLite checking is verified differentially
  against SQLite itself: accept/reject verdicts and result
  column names agree except for classified divergences,
  which are cases where this checker is deliberately
  stricter (type mismatches and NOT NULL violations that
  SQLite defers to execution, eager DDL validation) or
  where PostgreSQL-only syntax is involved.
- The checker validates one statement at a time against a
  fixed schema. It does not track data-dependent
  constraints: uniqueness of values, `CHECK` satisfaction
  by stored rows, or foreign key referential integrity of
  data.
- Result-column nullability is a static approximation:
  it is sound for the constructs listed above, but
  expression forms outside the nullability rules report
  nullable.
- Comptime checking re-parses at runtime through
  `CheckedQuery.parse`; the comptime AST itself is not
  available as a runtime value.
