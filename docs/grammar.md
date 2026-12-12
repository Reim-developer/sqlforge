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
| `.postgres` | Parses the implemented PostgreSQL surface specified below. Unimplemented statement forms fail with positioned diagnostics. |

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

The statement catalog is SQLite's: every statement form in
the syntax diagrams at sqlite.org/lang.html is supported.
This section records only the points where sqlforge's
behavior needs stating beyond the diagrams - loose forms
SQLite accepts, rejections, and the parse/checker split.

### Queries

- Select items accept a string literal as an alias, and
  string-first qualified names (`'t'.a`, `'t'.*`) under the
  SQLite `nm` rule.
- SQLite's loose join-word forms parse (up to three join
  words; constraints after `NATURAL` and join-less `ON` /
  `USING` parse and are dropped, as SQLite reports those
  problems semantically).
- Bare `ROLLUP`, `CUBE`, and `GROUPING` in `GROUP BY` read
  as column references, as in SQLite.
- Window frame bounds must be in frame order
  (`UNBOUNDED PRECEDING`, `expr PRECEDING`, `CURRENT ROW`,
  `expr FOLLOWING`, `UNBOUNDED FOLLOWING`); out-of-order
  bounds are rejected, as in SQLite.
- Parenthesized set-operation operands are rejected, as in
  SQLite; a parenthesized query body is admitted only
  inside expression and table parentheses. `ORDER BY` and
  `LIMIT` on a compound arm parse and are reported by the
  schema checker as `misplaced_clause` (SQLite rejects the
  combination semantically). A `VALUES` tail takes no
  `ORDER BY` or `LIMIT`.
- A bare `OFFSET` without `LIMIT` is rejected.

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

### Data manipulation and definition

- `INSERT` accepts one or more `ON CONFLICT` clauses.
  `INTO` is optional. `UPDATE` assignments include the
  multi-column form `(a, b) = (1, 2)`.
- Column type names keep multi-word text, parameters, and
  bracket suffixes such as `TEXT[5]` in the type-name text.
  Unknown table options parse and are rejected semantically
  by the schema checker, as in SQLite.
- `CREATE VIRTUAL TABLE` module arguments are an arbitrary
  balanced token sequence; each argument is stored as its
  raw source text with its span and printed as written.
  `CREATE TEMP VIRTUAL TABLE` is rejected, as in SQLite;
  temporary virtual tables use the `temp` schema qualifier.
- The trigger name in `CREATE TRIGGER` is optional, as in
  SQLite.

### Transactions and utilities

- The transaction name in `BEGIN` / `COMMIT` / `ROLLBACK`
  is a string literal or a bare name, as in SQLite.
- `EXPLAIN ANALYZE` explains the `ANALYZE` statement; the
  PostgreSQL option form (`EXPLAIN ANALYZE SELECT ...`) is
  rejected.
- `PRAGMA` is parsed generically; pragma names and values
  are not validated against SQLite's pragma list.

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

PostgreSQL support is partial. The `.postgres` dialect
parses and prints the implemented surface: queries
(including DISTINCT ON, grouping sets, ROLLUP and CUBE,
FETCH FIRST, SELECT INTO, data-modifying CTEs, and the
TABLE command), INSERT/UPDATE/DELETE with RETURNING and
ON CONFLICT, and the CREATE TABLE, CREATE INDEX, ALTER
TABLE, DROP, trigger, transaction, and EXPLAIN forms the
corpus exercises. CREATE TABLE includes declarative
partitioning (PARTITION BY RANGE, LIST, and HASH with
column or expression keys, collations, and operator
classes; PARTITION OF with IN, FROM/TO, hash, and
DEFAULT bounds and WITH OPTIONS column elements),
INHERITS, access methods (USING), storage parameters
(WITH (...)), UNLOGGED, and structured IDENTITY
sequence options; ALTER TABLE includes ATTACH and
DETACH PARTITION and the identity ADD, DROP, and SET
forms. WITH is a reserved word in PostgreSQL mode and
cannot name a column; ORDINALITY is not reserved. PostgreSQL lexical rules apply:
dollar-quoted and E-strings, dollar parameters, nested
block comments, and PostgreSQL operator precedence.

