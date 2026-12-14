# sqlforge API reference

sqlforge parses SQL text into a typed abstract syntax tree (AST)
and validates statements against schemas derived from DDL. This
document specifies the public API: entry points, ownership
rules, the error model, AST structure, printing, traversal,
schema checking, and the module layout. Supported syntax is
specified in [grammar.md](grammar.md); schema checking is
specified in [schema.md](schema.md); benchmarking is specified
in [performance.md](performance.md).

## Entry points

All entry points are exported from the `sqlforge` module
(`src/root.zig`).

| Function | Behavior |
| --- | --- |
| `parse(allocator, source, dialect)` | Parse all statements in `source`. Empty input yields zero statements. The first syntax error aborts the parse. |
| `parseWithDiagnostic(allocator, source, dialect, out_diag)` | As `parse`; on failure writes the positioned `Diagnostic` to `out_diag`. |
| `parseOne(allocator, source, dialect)` | Parse exactly one statement. Zero statements is an `empty_input` error; more than one is a `trailing_input` error. |
| `parseOneWithDiagnostic(allocator, source, dialect, out_diag)` | As `parseOne`, with diagnostic output. |
| `parseWithOptions(allocator, source, options)` | As `parse`, taking a `ParseOptions` struct. `options.dialect` is required; the struct has no default. |
| `parseWithOptionsDiagnostic(allocator, source, options, out_diag)` and `parseOneWithOptionsDiagnostic(allocator, source, options, out_diag)` | The options forms with diagnostic output. |
| `printStatement(writer, interner, dialect, stmt)` | Print one statement in canonical form for the dialect. |
| `printStatementsAlloc(allocator, interner, dialect, stmts)` | Print statements, semicolon-separated, into a new string owned by the caller. |
| `eqlStatement(a_interner, a, b_interner, b)` | Structural equality of two statements, ignoring spans. |

## Dialect selection

Every entry point takes the dialect explicitly. There is no
default dialect and no guessing: accept/reject verdicts and
operator precedence are dialect-relative, so a parser that
guesses returns silently wrong verdicts. The signature states
the contract.

```zig
pub const Dialect = enum { sqlite, postgres, mysql };
```

`.sqlite` is complete. `.postgres` is complete for
PostgreSQL 19.0 at the parse and prepare-stage
verdict boundary (see [grammar.md](grammar.md) and
[schema.md](schema.md)); runtime behavior and
installation state are out of scope by design.
`.mysql` is partial, and unimplemented MySQL forms
fail with positioned `ParseError` diagnostics.
`Parsed.dialect` records the dialect a parse ran in, and the `Parsed` printing
methods use it. The free printing functions take the dialect
explicitly because precedence-driven parentheses are
dialect-relative.

The schema layer mirrors the contract: `schema.postgres`
derives and checks under PostgreSQL prepare-stage semantics
(see [schema.md](schema.md)), at runtime and at compile
time.

`Parsed` provides method forms of printing and equality that
use its own interner: `printStatement`, `printStatementsAlloc`,
and `eqlStatement`. The free functions apply to statements
held outside a `Parsed` handle and take the interner
explicitly.

Example: [examples/parse_inspect.zig](../examples/parse_inspect.zig)
parses a query and reads typed fields from the AST.

## Ownership

`parse` returns a `Parsed` handle:

```zig
var parsed = try sqlforge.parse(allocator, source, .sqlite);
defer parsed.deinit();
```

Ownership rules:

- `Parsed` owns an arena holding every AST node and literal, and
  an interner holding every identifier text. `deinit` releases
  both. Individual AST nodes are never freed separately.
- The source text is not retained. AST string fields hold decoded
  copies (string literals, custom operator text, number text);
  identifier text is interned (see below).
- `parsed.statements` is valid until `deinit`. Pointers into the
  AST (`*Expr`, `*Query`, and similar) are valid until `deinit`.
- `printStatementsAlloc` returns memory owned by the caller,
  allocated with the allocator passed to it.

### Interned names

Identifier text is stored once per distinct name in the parse's
interner. AST `Name` nodes carry a `span` and an `id`
(`InternedId`, a `u32`). Resolve an id to text with
`parsed.nameText(name)` or `parsed.interner.str(id)`. Name
equality within one parse is integer equality of ids; across
parses, compare resolved text (the equality functions do this).

