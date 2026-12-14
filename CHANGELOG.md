# Changelog

## Unreleased

### Added

- Diagnostic rendering (`sqlforge.diagnostic`): parse
  and schema diagnostics render as plain text with the
  message, the span-start position, the source line,
  and a caret label, aligned by display width with tab
  expansion, long-line windowing, and multi-line spans.
  The CLI gains `--format text` (canonical print on
  stdout, rendered diagnostic on stderr; the JSON
  document contract is the unchanged default), and the
  playground shows the same rendered text.

- JSON AST serialization (`sqlforge.json`): a typed
  wire model serialized by `std.json`, with
  `schema_version` 1, versioned success and failure
  documents, and parser height-accounting fields
  omitted. The playground bridge now shares this
  model instead of maintaining its own.
- Command-line interface 0.1.0: `zig build cli`
  builds the `sqlforge` binary; `sqlforge ast --type
  sqlite [file]` writes the AST JSON document to
  stdout (diagnostic document and exit 1 on parse
  failure, exit 2 on usage errors). CLI 0.1.0
  supports SQLite only, the first stabilized CLI
  surface; any other `--type` value fails with an
  unsupported diagnostic document. PostgreSQL CLI
  support follows when the PostgreSQL surface
  completes. Argument parsing is zig-clap, a lazy
  dependency library consumers never fetch. Release
  binaries: statically linked musl builds for Linux,
  system-linked builds for macOS and Windows.

- PostgreSQL dialect (partial): `.postgres` parses and
  prints the implemented PostgreSQL surface - queries
  (including `DISTINCT ON`, grouping sets, `FETCH FIRST`,
  `SELECT INTO`, data-modifying CTEs, and the `TABLE`
  command), `INSERT`/`UPDATE`/`DELETE` with `RETURNING`
  and `ON CONFLICT`, and `CREATE TABLE`, `CREATE INDEX`,
  `CREATE VIEW`, `CREATE TRIGGER`, `ALTER TABLE`, and
  `DROP` forms including declarative partitioning,
  `IDENTITY` columns, inheritance, access methods, and
  storage parameters - with PostgreSQL lexical rules
  (dollar-quoted and `E'...'` strings, dollar parameters,
  nested block comments) and operator precedence. Forms
  outside the implemented surface (for example `MERGE`,
  `CREATE CAST`, `GRANT`/`REVOKE`, and `SET`/`SHOW`)
  fail with positioned diagnostics; the implemented and
  not-implemented inventories are specified in
  docs/grammar.md. This supersedes the 0.2.0 note that
  `.postgres` is reserved.
- PostgreSQL schema checking: `schema.postgres` derives
  schemas from PostgreSQL DDL (partitioning, inheritance,
  identity, temporary and unlogged tables) and checks
  statements under PostgreSQL prepare-stage semantics -
  name resolution with case folding, implicit-cast typing
  at class granularity, unknown-literal rejection,
  grouping rules, catalog function signatures, foreign
  key validation, auto-updatable views, and unique-index
  inference for `ON CONFLICT` - at runtime and at compile
  time (`comptimeSchemaWith` with
  `.dialect = schema.postgres`). Constructs outside the
  modeled surface are reported unchecked, never silently
  passed; the modeled and unchecked surfaces are
  specified in docs/schema.md.
- PostgreSQL DDL completeness: `CREATE FUNCTION` and
  `CREATE PROCEDURE`, `CREATE TYPE` (composite, enum,
  range, shell, and the base-type form with its full
  generic option list), `CREATE DOMAIN`, `CREATE SCHEMA`
  with embedded elements, `CREATE SEQUENCE`,
  `CREATE EXTENSION`, and `CREATE OPERATOR CLASS` and
  `OPERATOR FAMILY` parse and print, with `LIKE
  INCLUDING` options, index options and
  `CREATE INDEX CONCURRENTLY`, `ALTER SEQUENCE`, `TYPE`,
  `DOMAIN`, `FUNCTION`, `TABLE`, and `INDEX` action sets,
  `REINDEX`, and the `DROP` forms for every modeled kind.
