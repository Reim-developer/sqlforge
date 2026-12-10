## Summary

<!-- One paragraph: what this change does and why. -->

## Dialect scope

<!-- sqlforge parses SQL fragments per dialect and feature set.
     State exactly which dialect surface this touches. -->

- Dialect(s): SQLite / PostgreSQL / standard SQL / all
- Feature area: lexer / expression grammar / SELECT / DML / DDL /
  window functions / types / other
- PostgreSQL extension or version-specific syntax: none / name it

## Verification

- [ ] `zig build test` passes
- [ ] Corpus cases added or updated in `tests/corpus` for every
      grammar change (accept and reject sides)
- [ ] `python3 tools/differential.py` passes with 0 unclassified
      divergences; new divergences classified in
      `tools/divergences.txt` with a reason
- [ ] Round-trip invariant holds (parse/print/parse AST equality)
- [ ] New bug fixes carry a regression test in
      `tests/regressions/` that fails without the fix
- [ ] Docs updated (`docs/grammar.md`, `docs/api.md`) when the
      accepted syntax or public API changes

## Notes for reviewers

<!-- Tricky precedence decisions, oracle disagreements between
     SQLite and PostgreSQL, or known limitations. -->