Interned text is the decoded identifier: quoting is removed and
doubled quote escapes are folded. `"a""b"` interns as `a"b`.
Case is preserved as written; the parser performs no case
folding.

### Child lists

AST child lists that are usually small (select items, function
arguments, column definitions, constraints, names, order and
group items, CTEs, assignments, index columns) use
`mem.SmallVector(T, N)`: inline storage for up to `N` elements,
heap storage beyond that. Read them with `constItems()` (a
slice) or `items()`; `len` is a field. Unbounded lists
(statements, VALUES rows) are plain slices.

## Error model

Parse entry points return `sqlforge.Error`:

```zig
pub const Error = error{ ParseError, NotImplemented, OutOfMemory };
```

`ParseError` covers every syntax failure, including
forms outside the selected dialect's grammar (see
[grammar.md](grammar.md)). `NotImplemented` remains in
the error set for reserved dialect surfaces; no shipped
dialect returns it. The `WithDiagnostic` variants also
produce a `Diagnostic`:

```zig
pub const Diagnostic = struct {
    span: Span,
    kind: Kind,
    expected: []const u8 = "",
    found: []const u8 = "",
};
```

`span` is a byte range in the source. `kind` classifies the
failure; every kind, with a triggering input and the fix, is
cataloged under "Diagnostic catalog" below. `expected` and
`found` are static descriptions. `diag.render(source,
writer)` renders `line:col: message`.
`sqlforge.span.lineCol(source, offset)` converts a byte
offset to a 1-based line and column.

### Diagnostic rendering

`sqlforge.diagnostic` renders a parse or schema
diagnostic as plain text against its source: the
message, the span-start position, the source line, and
a caret label under the span. The output carries no
ANSI color; color is a caller concern.

```text
error: unexpected identifier, expected ';' or end of input
  --> 1:10
   |
1  | SELECT * FORM people;
   |          ^^^^ expected ';' or end of input
```

| Function | Behavior |
| --- | --- |
| `diagnostic.renderParse(writer, source, diag)` | Render a parse diagnostic. The message carries the expected and found detail the parser recorded; the label names what the grammar admits at the span. |
| `diagnostic.renderSchema(writer, source, diag)` | Render a schema diagnostic. The message is the checker description; the label names the failure class. |
| `diagnostic.render(writer, source, span, message, label)` | Render one span with a caller-supplied message and label. An empty label prints carets alone. |
| `diagnostic.renderParseAlloc(allocator, source, diag)` and `diagnostic.renderSchemaAlloc(allocator, source, diag)` | The allocating forms, returning a string the caller owns. |
| `diagnostic.displayWidth(text, tab_width)` | Display width of text in terminal cells, with tabs expanded against tab stops. |

Each render function has an `Options` form
(`renderParseOptions`, `renderSchemaOptions`,
`renderOptions`) taking `diagnostic.Options`:
`tab_width` (default 4) and `max_line_width` (default
80). The header position is the span start under the
shared line-break definition (CRLF, LF, and CR each
count as one break) and the byte-column convention of
`span.lineCol`. Caret alignment is by display width,
not bytes: tabs expand to tab stops, East Asian wide
code points take two cells, and combining marks take
none. A line wider than `max_line_width` is windowed
around the span with `...` marking each cut; a span
covering many lines elides its middle lines; a span at
the end of input, or over an empty source, renders a
single caret. Control characters and invalid UTF-8 in
the source render as the replacement character. Every
render ends with a newline. Rendering is presentation
only: it changes no verdict.

Example: [examples/error_report.zig](../examples/error_report.zig)
renders a parse diagnostic and a schema diagnostic.

The parser never panics and never loops on hostile input:
expression trees beyond the dialect height bound (1000 in
SQLite, matching `SQLITE_MAX_EXPR_DEPTH`; a resource
guard at 8192 in PostgreSQL, whose own bound is the
stack-depth limit) are a `too_deep` error, and every
other malformed input produces a positioned diagnostic.
Query nesting has no separate cap: call-stack use is
constant in nesting depth (see docs/grammar.md,
"Limitations").

### Allocation failure

Allocation failure surfaces as `error.OutOfMemory` from
every fallible entry point. A failed parse returns no
partial result: the arena built so far is released before
the error propagates, and `out_diag` contents are
unspecified on `OutOfMemory`. Schema derivation and
checking likewise return `error.OutOfMemory` without a
partial `Schema` or `Report`. Allocation-failure behavior
is covered by failing-allocator tests in the test suite.

