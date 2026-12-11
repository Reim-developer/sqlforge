# Supported grammar

sqlforge parses SQLite SQL into a typed abstract syntax tree.
This document specifies the supported syntax, the dialect
selection contract, and the known limitations.

## Dialect selection

Dialect selection is explicit and required. Every parse entry
point takes a `Dialect` argument; there is no default, and the
parser does not guess. Accept/reject verdicts and operator
precedence are dialect-relative, so a guessing parser would
return silently wrong verdicts; the signature states the
contract instead.

| Dialect | Behavior |
| --- | --- |
| `.sqlite` | Parses the SQLite grammar specified below. |
| `.postgres` | Reserved. Selecting it returns `error.NotImplemented` with a `not_implemented` diagnostic before any lexing. PostgreSQL support is not implemented yet. |

The schema layer mirrors this: `schema.postgres` is a reserved
dialect value, and schema derivation and checking with it
return `error.NotImplemented` (the compile-time layer rejects
it at compile time). MySQL and T-SQL variants join the enum
when their grammars land.

Internally the parser is generic over a comptime dialect
descriptor (operator tables and binding powers, grammar
fragment hooks at statement and clause level, identifier and
parameter rules, type-name rules). SQLite is the base dialect;
further dialects arrive as descriptor and hook modules behind
that seam, not as edits to the core parser. The AST is a
superset of node kinds; a dialect's parser never produces
foreign nodes.

## SQLite completeness

SQLite support is complete under the following definition:
every statement form in the SQLite language documentation
(the syntax diagrams at sqlite.org/lang.html) parses and
round-trips through the canonical printer, and the
differential test surfaces report no unclassified divergence
from SQLite. The evidence surfaces are specified in
[testing.md](testing.md): the SQLLogicTest corpus
differential, the SQLite TCL test corpus differential, the
SQLsmith and SQLancer generated-statement differentials, the
schema differential, and seeded mutation fuzzing.

A divergence is a case where sqlforge's verdict differs from
SQLite's. Semantic restrictions that SQLite enforces during
preparation rather than in its grammar (for example `ORDER
BY` on a compound arm, or an unknown table option) parse in
sqlforge and are reported by the schema checker; the
differential harnesses classify them as semantic agreement,
not divergence. Remaining divergences are classified with
reasons in the divergence lists under `tools/`.

## Lexical structure

- Keywords are case-insensitive. Identifier characters are
  letters, digits, `_`, `$`, and bytes `>= 0x80`.
- Identifiers: bare, `"double-quoted"` (with `""` escaping),
  `` `backtick` `` (with doubled-backtick escaping), and
  `[bracket]` (raw text to the closing bracket, no escaping).
- String literals: `'...'` with `''` escaping. Blob literals
  `X'...'` (even hex digit count).
- Numbers: integers, decimals, exponents, `0x` hexadecimal,
  and `_` digit separators between digits (SQLite 3.47 and
  later; older SQLite versions reject separators).
- Comments: `--` to end of line; `/* ... */` block comments
  end at the first `*/`. A block comment with body bytes runs
  to end of input when unterminated; a bare `/*` at end of
  input is an error. Line breaks are CRLF, LF, or CR; a line
  comment ends at any of them. Comments are recorded as
  trivia attached to tokens (see docs/api.md); they do not
  affect acceptance.
- Parameters: `?`, `?NNN`, `:name`, `@name`, `$name`. A
  parameter name is a run of identifier-continuation
  characters and may start with a digit (`$1a`, `@1`, `:1`).
  A bare `$` or `@` is an invalid token.
- Operators: `+`, `-`, `*`, `/`, `%`, `=`, `==`, `<>`, `!=`,
  `<`, `<=`, `>`, `>=`, `||`, `&`, `|`, `<<`, `>>`, `~`,
  `->`, `->>`. Any other operator character is an invalid
  token.

## Statements

### Queries

- `SELECT` with `ALL` / `DISTINCT`.
- Select items: expressions with optional `AS` or bare alias
  (a string literal is accepted as an alias), `*`, `table.*`,
  `(name).*`. String-first qualified names (`'t'.a`,
  `'t'.*`) follow the SQLite `nm` rule.
