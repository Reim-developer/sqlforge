# Supported grammar

sqlforge parses SQL into a typed abstract syntax tree: the
complete SQLite grammar, the complete PostgreSQL 19.0
grammar, and the partial MySQL surface specified
below. This document specifies the supported syntax, the dialect selection contract, and the
known limitations.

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
| `.postgres` | Parses the complete PostgreSQL 19.0 grammar specified below. |
| `.mysql` | Parses the partial MySQL surface specified below. Unimplemented statement forms fail with positioned diagnostics. |

The schema layer mirrors this: `schema.postgres` derives
and checks under PostgreSQL prepare-stage semantics, and
`schema.mysql` derives and checks under the partial MySQL
semantics specified below (see [schema.md](schema.md)).
T-SQL joins the enum when its grammar lands.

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

## MySQL status

MySQL support is partial. The `.mysql` dialect targets
MySQL 9.7.4.1 LTS under the default `sql_mode`
(`ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,
NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,
NO_ENGINE_SUBSTITUTION`); other `sql_mode` values, such
as `ANSI_QUOTES`, are not modeled. The implemented
surface is the core DML and DDL group plus the
utility and administrative group:

- Lexical forms: backtick identifiers, `#` comments,
  `--` comments requiring following whitespace,
  conditional comments, MySQL string escapes and
  adjacent string concatenation, double-quoted strings,
  hex and bit literals, and charset introducers.
- Queries: `HIGH_PRIORITY`, `STRAIGHT_JOIN`,
  `SQL_BIG_RESULT`, `SQL_SMALL_RESULT`,
  `SQL_BUFFER_RESULT`, `SQL_CALC_FOUND_ROWS`, and
  `SQL_NO_CACHE` modifiers, `DISTINCTROW`,
  `LIMIT offset, count` with integer-literal bounds,
  `GROUP BY ... WITH ROLLUP`, `SELECT ... INTO`
  variables, `OUTFILE`, and `DUMPFILE`, locking clauses
  after `LIMIT`, index hints, partition selection, and
  `FROM DUAL`, and `JSON_TABLE` with nested
  `COLUMNS` and `FOR ORDINALITY`.
- DML: `INSERT` and `REPLACE` with priority and
  `IGNORE` modifiers, the `SET` source form, row alias
  with `ON DUPLICATE KEY UPDATE`, multi-table `UPDATE`
  and `DELETE`, and `ORDER BY` / `LIMIT` on single-table
  `UPDATE` and `DELETE`.
- DDL: `CREATE TABLE` with MySQL column attributes
  (`AUTO_INCREMENT`, `ENUM` and `SET` members,
  `UNSIGNED`, `ZEROFILL`, charset and collation,
  generated columns, inline index definitions), table
  options such as `ENGINE` and `DEFAULT CHARSET`,
  partition options, `CREATE TABLE ... LIKE`, and
  `CREATE INDEX` with `ALGORITHM` and `LOCK` options.
- Utility and administrative forms: `SHOW` (tables,
  columns, index, create, databases, variables,
  status, warnings, processlist, grants, character
  set, collation, engines, plugins, privileges,
  profile, procedure and function status, events,
  triggers, binary logs, replica status, log
  events, engine status), `DESCRIBE`, `SET`
  (system and user variables with scope, `NAMES`,
  `CHARACTER SET`, `PASSWORD`, transaction modes,
  roles), `START TRANSACTION`, `LOCK TABLES`,
  `UNLOCK`, `TRUNCATE`, `CALL`, `PREPARE`,
  `EXECUTE`, `DEALLOCATE PREPARE`, `USE`,
  `CREATE` / `ALTER` / `DROP DATABASE`, `FLUSH`,
  `RESET`, `KILL`, `DO`, `HELP`, `CHECKSUM TABLE`,
  `CHECK` / `ANALYZE` / `OPTIMIZE` / `REPAIR TABLE`,
  `HANDLER`, `XA`, `RENAME TABLE`, `BINLOG`,
  `CHANGE REPLICATION`, `START` / `STOP REPLICA`,
  `INSTALL` / `UNINSTALL`, `CLONE`, `SHUTDOWN`,
  `RESTART`, `CACHE INDEX`, `LOAD INDEX INTO
  CACHE`, and `EXPLAIN FORMAT` / `EXPLAIN ANALYZE`
  / `EXPLAIN FOR CONNECTION`. Account forms:
  `GRANT` and `REVOKE` for privileges and roles,
  `CREATE` / `ALTER` / `DROP` / `RENAME USER`, and
  `CREATE` / `DROP ROLE`, with authentication,
  TLS, resource-limit, password-policy, lock, and
  default-role options. Multi-action `ALTER
  TABLE` with column, index, constraint, rename,
  charset-conversion, table-option, and partition
  actions, and `CREATE` / `ALTER VIEW` with
  `ALGORITHM`, `DEFINER`, `SQL SECURITY`, and
  `WITH CHECK OPTION`. Stored programs:
  `CREATE` / `ALTER` / `DROP PROCEDURE`,
  `FUNCTION`, `TRIGGER`, and `EVENT` with
  compound bodies (`DECLARE`, handlers, cursors,
  `IF`, `CASE`, loops, `SIGNAL`, `GET
  DIAGNOSTICS`). Forms MySQL 9.7
  removed (the `MASTER` and `SLAVE` spellings,
  `EXPLAIN EXTENDED`, `FLUSH HOSTS`) reject, as on
  the oracle.