The surface is gated by a differential harness against a
real PostgreSQL 16.2 server (tools/pg_differential.py):
the hand-written corpus plus a harvested shard of the
PostgreSQL regression suite must agree with the oracle
verdict, with round-trip, on every statement. Statement
forms outside the implemented surface (for example MERGE,
CREATE FUNCTION and other CREATE forms, GRANT/REVOKE,
and SET/SHOW) fail with positioned
diagnostics; the harvested forms that are known gaps are
inventoried in tools/pg_known_gaps.txt. In SQLite mode,
constructs outside the SQLite grammar are rejected,
including constructs PostgreSQL accepts. Schema checking
for PostgreSQL is not implemented yet: `schema.postgres`
returns `error.NotImplemented`.

## Dialect differences

Verdicts are dialect-relative. The table states the
SQLite verdict sqlforge implements for constructs where
SQLite and PostgreSQL differ; `.postgres` accepts the
PostgreSQL form of each construct listed.

| Construct | SQLite mode |
| --- | --- |
| `::` cast operator | Rejected; use `CAST`. |
| `ILIKE`, `SIMILAR TO` | Rejected. |
| Quantified comparisons (`= ANY (...)`) | Rejected. |
| `DISTINCT ON`, `GROUPING SETS`, `ROLLUP`, `CUBE` | Rejected as constructs; the bare words read as column references where SQLite reads them so. |
| `FETCH FIRST`, `LIMIT ALL`, bare `OFFSET` | Rejected. |
| `SELECT ... INTO` | Rejected. |
| Data-modifying CTE bodies | Rejected; CTE bodies are queries. |
| Dollar-quoted strings, `E'...'` strings | Not recognized as strings; `$name` reads as a parameter, and `E` reads as an identifier. |
| `->` / `->>` JSON operators | Accepted, with SQLite binding power 80. |
| `||` precedence | Binds tighter than `+` / `-` (power 80). |
| String literal as identifier (`'t'.a`, `x 'y'`) | Accepted under the `nm` rule. |
| `EXPLAIN ANALYZE SELECT ...` | Rejected; `EXPLAIN ANALYZE` explains the `ANALYZE` statement. |
| Partitioning and IDENTITY DDL | Rejected; no PARTITION BY, PARTITION OF, ATTACH/DETACH PARTITION, or IDENTITY clause. |
| `WITH` as a column name | Accepted as an identifier; reserved in PostgreSQL mode. |
| Type checking at prepare | Typing is settled at execution; the checker mirrors prepare verdicts only (see [schema.md](schema.md)). |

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
  height. The compound-arm and `FROM` bounds are
  prepare-stage limits in SQLite (`SQLITE_MAX_COMPOUND_SELECT`
  and the `FROM` term bounds are checked while preparing,
  not by the grammar), so sqlforge enforces them in schema
  checking, not in parsing: parsing a 501-arm compound
  succeeds, and checking it reports
  `too_many_compound_terms`. A compound query holds at
  most 500 arms under SQLite counting. A `FROM` clause
  holds at most 200 terms and a join at most 64 tables,
  reported as `too_many_from_terms`. Only the expression
  height bound is a parse-stage rejection (`too_deep`).
- Call-stack use in parsing, printing, schema checking,
  and AST comparison is constant in nesting depth; the
  bounds above are the only nesting limits. A default
  SQLite build rejects some deeply nested input earlier
  with "parser stack overflow": its parser stack depth is
  a compile-time build parameter rather than a documented
  SQL limit, and sqlforge follows the documented bounds
  instead.
- The printer emits one canonical form; original formatting
  is not preserved. Comments print only on request, at
  statement boundaries (see docs/api.md).
- The AST is immutable after parsing; there is no editing API.
- The first syntax error aborts the parse; there is no error
  recovery.