- `FROM` with comma lists and joins: `INNER`, `LEFT [OUTER]`,
  `RIGHT [OUTER]`, `FULL [OUTER]`, `CROSS`, `NATURAL`
  variants; `ON expr`, `USING (names)`, or no condition.
  SQLite's loose join-word forms parse (up to three join
  words; constraints after `NATURAL` and join-less `ON` /
  `USING` parse and are dropped, as SQLite reports those
  problems semantically). Table aliases, subqueries, VALUES
  lists, table functions, and parenthesized table expressions
  in FROM. `INDEXED BY` and `NOT INDEXED`.
- `WHERE`, `GROUP BY`, `HAVING`. Bare `ROLLUP`, `CUBE`, and
  `GROUPING` in `GROUP BY` read as column references, as in
  SQLite.
- Named windows (`WINDOW name AS (...)`) and window functions:
  `OVER (PARTITION BY ... ORDER BY ... frame)` with `ROWS`,
  `RANGE`, and `GROUPS` frames and `EXCLUDE` clauses, and
  `FILTER (WHERE ...)` on aggregates. Frame bounds must be in
  frame order (`UNBOUNDED PRECEDING`, `expr PRECEDING`,
  `CURRENT ROW`, `expr FOLLOWING`, `UNBOUNDED FOLLOWING`);
  out-of-order bounds are rejected, as in SQLite.
- Set operations `UNION`, `INTERSECT`, `EXCEPT` with `ALL` /
  `DISTINCT`, and trailing `ORDER BY` / `LIMIT`. Parenthesized
  operands are rejected, as in SQLite; a parenthesized query
  body is admitted only inside expression and table
  parentheses. `ORDER BY` and `LIMIT` on a compound arm parse
  and are reported by the schema checker as `misplaced_clause`
  (SQLite rejects the combination semantically). A `VALUES`
  tail takes no `ORDER BY` or `LIMIT`.
- `ORDER BY` with `ASC` / `DESC`, `NULLS FIRST` / `NULLS
  LAST`, and collations. `LIMIT count [OFFSET n]` and
  `LIMIT offset, count`. A bare `OFFSET` without `LIMIT` is
  rejected.
- Common table expressions: `WITH [RECURSIVE] name [(columns)]
  AS [MATERIALIZED | NOT MATERIALIZED] (query), ...` before
  queries, INSERT, UPDATE, and DELETE.

### Expressions

Precedence, tightest last (binding powers in parentheses):

| Operators | Binding power |
| --- | --- |
| `OR` | 10 |
| `AND` | 20 |
| `NOT` (prefix, operand) | 25 |
| `=`, `==`, `<>`, `!=`, `IS`, `IS NOT`, `BETWEEN`, `IN`, `LIKE` family | 30 |
| `<`, `<=`, `>`, `>=` | 40 |
| `&`, `|`, `<<`, `>>` | 50 |
| `+`, `-` | 60 |
| `*`, `/`, `%` | 70 |
| `||`, `->`, `->>` | 80 |
| unary `+`, `-`, `~` (operand) | 85 |
| `COLLATE`, `.field` | postfix |

`||` binds tighter than `+` and `-`, as in SQLite: `a || b + c`
parses as `(a || b) + c`.

Expression forms:

- Literals: numbers, strings, blobs, `TRUE`, `FALSE`, `NULL`,
  row values `(a, b)`.
- Column references (dotted name parts, including string
  parts under the `nm` rule), `table.*`.
- Function calls: qualified names, `DISTINCT` / `ALL` argument
  modes, `FILTER`, `OVER`. Aggregate `ORDER BY` inside
  aggregate calls (`group_concat(x ORDER BY y)`), including
  zero-argument aggregates with `ORDER BY`.
- `CASE` (both forms), `CAST(x AS type)`.
- `EXISTS (query)`, scalar subqueries, `x IN (list | query |
  table | table-function)`, `x IN ()`.