- PostgreSQL schema checking covers the new object
  kinds: derivation registers user functions and
  procedures, sequences (including `serial` and identity
  implicit sequences), user types and domains, schemas,
  extensions, and operator classes, and `ALTER` and
  `DROP` update the derived schema. Calls resolve
  against declared signatures (arity, argument classes,
  defaults, variadic and named notation, overloads);
  `nextval` / `currval` / `setval` and `regclass`
  literals resolve against modeled and catalog
  relations; column types resolve to user types and
  domains, with enum label validation; qualified names
  resolve against created schemas. The modeled and
  unchecked surfaces are specified in docs/schema.md.
- PostgreSQL SQL/JSON and statement forms: the
  `JSON_OBJECT`, `JSON_ARRAY`, `JSON_OBJECTAGG`, and
  `JSON_ARRAYAGG` special forms, the `IS JSON`
  predicate, and the PostgreSQL 17 `JSON_EXISTS`,
  `JSON_VALUE`, `JSON_QUERY`, and `JSON_TABLE` forms
  parse, print, and schema-check their decidable
  clause rules. `INSERT` subscript and field targets,
  `CREATE TABLE AS EXECUTE`, typed tables
  (`OF type`), `CREATE RECURSIVE VIEW`, `WITH CHECK
  OPTION`, trigger `REFERENCING`, data-modifying CTE
  `INSERT ... ON CONFLICT`, and `MERGE` as a `WITH`
  body
  complete the harvested PostgreSQL regression
  surface; the empty select list (`SELECT FROM t`)
  parses in PostgreSQL mode.
- PostgreSQL `RETURNING` extensions: `MERGE ...
  RETURNING` with `MERGE_ACTION()`, the `RETURNING
  WITH (OLD AS ..., NEW AS ...)` alias clause, and
  the `old` / `new` row images bind in `RETURNING`
  lists of `INSERT`, `UPDATE`, `DELETE`, and
  `MERGE`; `MERGE` checks as a data-modifying
  `WITH` body. `SET` assignment targets carry field
  and subscript indirection paths, so a qualified
  target (`SET t.b`) parses and rejects in schema
  checking when no column `t` exists, as in
  PostgreSQL.
- PostgreSQL `JSON` constructor clause forms
  (`FORMAT JSON`, `ENCODING`, `WITH` / `WITHOUT UNIQUE
  KEYS`), `JSON_SERIALIZE` with input `FORMAT JSON` and
  a `RETURNING` type clause, `JSON_SCALAR`, and a
  `JSON_ARRAY` query element with `FORMAT JSON` parse,
  print, and schema-check their input and `RETURNING`
  type rules.
- PostgreSQL command subforms: `CREATE TABLE AS ...
  WITH DATA` / `WITH NO DATA`, `CREATE VIEW WITH
  (security_barrier, security_invoker, check_option)`,
  embedded `GRANT` in `CREATE SCHEMA` and `CREATE
  SCHEMA IF NOT EXISTS AUTHORIZATION`, column `CHECK
  ... NO INHERIT`, foreign key `ON DELETE SET NULL` /
  `SET DEFAULT` column lists, column `PRIMARY KEY` and
  `UNIQUE` index options, `TRUNCATE` trigger events,
  `EXTERNAL SECURITY DEFINER` / `INVOKER`, `ALTER
  TABLE ALTER CONSTRAINT` deferrability, `ALTER COLUMN
  SET EXPRESSION`, the `ALTER TABLE t *` inheritance
  star, sequence `AS` type in any option position,
  role `GRANT` `ADMIN` / `INHERIT` / `SET` option
  lists, `SET SCHEMA` and `SET NAMES`, and `COMMENT ON
  CONSTRAINT ... ON DOMAIN` parse, print, and
  schema-check their decidable rules.
- The playground enables PostgreSQL: the dialect selector
  offers SQLite and PostgreSQL (partial), with
  PostgreSQL presets and editor highlighting and
  completion following the selected dialect.

