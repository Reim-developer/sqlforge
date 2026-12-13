# Contributing

Thanks for contributing to sqlforge. This guide covers
building and testing, making a change, and how review
works. Participation is governed by the
[code of conduct](CODE_OF_CONDUCT.md). The public API is
specified in [docs/api.md](docs/api.md) and supported syntax
in [docs/grammar.md](docs/grammar.md).

## Building and testing

Requirements: Zig 0.17.0. The differential harnesses
additionally require Python 3 with the `sqlite3` module.

```sh
zig build test          # unit, corpus, round-trip, fuzz, and regression tests
zig build examples      # build and run the examples
```

The verification surfaces (differentials, corpus
regeneration, fuzzing at scale) are specified in
[docs/testing.md](docs/testing.md).

## Making a change

1. Branch from `master` with a scoped name:
   `feat/<area>-<slug>`, `fix/<slug>`, `test/<slug>`,
   `docs/<slug>`, `refactor/<slug>`, or `chore/<slug>`.
2. Keep each commit to one logical change. Unrelated
   changes belong in separate commits and, where
   separable, separate pull requests.
3. Format code with `zig fmt`.
4. Open a pull request against `master`, complete the
   template, and keep the branch up to date with
   `master`.

## Review

A change merges when CI is green and a reviewer
approves it. Reviewers judge what CI cannot: whether
the tests are adequate for the change, whether new
classified divergences name the dialect rule that
explains them (and never classify a defect away), the
documentation and versioning impact, and whether the
dialect scope is right. If you are unsure whether a
divergence is a rule difference or a bug, say so in
the pull request; that question is exactly what review
is for.

## Test-case policy

- Every bug fix includes a regression test under
  `tests/regressions/`, one file per case, named
  `NNN_Description.zig` with the next sequential
  number, registered in `tests/regressions.zig`. The
  file header names the bug, the failing behavior, and
  the fix. The test must fail without the fix and pass
  with it; check that before opening the pull request.
- Every feature includes tests for its new behavior:
  corpus cases, unit tests, or both, as fits the
  change. Grammar changes include statements that must
  parse and statements that must be rejected with
  positioned diagnostics where both sides exist.
- Every feature with a user-facing surface includes a
  runnable example under `examples/`. Examples are
  programs that show the feature in use; verification
  lives in the test suite.

## Commit messages

- An imperative subject line naming the change.
- A body of structured bullets, grouped by area,
  naming each change. No narrative.
- A `Signed-off-by:` trailer matching the author
  identity.

## Dialect discipline

- Dialect selection is explicit and required; no entry
  point guesses a dialect. New syntax lands behind the
  dialect seam (descriptor fields and clause-level
  hooks), scoped to the dialect or extension it
  belongs to, never as unscoped grammar growth.
- Every dialect needs an oracle: SQLite verdicts come
  from real SQLite through the differential harnesses.
  A construct that only one dialect accepts needs a
  corpus case and, where the differential sees it, a
  classified divergence stating the rule.
- Where dialects disagree on precedence or meaning,
  the resolution is recorded in
  [docs/grammar.md](docs/grammar.md).

## Major changes

Major changes (a new dialect, a grammar extension
beyond a single construct, any change to the public
API surface or its stability contract) need discussion
before implementation. Open an issue stating the
dialect scope, the syntax or API surface, and the
reference (dialect documentation or grammar) the
change follows. Implementation starts after the scope
is agreed in the issue.
