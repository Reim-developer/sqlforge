## What is this pull request for?

<!-- One or two sentences: the change and the reason for it. -->

## Impact

<!-- What changes for users of the library: new syntax accepted,
     diagnostics changed, API changed, performance changed. -->

- Backward compatibility: compatible / breaking
- If breaking: what breaks, and how should users migrate?

## Dialect scope

<!-- sqlforge parses SQL fragments per dialect and feature set.
     State exactly which dialect surface this touches. -->

- Dialect(s): SQLite / PostgreSQL / standard SQL / all
- Feature area: lexer / expression grammar / SELECT / DML / DDL /
  window functions / types / other
- PostgreSQL extension or version-specific syntax: none / name it

## Notes for reviewers

<!-- Items CI cannot judge: precedence decisions where SQLite
     and PostgreSQL disagree, oracle disagreements, deliberate
     limitations, and follow-ups left out of this change. -->