### Changed

- Lexer tokens carry their keyword classification:
  `Token.keyword` holds the `Keyword` for a `word`
  token (null otherwise), computed once during
  lexing, and `isKeyword` reads it. A manually
  constructed token must set the field itself.
- The PostgreSQL oracle is PostgreSQL 19.0, replacing
  16.2: the regression corpus re-harvests from the
  REL_19_0 files, the generated pg_catalog tables
  regenerate from a 19.0 server, and the parse and
  schema differentials gate against 19.0. The
  PostgreSQL 17 `JSON_TABLE`, `JSON_EXISTS`,
  `JSON_VALUE`, and `JSON_QUERY` forms and the
  `MERGE` `BY SOURCE` / `BY TARGET` qualifiers are
  now oracle-verified. Every harvested statement from
  the pinned regression files agrees with the oracle;
  the known-gap inventory in tools/pg_known_gaps.txt
  is empty. Verdicts that changed with
  the oracle: `JSON`, `JSON_EXISTS`, `JSON_QUERY`,
  `JSON_SCALAR`, `JSON_SERIALIZE`, `JSON_TABLE`,
  `JSON_VALUE`, and `MERGE_ACTION` are col-name
  keywords and no longer name functions or
  parameters; integer and uuid cast to and from
  `bytea` in schema checking; the `MAINTAIN` table
  privilege validates; the empty `JSON()`,
  `JSON_SCALAR()`, and `JSON_SERIALIZE()` calls
  reject; composite field access `(t).f` prints
  parenthesized and round-trips.

### Removed

- `sqlforge.walk.walkQueryExprs` and
  `sqlforge.walk.findExpr`: unused traversal helpers.
  `walkNodes` covers both - it is generic over the
  root type, so a query root visits the same
  expressions, and a predicate search is a visitor
  that records the first match.

### Fixed

- PostgreSQL operator lexing no longer rescans the
  operator prefix for every trailing sign it trims:
  a long run of operator characters ending in signs
  lexes in one pass instead of quadratic time.

## 0.2.0 - 2026-12-12

### Added

- Identifier extraction (`sqlforge.utils`): every identifier
  occurrence of a parsed statement classified by syntactic
  role (35 roles: table and column references and targets,
  definitions, aliases, CTEs, functions, parameters, and the
  remaining name families) with source spans that slice the
  source exactly. `walkNames` visits occurrences without
  allocation in traversal order; `allNames`,
  `columnRefs`, and `tableRefs` collect them in source
  order. Roles derive from AST context through the new
  context-aware walker `walk.walkCtx`, which visits
  every value with its enclosing struct, field, and
  union variant and supports subtree pruning.
  `analyze` resolves occurrences against a
  schema through the checker's own resolution core, so each
  reference carries the checker's verdict (resolved with its
  target identity, unresolved, ambiguous, or unchecked);
  references the checker never examined report `unchecked`,
  never a guessed verdict. The checker exposes the same
  verdicts directly through
  `schema.checkStatementWithResolutions`.
- Expression trees are bounded at depth 1000, matching
  SQLite's `SQLITE_MAX_EXPR_DEPTH`: deeper trees reject
  with a `too_deep` diagnostic instead of overflowing
  consumer stacks. `Expr.depth` exposes the computed
  tree depth.
- Comment trivia: comments are recorded with leading/trailing
  token attachment (`Parsed.comments`, `Result.leadingComments`
  / `trailingComments`) and can be printed with
  `printStatementsAllocWithComments`. Statement spans now
  cover the full statement extent.
- Unified line-break handling: CRLF, LF, and CR each count as
  one line break for the lexer line index, line comments, and
  diagnostic positions. `Parsed.lineCol` and
  `Result.lineCol` expose line/column lookup.