- Expressions: `DIV`, `MOD`, `XOR`, `<=>`, `:=` user
  variables, `@@` system variables, `INTERVAL` in date
  arithmetic and `DATE_ADD` / `DATE_SUB`, `REGEXP`,
  `RLIKE`, `SOUNDS LIKE`, `GROUP_CONCAT ... SEPARATOR`,
  and the generated 9.7 function catalog for schema
  checking.

The gated differential corpus
(tools/mysql_differential.py) agrees with a MySQL
9.7.4.1 oracle on every gated statement, with
round-trip. The known-gap inventory
(tools/mysql_known_gaps.txt) is generated from the
mysql-test harvest (tools/extract_mysql_test.py)
and lists every harvested statement whose verdict
still differs from the oracle: the remaining
harvest tail is not implemented yet
and fail with positioned diagnostics. MySQL
support stays partial until that inventory is
empty. Schema checking under
`schema.mysql` is likewise partial: coercive typing,
`ONLY_FULL_GROUP_BY`, derived-table aliases, and
catalog function resolution, character set and
collation name validation against the server
catalog, and `JSON_TABLE` column derivation are
modeled; the remaining harvest tail is not.

## PostgreSQL status

PostgreSQL support is complete. The `.postgres`
dialect fully supports PostgreSQL 19.0 at the parse
and prepare-stage verdict boundary: every PostgreSQL
19.0 statement form parses and round-trips through
the canonical printer, and schema derivation and
checking under `schema.postgres` mirror PostgreSQL
prepare-stage verdicts. Syntax failures report
positioned `ParseError` diagnostics; no PostgreSQL
form returns `error.NotImplemented`. The forms
specified below state the supported grammar in
detail. Runtime behavior and installation state are
out of scope by design: execution results,
constraint satisfaction by stored rows, stored data,
server files and directories, extension
availability, and object kinds whose existence only
a live installation decides are matters the server
settles at execution or from its installation, and
the schema checker reports them as unchecked
constructs rather than verdicts (see
[schema.md](schema.md)). In SQLite mode, constructs
outside the SQLite grammar are rejected, including
constructs PostgreSQL accepts.

Supported forms:

- Queries: `DISTINCT ON`, `GROUP BY DISTINCT` and
  `GROUP BY ALL` (including with `GROUPING SETS`,
  `ROLLUP`, and `CUBE`); `FETCH FIRST` / `FETCH NEXT`
  with `WITH TIES`, `LIMIT ALL`, and bare `OFFSET`;
  `SELECT ... INTO` (including `GLOBAL` / `LOCAL`
  temporary table targets); `JOIN ... USING (...)
  AS alias`; `ROWS FROM (...)` with `WITH ORDINALITY`
  and column aliases; `ONLY (t)` table references; data-modifying CTE
  bodies (`INSERT`, `UPDATE`, and `DELETE` with
  `RETURNING`) and `MATERIALIZED` / `NOT MATERIALIZED`
  CTEs; the `TABLE` command; set operations with
  `DISTINCT` / `ALL` and parenthesized operands;
  `LATERAL` and `WITH ORDINALITY` table expressions;
  `ONLY` table references and the inheritance star
  (`FROM t *`); locking clauses (`FOR UPDATE`,
  `FOR NO KEY UPDATE`, `FOR SHARE`, and
  `FOR KEY SHARE`, with `OF` relation lists,
  `NOWAIT`, `SKIP LOCKED`, multiple clauses, and
  placement before or after the `LIMIT` clause);
  recursive `SEARCH BREADTH|DEPTH FIRST BY ... SET`
  and `CYCLE ... SET ... [TO ... DEFAULT ...]
  USING` clauses; `TABLESAMPLE` with method
  arguments and `REPEATABLE` seed; `ORDER BY ...
  USING operator` in query, aggregate, and window
  ordering.
