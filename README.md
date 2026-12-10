# sqlforge

A SQL parser for Zig. sqlforge parses SQLite and PostgreSQL
core SQL into a typed abstract syntax tree with source spans on
every node, positioned error diagnostics, and a canonical
printer with a parse/print/parse round-trip guarantee.

The parser is the foundation for compile-time schema-checked
query validation: a schema derived from DDL at compile time
against which queries are checked, so unknown tables, unknown
columns, and type mismatches fail at compile time instead of at
runtime. Version 0.1.0 ships the parser; the schema layer
builds on its AST.

## Usage

```zig
const sqlforge = @import("sqlforge");

var parsed = try sqlforge.parse(allocator, "SELECT id, name FROM people WHERE age > 18");
defer parsed.deinit();

const stmt = &parsed.statements[0];
const core = stmt.kind.query.body.kind.select;
// core.items, core.from, core.where, ... are typed AST nodes.
```

Parse failures return `error.ParseError`; the `WithDiagnostic`
entry points also produce a positioned diagnostic that renders
against the source text. The full API is specified in
[docs/api.md](docs/api.md), the supported grammar in
[docs/grammar.md](docs/grammar.md), and benchmarking in
[docs/performance.md](docs/performance.md). Runnable examples
are in [examples/](examples/).

## Requirements

Zig 0.17.0. No runtime dependencies. The benchmark step uses
zbench, vendored under `vendor/zbench` as a development-only
dependency.

## Verification

```sh
zig build test          # unit, corpus, round-trip, fuzz, regression tests
zig build examples      # build and run the examples
zig build check-tool    # differential check tool
python3 tools/differential.py   # accept/reject vs real SQLite
zig build bench         # zbench throughput + allocation counts
```

## License

Licensed under the Apache License, Version 2.0. See `LICENSE`
for the license text and `NOTICE` for attribution
requirements. The vendored zbench copy under `vendor/zbench`
is MIT-licensed; see `vendor/zbench/LICENSE`.
