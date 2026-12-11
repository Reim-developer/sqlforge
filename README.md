# sqlforge

sqlforge is a SQL parser library for Zig. It parses SQLite
SQL into a typed abstract syntax tree (AST)
with a source span on every node, reports syntax failures as
positioned diagnostics, and prints any accepted statement in
a canonical form with a parse/print/parse round-trip
guarantee.

On top of the parser, the schema layer derives a schema from
DDL at compile time and checks queries against it, so the
failures SQLite decides at prepare time - unknown tables,
unknown columns, arity errors, aggregate misuse - fail at
compile time instead of at runtime. Typing that SQLite
settles at execution is not rejected; checking mirrors
SQLite's prepare verdicts:

```zig
const schema = sqlforge.schema;
const People = schema.comptimeSchema(
    "CREATE TABLE people (id INTEGER PRIMARY KEY, name TEXT NOT NULL);",
);
const Q = People.check("SELECT id, name FROM people WHERE id = 1");
// Q.result_columns is known at comptime; Q.parse(allocator)
// re-parses the query at runtime for execution.
```

The same validation core serves runtime checking of dynamic
SQL, returning structured diagnostics. Constructs the checker
does not validate are reported as unchecked, never silently
passed. Statements SQLite accepts at prepare are accepted
here. The dialect rules sit behind one seam so further
dialects plug in without checker changes. See
[docs/schema.md](docs/schema.md).

The identifier layer (`sqlforge.utils`) extracts every
identifier occurrence of a statement with its syntactic role
and source span, and resolves occurrences against a schema
through the checker's own resolution core, so static
analysis tools built on sqlforge report the same verdicts
the checker does. See [docs/api.md](docs/api.md).
## Scope

Dialect status:

| Dialect | Status |
| --- | --- |
| SQLite | Complete. Every statement form in the SQLite language documentation parses and round-trips through the canonical printer; the parser and schema differentials report no unclassified divergence from current SQLite (see [docs/grammar.md](docs/grammar.md) and [docs/schema.md](docs/schema.md)). Older SQLite versions differ from current SQLite in a few documented places (digit separators, hex-literal separators, expression-height accounting); where they do, sqlforge follows current SQLite. |
| PostgreSQL | Planned. The `.postgres` dialect value is reserved; selecting it returns `error.NotImplemented`. |
| MySQL | Planned. |
| T-SQL | Planned. |

- Dialects: selection is explicit and required; there is no
  default. Supported syntax and limitations are specified in
  [docs/grammar.md](docs/grammar.md).
- Output: a typed AST (queries, data manipulation, data
  definition, transaction control, and utility statements)
  and schema-checked queries, specified in
  [docs/api.md](docs/api.md) and [docs/schema.md](docs/schema.md).
- Errors: `error.ParseError` with an optional positioned
  diagnostic; `error.NotImplemented` for reserved dialects.
  Malformed input never panics.
- Dependencies: none at runtime. Zig 0.17.0 is required.

## Usage

```zig
const sqlforge = @import("sqlforge");

var parsed = try sqlforge.parse(allocator, "SELECT id, name FROM people WHERE age > 18", .sqlite);
defer parsed.deinit();

const stmt = &parsed.statements[0];
const core = stmt.kind.query.body.kind.select;
// core.items, core.from, core.where are typed AST nodes.
```

Parse failures return `error.ParseError`; the `WithDiagnostic`
entry points also produce a positioned diagnostic that renders
against the source text. The full API is specified in
[docs/api.md](docs/api.md), the supported grammar in
[docs/grammar.md](docs/grammar.md), schema checking in
[docs/schema.md](docs/schema.md), benchmarking in
[docs/performance.md](docs/performance.md), testing in
[docs/testing.md](docs/testing.md), and versioning and API
stability in [docs/stability.md](docs/stability.md).

## Examples

Each example is a self-contained program in
[examples/](examples/), built and run by `zig build examples`:

| Example | Shows |
| --- | --- |
| `parse_inspect.zig` | Parse a query and read typed AST fields. |
| `round_trip.zig` | Parse, print canonical SQL, reparse, require equal ASTs. |
| `error_report.zig` | Render a positioned diagnostic with a source caret. |
| `walk_ast.zig` | Collect column references and function calls with the traversal helpers. |
| `comment_trivia.zig` | Read comment trivia and print with comments at statement boundaries. |
| `schema_check.zig` | Derive a schema at compile time and check a query literal against it. |
| `schema_runtime.zig` | Build a schema from DDL text and check dynamic SQL at runtime. |
| `utils_names.zig` | List every identifier occurrence with role and span, without a schema. |
| `utils_unresolved.zig` | Report names a schema cannot resolve, with resolution identity. |

## Requirements

Zig 0.17.0. No runtime dependencies. The benchmark step uses
zbench, declared as a development-only dependency in
`build.zig.zon`.

## Verification

The test suites, the differential checks against real
SQLite, and the regression rule are specified in
[docs/testing.md](docs/testing.md). Contribution
requirements are specified in
[CONTRIBUTING.md](CONTRIBUTING.md).

## License

Licensed under the Apache License, Version 2.0. See `LICENSE`
for the license text and `NOTICE` for attribution
requirements. The zbench development dependency, used only by
the benchmark step, is MIT-licensed.