- Expressions: the `::` cast operator and typed literals
  (`DATE '...'`, `INTERVAL '...'`); `ILIKE` and
  `SIMILAR TO`; quantified comparisons (`= ANY`, `<> ALL`,
  `= SOME`); array constructors and subscripts, including
  slices; operator runs outside the SQLite operator set
  (`@>`, `<@`, `#>`, `#>>`, `?`, `?|`, `?&`, `~`, `~*`,
  `!~`, `!~*`, `^@`, `^`, prefix `@`, `|/`, `||/`);
  `EXTRACT`, `SUBSTRING`, `TRIM`, `POSITION`, and
  `OVERLAY` special forms; named function arguments
  (`name := value`, `name => value`); row comparisons;
  the SQL/JSON special forms `JSON` (with `FORMAT JSON`,
  `ENCODING`, and `WITH` / `WITHOUT UNIQUE KEYS`),
  `JSON_SERIALIZE` (with input `FORMAT JSON` and a
  `RETURNING` type clause), `JSON_SCALAR`, `JSON_OBJECT`,
  `JSON_ARRAY` (including a query element with
  `FORMAT JSON`), `JSON_OBJECTAGG`, and `JSON_ARRAYAGG`
  (pair and element clauses with `FORMAT JSON`,
  null treatment, uniqueness, and `RETURNING`), the
  `IS JSON` predicate, and `JSON_TABLE` in table
  position; `JSON_EXISTS`, `JSON_VALUE`, and
  `JSON_QUERY` with `PASSING`, `RETURNING`, wrapper
  and quotes options, and `ON EMPTY` / `ON ERROR`
  behaviors are the PostgreSQL 17 forms;
  `FILTER` and `WITHIN GROUP` aggregates; window frames
  with `GROUPS` and frame exclusions; `AT TIME ZONE`
  and `AT LOCAL` at PostgreSQL precedence, including
  chained forms; the `OVERLAPS`
  row-constructor predicate; whole-row values
  (`t.*` as an expression, expanding in the select
  list) and parenthesized row expansion
  (`(ROW(1, 2)).*`, `(f(1)).*`); `OPERATOR(schema.op)`
  in infix and prefix position and in
  `ORDER BY ... USING OPERATOR(...)`; prefix `@`
  absolute value; `BETWEEN SYMMETRIC` and
  `NOT BETWEEN SYMMETRIC`; `VARIADIC` call arguments;
  bare `USER` and `CURRENT_SCHEMA`;
  `SUBSTRING(x SIMILAR pattern ESCAPE e)`;
  the XML special forms `XMLELEMENT` (with
  `XMLATTRIBUTES`), `XMLFOREST`, `XMLCONCAT`,
  `XMLPI`, `XMLROOT`, `XMLPARSE`, `XMLSERIALIZE`,
  and `XMLAGG`, `XMLEXISTS` with `PASSING`, and
  `XMLTABLE` with `XMLNAMESPACES`, `PASSING`, and
  `FOR ORDINALITY`, `PATH`, `DEFAULT`, and
  `NOT NULL` columns. JSON behavior clauses spell
  the behavior first (`DEFAULT 0 ON EMPTY`,
  `ERROR ON ERROR`), in `JSON_TABLE` columns and
  the `JSON_EXISTS` / `JSON_VALUE` / `JSON_QUERY`
  forms.
- Data manipulation: `INSERT` (including subscript
  and field targets in the column list), `UPDATE`, and
  `DELETE`
  with `RETURNING` (including the `old` / `new` row
  images and the `RETURNING WITH (OLD AS ..., NEW AS
  ...)` alias clause), `ON CONFLICT` with column, expression, and
  named-constraint targets, `UPDATE ... FROM`,
  `DELETE ... USING`, `WHERE CURRENT OF cursor` in
  `UPDATE` and `DELETE`, multi-column `SET` with field
  and subscript assignment targets (a qualified target
  such as `SET t.b` reads as a column name with a field
  path), `DEFAULT`
  assignments and values, and `OVERRIDING SYSTEM VALUE`
  / `OVERRIDING USER VALUE`; `MERGE` with `WHEN MATCHED`
  and `WHEN NOT MATCHED` actions, `AND` conditions, and
  `DO NOTHING`, `UPDATE`, `DELETE`, and `INSERT` actions
  (the `BY SOURCE` and `BY TARGET` qualifiers and
  `MERGE ... RETURNING` with `MERGE_ACTION()` are the
  PostgreSQL 17 forms), including `MERGE` as a
  data-modifying `WITH` body;
  `TRUNCATE` with `ONLY`, the inheritance star,
  `RESTART` / `CONTINUE IDENTITY`, and `CASCADE` /
  `RESTRICT`.