- Schema checking (`sqlforge.schema`): derive a schema from
  DDL and validate statements against it. Compile-time
  checking for literals (`comptimeSchema`, `S.check`) turns
  unknown tables, unknown columns, arity errors, and type
  mismatches into compile errors and exposes result-column
  metadata at comptime; the runtime `check` returns
  structured diagnostics for dynamic SQL. Both paths share
  one validation core.
- Type-class system (integer, real, numeric, text, blob,
  boolean, datetime, any) with SQLite type-affinity mapping.
  Dialect rules sit behind one seam (`Dialect`), so further
  dialects plug in without checker changes.
- Validation coverage: table and column existence with
  scoped CTEs and subqueries, star expansion, grouping and
  aggregate placement, INSERT/UPDATE/DELETE targets and
  types, `ON CONFLICT`, `RETURNING`, DDL validation during
  derivation (constraints, foreign keys, generated
  columns, ALTER, DROP), and a built-in function table
  with arity and return-class rules. Constructs outside
  coverage are reported as unchecked, never silently
  passed.
- Schema differential testing against SQLite
  (`tools/schema_differential.py`).
- Complete SQLLogicTest extraction: every statement
  from every test file, deduplicated, with committed
  shards for the hand-written files and a deterministic
  sample of the generated files, plus a fetch and
  extraction pipeline for the full set.
- Grammar-based generator differential: seeded
  generated SQL checked against real SQLite with
  classified divergences and round-trip verification.
- Million-scale seeded mutation fuzzer
  (`zig build fuzz-scale`).
- `docs/testing.md` specifying the verification
  surfaces.
- Complete SQLite statement grammar: every statement
  form in the SQLite language documentation parses and
  round-trips, with no unclassified divergence on the
  differential surfaces. The README carries a dialect
  status table.
- SQLite TCL test corpus, SQLsmith, and SQLancer
  differential surfaces with committed corpus shards;
  compound-arm `ORDER BY` and `LIMIT` report the new
  schema diagnostic `misplaced_clause`.
- `CREATE VIRTUAL TABLE` with raw module argument text
  in the AST, and virtual tables in the schema layer:
  registered as present with module-defined columns
  reported unchecked; indexes, triggers, and
  non-rename alterations on them are rejected, as in
  SQLite.
- `VACUUM INTO` takes an expression.
- Standalone `DEFERRABLE` column constraints and
  `ON CONFLICT` clauses on table-level `CHECK`
  constraints.

- Documentation site with a generated API reference,
  a diagnostics catalog, a dialect status table, and
  a stability policy, plus a WebAssembly playground
  that runs the parser in the browser and presents
  either the typed AST with the canonical printed form
  and its round-trip verdict, or the positioned
  diagnostic with the failing span highlighted.

### Changed

- Schema diagnostic kinds name the concrete failure:
  collation and generated-column failures report
  `unknown_collation` and `generated_column_loop`
  instead of the generic `constraint_violation`, and
  kinds with no emitter (`duplicate_alias`,
  `unsupported_ddl`) are removed. Pre-1.0 breaking
  change for consumers matching on kind values.
- `Expr.function_call` is a boxed pointer
  (`*FunctionCall`) instead of an inline value, so
  ordinary expression nodes no longer carry the
  function-call payload. Pre-1.0 breaking change for
  code constructing or destructuring the variant.
- `Statement.Kind.create_table` is a boxed pointer
  (`*CreateTable`) instead of an inline value, so
  statement values no longer carry the 9.7 KiB
  create-table payload through parser stack frames.
  Pre-1.0 breaking change for code constructing or
  destructuring the variant.
- Hard-reserved keyword classification is a dialect
  descriptor accessor (`Desc.isHardReserved`,
  `dialect.hardReservedForMode`); the former
  `lex.isHardReserved` entry point is removed. The
  parser and printer sets derive from one table, with
  the printer set a compile-time-checked superset, so
  quoted reserved names such as `"default"` round-trip.