- `BETWEEN [NOT] ... AND ...`, `LIKE` / `GLOB` / `REGEXP` /
  `MATCH` with `ESCAPE`.
- `IS [NOT] NULL`, `IS [NOT] TRUE|FALSE|UNKNOWN`,
  `IS [NOT] DISTINCT FROM`, postfix `ISNULL` / `NOTNULL`.
- `DEFAULT` in VALUES and SET contexts.
- `raise(ABORT|FAIL|IGNORE|ROLLBACK [, message])` inside
  trigger bodies; the message is a string literal or a bare
  identifier.

### Data manipulation

- `INSERT` / `REPLACE`: optional `OR conflict-algorithm`,
  column lists, multi-row `VALUES`, query sources, `DEFAULT
  VALUES`, one or more `ON CONFLICT [target] DO NOTHING | DO
  UPDATE SET ... [WHERE ...]` clauses, `RETURNING`. `INTO` is
  optional.
- `UPDATE`: optional `OR conflict-algorithm`, `SET`
  assignments (including multi-column `(a, b) = (1, 2)`),
  `FROM`, `WHERE`, `RETURNING`, `ORDER BY` / `LIMIT`.
- `DELETE`: `WHERE`, `RETURNING`, `ORDER BY` / `LIMIT`.

### Data definition

- `CREATE [TEMP|TEMPORARY] TABLE [IF NOT EXISTS]`: column
  definitions with type names (multi-word, parameters, and
  bracket suffixes such as `TEXT[5]` kept in the type-name
  text), column constraints (`PRIMARY KEY`, `NOT NULL`,
  `NULL`, `UNIQUE`, `CHECK`, `DEFAULT` including quoted-string
  and signed and expression defaults, `REFERENCES`,
  `COLLATE`, `GENERATED ... AS (...) [STORED|VIRTUAL]` and
  the short `AS (...)` form, `AUTOINCREMENT`, `ON CONFLICT`
  clauses, standalone `[NOT] DEFERRABLE [INITIALLY
  DEFERRED|IMMEDIATE]` constraints, and bare `CONSTRAINT
  name` forms), table constraints (`PRIMARY KEY`, `UNIQUE`,
  and `CHECK` with `ON CONFLICT` clauses, `FOREIGN KEY` with
  `DEFERRABLE` / `INITIALLY` clauses), table options
  (`WITHOUT ROWID`, `STRICT`, and unknown options, which parse
  and are rejected semantically by the schema checker), `AS
  query`.
- `CREATE VIRTUAL TABLE [IF NOT EXISTS] [schema.]name USING
  module [(arguments)]`. Module arguments are an arbitrary
  balanced token sequence; each argument is stored as its raw
  source text with its span and printed as written. `CREATE
  TEMP VIRTUAL TABLE` is rejected, as in SQLite; temporary
  virtual tables use the `temp` schema qualifier.
- `CREATE [UNIQUE] INDEX [IF NOT EXISTS]`: indexed columns
  and expressions, `ASC`/`DESC`, `NULLS` ordering, collations,
  partial `WHERE`.
- `CREATE [TEMP] VIEW [(columns)] AS query`.
- `CREATE TRIGGER`: `BEFORE` / `AFTER` / `INSTEAD OF`,
  `INSERT` / `UPDATE [OF columns]` / `DELETE` events, `WHEN`,
  `BEGIN ... END` bodies. The trigger name is optional, as in
  SQLite.
- `DROP TABLE|INDEX|VIEW|TRIGGER [IF EXISTS] name`.
- `ALTER TABLE`: `ADD COLUMN`, `DROP COLUMN`, `RENAME TO`,
  `RENAME [COLUMN] a TO b`.

### Transactions and utilities

- `BEGIN [DEFERRED|IMMEDIATE|EXCLUSIVE] [TRANSACTION] [name]`,
  `COMMIT [TRANSACTION] [name]`, `END`, `ROLLBACK
  [TRANSACTION] [name] [TO [SAVEPOINT] name]`, `SAVEPOINT
  name`, `RELEASE [SAVEPOINT] name`. The transaction name is a
  string literal or a bare name, as in SQLite.
