# Stability policy

This document specifies what sqlforge versions promise and
what counts as the API surface those promises cover.

## Versioning

sqlforge follows Semantic Versioning. While the major
version is 0, the API is unstable: a minor release
(`0.x.0`) may contain breaking changes, and a patch release
(`0.x.y`) contains only fixes that do not break the API
surface defined below. Every breaking change is listed in
[CHANGELOG.md](../CHANGELOG.md) under the release that
introduces it, with the migration stated where a mechanical
one exists.

Three versions evolve independently: the library
version (this document), the CLI version reported by
`sqlforge --version`, and the JSON document schema
version. The CLI follows the same Semantic Versioning
rules against the CLI surface below; a library release
does not by itself change the CLI version, and a JSON
schema change increments `schema_version` whether or
not either of the other versions moves.

## API surface

The API surface is:

- The public declarations reachable from the `sqlforge`
  root module (`src/root.zig`), including the `ast`,
  `schema`, `utils`, `walk`, `span`, `diag`, `diagnostic`,
  and `interner` submodules it re-exports: type names, field names and
  types, function signatures, and error sets.
- The diagnostic kinds: parse `Diagnostic.Kind` values and
  schema `DiagnosticKind` values, and the verdict each kind
  represents. Diagnostic message text is not part of the
  surface and may change in any release.
- The printer's canonical form: for a statement the parser
  accepts, the printed text is stable within a minor
  release line. A change to canonical output is a breaking
  change.
- The JSON document schema (`sqlforge.json`): the
  document members, node/variant shapes, and the
  `schema_version` value. A shape change increments
  `schema_version` and is a breaking change.
- The CLI surface documented in
  [cli.md](cli.md): subcommands, flags, exit codes,
  and the stdout document contract. CLI 0.1.0
  stabilizes the SQLite surface first: `--type
  sqlite` is the supported dialect, and any other
  dialect name is an unsupported diagnostic until a
  later CLI release adds it.
- Accept/reject verdicts: a change that flips the verdict
  for input a dialect's grammar decides is a breaking
  change, except where the change corrects a verdict to
  match the dialect's reference engine; corrections are
  listed as fixes in the changelog.

Anything not listed - internal modules not re-exported by
the root module, test tooling under `tools/`, and the
check tool's command-line interface - is not API surface
and may change without notice.

## The 1.0 criterion

Version 1.0.0 is a stability decision, not a feature
milestone: it is cut when the SQLite surface has run a
full release cycle without a verdict-correcting fix, and
the API surface above is frozen from that point. After
1.0.0, breaking changes require a major release.

## Open question: PostgreSQL surface widening

Whether widening the implemented PostgreSQL surface -
accepting a form that previously rejected as outside the
implemented surface, as the PostgreSQL DDL object forms
did - counts as a breaking change under the verdict rule
above, or as an additive change, is an open question. No
policy is stated here until it is decided; changelog
entries record each widening either way.

The implemented PostgreSQL surface is gated against
PostgreSQL 19.0, in syntax and prepare-stage verdicts;
runtime behavior is out of scope. It covers every
harvested PostgreSQL 19.0 regression statement of the
files the corpus extractor pins (the known-gap
inventory of tools/pg_known_gaps.txt is empty), the
base-type form of `CREATE TYPE` with its full generic
option list, and the PostgreSQL 17 SQL/JSON query and
table forms and `MERGE` match qualifiers. That is not
complete PostgreSQL support: forms outside the
implemented surface reject as specified in
docs/grammar.md, and the non-goals named there and in
docs/schema.md (function bodies unchecked, installation
properties unchecked with an inventory entry, and the
remaining unchecked constructs) stand.
