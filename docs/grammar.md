# Supported grammar

sqlforge parses the core SQL of SQLite and PostgreSQL, plus
standard SQL where the two agree. This document specifies the
supported syntax, the points where the dialects disagree, and
the known limitations. Every disagreement on accept/reject
verdicts is recorded below and classified in the differential
test corpus.

## SQLite completeness

SQLite support is complete under the following definition:
every statement form in the SQLite language documentation
(the syntax diagrams at sqlite.org/lang.html) parses and
round-trips through the canonical printer, and the
differential test surfaces report no unclassified
divergence from SQLite. The evidence surfaces are:

- The accept/reject corpus differential against SQLite
  (`tools/differential.py`): the curated corpora plus the
  SQLLogicTest statement corpus, 70,642 cases in the
  committed run, and 5,719,975 cases in the full
  SQLLogicTest run.
- The grammar-based generator differential
  (`tools/gen_differential.py`): 1,000,000 generated
  statements.
- Seeded mutation fuzzing (`zig build fuzz-scale`):
  1,000,000 mutations, each required to round-trip or
  fail with a positioned diagnostic.
- The schema differential (`tools/schema_differential.py`):
  251 schema cases comparing checker verdicts and result
  columns against SQLite prepare verdicts.

Divergences that remain are PostgreSQL constructs the
unified grammar accepts and SQLite rejects; each is
classified in `tools/divergences.txt` (parser verdicts) or
`tools/schema_divergences.txt` (schema verdicts) with its
reason, and the PostgreSQL forms are covered by the
PostgreSQL corpus (`tests/corpus/pg/`). PostgreSQL support
covers the core grammar listed below; verification against
a live PostgreSQL oracle is in progress.

## Lexical structure

- Keywords are case-insensitive. Identifier characters are
  letters, digits, `_`, `$`, and bytes `>= 0x80`.
- Identifiers: bare, `"double-quoted"` (with `""` escaping),
  `` `backtick` `` (with doubled-backtick escaping), and
  `[bracket]` (SQLite form; no escaping).
- String literals: `'...'` with `''` escaping; PostgreSQL
  `E'...'` with backslash escapes (`\n`, `\t`, `\xHH`, `\uXXXX`,
  `\UXXXXXXXX`, octal, and the standard single-character
  escapes); dollar-quoted `$$...$$` and `$tag$...$tag$`.
- Blob literals `X'...'` (even hex digit count) and bit strings
  `B'...'` (binary digits only).
- Numbers: integers, decimals, exponents, `0x` hexadecimal,
  `0b` binary, `0o` octal, and `_` digit separators.
- Comments: `--` to end of line; `/* ... */` block comments,
  nested (PostgreSQL behavior; SQLite does not nest - see
  dialect notes).