- `EXPLAIN [QUERY PLAN] statement`. `EXPLAIN ANALYZE` explains
  the `ANALYZE` statement; the PostgreSQL option form
  (`EXPLAIN ANALYZE SELECT ...`) is rejected.
- `PRAGMA [schema.]name [(value) | = value]`, parsed
  generically.
- `VACUUM [schema] [INTO expr]`, `ANALYZE [name]`, `REINDEX
  [name]`, `ATTACH [DATABASE] expr AS name [KEY expr]`,
  `DETACH [DATABASE] expr`.

## SQLite notes

- String literals serve as names in SQLite name positions
  (the SQLite `nm` rule): table and column positions,
  qualified parts (`t.'a'`, `'t'.a`), aliases, window and
  collation names, type names, and the transaction, attach,
  detach, and pragma names.
- `x 'y'` (identifier followed by a string) parses as a column
  with a string alias.
- `CAST(x AS)` with an empty type name is accepted.
- `IN ()` with an empty list is accepted.
- Type names are collected as name words with integer
  parameters; a type word sequence stops at the first keyword
  that is not a type word. `GENERATED BY DEFAULT IDENTITY`
  without `AS` reads as a type name, as in SQLite.
- Bare aliases: expression and clause keywords are never taken
  as bare aliases. `ORDER` and `GROUP` are aliases unless
  followed by `BY`; `LIMIT` and `OFFSET` are aliases only when
  followed by a comma or `FROM`.
- The reserved-word set used for bare-name positions is the
  SQLite set. A hard-reserved word in a strict name position
  is rejected even where a quoted form would be accepted.

## PostgreSQL status

PostgreSQL support is not implemented yet. The `.postgres`
dialect value exists so call sites state their dialect today;
selecting it returns `error.NotImplemented`. PostgreSQL-only
constructs (`::` casts, `ILIKE`, quantified comparisons,
`DISTINCT ON`, `GROUPING SETS`, `FETCH FIRST`, `LIMIT ALL`,
the `TABLE` command, `SELECT ... INTO`, data-modifying CTEs,
identity columns, operator classes, dollar-quoted and
`E'...'` strings, custom operators, and the rest of the
PostgreSQL grammar) are rejected in SQLite mode. The
PostgreSQL corpus under `tests/corpus/pg/` is parked future
material; no gate depends on PostgreSQL acceptance.

## Limitations

- CTE bodies are queries only.
- `SELECT ... INTO` is not supported.
- Nesting limits mirror SQLite's documented bounds; there is
  no separate query-nesting cap. Expression trees are bounded
  at height 1000, matching `SQLITE_MAX_EXPR_DEPTH`: a
  subquery, `EXISTS`, or `IN` query node carries the height
  of the tallest expression in its query, and expressions
  inside the subquery accumulate against that height, so
  deeply nested scalar subqueries reach the bound sooner
  than `FROM`-clause nesting, whose expressions accumulate
  only through the enclosing expression. Parentheses add no
  height. A compound query holds at most 500 arms
  (`SQLITE_MAX_COMPOUND_SELECT`). A `FROM` clause holds at
  most 200 terms and a join at most 64 tables. Inputs past
  these bounds are rejected with the corresponding
  diagnostic (`too_deep`, `too_many_compound_terms`,
  `too_many_from_terms`).
- Parsing, printing, schema checking, and AST comparison
  run on explicit frame stacks allocated from the parse
  arena (inline buffers cover ordinary nesting), so
  call-stack use is constant in nesting depth and the
  bounds above are the only nesting limits. A default
  SQLite build rejects some deeply nested input earlier
  with "parser stack overflow": its Lemon parser stack
  depth (`YYSTACKDEPTH`, 100 by default) is a compile-time
  build parameter rather than a documented SQL limit, and
  sqlforge follows the documented bounds instead.
- The printer emits one canonical form; original formatting
  is not preserved. Comments print only on request, at
  statement boundaries (see docs/api.md).
- The AST is immutable after parsing; there is no editing API.
- The first syntax error aborts the parse; there is no error
  recovery.
