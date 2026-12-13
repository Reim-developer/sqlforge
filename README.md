<p align="center">
  <img src="assets/icon.png" width="128" height="128" alt="sqlforge logo">
</p>

# sqlforge

[![CI](https://github.com/Reim-developer/sqlforge/actions/workflows/ci.yml/badge.svg)](https://github.com/Reim-developer/sqlforge/actions/workflows/ci.yml)
[![Zig 0.17.0](https://img.shields.io/badge/Zig-0.17.0-f7a41d)](https://ziglang.org/download/)
[![Playground](https://img.shields.io/badge/playground-live-2ea44f)](https://reim-developer.github.io/sqlforge/playground/)
[![Documentation](https://img.shields.io/badge/docs-online-blue)](https://reim-developer.github.io/sqlforge/)
[![License: Apache-2.0](https://img.shields.io/badge/license-Apache--2.0-blue)](LICENSE)

sqlforge is a SQL parser library for Zig. It parses SQLite
SQL into a typed abstract syntax tree (AST) with a source
span on every node, reports syntax failures as positioned
diagnostics, and prints any accepted statement in a
canonical form with a parse/print/parse round-trip
guarantee. The parser runs in the browser in the
[playground](https://reim-developer.github.io/sqlforge/playground/).

The schema layer derives a schema from DDL at compile time
and checks queries against it, so the failures SQLite
decides at prepare time - unknown tables, unknown columns,
arity errors, aggregate misuse - fail at compile time
instead of at runtime. Typing that SQLite settles at
execution is not rejected; checking mirrors SQLite's
prepare verdicts. The same validation core serves runtime
checking of dynamic SQL, returning structured diagnostics.
Constructs the checker does not validate are reported as
unchecked, never silently passed. See
[docs/schema.md](docs/schema.md).

```zig
const schema = sqlforge.schema;
const People = schema.comptimeSchema(
    "CREATE TABLE people (id INTEGER PRIMARY KEY, name TEXT NOT NULL);",
);
const Q = People.check("SELECT id, name FROM people WHERE id = 1");
// Q.result_columns is known at comptime; Q.parse(allocator)
// re-parses the query at runtime for execution.
```

The identifier layer (`sqlforge.utils`) extracts every
identifier occurrence with its syntactic role and source
span, resolved through the checker's own resolution core
(see [docs/api.md](docs/api.md)).

## Scope

> [!IMPORTANT]
> Dialect selection is explicit and required on every entry
> point; there is no default dialect.

| Dialect | Status |
| --- | --- |
| SQLite | Complete. Every statement form in the SQLite language documentation parses and round-trips through the canonical printer; the parser and schema differentials report no unclassified divergence from current SQLite (see [docs/grammar.md](docs/grammar.md) and [docs/schema.md](docs/schema.md)). Where older SQLite versions differ from current SQLite (digit separators, hex-literal separators, expression-height accounting), sqlforge follows current SQLite. |
| PostgreSQL | Partial. `.postgres` parses and prints the implemented surface (queries, DML, and the DDL forms in [docs/grammar.md](docs/grammar.md), including declarative partitioning, IDENTITY columns, and CREATE FUNCTION, TYPE, DOMAIN, SCHEMA, SEQUENCE, and EXTENSION) under a differential gate against PostgreSQL 19.0; unimplemented forms fail with positioned diagnostics; every statement harvested from the pinned PostgreSQL 19.0 regression files agrees with the oracle, and the known-gap inventory `tools/pg_known_gaps.txt` is empty. Support is syntax and prepare-stage verdicts against PostgreSQL 19.0, not runtime behavior and not the whole language. Schema derivation and checking run under `schema.postgres` (runtime and compile-time) against the modeled surface in [docs/schema.md](docs/schema.md) - tables, views, indexes, triggers, user functions and procedures, sequences, user types and domains, schemas, extensions, and operator classes - gated by a schema differential against PostgreSQL 19.0. |
| MySQL | Planned. |
| T-SQL | Planned. |

- Output: a typed AST (queries, data manipulation, data
  definition, transaction control, and utility statements)
  and schema-checked queries, specified in
  [docs/api.md](docs/api.md) and [docs/schema.md](docs/schema.md).
- Errors: `error.ParseError` with an optional positioned
  diagnostic, including for PostgreSQL forms outside the
  implemented surface. Malformed input never panics.
- Dependencies: none at runtime. Zig 0.17.0 is required
  (`minimum_zig_version` in `build.zig.zon`).

> [!NOTE]
> While the major version is 0, the API is unstable: a
> minor release may contain breaking changes. The stability
> policy is specified in [docs/stability.md](docs/stability.md).

## Usage

```zig
const sqlforge = @import("sqlforge");

var parsed = try sqlforge.parse(allocator, "SELECT id, name FROM people WHERE age > 18", .sqlite);
defer parsed.deinit();

const stmt = &parsed.statements[0];
const core = stmt.kind.query.body.kind.select;
// core.items, core.from, core.where are typed AST nodes.
```

Parse failures return `error.ParseError`; the
`WithDiagnostic` entry points also produce a positioned
diagnostic that renders against the source text.

| Document | Specifies |
| --- | --- |
| [docs/api.md](docs/api.md) | Public API |
| [docs/grammar.md](docs/grammar.md) | Supported grammar and limitations |
| [docs/schema.md](docs/schema.md) | Schema checking |
| [docs/performance.md](docs/performance.md) | Benchmarking |
| [docs/testing.md](docs/testing.md) | Test suites and differential checks |
| [docs/stability.md](docs/stability.md) | Versioning and API stability |
| [docs/cli.md](docs/cli.md) | Command-line interface |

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
| `postgres_partitioning.zig` | Parse declarative partitioning and IDENTITY sequence options. |
| `postgres_schema.zig` | Derive a PostgreSQL schema and check queries under prepare-stage typing. |
| `postgres_ddl_objects.zig` | Parse CREATE FUNCTION, CREATE TYPE, CREATE EXTENSION, and DROP forms. |
| `postgres_objects_schema.zig` | Derive PostgreSQL functions, types, sequences, and schemas and check statements against them. |
| `postgres_base_type.zig` | Complete a shell type with I/O functions and a base-type definition and check statements against it. |
| `utils_names.zig` | List every identifier occurrence with role and span, without a schema. |
| `utils_unresolved.zig` | Report names a schema cannot resolve, with resolution identity. |

## Command-line interface

`zig build cli` builds the `sqlforge` binary. It
parses SQL and writes the AST as one JSON document:

```sh
echo "SELECT id, name FROM people WHERE age > 18;" | sqlforge ast --type sqlite
```

The dialect flag is required; parse failures write a
diagnostic JSON document to stdout and exit 1. CLI
0.1.0 supports SQLite only, the first stabilized CLI
surface; any other `--type` value fails with an
unsupported diagnostic document. The CLI carries its
own version (`sqlforge --version`), independent of
the library version, and release binaries are
published for Linux (statically linked, musl),
macOS, and Windows. See [docs/cli.md](docs/cli.md).

## Verification

Test suites, differential checks against real SQLite, and
the regression rule: [docs/testing.md](docs/testing.md).
Contribution requirements: [CONTRIBUTING.md](CONTRIBUTING.md).

## License

Licensed under the Apache License, Version 2.0. See `LICENSE`
for the license text and `NOTICE` for attribution
requirements. The zbench and zig-clap development dependencies, used
only by the benchmark and CLI steps, are MIT-licensed.