- Dialect selection is explicit and required. Parse entry
  points take a `Dialect` argument (or a `ParseOptions`
  struct whose `dialect` field has no default); callers pass
  `.sqlite` explicitly. `.postgres` is reserved and returns
  `error.NotImplemented`. The unified grammar is removed:
  PostgreSQL-only constructs reject in SQLite mode. This is
  a pre-1.0 breaking change. The schema layer mirrors the
  contract: `schema.postgres` returns
  `error.NotImplemented` on use.
- The parser is generic over a comptime dialect descriptor
  with clause-level grammar hooks; SQLite is the base
  dialect and further dialects arrive as descriptor and
  hook modules behind the seam.
- The parser and schema checker run at compile time as well
  as at runtime: the lexer, parser, interner, and small
  containers gained comptime-capable paths. Runtime
  behavior and the public parser API are unchanged.

### Fixed

- Query nesting is no longer capped at 32 subquery levels.
  The parser's query-nesting budget, a stack-safety number,
  rejected input SQLite accepts; nesting limits now mirror
  SQLite's documented bounds: expression height 1000 with
  subquery height accumulation, 500 compound arms, 200
  `FROM` terms, and 64 tables in a join. Parsing, printing,
  schema checking, and AST comparison run on explicit heap
  frame stacks (inline buffers for ordinary depth, arena
  chunks beyond), so call-stack use is constant in nesting
  depth and 500-level nesting completes within a 1 MiB
  thread stack. A default SQLite build's parser stack
  depth (`YYSTACKDEPTH`) rejects some of this input
  earlier; that compile-time build parameter is not a
  documented SQL limit and is recorded as a classified
  divergence in the schema differential.
- UPSERT conflict targets match partial indexes and
  expression targets structurally, mirroring SQLite's
  `sqlite3ExprCompare`: qualified or parenthesized
  predicates, `==` for `=`, and integer literals in any
  radix within 32 bits now match, while stronger,
  reordered, or extended inference predicates reject
  exactly as SQLite rejects them (SQLite performs no
  implication reasoning for UPSERT targets). Target
  collations follow SQLite's rule that an explicit
  target collation must equal the index column's
  effective collation, and target columns match as a
  multiset. Targets whose constructs have no
  structural rule here defer to unchecked.
- Schema checking now mirrors SQLite prepare verdicts
  exactly. Rejections SQLite does not make at prepare are
  removed: type-affinity mismatches in comparisons and
  assignments, `NOT NULL` enforcement, `LIMIT` and
  `DEFAULT` typing, eager view-body and foreign-key-target
  validation, and bare collation names. Rejections SQLite
  does make are now modeled: unknown functions fail by
  default, `HAVING` requires an aggregate query, UPSERT
  conflict targets must match a primary key or unique
  constraint, duplicate binding names are ambiguous,
  collations validate at use sites, indexes and triggers
  are modeled (`DROP INDEX`, `REINDEX`, `INDEXED BY`),
  FTS3/FTS4/FTS5, RTREE, and dbstat columns are checked,
  table-valued functions follow the SQLite registry, the
  `temp` namespace shadows `main`, generated-column loops
  and nondeterminism follow SQLite's timing, and
  `ALTER TABLE DROP COLUMN` validates dependents. The
  schema differential treats a sqlforge rejection where
  SQLite accepts as a failure. Parser corrections in the
  same round:
  `DEFAULT` in a `VALUES` row, unnamed `CREATE INDEX`,
  schema-qualified scalar function names, and column-name
  lists in `CREATE TABLE AS` are rejected, as SQLite
  rejects them.

- Long join and set-operation chains (for example 5,000
  joins or 50,000 `UNION` arms) no longer overflow the
  stack in schema checking, printing, structural
  equality, or AST traversal; all four walk the
  left-deep spines iteratively.
- Long operator chains (for example 10,000 `+ 1` links)
  no longer overflow the stack in the printer, in
  structural equality, or in schema checking; printing
  and checking walk expression spines iteratively.

- Keyword fallback aligned with SQLite: fallback
  keywords parse as bare identifiers and reserved
  keywords reject, in alias, qualified-name,
  function-name, and collation-name positions.
