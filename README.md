# sqlforge

sqlforge is a SQL parser library for Zig. It parses SQLite and
PostgreSQL core SQL into a typed abstract syntax tree (AST)
with a source span on every node, reports syntax failures as
positioned diagnostics, and prints any accepted statement in
a canonical form with a parse/print/parse round-trip
guarantee.

On top of the parser, the schema layer derives a schema from
DDL at compile time and checks queries against it, so unknown
tables, unknown columns, arity errors, and type mismatches
fail at compile time instead of at runtime:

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
passed. Checking follows SQLite type-affinity semantics by
default, with a strict PostgreSQL dialect available; the
dialect rules sit behind one seam so further dialects plug in
without checker changes. See
[docs/schema.md](docs/schema.md).
## Scope

Dialect status:

| Dialect | Status |
| --- | --- |
| SQLite | Complete. Every statement form in the SQLite language documentation parses and round-trips through the canonical printer, and the differential corpora report no unclassified divergence from SQLite (see [docs/grammar.md](docs/grammar.md)). |
| PostgreSQL | Core grammar. The constructs listed in [docs/grammar.md](docs/grammar.md) parse and round-trip; verification against a live PostgreSQL oracle is in progress. |
| MySQL | Planned. |
| T-SQL | Planned. |

- Dialects: SQLite and PostgreSQL core SQL in one grammar.
  Supported syntax, dialect differences, and limitations are
  specified in [docs/grammar.md](docs/grammar.md).
- Output: a typed AST (queries, data manipulation, data
  definition, transaction control, and utility statements)
  and schema-checked queries, specified in
  [docs/api.md](docs/api.md) and [docs/schema.md](docs/schema.md).
- Errors: `error.ParseError` with an optional positioned
  diagnostic. Malformed input never panics.
- Dependencies: none at runtime. Zig 0.17.0 is required.

## Usage

```zig
const sqlforge = @import("sqlforge");

var parsed = try sqlforge.parse(allocator, "SELECT id, name FROM people WHERE age > 18");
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
[docs/performance.md](docs/performance.md), and testing in
[docs/testing.md](docs/testing.md). Runnable examples
are in [examples/](examples/).

## Requirements

Zig 0.17.0. No runtime dependencies. The benchmark step uses
zbench, declared as a development-only dependency in
`build.zig.zon`.

## Verification

```sh
zig build test          # unit, corpus, round-trip, fuzz, and regression tests
zig build examples      # build and run the examples
zig build check-tool    # differential check tool
python3 tools/differential.py   # accept/reject vs real SQLite
python3 tools/schema_differential.py  # schema verdicts vs real SQLite
python3 tools/gen_differential.py   # generated SQL vs real SQLite
zig build fuzz-scale    # seeded mutation fuzzing at scale
zig build bench         # benchmarks (see docs/performance.md)
```

Contribution requirements are specified in
[CONTRIBUTING.md](CONTRIBUTING.md).

## License

Licensed under the Apache License, Version 2.0. See `LICENSE`
for the license text and `NOTICE` for attribution
requirements. The zbench development dependency, used only by
the benchmark step, is MIT-licensed.
