# Changelog

## 0.1.0

First release: the parser foundation.

### Added

- Lexer for SQLite and PostgreSQL core SQL: keywords,
  quoted/bracket/backtick identifiers, `''` strings,
  `E'...'` escapes, dollar-quoted strings, `X'...'` blobs,
  bit strings, radix and exponent numbers, nested block
  comments, and `?` / `?NNN` / `$1` / `:name` / `@name` /
  `$name` parameters. Every token carries a source span;
  lexer failures are positioned diagnostics.
- Typed AST with source spans on every node: queries (joins,
  CTEs, set operations, window functions, CASE, CAST,
  subqueries), INSERT/UPDATE/DELETE with ON CONFLICT and
  RETURNING, DDL (CREATE TABLE/INDEX/VIEW/TRIGGER, DROP,
  ALTER TABLE), transactions, EXPLAIN, and PRAGMA.
- Recursive-descent statement parser with Pratt expression
  parsing and table-driven operator and statement dispatch.
  Hostile input terminates with a positioned error; nesting
  past the depth limit is a `too_deep` diagnostic.
- Canonical printer with a tested parse/print/parse
  round-trip invariant.
- Identifier interning: AST names are small integer ids
  resolved through the parse's interner.
- Small-buffer primitives (`SmallVector`, `SsoString`) used
  for usually-small AST child lists and interned names.
- Comptime AST traversal helpers (`walkNodes`, `walkExprs`,
  `countExprs`, `findExpr`).
- Verification: differential accept/reject harness against
  real SQLite, corpus round-trip tests, seeded mutation
  fuzzing, hostile-input and allocation-failure tests.
- Examples for parsing, round-tripping, error reporting, and
  AST walking; zbench benchmarks with allocation counts.