- Data definition: `CREATE TABLE` (including temporary
  and unlogged tables, `ON COMMIT`, `CREATE TABLE AS` a
  query, `TABLE` command, or `EXECUTE` prepared
  statement, with a column name list and `WITH DATA` /
  `WITH NO DATA`, typed tables (`OF type` with `WITH
  OPTIONS` column elements), generated columns, and
  `LIKE` source elements with `INCLUDING` / `EXCLUDING`
  options),
  declarative partitioning (`PARTITION BY RANGE`, `LIST`,
  and `HASH` with column or expression keys, collations,
  and operator classes; `PARTITION OF` with `IN`,
  `FROM`/`TO`, hash, and `DEFAULT` bounds and
  `WITH OPTIONS` column elements), `INHERITS`, access
  methods (`USING`), storage parameters (`WITH (...)`),
  tablespaces, and structured `IDENTITY` sequence
  options; `CREATE INDEX` (index methods, `INCLUDE`,
  expression and operator-class elements with operator
  class parameters, collations, `NULLS FIRST`,
  `NULLS [NOT] DISTINCT`, `CONCURRENTLY`, `ON ONLY`,
  storage parameters, tablespaces, partial-index
  predicates, unnamed indexes) and `DROP INDEX
  CONCURRENTLY`; `EXCLUDE` constraints and the index
  options of `UNIQUE` and `PRIMARY KEY` constraints,
  in table and column form (`INCLUDE` in table form,
  storage parameters, `USING INDEX TABLESPACE`,
  `USING INDEX` in `ALTER TABLE`), with
  `DEFERRABLE`, `NOT VALID`, and `NO INHERIT`
  constraint attributes, column `CHECK ... NO
  INHERIT`, and foreign key `ON DELETE SET NULL` /
  `SET DEFAULT` column lists;
  `CREATE VIEW`, `CREATE OR REPLACE VIEW`, and
  `CREATE RECURSIVE VIEW` (the column name list is
  required), with `WITH (security_barrier,
  security_invoker, check_option)` storage options
  before `AS` and `WITH [LOCAL | CASCADED] CHECK
  OPTION`;
  `CREATE TRIGGER` and `CREATE OR REPLACE TRIGGER` with
  `INSERT`, `UPDATE`, `DELETE`, and `TRUNCATE` events
  in `OR` lists, `REFERENCING` transition tables, and
  `EXECUTE FUNCTION` / `EXECUTE PROCEDURE`;
  `CREATE FUNCTION` and `CREATE PROCEDURE`, including
  `OR REPLACE`, argument modes and defaults, `RETURNS`
  type, `SETOF`, `TABLE`, and `trigger` forms, language,
  volatility, strictness, security and `EXTERNAL
  SECURITY`, leakproof, parallel,
  window, `COST` / `ROWS`, `SUPPORT`, `TRANSFORM`, and
  `SET` clauses, opaque string, `BEGIN ATOMIC`, and
  `RETURN` bodies, and `%TYPE` anchored argument and
  return types (`t.a%TYPE`); `CREATE AGGREGATE` with
  the moving-aggregate options (`MSFUNC`, `MINVFUNC`,
  `MSTYPE`, `MSSPACE`, `MFINALFUNC`,
  `MFINALFUNC_EXTRA`, `MFINALFUNC_MODIFY`,
  `MINITCOND`) and `FINALFUNC_EXTRA`,
  `FINALFUNC_MODIFY`, `PARALLEL`, and `HYPOTHETICAL`;
  type precision before the zone clause
  (`timestamp(3) with time zone`,
  `time(3) without time zone`); `CREATE TYPE` composite, enum, range,
  shell, and base-type forms, the last with the full
  generic option list (`INPUT`, `OUTPUT`, `RECEIVE`,
  `SEND`, `TYPMOD_IN`, `TYPMOD_OUT`, `ANALYZE`,
  `SUBSCRIPT`, `INTERNALLENGTH`, `PASSEDBYVALUE`,
  `ALIGNMENT`, `STORAGE`, `LIKE`, `CATEGORY`,
  `PREFERRED`, `DEFAULT`, `ELEMENT`, `DELIMITER`, and
  `COLLATABLE`); an unrecognized generic option is
  ignored, as PostgreSQL ignores it, and a repeated
  recognized option rejects; `CREATE DOMAIN` with
  constraints,
  default, and collate; `CREATE SCHEMA` with
  `AUTHORIZATION` (including `IF NOT EXISTS` with no
  schema name), `IF NOT EXISTS`, and embedded elements
  including privilege `GRANT`; `CREATE SEQUENCE` with
  all sequence options and `AS` type in any option
  position;
  `CREATE EXTENSION` with `SCHEMA`, `VERSION`, `FROM`,
  and `CASCADE`; `CREATE OPERATOR CLASS` and
  `CREATE OPERATOR FAMILY`;
  `CREATE PUBLICATION` for all tables (with `EXCEPT`
  table lists), all sequences, table entries with
  `ONLY`, column lists, and `WHERE` row filters, and
  `TABLES IN SCHEMA` entries including
  `CURRENT_SCHEMA`, with the publication `WITH`
  options; `ALTER PUBLICATION` add, drop, and set
  entries, set options, rename, and owner;
  `CREATE SUBSCRIPTION` with a `CONNECTION` string
  or a foreign `SERVER`, a publication list, and the
  full `WITH` option list; `ALTER SUBSCRIPTION`
  connection, server, set, add, and drop publication
  with refresh options, refresh publication and
  sequences, enable, disable, set options, `SKIP`
  with an LSN, rename, and owner;
  `CREATE FOREIGN DATA WRAPPER` with handler,
  validator, and connection function clauses (or
  their `NO` forms) and `OPTIONS`;
  `ALTER FOREIGN DATA WRAPPER` clause and option
  changes, rename, and owner; `CREATE SERVER` with
  `TYPE`, `VERSION`, `FOREIGN DATA WRAPPER`, and
  `OPTIONS`; `ALTER SERVER` version and option
  changes, rename, and owner;
  `CREATE FOREIGN TABLE` with column `OPTIONS`,
  `SERVER`, and table `OPTIONS`, in the regular,
  `LIKE`, `INHERITS`, and `PARTITION OF` forms;
  `ALTER FOREIGN TABLE` with the `ALTER TABLE`
  action set PostgreSQL admits there, including
  column and table `OPTIONS` changes;
  `CREATE ACCESS METHOD` with `TYPE INDEX` or
  `TYPE TABLE` and `HANDLER`;
  `CREATE LANGUAGE` and `CREATE OR REPLACE
  LANGUAGE` with `TRUSTED` and `PROCEDURAL`
  markers and `HANDLER`, `INLINE`, and
  `VALIDATOR` clauses; `ALTER LANGUAGE` rename
  and owner;
  `CREATE TABLESPACE` with `OWNER`, `LOCATION`,
  and `WITH` options; `ALTER TABLESPACE`
  rename, owner, `SET`, and `RESET` options;
  `CREATE COLLATION` with the option list and
  the `FROM` form; `ALTER COLLATION` rename,
  owner, `SET SCHEMA`, and `REFRESH VERSION`;
  `CREATE CONVERSION` and `CREATE DEFAULT
  CONVERSION` with `FOR`, `TO`, and `FROM`;
  `ALTER CONVERSION` rename, owner, and
  `SET SCHEMA`; schema-qualified `COLLATE`
  names;
  `CREATE DATABASE` with the `WITH` option
  list; `ALTER DATABASE` rename, owner,
  `SET TABLESPACE`, `SET` and `RESET`
  configuration parameters, `WITH` limits,
  and `REFRESH COLLATION VERSION`;
  `ALTER SYSTEM` `SET` and `RESET`;
  `CREATE EVENT TRIGGER` with the event name,
  `WHEN TAG IN`, and `EXECUTE FUNCTION` or
  `PROCEDURE`; `ALTER EVENT TRIGGER` rename,
  owner, `ENABLE`, and `DISABLE`;
  `CREATE STATISTICS` with kinds and column
  or expression items `FROM` a table;
  `ALTER STATISTICS` rename, owner,
  `SET SCHEMA`, and `SET STATISTICS`;
  `ALTER EXTENSION` `UPDATE`, `SET SCHEMA`,
  and `ADD` or `DROP` member objects;
  `ALTER OPERATOR CLASS` and `FAMILY`
  rename, owner, `SET SCHEMA`, and family
  `ADD` or `DROP` operator and function
  members; `ALTER ROUTINE` with the
  `ALTER FUNCTION` action set;
  `ALTER SCHEMA` rename and owner;
  `CREATE TEXT SEARCH CONFIGURATION` with `PARSER`
  and `COPY`, `CREATE TEXT SEARCH DICTIONARY` with
  `TEMPLATE` and template options, `CREATE TEXT
  SEARCH PARSER` with the handler clauses, and
  `CREATE TEXT SEARCH TEMPLATE` with `INIT` and
  `LEXIZE`; `ALTER TEXT SEARCH CONFIGURATION`
  rename, owner, schema, and `ADD`, `ALTER`, and
  `DROP MAPPING` including `REPLACE`, `ALTER TEXT
  SEARCH DICTIONARY` options, rename, owner, and
  schema, and `ALTER TEXT SEARCH PARSER` and
  `TEMPLATE` rename and schema; `CREATE TRANSFORM`
  and `CREATE OR REPLACE TRANSFORM` with `FROM SQL`
  and `TO SQL` function clauses; `ALTER TRIGGER`
  rename and extension dependency; `ALTER VIEW`
  rename, owner, schema, storage parameters,
  column defaults, and rename column;
  `CREATE UNLOGGED MATERIALIZED VIEW` and
  `ALTER MATERIALIZED VIEW` column storage,
  `CLUSTER ON`, `SET WITHOUT CLUSTER`, rename
  column, and the `ALL IN TABLESPACE` form;
  `ALTER LARGE OBJECT` owner; `ALTER DEFAULT
  PRIVILEGES` grant and revoke over tables,
  sequences, functions, routines, types, schemas,
  and large objects;
  `CREATE USER MAPPING` for a role, `PUBLIC`,
  `CURRENT_ROLE`, `CURRENT_USER`, `SESSION_USER`,
  or `USER` on a server, with `OPTIONS`;
  `ALTER USER MAPPING` option changes;
  table-level `NOT NULL` constraints and
  `ENFORCED` / `NOT ENFORCED` check constraints,
  with `NO INHERIT`;
  `ALTER TABLE` (add, drop, and rename column, table,
  and constraint; set and drop default, `NOT NULL`,
  data type with collation, storage, statistics, and
  attribute options; add, drop, and validate
  constraint; `ALTER CONSTRAINT` deferrability and
  `ALTER COLUMN SET EXPRESSION` on a generated column;
  the inheritance star (`ALTER TABLE t * ...`) and
  `ONLY (t)`; `ATTACH` and `DETACH PARTITION`,
  including `CONCURRENTLY` and `FINALIZE`; identity
  `ADD`, `DROP`, and `SET` forms; `OWNER TO`, `SET
  SCHEMA`, row level security, `CLUSTER ON`, storage
  parameters, `SET LOGGED` and `SET UNLOGGED`, access
  method, replica identity, trigger and rule state,
  `INHERIT`, typed-table `OF` and `NOT OF`, and the
  `ALL IN TABLESPACE` form); `ALTER INDEX` (rename,
  tablespace, storage parameters, `ATTACH PARTITION`,
  owner, extension dependency, column statistics and
  options, and the `ALL IN TABLESPACE` form);
  `ALTER SEQUENCE` (all sequence options including
  `RESTART` and `OWNED BY`, `AS` type in any option
  position, rename, owner,
  schema, logged state); `ALTER TYPE` (enum `ADD
  VALUE` and `RENAME VALUE`, composite attribute add,
  alter, drop, and rename, rename, owner, schema);
  `ALTER DOMAIN` (default, `NOT NULL`, add, drop, and
  validate constraint, rename, owner, schema);
  `ALTER FUNCTION` and `ALTER PROCEDURE` (volatility,
  strictness, security and `EXTERNAL SECURITY`,
  leakproof, parallel, `COST`,
  `ROWS`, `SUPPORT`, `SET` and `RESET` clauses,
  rename, owner, schema, extension dependency);
  `REINDEX` (index, table, schema, database, and
  system kinds, `CONCURRENTLY`, `VERBOSE`, and
  `TABLESPACE` options); `DROP TABLE`,
  `DROP INDEX`, `DROP VIEW`, `DROP TRIGGER`,
  `DROP FUNCTION`, `DROP PROCEDURE`, `DROP TYPE`,
  `DROP DOMAIN`, `DROP SCHEMA`, `DROP SEQUENCE`,
  `DROP EXTENSION`, `DROP CAST`, `DROP OPERATOR`,
  `DROP AGGREGATE`, `DROP OPERATOR CLASS`,
  `DROP OPERATOR FAMILY`, `DROP MATERIALIZED VIEW`,
  `DROP RULE`, `DROP POLICY`, `DROP ROLE`,
  `DROP USER`, `DROP GROUP`, `DROP PUBLICATION`,
  `DROP SUBSCRIPTION`, `DROP FOREIGN DATA WRAPPER`,
  `DROP SERVER`, `DROP FOREIGN TABLE`,
  `DROP ACCESS METHOD`, `DROP LANGUAGE`,
  `DROP TABLESPACE`, `DROP COLLATION`,
  `DROP CONVERSION`, `DROP DATABASE` with
  `WITH (FORCE)`, `DROP EVENT TRIGGER`,
  `DROP STATISTICS`, `DROP ROUTINE`,
  `DROP TEXT SEARCH CONFIGURATION`, `DICTIONARY`,
  `PARSER`, and `TEMPLATE`, `DROP TRANSFORM`, and
  `DROP USER MAPPING` with `IF EXISTS`,
  multiple names, and `CASCADE` where PostgreSQL
  admits it; record column definition
  lists (`FROM f() AS t(a int, b text)`) and
  parenthesized composite field access
  (`(col).field`).