- Parameters: `?`, `?NNN`, `$1`, `:name`, `@name`, `$name`.
- Operators include the PostgreSQL set: `::`, `->`, `->>`,
  `#>`, `#>>`, `@>`, `<@`, `?`, `?|`, `?&`, `~`, `~*`, `!~`,
  `!~*`, `^@`, `@@`, `||`, `<<`, `>>`, `^`, and arbitrary
  operator-character runs as custom operators (subject to the
  PostgreSQL rule that a multi-character operator ending in
  `+` or `-` must contain one of `~!@#%^&|`?`` `).

## Statements

### Queries

- `SELECT` with `ALL` / `DISTINCT` / `DISTINCT ON (...)`.
- Select items: expressions with optional `AS` or bare alias,
  `*`, `table.*`, `(name).*`.
- `FROM` with comma lists and joins: `INNER`, `LEFT [OUTER]`,
  `RIGHT [OUTER]`, `FULL [OUTER]`, `CROSS`, `NATURAL` variants;
  `ON expr`, `USING (names)`, or no condition. Table aliases
  with optional column-name lists. Subqueries, VALUES lists,
  and table functions in FROM.
- `WHERE`, `GROUP BY` (including `ROLLUP`, `CUBE`, and
  `GROUPING SETS`), `HAVING`.
- Named windows (`WINDOW name AS (...)`) and window functions:
  `OVER (PARTITION BY ... ORDER BY ... frame)` with `ROWS`,
  `RANGE`, and `GROUPS` frames, `EXCLUDE` clauses, and
  `FILTER (WHERE ...)` on aggregates. `WITHIN GROUP` ordered-set
  aggregates. Frame bounds must be in frame order
  (`UNBOUNDED PRECEDING`, `expr PRECEDING`, `CURRENT ROW`,
  `expr FOLLOWING`, `UNBOUNDED FOLLOWING`); out-of-order
  bounds are rejected, as in SQLite.
- Set operations `UNION`, `INTERSECT`, `EXCEPT` with `ALL` /
  `DISTINCT`, parenthesized operands, and trailing
  `ORDER BY` / `LIMIT`.
- `ORDER BY` with `ASC` / `DESC`, `NULLS FIRST` / `NULLS LAST`,
  and collations. `LIMIT count [OFFSET n]`, `LIMIT offset, count`,
  `OFFSET n`, and `FETCH FIRST|NEXT [n] ROW|ROWS ONLY`.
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
| `=`, `<>`, `!=`, `IS`, `IS NOT`, `BETWEEN`, `IN`, `LIKE` family | 30 |
| `<`, `<=`, `>`, `>=` | 40 |
| PostgreSQL operators (`@>`, `<@`, `#>`, `#>>`, `?`, `?|`, `?&`, `~` family, `^@`, `@@`, custom) | 45 |
| `&`, `|`, `<<`, `>>` | 50 |
| `+`, `-` | 60 |
| `*`, `/`, `%` | 70 |
| `^` (right-associative) | 75 |
| `||`, `->`, `->>` | 80 |
| unary `+`, `-`, `~` (operand) | 85 |
| `::` cast, `[subscript]`, `.field`, `COLLATE` | postfix |

Expression forms:

- Literals: numbers, strings, blobs, `TRUE`, `FALSE`, `NULL`,
  typed literals (`DATE '2026-01-01'`, `INTERVAL '1 day'`),
  `ARRAY[...]`, row values `(a, b)`.
- Column references (dotted name parts), `table.*`.
- Function calls: qualified names, `DISTINCT` / `ALL` argument
  modes, named notation (`name => value`), `FILTER`,
  `WITHIN GROUP`, `OVER`. Special forms: `EXTRACT(field FROM x)`,
  `SUBSTRING(x FROM a FOR b)`, `TRIM([BOTH|LEADING|TRAILING]
  [chars] FROM x)`, `POSITION(a IN b)`, `OVERLAY(x PLACING y
  FROM a FOR b)`.
- `CASE` (both forms), `CAST(x AS type)`, `x::type`.
- `EXISTS (query)`, scalar subqueries, `x IN (list | query)`,
  `x IN ()`, quantified comparisons `x op ANY|SOME|ALL (query)`.
- `BETWEEN [NOT] ... AND ...`, `LIKE` / `ILIKE` / `GLOB` /
  `REGEXP` / `MATCH` with `ESCAPE`.
- `IS [NOT] NULL`, `IS [NOT] TRUE|FALSE|UNKNOWN`,
  `IS [NOT] DISTINCT FROM`.
- Subscripts `x[i]`, slices `x[lo:hi]`, field access `x.field`,
  `(x).field`.
- `DEFAULT` in VALUES and SET contexts.

### Data manipulation

- `INSERT` / `REPLACE`: column lists, multi-row `VALUES`,
  query sources, `DEFAULT VALUES`, `ON CONFLICT [target]
  DO NOTHING | DO UPDATE SET ... [WHERE ...]`, `RETURNING`.
  `INTO` is optional.
- `UPDATE`: `SET` assignments (including multi-column
  `(a, b) = (1, 2)`), `FROM`, `WHERE`, `RETURNING`,
  `ORDER BY` / `LIMIT`.
- `DELETE`: `USING`, `WHERE`, `RETURNING`, `ORDER BY` / `LIMIT`.

### Data definition

- `CREATE [TEMP|TEMPORARY] TABLE [IF NOT EXISTS]`: column
  definitions with type names (multi-word, parameters, array
  dimensions), column constraints (`PRIMARY KEY`, `NOT NULL`,
  `NULL`, `UNIQUE`, `CHECK`, `DEFAULT`, `REFERENCES`,
  `COLLATE`, `GENERATED ... AS (...) [STORED|VIRTUAL]`,
  `GENERATED {ALWAYS|BY DEFAULT} AS IDENTITY [(options)]`,
  `AUTOINCREMENT`, `ON CONFLICT` clauses, and standalone
  `[NOT] DEFERRABLE [INITIALLY DEFERRED|IMMEDIATE]`
  constraints), table constraints (`PRIMARY KEY`, `UNIQUE`,
  and `CHECK` with `ON CONFLICT` clauses, `FOREIGN KEY` with
  `DEFERRABLE` / `INITIALLY` clauses), `WITHOUT ROWID`,
  `STRICT`, `AS query` (with optional column list), `ON COMMIT`
  (PostgreSQL temporary tables).
- `CREATE VIRTUAL TABLE [IF NOT EXISTS] [schema.]name USING
  module [(arguments)]` (SQLite). Module arguments are an
  arbitrary balanced token sequence; each argument is stored
  as its raw source text with its span and printed as
  written. `CREATE TEMP VIRTUAL TABLE` is rejected, as in
  SQLite; temporary virtual tables use the `temp` schema
  qualifier.
- `CREATE [UNIQUE] INDEX [IF NOT EXISTS]`: indexed columns and
  expressions, operator classes, `ASC`/`DESC`, `NULLS` ordering,
  `INCLUDE (...)`, partial `WHERE`, `USING method`, `WITH (...)`
  options, `TABLESPACE`.
- `CREATE [OR REPLACE] [TEMP] VIEW [(columns)] AS query` with
  `WITH [CASCADED|LOCAL] CHECK OPTION`.
- `CREATE TRIGGER`: `BEFORE` / `AFTER` / `INSTEAD OF`,
  `INSERT` / `UPDATE [OF columns]` / `DELETE` events,
  `FOR EACH ROW|STATEMENT`, `WHEN`, `BEGIN ... END` bodies,
  `EXECUTE FUNCTION|PROCEDURE`.
- `DROP TABLE|INDEX|VIEW|TRIGGER [IF EXISTS] names [CASCADE|RESTRICT]`,
  `DROP TRIGGER ... ON table`.
- `ALTER TABLE`: `ADD COLUMN`, `DROP COLUMN`, `RENAME TO`,
  `RENAME [COLUMN] a TO b`, `ALTER COLUMN ... SET|DROP NOT NULL`,
  `ALTER COLUMN ... SET|DROP DEFAULT`, `ALTER COLUMN ... TYPE`,
  `ADD CONSTRAINT`, `DROP CONSTRAINT`, `OWNER TO`, and
  comma-separated action lists.

### Transactions and utilities

- `BEGIN [DEFERRED|IMMEDIATE|EXCLUSIVE] [TRANSACTION|WORK]`
  with PostgreSQL modes (`ISOLATION LEVEL ...`, `READ ONLY`,
  `READ WRITE`, `DEFERRABLE`, `NOT DEFERRABLE`).
- `COMMIT` / `END`, `ROLLBACK [TO [SAVEPOINT] name]`,
  `SAVEPOINT name`, `RELEASE [SAVEPOINT] name`.
- `EXPLAIN [QUERY PLAN] [(options)] statement`. `ANALYZE`
  after `EXPLAIN` is the PostgreSQL option only when a
  statement follows it; otherwise the inner statement is the
  SQLite `ANALYZE` statement.
- `PRAGMA [schema.]name [(value) | = value]` (SQLite, parsed
  generically).
- `VACUUM [schema] [INTO expr]`, `ANALYZE [name]`,
  `REINDEX [name]`, `ATTACH [DATABASE] expr AS name [KEY expr]`,
  `DETACH [DATABASE] name`.

## Dialect notes

- `||` binding: SQLite binds `||` tighter than `+`/`-`;
  PostgreSQL binds it looser. sqlforge follows SQLite:
  `a || b + c` parses as `a || (b + c)`.
- Nested block comments follow PostgreSQL; SQLite ends a block
  comment at the first `*/`. `/* /* */ SELECT 1` is a comment
  then a statement in SQLite, an unterminated comment in
  sqlforge.
- `$name` is a SQLite named parameter; `$tag$...$tag$` is a
  PostgreSQL dollar-quoted string. SQLite reads `$tag$` as a
  parameter followed by `$...`; sqlforge reads the
  dollar-quoted string.
- PostgreSQL-only constructs that SQLite rejects are
  accepted by sqlforge under the unified grammar and
  classified in the differential corpus. The classes are:
  `CREATE TABLE t (cols) AS SELECT` and `AS TABLE` forms;
  table aliases with column-name lists; parenthesized
  set-operation operands and `VALUES` operands with trailing
  `ORDER BY` / `LIMIT`; `DISTINCT ON`, `GROUPING SETS`,
  `ROLLUP`, `CUBE`, and `GROUP BY ()`; `FETCH FIRST` and
  `LIMIT ALL`; `TABLE name` as a query; `::` casts, `ILIKE`,
  `ANY` / `ALL` quantified comparisons, `EXTRACT` and
  `SUBSTRING ... FROM` forms, `WITHIN GROUP`; schema-qualified
  stars and function names; `ON CONFLICT ON CONSTRAINT`;
  `DEFAULT` in `SET` assignments and `VALUES` rows; `BEGIN
  WORK` and transaction modes; multi-name `DROP` with
  `CASCADE` / `RESTRICT`; `EXPLAIN (options)`; unnamed
  `CREATE INDEX`; index `INCLUDE`, `USING`, `NULLS` ordering,
  and operator classes; identity columns; `DELETE ... USING`;
  `INSERT` without `INTO`; binary and underscore-separated
  number literals; the `^` operator.
- String literals serve as names in SQLite name positions
  (the SQLite `nm` rule): table and column positions,
  qualified parts after a dot (`t.'a'`), aliases, window and
  collation names, type names, and the transaction, attach,
  detach, and pragma names. PostgreSQL-only name positions
  (alias column-name lists, index `INCLUDE` lists) remain
  strict.
- `x 'y'` (identifier followed by a string) parses as a
  PostgreSQL typed literal. SQLite reads a column with a
  string alias. Accept/reject verdicts agree; AST shapes
  differ.
- `CAST(x AS)` with an empty type name is accepted (SQLite).
- `IN ()` with an empty list is accepted (SQLite).
- `@name` lexes as a parameter (SQLite). `@ x` with intervening
  space is the PostgreSQL absolute-value prefix operator.
- `?NNN` requires the digits adjacent to `?`; `?` between
  expressions is the PostgreSQL key-exists operator.
- Bare aliases: expression and clause keywords are never taken
  as bare aliases. `ORDER` and `GROUP` are aliases unless
  followed by `BY`; `LIMIT` and `OFFSET` are aliases only when
  followed by a comma or `FROM`.

## Limitations

- CTE bodies are queries only; data-modifying CTEs
  (`WITH t AS (INSERT ...)`) are rejected.
- `SELECT ... INTO` is not supported.
- PostgreSQL `PARTITION BY` table options in `CREATE TABLE`
  are not supported.
- `CREATE TABLE` inheritance (`INHERITS`), `CREATE DOMAIN`,
  `CREATE TYPE`, and other PostgreSQL DDL beyond the list above
  are not supported.
- `GENERATED ... AS IDENTITY` sequence options are stored as
  raw text, not structured nodes.
- Type names are collected as name words with integer
  parameters; a type word sequence stops at the first keyword
  that is not a type word (`WITH` / `WITHOUT` continue a type
  name, as in `TIMESTAMP WITH TIME ZONE`).
- Expression nesting deeper than 256 levels is rejected
  with a `too_deep` diagnostic. Query nesting has a
  separate budget of 64 units (two units per subquery
  level, 32 levels), sized for small thread stacks.
