<!-- assets/card.png is a byte-identical copy of the site
     Open Graph card at playground/packages/site/public/og.png;
     update both together. -->
<p align="center">
  <img src="assets/card.png" alt="sqlforge - SQL parser library for Zig">
</p>

# sqlforge

[![CI](https://github.com/Reim-developer/sqlforge/actions/workflows/ci.yml/badge.svg)](https://github.com/Reim-developer/sqlforge/actions/workflows/ci.yml)
[![Zig 0.17.0](https://img.shields.io/badge/Zig-0.17.0-f7a41d)](https://ziglang.org/download/)
[![Playground](https://img.shields.io/badge/playground-live-2ea44f)](https://reim-developer.github.io/sqlforge/playground/)
[![Documentation](https://img.shields.io/badge/docs-online-blue)](https://reim-developer.github.io/sqlforge/)
[![License: Apache-2.0](https://img.shields.io/badge/license-Apache--2.0-blue)](LICENSE)

sqlforge is a SQL parser library for Zig. It parses SQL
into a typed abstract syntax tree (AST) with a source span
on every node, reports syntax failures as positioned
diagnostics, prints any accepted statement in a canonical
form with a parse/print/parse round-trip guarantee, and
extracts identifier occurrences with their syntactic roles
and spans. The parser runs in the browser in the
[playground](https://reim-developer.github.io/sqlforge/playground/).

The schema layer derives a schema from DDL at compile time
and checks queries against it, so the failures the engine
decides at prepare time - unknown tables, unknown columns,
arity errors, aggregate misuse - fail at compile time
instead of at runtime. Typing that the engine settles at
execution is not rejected; checking mirrors prepare
verdicts. The same validation core serves runtime checking
of dynamic SQL, returning structured diagnostics.
Constructs the checker does not validate are reported as
unchecked, never silently passed.

```zig
const schema = sqlforge.schema;
const People = schema.comptimeSchema(
    "CREATE TABLE people (id INTEGER PRIMARY KEY, name TEXT NOT NULL);",
);
const Q = People.check("SELECT id, name FROM people WHERE id = 1");
// Q.result_columns is known at comptime; Q.parse(allocator)
// re-parses the query at runtime for execution.
```

## Scope

> [!IMPORTANT]
> Dialect selection is explicit and required on every entry
> point; there is no default dialect.

| Dialect | Status |
| --- | --- |
| SQLite | Complete. Every statement form in the SQLite language documentation parses and round-trips through the canonical printer; the parser and schema differentials report no unclassified divergence from current SQLite. Where older SQLite versions differ from current SQLite, sqlforge follows current SQLite. |
| PostgreSQL | Complete. PostgreSQL 19.0 is fully supported at the parse and prepare-stage verdict boundary: every statement form parses and round-trips through the canonical printer, and schema derivation and checking under `schema.postgres` mirror PostgreSQL prepare-stage verdicts. Runtime behavior and installation state are out of scope by design. |
| MySQL | Partial. The `.mysql` dialect parses and prints the core DML and DDL surface against MySQL 9.7.4.1 LTS under the default `sql_mode`; the known-gap inventory (tools/mysql_known_gaps.txt), generated from the mysql-test harvest, lists every harvested statement whose verdict still differs from the oracle, and unimplemented forms fail with positioned diagnostics. Schema checking under `schema.mysql` is partial. |
| T-SQL | Planned. |

The supported grammar, limitations, and modeled schema
surface are specified in [docs/grammar.md](docs/grammar.md)
and [docs/schema.md](docs/schema.md). Zig 0.17.0 is
required (`minimum_zig_version` in `build.zig.zon`); there
are no runtime dependencies. While the major version is 0,
the API is unstable: a minor release may contain breaking
changes ([docs/stability.md](docs/stability.md)).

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
diagnostic that renders against the source text. Malformed
input never panics.

Documentation: [API](docs/api.md) -
[grammar](docs/grammar.md) - [schema](docs/schema.md) -
[CLI](docs/cli.md) - [performance](docs/performance.md) -
[testing](docs/testing.md) -
[stability](docs/stability.md) -
[examples](examples/) (`zig build examples`) -
[contributing](CONTRIBUTING.md) -
[code of conduct](CODE_OF_CONDUCT.md).

## License

Licensed under the Apache License, Version 2.0. See `LICENSE`
for the license text and `NOTICE` for attribution
requirements. The zbench and zig-clap development dependencies, used
only by the benchmark and CLI steps, are MIT-licensed.