- Transactions and utilities: `BEGIN` and
  `START TRANSACTION` with isolation level,
  read-only/read-write, and deferrable modes;
  `COMMIT`, `ROLLBACK`, and `ABORT` with
  `AND [NO] CHAIN`; `COMMIT PREPARED`,
  `ROLLBACK PREPARED`, and `PREPARE TRANSACTION`;
  `SAVEPOINT`, `RELEASE`, and `ROLLBACK TO`;
  `EXPLAIN` with option lists and the `EXPLAIN
  VERBOSE`, `EXPLAIN ANALYZE`, and `EXPLAIN ANALYZE
  VERBOSE` keyword forms before the statements
  PostgreSQL admits there; `CALL` with positional,
  named, and `VARIADIC` arguments; `DO` with the
  language clause before or after the body;
  `DECLARE CURSOR` with `BINARY`, `INSENSITIVE`,
  `SCROLL`, and `HOLD` options, `FETCH` and `MOVE`
  in every direction form, and `CLOSE`; `COPY` of a
  table or query `TO` or `FROM` `STDIN`, `STDOUT`, a
  file, or a `PROGRAM`, with the `WHERE` row filter,
  the full `WITH` option list, and the legacy option
  spellings; `LOCK` with `ONLY`, the inheritance
  star, every lock mode, and `NOWAIT`; `LISTEN`,
  `NOTIFY`, and `UNLISTEN`; `DISCARD`, `CHECKPOINT`,
  and `LOAD`; `CLUSTER` with `VERBOSE` forms and
  `USING` index; `REPACK` with its option list and
  `USING INDEX`; `WAIT FOR LSN` with options;
  `VACUUM` with the full option list, keyword option
  forms, and `ONLY` table lists with column lists;
  `ANALYZE` and `ANALYSE` with options and table
  lists; `SECURITY LABEL` over the object kinds
  PostgreSQL admits; `REASSIGN OWNED BY` and
  `DROP OWNED BY`; `IMPORT FOREIGN SCHEMA` with
  `LIMIT TO`, `EXCEPT`, and `OPTIONS`;
  `GRANT` and `REVOKE` for table, sequence, function,
  procedure, routine, schema, database, type, domain,
  language, parameter, tablespace, foreign data
  wrapper, foreign server, and large object privileges
  and for role membership, with `ALL PRIVILEGES`,
  column privileges, `WITH GRANT OPTION`, role
  membership `WITH ADMIN` / `INHERIT` / `SET` option
  lists in `OPTION` and `TRUE` / `FALSE` spellings,
  `REVOKE ADMIN` / `INHERIT` / `SET OPTION FOR`,
  `GRANTED BY`, and `CASCADE` /
  `RESTRICT`; `SET`, `SHOW`, and `RESET` with session,
  local, and transaction scopes, `FROM CURRENT`,
  `TO DEFAULT`, and the legacy `SET SCHEMA 'name'` and
  `SET NAMES 'encoding'` spellings; `PREPARE`,
  `EXECUTE`, and
  `DEALLOCATE`; `COMMENT ON` for the object kinds
  PostgreSQL admits, including `CONSTRAINT name ON
  DOMAIN domain`.