### Thread safety

The library holds no shared mutable state: there are no
mutable globals, and all parser, printer, and checker state
lives in per-call values (`Parsed`, the schema, the
report). Independent calls on separate threads with
separate allocators (or a thread-safe allocator) do not
interfere. A single `Parsed` handle is read-only after
parsing and may be read concurrently; `deinit` must not
race with reads.

## Diagnostic catalog

Every parse diagnostic kind (`sqlforge.Diagnostic.Kind`)
and schema diagnostic kind (`schema.DiagnosticKind`), with
a minimal triggering input and the fix. Parse examples are
single statements in SQLite mode; schema examples check
against the schema
`CREATE TABLE t (a INTEGER, b TEXT); CREATE TABLE u (a INTEGER);`
unless stated otherwise. Kinds only a prepare-time-typing
dialect produces state their PostgreSQL trigger against
the same schema under `schema.postgres`. Each example was
verified to produce the stated kind.

### Parse diagnostics

| Kind | Trigger | Fix |
| --- | --- | --- |
| `not_implemented` | Reserved kind; no shipped dialect emits it. Forms outside the selected dialect's grammar report `unexpected_token` or `expected_statement`. | Rewrite the construct in the selected dialect's grammar; see [grammar.md](grammar.md). |
| `unexpected_token` | `SELECT 1 FORM t` | Replace the token at the span with one the grammar admits there; `expected` names it. |
| `unexpected_eof` | `DROP` | Complete the statement; the input ended mid-construct. |
| `unterminated_string` | `SELECT 'abc` | Close the string literal; double an embedded quote (`''`). |
| `unterminated_quoted_ident` | `SELECT "abc` | Close the quoted identifier. |
| `unterminated_comment` | `SELECT 1 /*` | Close the block comment, or remove the bare `/*`. |
| `unterminated_dollar_string` | `SELECT $$abc` in PostgreSQL mode. Not reachable in SQLite mode: dollar quoting is a PostgreSQL fragment. | Close the dollar-quoted string with its opening tag. |
| `invalid_number` | `SELECT 1e` | Write a well-formed numeric literal; an exponent needs digits. |
| `invalid_character` | `SELECT @` | Remove the byte; it starts no token. A bare `@` or `$` needs a parameter name after it. |
| `invalid_escape` | Not reachable in SQLite mode: `E'...'` strings are a PostgreSQL fragment. | Write a valid escape (`\xHH`, `\uHHHH`, octal) in the E-string. |
| `invalid_blob` | `SELECT X'0'` | Blob literals need an even count of hex digits. |
| `expected_expression` | `SELECT` | Supply the missing expression. |
| `expected_identifier` | `SELECT * FROM` | Supply the missing identifier; a hard-reserved word cannot stand here unquoted. |
| `expected_statement` | `GRANT SELECT ON t TO u` | Start the input with a statement keyword of the dialect grammar. |
| `too_deep` | An expression chain of 1001 `+` terms. | Reduce expression height below 1000 (SQLite's `SQLITE_MAX_EXPR_DEPTH`); split the expression. |
| `trailing_input` | `SELECT 1; SELECT 2` given to `parseOne`. | Use `parse` for multiple statements, or pass one statement. |
| `invalid_parameter` | `SELECT ?99999999999999999999` | Keep the `?NNN` index within `u32` range. |
| `empty_input` | Empty input given to `parseOne`. | Pass a statement, or use `parse`, which yields zero statements. |
| `unsupported` | Reserved kind; no emitter in the current parser. Constructs outside the grammar report `unexpected_token` or `expected_statement`. | Rewrite the construct in the dialect grammar. |

### Schema diagnostics

| Kind | Trigger | Fix |
| --- | --- | --- |
| `parse_error` | `SELECT a FROM t WHERE a =` | Fix the syntax error named in the message; checking never ran. |
| `unknown_table` | `SELECT * FROM nope` | Create the table, or correct the name. |
| `unknown_column` | `SELECT c FROM t` | Correct the column name, or add the column. |
| `unknown_index` | `DROP INDEX nope` | Correct the index name. |
| `unknown_trigger` | `DROP TRIGGER nope` | Correct the trigger name. |
| `ambiguous_column` | `SELECT a FROM t, u` | Qualify the column (`t.a`). |
| `unknown_schema` | `CREATE TABLE x.y (a INTEGER)` | Qualify with `main` or `temp`, or drop the qualifier. |
| `duplicate_table` | `CREATE TABLE t (x INTEGER)` | The name exists; use `IF NOT EXISTS` or a new name. |
| `duplicate_column` | `CREATE TABLE v (x INTEGER, x TEXT)` | Rename one of the columns. |
| `arity_mismatch` | `INSERT INTO t VALUES (1)` | Supply one value per target column. |
| `type_mismatch` | PostgreSQL: `SELECT a + b FROM t`. Never emitted under SQLite; typing is settled at execution. | Make the operand types compatible, or cast explicitly. |
| `generated_column_write` | `INSERT INTO g (b) VALUES (1)` where `b` is generated. | Write the base columns; the generated value follows. |
| `unknown_function` | `SELECT nosuchfn(a) FROM t` | Use a catalog or modeled user function, or set `Options.unknown_functions` to report unchecked for connections with further user functions. |
| `function_arity` | `SELECT abs(a, b) FROM t` | Pass the argument count the function takes. |
| `aggregate_misuse` | `SELECT sum(sum(a)) FROM t` | Do not nest aggregates; aggregate in a subquery instead. |
| `ungrouped_column` | PostgreSQL: `SELECT a, count(*) FROM t`. Never emitted under SQLite; bare columns are accepted at prepare. | Group by the column, aggregate it, or group by a primary key that determines it. |
| `invalid_literal` | PostgreSQL: `SELECT a FROM t WHERE a = 'abc'`. Never emitted under SQLite. | Write a literal valid for the target type. |
| `unknown_type` | PostgreSQL: `SELECT CAST(a AS nosuchtype) FROM t`. Never emitted under SQLite; every type name classifies by affinity. | Use a type in the catalog scope (see [schema.md](schema.md)). |
| `ordinal_out_of_range` | `SELECT a FROM t ORDER BY 5` | Use an ordinal within the result-column count. |
| `subquery_arity` | `SELECT (SELECT a, b FROM t) FROM t` | A scalar subquery returns exactly one column. |
| `missing_alias` | Reserved kind; neither shipped dialect emits it. `FROM` subqueries need no alias in SQLite or PostgreSQL 19.0. | - |
| `constraint_violation` | `CREATE TABLE t (a INTEGER PRIMARY KEY, b INTEGER PRIMARY KEY)` | The message names the violated structural constraint; here, keep one primary key. |
| `unknown_collation` | `SELECT a FROM t ORDER BY a COLLATE nosuch` | Use a known collation (`BINARY`, `NOCASE`, `RTRIM`). |
| `generated_column_loop` | `CREATE TABLE t (a GENERATED ALWAYS AS (b + 1), b GENERATED ALWAYS AS (a + 1))` | Break the cycle: generated columns may not depend on each other in a loop. |
| `duplicate_object` | `CREATE INDEX i ON t (a)` where index `i` exists | Rename the index or trigger, or use `IF NOT EXISTS`. |
| `too_many_columns` | A table definition with more than 2000 columns. | Stay within the column-count bound; split the table. |
| `misplaced_clause` | `SELECT a FROM t LIMIT 1 UNION SELECT a, b FROM t` | Move `LIMIT`/`ORDER BY` after the set operation. |
| `too_many_from_terms` | A `FROM` clause with 201 table terms. | Stay within 200 FROM terms and 64 tables per join; split the query. One diagnostic per FROM clause. |
| `too_many_compound_terms` | A compound of 501 `SELECT` arms. | Stay within 500 arms under SQLite counting; split the query. |

## AST structure

Every node carries a `span: Span` (byte offset and length in
the source). Node types are tagged unions and structs in
`sqlforge.ast`. The field-level reference for every public
type is generated from the doc comments in the source, so
it cannot drift from the declarations. It is published
with the documentation site under `reference/api/`, one
page per public module. The AST is a superset of
the dialect grammars: variants for constructs outside a
dialect's grammar exist in the unions and are never
produced by that dialect's parser; the generated
reference marks them as superset variants.

The `function_call` payload of `Expr.Kind` (and the
`table_function` payload of `Expr.InSource`) is a
`*FunctionCall`: the call struct is far larger than
every other payload, so it is boxed in the parse arena
instead of sizing every `Expr` by it.

The height fields on `Expr` (`depth`, `wheight`) and on
`Query`/`QueryBody` (`qheight`, `wheight`,
`side_height`) are internal accounting, not grammar
structure: the parser computes them at construction to
enforce the dialect expression-depth limit, and
consumers must not read grammar meaning into them.

`BinaryOp` exposes `bindingPower()` and `isComparison()`,
backed by comptime tables shared by the parser and the
printer. The dialect descriptor overrides binding powers
per dialect (for example `||`); the printer resolves
precedence through the dialect it is given.

## Printing

The printer emits canonical SQL: uppercase keywords, one space
between tokens, precedence-driven parentheses, identifiers
quoted only when required. Round-trip invariant: for any input
the parser accepts, parsing the printed form yields a
structurally equal AST (spans and identifier quoting may
differ). String literals print in plain `''`-escaped form;
blobs print as `X'hex'`; numbers print as written.

Example: [examples/round_trip.zig](../examples/round_trip.zig)
verifies the invariant on a sample query.

## Traversal

`sqlforge.walk` provides comptime traversal helpers:

| Function | Behavior |
| --- | --- |
| `walkNodes(Node, Root, root, ctx, visit)` | Visit every `Node` reachable from `root`, pre-order. Generic over node and root types; recurses by reflection through structs, unions, optionals, slices, pointers, and SmallVectors. |
| `walkCtx(root, visitor)` | Visit every value reachable from `root`, pre-order, with the context it was reached through. `visitor` points to a struct type declaring `pub const Error` and a generic `visit(T, P, U, visitor, node, parent, field, variant) Error!WalkAction`: `P` is the nearest enclosing struct type, `U` the union type crossed since it, `parent` the enclosing struct pointer, `field` the field of `P` crossed, and `variant` the variant of `U` crossed. Returning `.skip` prunes the subtree; errors propagate. |
| `walkExprs(stmt, ctx, visit)` | Visit every `Expr` in a statement. |
| `countExprs(stmt)` | Number of expression nodes in a statement. |

Visitors receive `(ctx, *const Node)` and cannot fail; collect
results in the context. Example:
[examples/walk_ast.zig](../examples/walk_ast.zig) collects column
references and function calls.

## Lexer API

`sqlforge.lex.lex(allocator, source)` tokenizes without
parsing, under SQLite lexical rules.
`lexWithOptions(allocator, source, options)` takes the
lexical switches explicitly;
`sqlforge.dialect.lexOptionsForMode(.postgres)` supplies
the PostgreSQL switches (dollar quoting, `E'...'` strings,
operator runs, nested comments, no bracket names).
It returns the token slice (terminated by an `eof`
token) plus, on failure, the first diagnostic; malformed input
produces an `invalid` token carrying the diagnostic instead of
an error, so callers can inspect partial token streams. Tokens
borrow text slices from the source. A `word` token carries
its keyword classification in its `keyword` field (null for a
non-keyword word and for every other kind), computed once
during lexing. `sqlforge.lex.classifyKeyword` maps identifier
text to the `Keyword` enum case-insensitively, and
`sqlforge.lex.isKeyword` tests a token against one keyword.

The result also carries `line_starts`, the line-start index
tracked during lexing, and `lineCol(offset)` for 1-based
line/column lookup. One line-break definition applies
everywhere (lexer, diagnostics, rendering): CRLF, LF, and CR
each count as one break. `Parsed.lineCol(offset)` exposes the
same lookup after parsing.

## Comment trivia

Comments never enter the token stream. The lexer records each
comment as trivia (`sqlforge.Comment`): its kind (`line` or
`block`), its span and exact source text, and its attachment
- the index of the token it belongs to and the side (`leading`
before that token, `trailing` after it on the same line). A
leading comment at end of input attaches to the `eof` token.

`Result.leadingComments(token_index)` and
`Result.trailingComments(token_index)` iterate the comments
attached to a token. After parsing, `Parsed.comments` holds
every comment in source order with arena-owned texts.

`Parsed.printStatementsAllocWithComments` prints canonical SQL
with comments emitted at statement boundaries: comments before
or inside a statement print ahead of it in source order, a
comment on the same line as the end of a statement prints
after its semicolon, and comments after the last statement
print after it. Re-parsing the output yields equal statements
and the same comments, and printing is idempotent. Example:
[examples/comment_trivia.zig](../examples/comment_trivia.zig).

## Schema checking

The `sqlforge.schema` module validates statements against a
schema derived from DDL, at compile time for literals and at
runtime for dynamic SQL. Entry points:

| Function | Behavior |
| --- | --- |
| `schema.comptimeSchema(ddl)` | Derive a schema type from a DDL literal at compile time. |
| `schema.comptimeSchemaWith(ddl, options)` | As above, with dialect and checker options. |
| `S.check(sql)` | Validate a query literal at compile time; yields a checked-query type with comptime-known result columns, or a compile error. |
| `S.tryCheck(sql)` | Validate at compile time without a compile error; returns the outcome. |
| `schema.fromDdl(allocator, ddl, dialect)` | Derive a runtime `Schema` from DDL text. |
| `schema.fromParsed(allocator, parsed, dialect)` | Derive a runtime `Schema` from a `Parsed` handle. |
| `schema.check(allocator, schema, sql, options)` | Validate one statement at runtime; returns a `Report` with diagnostics, unchecked constructs, and result columns. |
| `schema.checkStatement(allocator, schema, interner, source, stmt, options)` | Validate an already-parsed statement. |
| `schema.checkStatementWithResolutions(allocator, schema, interner, source, stmt, options, log)` | Validate an already-parsed statement and append every name resolution to `log` (a `SmallVector(schema.Resolution, 8)`; storage grows with `allocator`). |
| `schema.Builder` | Programmatic schema construction. |

The schema model, type classes, dialect rules, validation
coverage, and unchecked constructs are specified in
[schema.md](schema.md). Examples:
[examples/schema_check.zig](../examples/schema_check.zig) and
[examples/schema_runtime.zig](../examples/schema_runtime.zig).

## Identifier extraction

The `sqlforge.utils` module extracts identifier occurrences
from parsed statements, classified by syntactic role. Two
layers are provided. The syntactic layer needs no schema and
claims no resolution. The resolved layer runs the schema
checker with its resolution log attached and merges the
recorded verdicts into the occurrences, so each reference
carries the checker's own resolution: there is one resolution
implementation, the checker's. Roles derive from the
context each name was reached through in the AST, via the
context-aware walker (`walkCtx`): traversal shape has one
implementation, and a name-bearing AST field without a
stated role fails to compile. The collect helpers report
occurrences in source order.

| Function | Behavior |
| --- | --- |
| `utils.walkNames(stmt, ctx, visit)` | Visit every occurrence in AST traversal order. The visitor `fn (ctx, Ref) error{OutOfMemory}!void` may fail with `error.OutOfMemory`, which aborts the walk. No allocation is performed by the walk itself. |
| `utils.allNames(allocator, stmt)` | Collect every occurrence into a caller-owned slice, in source order. |
| `utils.columnRefs(allocator, stmt)` | Collect `column_reference` and `column_target` occurrences, in source order. |
| `utils.tableRefs(allocator, stmt)` | Collect `table_reference` occurrences, in source order. |
| `utils.analyze(allocator, schema, interner, source, stmt, options)` | Extract occurrences and resolve them against `schema`. Returns an `Analysis` holding the occurrences and the checker `Report` they were derived from; call `deinit`. |

Each occurrence is a `utils.Ref`:

| Field | Meaning |
| --- | --- |
| `role` | The syntactic role (table below). |
| `name` | The principal name: the final component of a qualified name, as an `ast.Name` (resolve text through the parse interner). |
| `span` | The full occurrence span. For qualified names this is the whole dotted name. The span slices the source to the exact written text, and `name.span` slices it to the exact written name token, quoting included. |
| `qualifier` | The qualifier component of a qualified name (the binding or schema part), or null. |
| `state` | The resolution state (table below). |
| `target` | The resolution identity when `state` is `resolved`: `kind` (`column`, `table`, `cte`, `alias`, `function`, `collation`, `type_name`, `extract_field`, `schema`), `binding_display` (the binding's display: alias when aliased, otherwise table name), `column_display` for column targets, and `binding_id` (equal ids denote the same FROM binding). Displays borrow from the schema or the parse interner. |

Resolution states:

| State | Meaning |
| --- | --- |
| `syntactic` | Syntactic extraction only; no schema verdict. |
| `definition` | The occurrence introduces a binding. |
| `resolved` | The checker resolved the name; `target` holds the identity. |
| `unresolved` | The checker found no such name. |
| `ambiguous` | The checker found the name ambiguous. |
| `unchecked` | The checker deliberately does not validate the construct, or never examined it (for example names inside trigger bodies). Reported, never silently passed. |

Roles. Definition roles (`Role.isDefinition`) introduce a
binding and carry state `definition` in both layers. The
schema part of a qualified definition name (`CREATE TABLE
s.t`) is a separate `schema_reference` occurrence, because
the checker validates it separately; in reference names the
schema or binding part rides on `qualifier` instead. Only
named parameters produce occurrences; anonymous, indexed, and
dollar parameters carry no identifier. Virtual-table module
arguments are opaque token text and produce no occurrences.

| Role | Occurrences |
| --- | --- |
| `table_definition` | Table, view, or virtual-table name being created; `SELECT INTO` target; `ALTER TABLE ... RENAME TO` target. |
| `column_definition` | Column name being defined: `CREATE TABLE` column definitions, `ADD COLUMN`, CTE and view column-name lists, table-alias column lists, `RENAME COLUMN` target. |
| `alias_definition` | Select-item or table alias introducing a binding name. |
| `cte_definition` | Common table expression name. |
| `window_definition` | `WINDOW` clause definition name. |
| `index_definition` | Index name being created. |
| `trigger_definition` | Trigger name being created. |
| `constraint_definition` | Constraint name being defined. |
| `schema_definition` | Schema name being defined (`ATTACH ... AS`, `CREATE SCHEMA`). |
| `function_definition` | Function or procedure name being created. |
| `parameter_definition` | Function argument name being defined. |
| `type_definition` | Type or domain name being created. |
| `sequence_definition` | Sequence name being created. |
| `operator_class_definition` | Operator class or family name being created. |
| `savepoint_definition` | `SAVEPOINT` name. |
| `table_reference` | Table, view, or CTE referenced by name: FROM items, DML targets, index and trigger targets, foreign-key targets, `DROP`/`ANALYZE`/`REINDEX` names, `IN (table)`, qualified stars. |
| `column_reference` | Column referenced in an expression, or named in a list of existing columns: indexed columns, `INCLUDE` lists, foreign-key columns, `USING` columns, trigger `UPDATE OF` columns, `ALTER` column references, `ON CONFLICT` target columns. |
| `column_target` | Column written by a statement: `INSERT` column lists, `SET` assignment targets. |
| `function_reference` | Function or procedure name in a call, in a `DROP FUNCTION` / `DROP PROCEDURE` / `DROP AGGREGATE` signature, or named by a `SUPPORT`, canonical, or operator-class function clause. |
| `named_argument` | Named function argument (`name => value`). |
| `window_reference` | Window name in an `OVER` specification. |
| `index_reference` | Index name referenced (`DROP INDEX`, `INDEXED BY`). |
| `trigger_reference` | Trigger name referenced (`DROP TRIGGER`). |
| `constraint_reference` | Constraint name referenced (`ON CONFLICT` targets, `DROP CONSTRAINT`). |
| `type_name` | Type name in `CAST`, column definitions, and typed literals. One occurrence per type name; `span` covers the full written type, parameters included. |
| `collation_reference` | Collation name (`COLLATE`, indexed columns, column constraints). |
| `extract_field` | `EXTRACT` field name. |
| `field_reference` | Composite field access name (`base.field`). |
| `parameter` | Named parameter (`:name`, `@name`, `$name`); `span` includes the sigil, `name.span` excludes it. |
| `schema_reference` | Schema name referenced: `PRAGMA` and `VACUUM` qualifiers, and the schema part of a qualified definition name. |
| `pragma_name` | `PRAGMA` name. |
| `module_name` | Virtual-table module name. |
| `index_method` | Index access method name (`USING method`). |
| `opclass_reference` | Operator class name on an indexed column. |
| `tablespace_name` | Tablespace name. |
| `explain_option` | `EXPLAIN` option name. |
| `transaction_name` | Transaction name (`BEGIN`/`COMMIT`/`ROLLBACK`). |
| `savepoint_reference` | Savepoint name referenced (`RELEASE`, `ROLLBACK TO`). |
| `access_method` | Table access method name (`USING method` on `CREATE TABLE`). |
| `sequence_name` | Sequence name referenced (`SEQUENCE NAME`, `OWNED BY`, `DROP SEQUENCE`). |
| `storage_parameter` | Storage parameter name in a `WITH (...)` list. |
| `partition_strategy` | Partition strategy name (`PARTITION BY name`). |
| `language_name` | Procedural language name (`LANGUAGE` in a function definition). |
| `configuration_parameter` | Configuration parameter name (a `SET` clause of a function definition). |
| `extension_name` | Extension name (`CREATE EXTENSION`, `DROP EXTENSION`). |
| `operator_class_reference` | Operator class or family name referenced (`DROP OPERATOR CLASS`, `FOR ORDER BY` family). |
| `role_reference` | Role name referenced (`AUTHORIZATION` in `CREATE SCHEMA`). |

The resolved layer agrees with the checker by construction
and by property test: every occurrence the checker resolves,
fails to resolve, or leaves unchecked appears with the same
state, and every name diagnostic in the report is explained
by an `unresolved` or `ambiguous` occurrence. References the
checker never examined carry `unchecked`; no verdict is
guessed. Examples:
[examples/utils_names.zig](../examples/utils_names.zig) lists
occurrences with roles and spans, and
[examples/utils_unresolved.zig](../examples/utils_unresolved.zig)
reports resolved and unresolved names against a schema.

## JSON serialization

`sqlforge.json` serializes a parse to one JSON
document through a typed model and `std.json`;
no JSON text is hand-written. `buildDocument(arena,
dialect, interner, statements)` builds the model and
`writeDocument(writer, doc)` serializes it;
`diagnosticFrom(arena, source, diag)` and
`writeFailure` do the same for a parse failure. The
document carries `version`
(`json.schema_version`, currently 1), `dialect`,
`ok`, and `statements` (or `diagnostic`). Nodes carry
`kind`, `span`, and `fields` in declaration order;
tagged unions carry the variant name and payload;
names resolve through the interner to identifier
text. Parser height-accounting fields are omitted.
Model allocations come from the caller's arena and
string leaves borrow from the parse, so the parse
must outlive serialization. The command-line
interface ([cli.md](cli.md)) emits this document.

## Module layout

Source is grouped by subsystem under `src/`:

| Directory | Contents |
| --- | --- |
| `src/lex/` | Lexer (`lexer.zig`), keyword and token tables, string interner (`interner.zig`). |
| `src/ast/` | AST node types (`ast.zig`), source spans (`span.zig`), traversal (`walk.zig`). |
| `src/dialect/` | The dialect seam: `Mode`, the comptime `Desc` descriptor, hook contexts (`dialect.zig`), and one module per dialect (`sqlite.zig`, `postgres.zig`). |
| `src/parse/` | Recursive-descent statement parser with Pratt expression parsing: core (`parser.zig`) and sibling modules by node family (`expr.zig`, `query.zig`, `tables.zig`, `dml.zig`, `ddl.zig`, `constraints.zig`, `types.zig`, `special.zig`, `names.zig`, `literals.zig`, `lists.zig`, `stmt.zig`). |
| `src/print/` | Canonical SQL printer: core (`printer.zig`) and sibling modules by node family (`expr.zig`, `stmt.zig`, `query.zig`). |
| `src/schema/` | Schema model, dialect rules, validation core, derivation, and the comptime API (`schema.zig`, `model.zig`, `dialect.zig`, `check.zig`, `derive.zig`, `comptime_api.zig`). |
| `src/json/` | JSON AST model and reflective builder (`json.zig`). |
| `src/utils/` | Identifier extraction: occurrence types and API (`utils.zig`), syntactic extraction (`extract.zig`), checker-resolved extraction (`resolve.zig`). |
| `src/diag/` | Parse diagnostic types (`errors.zig`). |
| `src/diagnostic/` | Human-readable diagnostic rendering (`render.zig`, `width.zig`). |
| `src/mem/` | `SmallVector` and `SsoString` small-buffer primitives (`small_vector.zig`, `sso_string.zig`, barrel `mem.zig`). |
| `src/root.zig` | Public barrel re-exporting the API. |

The root module re-exports each subsystem as
`sqlforge.span`, `sqlforge.mem`, `sqlforge.diag`,
`sqlforge.lex`, `sqlforge.interner`, `sqlforge.ast`,
`sqlforge.dialect`, `sqlforge.parse_mod`,
`sqlforge.print_mod`, `sqlforge.schema`, `sqlforge.utils`,
`sqlforge.json`, `sqlforge.diagnostic`,
and `sqlforge.walk`, with `errors`, `lexer`, `parser`, and
`printer` as aliases.
