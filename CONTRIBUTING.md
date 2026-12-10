# Contributing

This document specifies how to build and test sqlforge, how to
make a change, how review works, and the requirements a change
must meet. The public API is specified in
[docs/api.md](docs/api.md); supported syntax is specified in
[docs/grammar.md](docs/grammar.md).

## Building and testing

Requirements: Zig 0.17.0. The differential harness additionally
requires Python 3 with the `sqlite3` module.

```sh
zig build test          # unit, corpus, round-trip, fuzz, and regression tests
zig build examples      # build and run the examples
zig build check-tool    # build the differential check tool
python3 tools/differential.py   # accept/reject verdicts vs real SQLite
python3 tools/schema_differential.py  # schema checker vs real SQLite
zig build bench         # benchmarks (see docs/performance.md)
```

## Making a change

1. Branch from `master` with a scoped name:
   `feat/<area>-<slug>`, `fix/<slug>`, `test/<slug>`,
   `docs/<slug>`, `refactor/<slug>`, or `chore/<slug>`.
   Direct commits to `master` are reserved for release
   mechanics.
2. Keep each commit to one logical change. Unrelated changes
   belong in separate commits and, where separable, separate
   pull requests.
3. Format code with `zig fmt`. CI checks formatting.
4. Open a pull request against `master` and complete the
   template, including the dialect scope section. Keep the
   branch up to date with `master`.

## Review

Review evaluates whether a change meets the requirements
below. CI status is evidence for the machine-enforced tier;
the reviewer-verified tier is judged by the reviewer. A change
is mergeable when every CI job is green and the reviewer
accepts the reviewer-verified items.

### Machine-enforced checks

These checks run in CI and must be green:

| Check | CI job | Requirement |
| --- | --- | --- |
| Format | `test` | `zig fmt --check` passes. |
| Test matrix | `test` | `zig build test` passes on Linux and Windows. |
| Examples | `test` | `zig build examples` passes. |
| Bench build | `test` | `zig build bench` builds. |
| Differential | `differential` | `python3 tools/differential.py` reports 0 unclassified divergences. |
| Schema differential | `differential` | The schema checker differential reports 0 unclassified divergences. |

The test suite includes the round-trip invariant (parse,
print, and re-parse yield structurally equal ASTs) and the
seeded fuzz subset; both are part of `zig build test`.

### Reviewer-verified items

CI cannot judge these; the reviewer verifies them:

- Divergence classification quality: every new classified
  divergence names the dialect rule that explains it, and no
  divergence is classified to hide a defect.
- Regression teeth: each regression test fails without its
  fix and passes with it.
- Test adequacy: changed behavior carries tests (see the
  test-case policy below).
- Documentation and versioning impact: user-visible changes
  update the reference documents and `CHANGELOG.md`, and
  breaking changes are identified as breaking.
- Dialect scope: the change states which dialect surface it
  touches, and extension syntax is scoped to its extension.

## Test-case policy

- Every bug fix includes a regression test under
  `tests/regressions/`, one file per case, named
  `NNN_Description.zig` with the next sequential number. The
  file header names the bug, the failing behavior, and the
  fix. Register the file in `tests/regressions.zig` so the
  aggregated regressions target runs it. The test must fail
  without the fix and pass with it.
- Every feature includes tests for its new behavior: corpus
  cases, unit tests, or both, as fits the change. Grammar
  changes include statements that must parse and statements
  that must be rejected with positioned diagnostics where
  both sides exist.
- Every feature includes a runnable example under
  `examples/` when the feature has a user-facing surface.
  Examples are programs; verification lives in the test
  suite.

## Commit messages

Commit messages use the Linux kernel style:

- An imperative subject line naming the change.
- A body of structured bullets, grouped by area, naming each
  change. No narrative.
- A `Signed-off-by:` trailer matching the author identity.

## Dialect discipline

- SQLite is the live differential oracle. PostgreSQL syntax
  that SQLite rejects is accepted only with a corpus case and
  a classified divergence stating the rule.
- Where SQLite and PostgreSQL disagree on precedence or
  meaning, the chosen behavior is recorded in
  `docs/grammar.md`.
- Extension syntax (for example PostgreSQL contrib
  extensions) is added per extension, never as unscoped
  grammar growth.

## Major changes

The following are major changes: a new dialect, a grammar
extension beyond a single construct, and any change to the
public API surface or its stability contract.

Major changes require discussion before implementation: open
an issue stating the dialect scope, the syntax or API
surface, and the reference (dialect documentation or grammar)
the change follows. Implementation starts after the scope is
agreed in the issue.