- Lexical forms: dollar-quoted and `E'...'` strings,
  dollar parameters (`$1`), nested block comments,
  bit strings, radix integers (`0b`, `0o`, `0x`) and
  digit separators, and PostgreSQL operator precedence.
  `WITH` is a reserved word in PostgreSQL mode and
  cannot name a column or stand as a bare alias;
  `ORDINALITY` is not reserved.
- Keyword names follow the PostgreSQL keyword
  categories. Unreserved keywords (`ADD`, `ALTER`,
  `DELETE`, `INDEX`, `SET`) stand in every name
  position. Col-name keywords (`BETWEEN`,
  `EXTRACT`, `BIGINT`, `JSON`, `JSON_TABLE`,
  `MERGE_ACTION`) name columns, tables,
  types, domains, schemas, sequences, and
  extensions, but not functions or parameters.
  Type/function-name keywords (`LEFT`, `JOIN`,
  `AUTHORIZATION`) name functions and parameters
  and types in `DROP TYPE` signatures, but not
  columns, tables, schemas, or sequences.
  Reserved keywords (`SELECT`, `CAST`, `USER`,
  `WITH`) name nothing bare except as a column
  label after a dot (`public.select`) or after
  `AS`. `IF` is unreserved: `CREATE SCHEMA if`
  and `DROP FUNCTION if(int)` name the object
  `if`; the `IF EXISTS` and `IF NOT EXISTS`
  clauses are taken only when the full clause
  follows.

