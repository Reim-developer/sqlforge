# Schema checking

The `sqlforge.schema` module validates SQL statements against
a schema derived from DDL. Validation runs at compile time
for string literals and at runtime for dynamic SQL; both
paths share one validation core, so a query receives the
same verdict and the same diagnostics either way.

A schema is a set of tables and views with typed columns.
Under PostgreSQL it also carries user functions and
procedures, sequences, user types and domains, schemas,
extensions, and operator classes. Checking a statement
verifies that referenced tables and columns exist and
that arities match. A checked query also
yields its result columns: names, type classes, and
nullability.

The checker mirrors the verdict of the modeled engine at
prepare time: it rejects exactly the statements the engine
rejects while preparing them, and accepts everything else.
Matters the engine settles at execution - type affinity
conversion, coercion, `NOT NULL` and `STRICT` datatype
enforcement, constraint satisfaction by stored rows - are
not checked, because they cannot be decided statically and
their absence is not a defect. A rejection with no
prepare-time counterpart in the engine is a bug in this
library, never a feature: it would define a stricter
language than the one modeled.

Constructs the checker does not validate are reported as
unchecked. They are never silently treated as valid.

Examples: [examples/schema_check.zig](../examples/schema_check.zig)
(compile-time),
[examples/schema_runtime.zig](../examples/schema_runtime.zig)
(runtime), and
[examples/postgres_schema.zig](../examples/postgres_schema.zig)
(PostgreSQL derivation and checking).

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
    indexes: []const Index,
    triggers: []const Trigger,
    // PostgreSQL object kinds:
    functions: []const UserFunction,
    sequences: []const Sequence,
    types: []const UserType,
    schemas: []const UserSchema,
    extensions: []const Extension,
    opclasses: []const OperatorClass,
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
see the effects of earlier ones. The table states the
SQLite derivation effects; PostgreSQL derivation is
specified under "PostgreSQL" below (partitioning,
inheritance, identity, and the remaining forms), and
statement forms outside a dialect's grammar fail
derivation as parse errors:

| Statement | Effect on the schema |
| --- | --- |
| `CREATE TABLE` | Adds a table. Column types, nullability, primary keys, defaults, generated columns, and constraints are validated (see below). `CREATE TABLE AS` derives columns from the query result. |
| `CREATE VIEW` | Adds a view whose columns are the query's result columns. Body validation is deferred to use, as in SQLite: creation accepts an unresolvable body, and uses of the view report the deferred failure. A column list truncates or extends the result columns, and duplicate result names are renamed with a `:N` suffix. |
| `CREATE VIRTUAL TABLE` | Adds a virtual table. Columns of the modeled modules (FTS3, FTS4, FTS5, RTREE, dbstat) are derived from the module arguments; other modules register with unmodeled columns (see below). |
| `CREATE INDEX` | Validated against the schema (table and columns exist, collations resolve, predicate is well-formed and deterministic) and stored in the model, so `DROP INDEX`, `REINDEX`, `INDEXED BY`, `ANALYZE`, and UPSERT target matching resolve against it. Index names share the schema namespace with tables, views, and triggers. |
| `CREATE TRIGGER` | Validated (table exists, timing matches the target kind) and stored in the model, so `DROP TRIGGER` resolves and `INSTEAD OF` triggers license DML on views. `UPDATE OF` columns, `WHEN` expressions, and bodies are deferred, as in SQLite. |
| `ALTER TABLE` | Applies add/drop/rename column, rename table, set type, set/drop default, set/drop not null, and add constraint. |
| `DROP TABLE` / `DROP VIEW` | Removes the table or view. Existence is required unless `IF EXISTS` is present. Dropping a table as a view (or the reverse) is an error. |
| Other statements | Reported unchecked, except transaction control, which is a no-op. |

`CREATE TABLE IF NOT EXISTS` naming an existing table
skips body validation and reports the statement unchecked,
matching SQLite.

