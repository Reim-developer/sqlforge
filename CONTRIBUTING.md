# Contributing

## Workflow

All changes land through feature branches and pull requests.
Direct commits to `master` are reserved for release mechanics.

1. Branch from `master` with a scoped name:
   `feat/<area>-<slug>`, `fix/<slug>`, `chore/<slug>`.
2. Keep one logical change per commit. Commit messages use
   imperative subjects with structured bullets and a
   `Signed-off-by:` trailer.
3. Open a pull request and complete the template, including the
   dialect scope section. sqlforge parses SQL fragments per
   dialect and feature set, so every grammar change must state
   which dialect surface it touches.

## Verification bar

A pull request is mergeable when all of the following hold:

- `zig build test` passes on Linux and Windows in CI.
- Every grammar change carries corpus cases on both sides:
  statements that must parse and statements that must be
  rejected with positioned diagnostics.
- The differential gate (`python3 tools/differential.py`)
  reports 0 unclassified divergences against real SQLite.
  PostgreSQL-only syntax is verified against the curated
  corpus and recorded as classified divergences with reasons.
- The round-trip invariant holds: parse, print, and re-parse
  yield structurally equal ASTs.
- Bug fixes include a regression test under
  `tests/regressions/` that fails without the fix, registered
  in `tests/regressions.zig` so the aggregated regressions
  target runs it.

## Dialect discipline

SQLite is the live differential oracle. PostgreSQL syntax that
SQLite rejects is accepted only with a corpus case and a
classified divergence. Where the two dialects disagree on
precedence or meaning, the chosen behavior and its rationale
are recorded in `docs/grammar.md`. Extension syntax (for
example PostgreSQL contrib extensions) is added per extension,
never as unscoped grammar growth.
