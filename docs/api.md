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
pub const Dialect = enum { sqlite, postgres };
```

`.sqlite` is the only implemented dialect. Selecting
`.postgres` returns `error.NotImplemented` before any lexing;
the `WithDiagnostic` variants write a diagnostic of kind
`not_implemented` whose `expected` text states that
PostgreSQL support is not implemented yet. `Parsed.dialect`
records the dialect a parse ran in, and the `Parsed` printing
methods use it. The free printing functions take the dialect
explicitly because precedence-driven parentheses are
dialect-relative.

The schema layer mirrors the contract: `schema.postgres` is a
reserved dialect value, and derivation and checking with it
return `error.NotImplemented`; the compile-time schema layer
rejects it at compile time.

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

`ParseError` covers every syntax failure. `NotImplemented`
covers selecting a reserved dialect (`.postgres`). The `WithDiagnostic`
variants also produce a `Diagnostic`:

```zig
pub const Diagnostic = struct {
    span: Span,
    kind: Kind,
    expected: []const u8 = "",
    found: []const u8 = "",
};
```

`span` is a byte range in the source. `kind` classifies the
failure (`unexpected_token`, `unterminated_string`, `too_deep`,
and others; see `src/diag/errors.zig`). `expected` and `found`
are static descriptions. `diag.render(source, writer)` renders
`line:col: message`. `sqlforge.span.lineCol(source, offset)`
converts a byte offset to a 1-based line and column.

Example: [examples/error_report.zig](../examples/error_report.zig)
renders a diagnostic with a source caret.

The parser never panics and never loops on hostile input:
nesting beyond the depth limit (256) is a `too_deep` error, and
every other malformed input produces a positioned diagnostic.

## AST structure

Every node carries a `span: Span` (byte offset and length in
the source). Node types are tagged unions and structs in
`sqlforge.ast`. Principal types:

| Type | Contents |
| --- | --- |
| `Statement` | `span`, `kind`: query, insert, update, delete, create table/index/view/virtual table/trigger, drop, alter table, transaction control, explain, pragma, vacuum, analyze, reindex, attach, detach, savepoint, release. |
| `Query` | optional `With` (CTEs), `body`, `order_by`, `limit`. |
| `QueryBody` | select core, VALUES rows, set operation, or parenthesized query. |
| `SelectCore` | distinct mode, select items, FROM table expressions, WHERE, GROUP BY items, HAVING, named windows. |
| `TableExpr` | table, subquery, VALUES, function call, join (kind, left, right, ON/USING/NATURAL), parenthesized. |
| `Expr` | `span`, `kind`: literal, column, parameter, unary, binary, function call, CASE, CAST, subquery, EXISTS, IN, BETWEEN, LIKE family, IS NULL / truth / distinct-from, row, field access, collate, window application, aggregate FILTER. Node kinds reserved for future dialects (quantified comparison, array, subscript) exist in the union but are never produced by the SQLite parser. |
| `Name` | `span`, interned `id`. |
| `QualifiedName` | one or more dotted name parts. |
| `TypeName` | name parts, integer parameters, array dimensions. |

`BinaryOp` exposes `bindingPower()` and `isComparison()`, backed
by comptime tables shared by the parser and the printer. The
dialect descriptor overrides binding powers per dialect (for
example `||`); the printer resolves precedence through the
dialect it is given.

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
| `walkExprs(stmt, ctx, visit)` | Visit every `Expr` in a statement. |
| `walkQueryExprs(query, ctx, visit)` | Visit every `Expr` in a query. |
| `countExprs(stmt)` | Number of expression nodes in a statement. |
| `findExpr(stmt, ctx, pred)` | First expression matching a predicate, pre-order. |

Visitors receive `(ctx, *const Node)` and cannot fail; collect
results in the context. Example:
[examples/walk_ast.zig](../examples/walk_ast.zig) collects column
references and function calls.

## Lexer API

`sqlforge.lex.lex(allocator, source)` tokenizes without
parsing. It returns the token slice (terminated by an `eof`
token) plus, on failure, the first diagnostic; malformed input
produces an `invalid` token carrying the diagnostic instead of
an error, so callers can inspect partial token streams. Tokens
borrow text slices from the source. `sqlforge.lex.classifyKeyword`
maps identifier text to the `Keyword` enum case-insensitively.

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
— the index of the token it belongs to and the side (`leading`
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
| `schema.Builder` | Programmatic schema construction. |

The schema model, type classes, dialect rules, validation
coverage, and unchecked constructs are specified in
[schema.md](schema.md). Examples:
[examples/schema_check.zig](../examples/schema_check.zig) and
[examples/schema_runtime.zig](../examples/schema_runtime.zig).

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
| `src/diag/` | Diagnostic types and rendering (`errors.zig`). |
| `src/mem/` | `SmallVector` and `SsoString` small-buffer primitives (`small_vector.zig`, `sso_string.zig`, barrel `mem.zig`). |
| `src/root.zig` | Public barrel re-exporting the API. |

Cross-subsystem imports go through named modules wired in
`build.zig` (`span`, `mem`, `diag`, `lex`, `interner`, `ast`,
`dialect`, `parser`, `printer`, `schema`); files inside one
subsystem import each other by relative path. The dialect
modules import only the seam surface (`ast`, `lex`, `diag`,
`mem`) and the hook context; a test in `src/dialect/`
verifies the isolation mechanically. The root module
re-exports each subsystem as `sqlforge.span`, `sqlforge.mem`,
`sqlforge.diag`, `sqlforge.lex`, `sqlforge.interner`,
`sqlforge.ast`, `sqlforge.dialect`, `sqlforge.parse_mod`,
`sqlforge.print_mod`, `sqlforge.schema`, and `sqlforge.walk`,
with `errors`, `lexer`, `parser`, and `printer` as aliases.