## Dialect differences

Verdicts are dialect-relative. The table states the
verdict each dialect implements for constructs where
SQLite and PostgreSQL differ. A construct listed as
accepted parses and round-trips in that mode; semantic
restrictions the engine decides after parsing are the
schema checker's verdicts (see [schema.md](schema.md)).

| Construct | SQLite mode | PostgreSQL mode |
| --- | --- | --- |
| `::` cast operator | Rejected; use `CAST`. | Accepted. |
| `ILIKE`, `SIMILAR TO` | Rejected. | Accepted. |
| Quantified comparisons (`= ANY (...)`) | Rejected. | Accepted. |
| `DISTINCT ON`, `GROUPING SETS` | Rejected. | Accepted. |
| `ROLLUP`, `CUBE` in `GROUP BY` | The bare words read as column references; no grouping-set construct. | Accepted as grouping constructs. |
| `FETCH FIRST`, `LIMIT ALL`, bare `OFFSET` | Rejected. | Accepted. |
| `LIMIT offset, count`, empty `IN ()` list | Accepted. | Rejected. |
| `SELECT ... INTO` | Rejected. | Accepted. |
| Data-modifying CTE bodies | Rejected; CTE bodies are queries. | Accepted. |
| Dollar-quoted strings, `E'...'` strings | Not recognized as strings; `$name` reads as a parameter, and `E` reads as an identifier. | Accepted as string literals. |
| Nested block comments | Rejected; a block comment ends at the first `*/`. | Accepted. |
| Parameters | `?`, `?NNN`, `:name`, `@name`, `$name`, and `$NNN`. | `$NNN` only; `?` and named parameters reject. |
| Quoted identifiers | `"..."`, `` `...` ``, and `[...]` forms. | `"..."` only; backtick and bracket forms reject. |
| String literal as identifier (`'t'.a`, `x 'y'`) | Accepted under the `nm` rule. | Rejected. |
| `->` / `->>` JSON operators | Accepted, with SQLite binding power 80. | Accepted, with PostgreSQL binding power 45. |
| `||` precedence | Binds tighter than `+` / `-` (power 80): `a \|\| b + c` parses as `(a \|\| b) + c`. | Binds looser than `+` / `-` (power 45): `a \|\| b + c` parses as `a \|\| (b + c)`. |
| Custom operators (`@>`, `#>`, `~*`, and other operator runs) | Rejected; the operator set is fixed. | Accepted. |
| `TABLE t` command | Rejected. | Accepted. |
| SQL/JSON special forms (`JSON_OBJECT` pairs, `JSON_TABLE`, `IS JSON`) | Rejected; the names read as ordinary functions or columns where SQLite grammar admits them. | Accepted. |
| Empty select list (`SELECT FROM t`) | Rejected. | Accepted. |
| Locking clauses, `TABLESAMPLE`, recursive `SEARCH` / `CYCLE` | Rejected. | Accepted. |
| `AT TIME ZONE`, `OVERLAPS`, `ORDER BY ... USING` | Rejected. | Accepted. |
| Whole-row value `t.*` as an expression | Rejected outside the select-list expansion. | Accepted; expands in the select list. |
| `EXPLAIN ANALYZE SELECT ...` | Rejected; `EXPLAIN ANALYZE` explains the `ANALYZE` statement. | Accepted. |
| Partitioning and `IDENTITY` DDL | Rejected; no `PARTITION BY`, `PARTITION OF`, `ATTACH`/`DETACH PARTITION`, or `IDENTITY` clause. | Accepted. |
| `CREATE FUNCTION` / `TYPE` / `DOMAIN` / `SCHEMA` / `SEQUENCE` / `EXTENSION` / `OPERATOR CLASS` | Rejected. | Accepted; derivation registers the objects and the checker resolves against them (see [schema.md](schema.md)). |
| `ALTER SEQUENCE` / `TYPE` / `DOMAIN` / `FUNCTION` / `INDEX` | Rejected. | Accepted. |
| `CREATE VIRTUAL TABLE` | Accepted. | Rejected. |
| `PRAGMA`, `ATTACH`, `VACUUM INTO` | Accepted. | Rejected. |
| `BEGIN IMMEDIATE` / `BEGIN` isolation modes | `DEFERRED` / `IMMEDIATE` / `EXCLUSIVE` modes; isolation-level modes reject. | Isolation-level, access, and deferrable modes; SQLite modes reject. |
| `WITH` as a column name | Accepted as an identifier. | Rejected; `WITH` is reserved. |
| Keyword names (`ADD`, `BETWEEN`, `LEFT`) | `ADD` and `BETWEEN` are reserved; `LEFT` is an identifier. | Categories decide: `ADD` names anything, `BETWEEN` names a column or sequence but not a function, `LEFT` names a function but not a column or sequence. |
| Type checking at prepare | Typing is settled at execution; the checker mirrors prepare verdicts only (see [schema.md](schema.md)). | Names and types are decided at prepare; the checker decides them too (see [schema.md](schema.md)). |

## Limitations

- In SQLite mode, CTE bodies are queries only and
  `SELECT ... INTO` is not supported; both forms are
  implemented in PostgreSQL mode (see "PostgreSQL
  status" above).
- The PostgreSQL support boundary is stated under
  "PostgreSQL status" above: runtime and installation
  state is reported unchecked, not decided.
- Nesting limits in SQLite mode mirror SQLite's
  documented bounds; there is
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
  PostgreSQL has no grammar-level height bound; its
  parser rejects only through the stack-depth resource
  limit. PostgreSQL mode therefore carries a resource
  guard at height 8192 with plain tree-height
  accounting, calibrated above the nesting a default
  `max_stack_depth` prepares. The SQLite compound-arm
  and `FROM` bounds do not apply there, and the
  PostgreSQL column, index, and argument bounds are
  schema-checking limits (see [schema.md](schema.md)).
  PostgreSQL identifiers truncate to 63 bytes at a
  character boundary, quoted and unquoted alike;
  empty quoted identifiers and NUL bytes reject, and
  the `U&'...'` and `U&"..."` Unicode escape forms
  lex with their `UESCAPE` clause.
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