Virtual tables are a SQLite form. They register as
present tables (`Table.virtual`,
with the module name in `Table.module`). For the modeled
modules - FTS3, FTS4, FTS5, RTREE (and `rtree_i32`), and
dbstat - columns are derived from the module arguments,
including hidden columns: the FTS table-name column and
`rank` (FTS5) or `docid` (FTS3/FTS4), and dbstat's fixed
column set. References, star expansion, INSERT targets and
arity, and assignments against a modeled virtual table are
checked as for an ordinary table; dbstat is read-only, as
in SQLite. For unmodeled modules, column references, star
expansion, INSERT target lists and arity, and assignments
resolve as unchecked and are reported in the unchecked
list, never silently passed; an alias column-name list
names the module columns directly. As in SQLite,
`CREATE INDEX` and `CREATE TRIGGER` on a virtual table are
rejected, `ALTER TABLE` permits only `RENAME TO`, and
`DROP TABLE` removes it.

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
module)` registers a virtual table with unmodeled columns.
`addIndex` and `addTrigger` register indexes and triggers
so that `DROP INDEX`, `REINDEX`, `INDEXED BY`, UPSERT
target matching, and view DML resolve against them, as
derivation from DDL does. For PostgreSQL, `addSchema`,
`addExtension`, `addSequence`, `addType`, `addEnumType`,
and `addFunction` register the corresponding object
kinds in the main schema. A builder schema does not
preinstall the `plpgsql` extension; derivation from DDL
does, as PostgreSQL does, so record it with
`addExtension` when checking `CREATE EXTENSION plpgsql`
or dropping it.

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
| `json` | JSON and JSONB values (PostgreSQL). |
| `uuid` | UUID values (PostgreSQL). |
| `array` | Array values; the element class is carried alongside (PostgreSQL). |
| `interval` | Interval values (PostgreSQL). |
| `money` | Money values (PostgreSQL). |
| `other` | A known type outside the modeled classes (PostgreSQL). |
| `any` | Unknown or unconstrained. |

`integer`, `real`, and `numeric` form the numeric family.
When two classes must join (CASE branches, set operations,
`coalesce`-style functions), the join is the least class
that holds both. Under SQLite, where no such class exists
the join is `any`, because the engine resolves the mixture
at runtime, and classes never cause a rejection. Under
PostgreSQL, an unjoinable mixture is a prepare-time type
error and rejects. `any` joins with every class and yields
the other class: an unknown type adopts the known one.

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
must declare a datatype for every column, and each declared
type must be one of the types SQLite permits for `STRICT`
tables; both rules are enforced at `CREATE TABLE`, as in
SQLite. Datatype enforcement on written values is an
execution-time rule and is not checked.

## Dialects

All dialect-specific rules live in one value, `Dialect`;
the checker core contains no engine rules of its own.
Three dialects ship: `schema.sqlite`, `schema.postgres`,
and the partial `schema.mysql`. The
dialect is chosen once, when the schema is built, and
travels with the schema. Each rule is a separate field of
the dialect value, so a behavior differs between engines
only where a field says so.

The SQLite answers the seam carries:

- Typing is settled at execution, so type mismatches,
  ungrouped columns, and literal validity are never
  rejected; type classes describe result columns only.
- Name matching folds ASCII case for all names, quoted or
  not.
- Name resolution prefers input columns over aliases in
  `GROUP BY`, `HAVING`, and `WHERE`; `ORDER BY` prefers
  aliases.
- `rowid`, `_rowid_`, and `oid` resolve as pseudo-columns,
  except on `WITHOUT ROWID` tables. With an `INTEGER
  PRIMARY KEY` column, the pseudo-columns resolve to that
  column.
- A primary key implies `NOT NULL` only for `INTEGER
  PRIMARY KEY`, `STRICT`, and `WITHOUT ROWID` tables.
- The schema qualifiers `main` and `temp` resolve to
  modeled tables. Temporary relations shadow main
  relations of the same name, and a qualified name resolves
  within its namespace. Other qualifiers are reported
  unchecked or as unknown, per position.
- View bodies validate at use, foreign key targets at
  use, and trigger `UPDATE OF` columns and `WHEN`
  expressions at execution, as in SQLite.
- UPSERT targets match structurally, with no implication
  reasoning for partial-index predicates.

### PostgreSQL

`schema.postgres` fully supports PostgreSQL 19.0 at
the prepare-stage verdict boundary: it mirrors
PostgreSQL 19.0 prepare-stage verdicts, with runtime
behavior and installation state out of scope by
design and reported as unchecked constructs (see
"Unchecked constructs" below). PostgreSQL decides
names and types while preparing, so the checker
decides them too:

- Assignment, comparison, operator, function-argument,
  `CASE`, set-operation, `VALUES`, and `coalesce`-family
  typing follow PostgreSQL implicit-cast rules at class
  granularity. String literals are unknown-typed: they
  adopt the target class, and a literal that is invalid
  for that class (for example `'abc'` for an integer
  column, or an invalid date) rejects at prepare, as in
  PostgreSQL. Casts follow the explicit-cast matrix at
  class granularity, with datetime subtype rules for
  `time`, `date`, and `timestamp`.
- Unknown functions reject. The catalog scope is exactly
  the `pg_catalog` functions, types, and collations of
  PostgreSQL 19.0, generated from the server catalogs
  (`pg_proc`, `pg_aggregate`, `pg_type`, `pg_collation`);
  the generated table carries its provenance. Signatures
  are matched by argument classes, including defaults,
  variadic parameters, named notation where the catalog
  names parameters, aggregate, ordered-set, hypothetical-set,
  and window kinds, and set-returning results. Only
  `pg_catalog` may qualify a catalog function. User
  functions and procedures registered by derivation or
  the builder resolve alongside the catalog: existence,
  arity, argument classes, defaults, variadic and named
  notation, `RETURNS TABLE`, `SETOF`, and `OUT`
  parameters, and overload selection at class
  granularity, in scalar and `FROM` positions. A
  procedure called as a function rejects. A name the
  schema describes but no overload matches rejects even
  when `Options.unknown_functions` is `.unchecked`; that
  option covers only names the schema does not describe.
  Function and procedure bodies are unchecked (see
  below). Collations are the set present in the generating
  database; other encodings and locales provide further
  names, which reject as unknown collations here.
- Grouping follows PostgreSQL: selected columns must be
  grouped, aggregated, or functionally determined by a
  grouped primary key; `HAVING` needs no aggregate;
  aliases do not resolve in `WHERE` or `HAVING`, and
  `GROUP BY` prefers an input column over an alias of the
  same name. `DISTINCT ON` expressions must match the
  initial `ORDER BY` expressions.
- `LIMIT` and `OFFSET` accept integer-valued expressions
  and parameters, and reject column references and
  non-integer types. Dollar parameters must not leave
  gaps: `$2` without `$1`, and `$0`, reject.
- `NOT NULL` is a runtime constraint: omitting a
  `NOT NULL` column, or writing NULL into it, prepares
  successfully and is accepted. A primary key implies
  `NOT NULL` in the model. `DEFAULT` expressions are
  type-checked against the column. Generated columns
  must be immutable, must not reference themselves or
  other generated columns, and reject explicit writes;
  identity columns follow the `GENERATED ALWAYS` and
  `GENERATED BY DEFAULT` write rules, and `serial`
  columns carry a default and `NOT NULL`.
- Foreign keys validate immediately: the target table
  and columns exist, arity matches, the referenced
  columns are a primary key or unique set, and the
  referencing and referenced types are compatible.
  `MATCH PARTIAL` rejects, as in PostgreSQL.
- View bodies validate at `CREATE`. Simple views are
  auto-updatable: DML against a view over one base
  relation, without `DISTINCT`, grouping, `LIMIT`, set
  operations, or aggregate, window, or subquery items,
  is accepted, with expression columns individually
  non-updatable. Other views require an `INSTEAD OF`
  trigger for DML.
- UPSERT conflict targets follow unique-index inference:
  the target must match a primary key, unique constraint,
  or unique index as a set, including expression targets
  and collation and operator-class equality where
  specified; a partial index matches when the inference
  predicate implies the index predicate. `DO UPDATE`
  requires a target; a named constraint must exist and,
  for `DO UPDATE`, carry an index. `RETURNING` validates
  against the target. Data-modifying CTEs resolve by
  name; referencing one without `RETURNING` rejects,
  while an unreferenced one is accepted.
- `SELECT INTO` validates target creation: the target
  relation must not already exist, temporary and
  unlogged targets follow the schema rules below.
  PostgreSQL decides target existence and ON CONFLICT
  inference matching at planning rather than at
  `PREPARE`; the checker mirrors the planning verdict
  for those two constructs.
- Derivation covers declarative partitioning (parents,
  partitions, bounds, `ATTACH` and `DETACH PARTITION`,
  unique indexes including the partition key), table
  inheritance column merging, temporary and unlogged
  tables, `CREATE TABLE AS` and `SELECT INTO`, constraint
  naming and `DROP CONSTRAINT`, index methods and
  operator classes by known or user-created name, access
  methods, storage parameters, and tablespaces by known
  name, typed tables derived from composite attributes
  with element validation, `CREATE TABLE AS EXECUTE`
  derived from the prepared statement, recursive views
  with self-reference and column arity, `WITH CHECK
  OPTION` restricted to automatically updatable views,
  trigger `REFERENCING` event and naming rules, trigger
  `UPDATE OF` and `WHEN` validation with
  `OLD` and `NEW`, trigger function existence and
  `trigger` return type for catalog and user functions,
  and dependent-object rejection on `DROP` and `ALTER`.
- Derivation registers the PostgreSQL object kinds.
  `CREATE FUNCTION` and `CREATE PROCEDURE` validate
  argument and return types, parameter modes, defaults,
  language by known name, and `OR REPLACE` return-shape
  stability. `CREATE TYPE` registers composite, enum,
  range, shell, and base types: a shell type is
  completed by a later composite, enum, range, domain,
  or base-type definition of the same name, and the
  base-type form requires that shell. A base-type
  definition validates its referenced functions by
  exact signature (`INPUT`, `OUTPUT`, `RECEIVE`, `SEND`,
  `TYPMOD_IN`, `TYPMOD_OUT`, `ANALYZE`, and
  `SUBSCRIPT`), its `LIKE` and `ELEMENT` types, and
  the physical property combination of
  `INTERNALLENGTH`, `PASSEDBYVALUE`, `ALIGNMENT`, and
  `STORAGE`, with `LIKE` copying the physical
  properties of its type. `CREATE DOMAIN` validates
  the base type, constraint expressions over `VALUE`,
  default, and nullability. `CREATE SEQUENCE` validates
  the data type, increment, cache, and bounds, and
  `OWNED BY` table and column existence; `serial` and
  identity columns register their implicit sequences,
  which drop with their table or column. `CREATE SCHEMA`
  registers the schema and derives embedded elements
  into it. `CREATE EXTENSION` registers the named
  extension (`plpgsql` is preinstalled; the `vector`
  type registers in the target schema); whether the
  server installation offers the extension is
  unchecked, as the inventory below states.
  `CREATE OPERATOR CLASS` and `OPERATOR FAMILY`
  validate schema, access method, and input type.
  `CREATE ACCESS METHOD` registers an index or
  table access method after validating the
  handler signature and return type; `USING`
  clauses on tables and indexes, operator
  class and family creation, and `ALTER TABLE`
  and `ALTER INDEX` access-method changes
  resolve against the modeled and built-in
  methods, with the index/table kind rule and
  the default-operator-class rule for a user
  index method. `CREATE LANGUAGE` registers a
  procedural language after validating the
  handler, inline, and validator signatures;
  `CREATE FUNCTION ... LANGUAGE` resolves
  against the modeled and built-in languages,
  and grants on an untrusted language reject.
  `CREATE TABLESPACE` registers a tablespace
  after validating the owner, the absolute
  location path, and the option names and
  bounds; `TABLESPACE` clauses on tables,
  indexes, and constraints and the
  `ALL IN TABLESPACE` forms resolve against
  the modeled and built-in tablespaces, and a
  tablespace with modeled relations in it
  cannot drop. Handler behavior, the
  tablespace directory, and the availability
  of the extension a handler-less
  `CREATE LANGUAGE` installs from are
  unchecked, as the inventory below states.
  `CREATE COLLATION` registers a collation
  after validating the option names, the
  provider rules for nondeterministic
  collations, ICU rules, and a recorded
  version, and the `lc_collate`/`lc_ctype`
  pairing; `COLLATE` names, qualified and
  unqualified, resolve against the modeled
  and catalog collations, and a collation
  with a modeled column depending on it
  cannot drop without `CASCADE`.
  `CREATE CONVERSION` registers a conversion
  after validating both encoding names and
  the conversion function signature. Locale
  validity, the collation version, and
  conversion function behavior are unchecked,
  as the inventory below states.
  `CREATE DATABASE` registers a database
  after validating the option names, owner,
  template, encoding, tablespace, connection
  limit, locale provider, and strategy;
  `ALTER DATABASE` and `ALTER SYSTEM`
  validate configuration parameter names
  against the parameter contexts each form
  admits, and a template or currently open
  database cannot drop. Template contents
  and locale compatibility are unchecked, as
  the inventory below states.
  `CREATE EVENT TRIGGER` registers an event
  trigger after validating the event name,
  the `WHEN TAG IN` command tags, and that
  the function returns `event_trigger`; the
  owner must be a superuser. `CREATE
  STATISTICS` registers an extended
  statistics object after validating the
  kinds, the table, and the column or
  expression items, including the single
  non-virtual column rule; dropping the
  table drops its statistics. Event trigger
  function behavior is unchecked, as the
  inventory below states.
  `ALTER EXTENSION` validates the extension,
  the target schema, and member object
  existence and membership; extension
  version availability and schema-placement
  support are unchecked, as the inventory
  below states. `ALTER OPERATOR CLASS` and
  `FAMILY` validate the class or family for
  its access method and family member
  strategy bounds and membership.
  `ALTER ROUTINE` and `DROP ROUTINE` resolve
  a function or a procedure. `ALTER SCHEMA`
  rename carries the modeled objects in the
  schema with it. `CREATE TEXT SEARCH
  CONFIGURATION`, `DICTIONARY`, `PARSER`, and
  `TEMPLATE` register text search objects after
  validating the parser, template, dictionary,
  and handler function references, the template
  option names and required options, and the
  handler signatures; configuration mappings
  validate token types against the bound parser
  where the parser is the built-in default, and
  dictionary existence; configuration names in
  `to_tsvector`, `to_tsquery`, and `regconfig`
  literals resolve against the modeled and
  catalog configurations. `CREATE TRANSFORM`
  registers a transform after validating the
  type, the language, and the `FROM SQL` and
  `TO SQL` function signatures. `ALTER TRIGGER`,
  `ALTER VIEW`, and `ALTER MATERIALIZED VIEW`
  validate the relation kind, columns, indexes,
  tablespaces, and view storage parameters,
  including the check-option rule for
  automatically updatable views, and update the
  derived relation; an unlogged materialized
  view rejects. `ALTER DEFAULT PRIVILEGES`
  validates the roles, schemas, and privilege
  types for the object kind, and `ALTER LARGE
  OBJECT` validates the new owner. Dictionary
  option files, handler behavior, token types
  of a modeled parser, default privileges
  themselves, and large object existence are
  unchecked.
  `CREATE MATERIALIZED VIEW` registers a relation that
  rejects data manipulation and admits `SELECT`,
  `TRUNCATE`, and `REFRESH`; `CREATE CAST`,
  `CREATE OPERATOR`, and `CREATE AGGREGATE` validate
  duplicates against the modeled schema and the
  catalog, and aggregates are callable. `CREATE RULE`
  validates the event, the relation, and each action
  with `old` and `new` bound to the relation columns;
  `CREATE POLICY` validates clause applicability for
  the command and the policy expressions;
  `CREATE ROLE`, `CREATE USER`, and `CREATE GROUP`
  register roles, and reserved role names reject.
  `MERGE` validates the target, source, conditions,
  actions, and `RETURNING` list, and checks as a
  data-modifying `WITH` body (a referenced body
  without `RETURNING` rejects, as in PostgreSQL).
  `RETURNING` lists bind the `old` and `new` row
  images as qualified-only relations, under the
  `RETURNING WITH` aliases where written and the
  default names otherwise; duplicate `OLD` or `NEW`
  entries and alias collisions with scope bindings
  reject. `MERGE_ACTION()` is admitted only in a
  `MERGE` `RETURNING` list, including in subqueries.
  `WHERE CURRENT OF` in `UPDATE` and `DELETE`
  resolves against the modeled declared cursors;
  an undeclared cursor rejects. `DECLARE CURSOR`
  registers the cursor with its result columns in
  derivation, `FETCH`, `MOVE`, and `CLOSE` validate
  existence, and `DISCARD ALL` clears modeled
  cursors and prepared statements. `CALL` resolves
  to a modeled procedure and rejects a function
  match; `DO` validates the language and reports
  the body unchecked. `COPY` validates the
  relation, columns, query, and every option for
  recognition, duplication, and applicability to
  the direction and format; the encoding name is
  unchecked. `LOCK`, `CLUSTER`, and `REPACK`
  validate relations, indexes, and options.
  `VACUUM` and `ANALYZE` validate options, option
  combinations, tables, and columns, including the
  rule that a column list requires the `ANALYZE`
  option. `WAIT FOR LSN` validates the LSN and its
  options. `SECURITY LABEL` validates modeled
  object existence and reports the provider
  unchecked. `REASSIGN OWNED BY` and
  `DROP OWNED BY` validate roles; derivation
  records object ownership under `SET ROLE` and
  applies reassignment and dropping to modeled
  objects. `IMPORT FOREIGN SCHEMA` validates the
  modeled foreign server and the local schema; the
  remote schema and its tables are unchecked, and
  import options pass to the foreign data wrapper
  handler. Publications validate member tables,
  columns, schemas, row-filter scope and type, and
  the publication options; subscriptions validate
  the connection string shape, the modeled server,
  and the subscription options, and report the
  remote publications and the publisher connection
  unchecked. Foreign data wrappers validate the
  handler, validator, and connection function
  signatures and report their behavior unchecked;
  servers validate the foreign data wrapper;
  foreign tables derive as relations with server
  existence, column and table options, and
  partition bounds, and report the remote table
  unchecked; user mappings validate the role and
  the server. `DROP OWNED BY` and
  `REASSIGN OWNED BY` cover owned publications,
  subscriptions, foreign data wrappers, servers,
  and foreign tables, and `DROP ROLE` rejects while
  modeled objects depend on the role.
  Prepared-transaction existence and
  the `LOAD` library are unchecked.
  `SET` assignment targets resolve their root column
  under the plain and indirection duplicate rule (a
  qualified target reads as a column name with a
  field path and rejects when no such column exists);
  the indirection steps are unchecked with an
  inventory entry, and a trailing star step and a
  subfield `DEFAULT` reject. The SQL/JSON forms validate the decidable
  clause rules: `RETURNING` and `FORMAT JSON` type
  rules, `ENCODING` names, duplicate
  `PASSING` variables and `JSON_TABLE` columns, and
  literal path form and variable scope; path semantics
  beyond the literal form are unchecked. The `JSON`
  constructor validates its input class (string, bytea,
  and json inputs cast to json; other modeled classes
  reject) and the `WITH UNIQUE KEYS` string-input rule;
  `JSON_SERIALIZE` validates its input class and that
  its `RETURNING` type is a string type or bytea;
  `JSON_SCALAR` accepts any input class. `INSERT`
  indirection targets resolve their root column under
  the duplicate-target rules; the indirection steps
  are unchecked. `GRANT` and `REVOKE` validate privilege
  types per object kind, modeled object and column
  existence, and role existence; privileges held are
  unchecked. `SET`, `SHOW`, and `RESET` validate
  configuration parameter names and change contexts;
  parameter values are unchecked. `TRUNCATE` validates
  targets and foreign-key dependencies. `PREPARE`
  registers the prepared statement, and `EXECUTE` and
  `DEALLOCATE` validate existence and argument count.
  `COMMENT ON` validates modeled and catalog object
  existence; installation object kinds are unchecked.
  Relation, type, and function namespaces follow
  PostgreSQL: relations, indexes, sequences, and types
  share a per-schema namespace, functions may share a
  name with a relation, and trigger names are unique
  per table. `ALTER` and `DROP` of every modeled kind
  update the derived schema - renames, `SET SCHEMA`,
  enum and composite and domain alterations, sequence
  options, and `CASCADE` removal of modeled dependents
  (dependent views, columns of a dropped type, objects
  of a dropped schema or extension) - so later
  statements resolve against the altered schema.
- Column, cast, and typed-literal types resolve to user
  types and domains, qualified or in the main schema.
  Enum labels validate in assignments, comparisons,
  casts, and typed literals; composite field access
  (`(col).field`) validates the attribute; a shell type
  rejects at use and in a SQL or PL/pgSQL function
  signature, and is admitted in the signature of a
  function in another language, as the I/O functions of
  a base type require; domain `NOT NULL` and defaults
  carry
  into column derivation. `nextval`, `currval`, and
  `setval` string literals and `regclass` literals
  resolve at prepare against modeled relations and the
  generated catalog relation names; whether the named
  relation is a sequence is an execution verdict and is
  not rejected at prepare. A sequence is a readable
  relation (`last_value`, `log_cnt`, `is_called`); a
  composite type name is not an openable relation.
- The modeled schemas are `public`, `pg_temp`, and every
  schema derivation or the builder registers. Unqualified
  names resolve in `pg_temp`, then `public`; objects in
  user schemas resolve only qualified, as under the
  modeled `search_path` of `public, pg_catalog`.
  `pg_catalog` and `information_schema` relations resolve
  with unknown columns and are reported unchecked. Other
  schema qualifiers reject as unknown schemas. Roles are
  modeled as `postgres`, the predefined roles every
  installation carries, and every role derivation or the
  builder registers; other role names reject as unknown
  where a role is named (`OWNER TO`, `AUTHORIZATION`). Unquoted names fold to lower case;
  quoted names are case-sensitive. System columns
  (`ctid`, `xmin`, `xmax`, `cmin`, `cmax`, `tableoid`)
  resolve on tables, not on views or subqueries, and are
  not insertable.
- Query extensions validate at prepare. Locking
  clauses resolve `OF` names against the `FROM`
  leaves (an unknown name, a function alias, a
  `WITH` query alias, and a materialized-view
  target reject) and reject with set operations,
  `VALUES`, `DISTINCT`, `GROUP BY`, `HAVING`,
  aggregate functions, and window functions.
  Recursive `SEARCH` and `CYCLE` clauses require
  the recursive `UNION` shape, validate their
  columns against the `WITH` query column list,
  reject duplicate and colliding added-column
  names, and add their sequence, mark, and path
  columns to the CTE result (the mark takes the
  `TO`/`DEFAULT` literal class, boolean by
  default; sequence and path are `other` class).
  `TABLESAMPLE` validates the method against the
  catalog (`bernoulli` and `system` are built in;
  extension methods resolve once their extension
  is modeled), the argument count, numeric
  argument and seed classes, argument scope
  (outer references only), and the target kind
  (tables and materialized views only).
  `AT TIME ZONE` requires a datetime operand and a
  text or interval zone; `OVERLAPS` endpoints must
  be datetime or interval; `ORDER BY ... USING`
  requires an ordering operator for the ordered
  class; a whole-row value (`t.*`) resolves its
  binding and expands in the select list.
- Result column names follow PostgreSQL: aliases win,
  column references use the column name, function and
  special-form items use the function or form name
  (`count`, `case`, `array`, `extract`, `btrim`), casts,
  collations, and subscripts take the inner name, and
  other expressions are `?column?`.
- Resource bounds mirror PostgreSQL: at most 1600 table
  columns, 1664 result columns, 100 function
  arguments, and 32 index columns with `INCLUDE`
  columns counted.

Diagnostic kinds that only a prepare-time-typing dialect
produces (`type_mismatch`, `ungrouped_column`,
`invalid_literal`, `unknown_type`) are never emitted
under SQLite.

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
| `arity_mismatch` | A value list, row, or subquery has the wrong number of columns. |
| `type_mismatch` | Operand or assigned types are incompatible. Never emitted under SQLite. |
| `unknown_index` | A referenced index does not exist, or does not belong to the named table. |
| `unknown_trigger` | A referenced trigger does not exist. |
| `generated_column_write` | An INSERT or UPDATE writes a generated column. |
| `unknown_function` | A function is not in the catalog or modeled user-function set, as prepare rejects it (the default; see `unknown_functions` below). |
| `function_arity` | A built-in function receives the wrong number of arguments. |
| `aggregate_misuse` | An aggregate or window function appears where aggregates are not permitted, aggregates nest, or a window-only function lacks `OVER`. |
| `ungrouped_column` | A selected column is neither grouped nor aggregated. Never emitted under SQLite. |
| `invalid_literal` | A literal is not valid for the class it adopts (for example `'abc'` for an integer column, or an invalid date). Never emitted under SQLite. |
| `unknown_type` | A declared or cast type is not known to the dialect. Never emitted under SQLite. |
| `ordinal_out_of_range` | An `ORDER BY` or `GROUP BY` ordinal names no result column. |
| `subquery_arity` | A scalar subquery returns more than one column. |
| `missing_alias` | Reserved kind; neither shipped dialect requires a `FROM` subquery alias, so it is not emitted. |
| `constraint_violation` | A DDL or DML statement violates a structural constraint (for example two primary keys, writing a view, dropping the only column). |
| `unknown_collation` | A collation name is not a collation the dialect knows. |
| `generated_column_loop` | Generated columns depend on each other in a cycle. |
| `duplicate_object` | An index or trigger name is already taken by an index or trigger. |
| `too_many_columns` | A table definition exceeds the column-count bound. |
| `misplaced_clause` | A clause appears where the dialect forbids it (for example `ORDER BY` on a compound arm). |
| `too_many_from_terms` | The `FROM` clause exceeds the SQLite bound (200 terms; 64 tables per join). Not emitted under PostgreSQL. |
| `too_many_compound_terms` | The compound query exceeds the SQLite arm bound (500 under SQLite counting). Not emitted under PostgreSQL. |

Triggering inputs and fixes for every kind are cataloged
in [api.md](api.md), "Diagnostic catalog".

`Options.unknown_functions` selects whether calls to
functions the schema does not describe - outside the
catalog scope and the modeled user functions - are
`unknown_function` errors (the default) or reported
unchecked, for connections with further user functions
registered. A described name with no matching overload
rejects under either setting. Under SQLite
the `REGEXP` operator follows the same option, because
SQLite implements it through a user function; `MATCH` is
accepted against any operand, because a vanilla connection
registers `match()`.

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
  aggregate functions. Selected columns need not be
  grouped or aggregated under SQLite (the bare-column
  rule); under PostgreSQL they must be grouped,
  aggregated, or functionally determined by a grouped
  primary key. `ROLLUP`, `CUBE`, and `GROUPING SETS`
  group by the union of their columns.
- Set operations: branch arities must match; result
  classes join. `VALUES` rows must agree in arity.
- `INSERT`: column list existence, `VALUES` arity against
  the column list or the insertable columns (generated
  columns excluded), `DEFAULT` handling, `INSERT ...
  SELECT` arity, `ON CONFLICT` targets matched against
  primary keys and unique constraints (including
  partial-index predicates and expression targets),
  `DO UPDATE` (with the `excluded` pseudo-table), and
  `RETURNING`. Under PostgreSQL, target matching is
  unique-index inference, including partial-index
  predicate implication and named constraints. Under
  SQLite, target matching mirrors
  `sqlite3UpsertAnalyzeTarget`: columns and expressions
  compare structurally (resolved column identity,
  integer literals by value within 32 bits, other
  literal and type-name tokens verbatim, function and
  collation names case-insensitively), a partial index
  requires a structurally identical inference
  predicate - SQLite performs no implication reasoning
  for UPSERT targets, so stronger or reordered
  predicates reject - and an explicit target collation
  must equal the index column's effective collation.
  `rowid` and its aliases are DML targets on rowid
  tables.
- `UPDATE` and `DELETE`: target and `FROM`/`USING`
  bindings, `SET` targets (including row assignments from
  subqueries), `WHERE`, and `RETURNING`. Writing a
  generated column is an error, subject to the identity
  and `DEFAULT` rules of the dialect; writing a view
  requires a covering `INSTEAD OF` trigger, or an
  auto-updatable view under PostgreSQL.
- DDL validation as listed under derivation, with the
  dialect's modeled surface deciding which forms apply
  (the SQLite forms named here, and the PostgreSQL forms
  under "PostgreSQL" above): duplicate
  columns, multiple primary keys, `AUTOINCREMENT` rules,
  `WITHOUT ROWID` requires a primary key, foreign key
  local columns and local/referenced arity (target
  validation defers to use), `CHECK`/`DEFAULT`/generated
  expression rules (no subqueries; no column references in
  `DEFAULT`; generated expressions are deterministic, and
  reference loops follow SQLite's timing: virtual-only
  loops fail at `CREATE`, stored loops at `INSERT` and
  `UPDATE`), partial-index predicates, `ALTER` constraints
  including `DROP COLUMN` dependency checks, and
  `REINDEX`, `DROP INDEX`, and `DROP TRIGGER` existence.
- Function calls against the dialect catalog: arity
  ranges, argument classes under PostgreSQL, return
  classes, nullability rules, aggregate and window-only
  flags, and dialect availability. `count(*)` is the only
  starred call. Collation names validate where the
  collation is used under SQLite - comparisons, `ORDER
  BY`, `GROUP BY`, `DISTINCT`, `min`/`max`, `DISTINCT`
  aggregates, and indexed columns - with structural
  propagation through expressions; a bare collation on an
  unused value is accepted, as in SQLite. Under
  PostgreSQL, collation names validate immediately.
  `HAVING` requires an aggregate query under SQLite and
  does not under PostgreSQL. `RANGE` offset frames
  require one `ORDER BY` expression, and named windows
  resolve against `WINDOW` definitions.
- Result columns: names follow the dialect (aliases win;
  column references use the schema's display name; other
  expressions use source text under SQLite and the
  PostgreSQL naming rules above), classes join across set
  operations, and nullability propagates through
  expressions, outer joins, `CASE`, and function
  nullability rules.

### Runtime typing

Under SQLite, comparisons and assignments accept every
pairing of type classes: affinity conversion and coercion
are execution-time semantics, so `age = 'abc'`,
`name = 42`, writing text into an integer column, and
writing NULL into a `NOT NULL` column all prepare
successfully and are accepted here. `LIMIT` and `OFFSET`
expressions are likewise untyped, except that column
references in them are rejected, as prepare rejects them.

Parameters (`?`, `$1`, `:name`, and the other forms) have
class `any` and are compatible with every context. Their
runtime values are the caller's responsibility.

## Unchecked constructs

The following are reported in `unchecked` rather than
validated:

- Calls to functions the schema does not describe when
  `unknown_functions = .unchecked`. Named-argument calls are
  checked under PostgreSQL where the catalog names the
  parameters, and do not parse under SQLite.
- Under SQLite, table functions outside the modeled
  registry subset:
  the JSON and pragma table functions are modeled with
  their columns (including eponymous, parenthesis-free
  forms); other known pragmas bind with unknown columns,
  so column references against them are unchecked.
- Virtual tables of unmodeled modules: column references,
  star expansion, INSERT targets and arity, and
  assignments are unchecked (modeled modules are checked;
  see the schema model above).
- Under SQLite, trigger bodies, `UPDATE OF` column
  lists, and `WHEN` expressions, which SQLite defers to
  execution. Under PostgreSQL, `UPDATE OF` and `WHEN`
  validate and trigger procedure bodies are unchecked.
- Foreign key targets whose table or columns are absent,
  and foreign key arity against the target primary key:
  SQLite resolves these lazily, at use.
- `ADD COLUMN` with `NOT NULL` and no default: whether
  the table is empty is not known statically.
- `ON CONFLICT` inference predicates and expression
  targets whose constructs have no structural
  comparison rule here (for example `EXTRACT`,
  `SUBSTRING`, subscript, and quantified expressions):
  SQLite compares them structurally, and this checker
  defers the target to unchecked rather than guessing
  a verdict.
- `PRAGMA` statements as statements under SQLite (their
  table-function forms are modeled), window frame
  exclusions, the restriction that frame-bound
  expressions contain no variables (frame bounds are
  name-checked, but column references in them are
  accepted), and three-part names under unknown schemas.
  The `DISTINCT ON` ordering rule is checked under
  PostgreSQL, not unchecked; array types and values,
  composite field access, and custom operators are
  modeled at class granularity under PostgreSQL, with
  the operator surface of `other`-class types unchecked
  as stated below.
- `EXTRACT` under SQLite, which has no such construct.
- Remote replication and foreign-data properties:
  the publications a subscription names on the
  publisher, the publisher connection itself, the
  remote schema and tables of `IMPORT FOREIGN
  SCHEMA`, the remote table behind a foreign table,
  and foreign data wrapper handler, validator, and
  connection function behavior. The modeled local
  objects, options, and signatures validate as
  stated above.
- Under PostgreSQL: `pg_catalog` and
  `information_schema` relation columns; the operator
  and cast surface of types in the `other` class,
  including range and extension type literals beyond
  class granularity; function and procedure bodies
  (SQL bodies are validated by PostgreSQL at `CREATE`,
  PL/pgSQL bodies at call; neither is checked here),
  window function definitions, `LANGUAGE c` file and
  `LANGUAGE internal` symbol existence, and support
  function signature compatibility beyond name
  existence; functions the schema does not describe
  when `unknown_functions` is `.unchecked`; collations
  outside the generating database set; `search_path`
  beyond the modeled `public, pg_catalog` with `pg_temp`
  first for relations; access method, language
  handler, inline handler, and validator
  behavior; the tablespace directory; the
  availability of the extension a handler-less
  `CREATE LANGUAGE` installs from; collation
  locale validity and version; conversion
  function behavior; database template
  contents and locale compatibility; event
  trigger function behavior; extension
  availability, versions, and control-file
  target-schema
  constraints, which are properties of the server
  installation (duplicate creation, a nonexistent
  target schema, and dropping an unknown or
  dependent extension are checked); operator
  class elements;
  range subtype operator class, canonical function, and
  subtype difference options; base type category,
  preferred, delimiter, and default semantics beyond
  their stored text, and base-type function
  implementations; `DROP CAST`, `DROP
  OPERATOR`, and `DROP AGGREGATE` targets; `REINDEX
  DATABASE` and `REINDEX SYSTEM` targets, and
  transaction-context verdicts (`CREATE INDEX
  CONCURRENTLY`, `REINDEX SCHEMA`, and
  `DROP SUBSCRIPTION` with a replication slot
  inside a transaction block, using a newly added
  enum value before commit); record-returning table function
  columns without a column definition list; trigger
  procedure bodies; partition bound overlap and index
  propagation to partitions; `ON CONFLICT` inference
  predicates the bound prover cannot decide; parameter
  type determination beyond gaps and `$0`; and
  `CASCADE` dependent-object removal beyond the modeled
  dependents; the btree operator-family membership
  of a modeled user operator named in
  `ORDER BY ... USING`; and the method set of an
  installed extension beyond the known
  `TABLESAMPLE` methods of `tsm_system_rows` and
  `tsm_system_time`.

## Limitations

- Checking is verified differentially against each
  engine itself: accept/reject verdicts and result column
  names agree. The differentials treat a sqlforge
  rejection where the engine accepts as a failure. For
  SQLite, the only permitted classified divergences are
  documented SQLite limits that resource budgets mirror
  and oracle-version skew, each stated with its source.
  The PostgreSQL schema differential permits no classified
  divergences. Modeling boundaries are the unchecked
  constructs listed above.
- Resource bounds mirror the dialect: expression height
  1000 with subquery height accumulation (enforced while
  parsing); under SQLite, at most 500 arms in a compound
  query, at most 200 `FROM` terms and 64 tables in a
  join; under PostgreSQL, the column and argument bounds
  stated above. A default
  SQLite build additionally rejects deep nesting at its
  compile-time parser stack depth (`YYSTACKDEPTH`); that
  build parameter is not a documented SQL limit, and the
  checker follows the documented bounds, so such inputs
  are accepted here and recorded as classified divergences
  in the differential. Checking runs on heap frame stacks,
  so deeply nested queries check within a 1 MiB thread
  stack.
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