- Call suffixes start only in construct form, so
  `FILTER`, `OVER`, and `WINDOW` read as aliases
  elsewhere; `RAISE` parses only in its SQLite form;
  literal keywords may head function calls.
- Type-name parsing split by context (column
  definition, `CAST`, typed literal, `::`), and `::`
  accepted after `IS`, `IN`, `BETWEEN`, and `LIKE`
  forms.
- Invalid window frame bounds rejected.
- Column defaults restricted to literal forms, with
  non-literal defaults printed parenthesized; bare
  word defaults parse as string literals and signed
  literal defaults parse.
- SQLite trigger body restrictions enforced.
- `ON CONFLICT` rejected after `DEFAULT VALUES` and
  after ambiguous `SELECT` sources; `REPLACE` takes
  the clause, as in SQLite.
- String-literal names accepted in the remaining
  SQLite name positions: qualified parts after a dot,
  aliases, window and collation names, type names,
  and transaction, attach, detach, and pragma names.
- `EXPLAIN ANALYZE` explains the SQLite `ANALYZE`
  statement when no statement follows the option.
- Out-of-order window frame bounds rejected.
- Parenthesized `DEFAULT` assignments round-trip.
- Schema derivation rejects tables of only generated
  columns.
- Name-only `WINDOW` definitions round-trip: they
  print parenthesized, and the parser requires the
  parentheses there, as in SQLite.
- Operator runs stop at `@` parameters, and the prefix
  `@` operand prints parenthesized.
- Chained unary operators, empty `DISTINCT` argument
  lists, `COLLATE` after infix forms, generated-column
  short form, `BETWEEN` operand precedence, subqueries
  as row elements, operator-run boundaries, and
  subquery assignment values corrected.
- Operator runs stop at comment starts; join keywords
  reject as type words; `PRAGMA` names and values are
  strict; nested `EXPLAIN` rejects; the upsert source
  rule follows compound queries and constrained joins.
- String literals parse as names in DDL and table
  positions; generated clause forms and positions
  match SQLite, including adjacent double generated
  forms; trigger bodies require semicolons; `UPDATE`
  and `DELETE` targets reject alias column lists.
- Comma and `CROSS` joins carry `ON` and `USING`
  constraints; `NATURAL` may follow `LEFT`, `RIGHT`,
  and `FULL`; bare `ROLLUP`, `CUBE`, and `GROUPING`
  parse as column references; indexed operator
  classes require a column, parenthesized expression,
  or function call.

## 0.1.0

### Added

- Lexer for SQLite and PostgreSQL core SQL: keywords,
  quoted/bracket/backtick identifiers, `''` strings,
  `E'...'` escapes, dollar-quoted strings, `X'...'` blobs,
  bit strings, radix and exponent numbers, nested block
  comments, and `?` / `?NNN` / `$1` / `:name` / `@name` /
  `$name` parameters. Every token carries a source span;
  lexer failures are positioned diagnostics.
- Typed AST with source spans on every node: queries (joins,
  CTEs, set operations, window functions, CASE, CAST,
  subqueries), INSERT/UPDATE/DELETE with ON CONFLICT and
  RETURNING, DDL (CREATE TABLE/INDEX/VIEW/TRIGGER, DROP,
  ALTER TABLE), transactions, EXPLAIN, and PRAGMA.
- Recursive-descent statement parser with Pratt expression
  parsing. Hostile input terminates with a positioned error;
  nesting past the depth limit is a `too_deep` diagnostic.
- Canonical printer with a tested parse/print/parse
  round-trip invariant.
- Identifier interning: AST names are small integer ids
  resolved through the parse's interner.
- Comptime AST traversal helpers (`walkNodes`, `walkExprs`,
  `countExprs`, `findExpr`).
- Verification: differential accept/reject harness against
  real SQLite, corpus round-trip tests, seeded mutation
  fuzzing, hostile-input and allocation-failure tests.
- Examples for parsing, round-tripping, error reporting, and
  AST walking; zbench benchmarks with allocation counts.
