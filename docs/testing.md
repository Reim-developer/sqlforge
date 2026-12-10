# Testing

This document specifies the verification surfaces of
sqlforge: what each check establishes, the command that
runs it, and the inputs it consumes. A change is verified
when every applicable surface passes with zero
unclassified divergences.

## Test suite

```sh
zig build test
zig build examples
```

`zig build test` runs the unit tests, the corpus tests,
the round-trip tests, the hostile-input and
allocation-failure tests, the seeded mutation property,
and the regression suite. `zig build examples` builds
and runs the examples.

The corpus test parses every committed corpus statement
and requires the parse/print/parse invariant: printing
a parsed statement and reparsing the printed text yields
an equal AST. Statements the parser must reject are
listed in `tests/corpus/sqllogictest/known_reject.txt`;
the test requires the rejected set to match that list
exactly.

## Differential verification

```sh
zig build check-tool
python3 tools/differential.py
```

The differential harness compares sqlforge's
accept/reject verdict with real SQLite (through Python's
`sqlite3` module) for every corpus statement: the
accept, PostgreSQL, and reject corpora and the committed
SQLLogicTest shards. A divergence is a case where the
verdicts differ. Every divergence must be classified in
`tools/divergences.txt` with a reason; the harness
fails on any unclassified divergence. The final line
reports `cases`, `agree`, `classified`, and
`unclassified` counts.

### SQLLogicTest corpus

The committed shards in `tests/corpus/sqllogictest/`
contain every deduplicated statement from the
hand-written SQLLogicTest files and a deterministic
hash sample of the generated files. The full extracted
set is produced by:

```sh
python3 tools/fetch_sqllogictest.py
python3 tools/extract_sqllogictest.py
python3 tools/differential.py --full
```

The fetch script downloads the pinned corpus revision
into `.cache/`; the extraction script writes the
committed shards and the full set under
`tests/corpus/sqllogictest/full/` (not committed).

### Grammar-based generation

```sh
python3 tools/gen_differential.py
```

The generator (`tools/gen_sql.py`) produces seeded,
structurally plausible SQL with dialect tags and
controlled corruptions. The harness batches generated
statements through one SQLite connection and the check
tool. PostgreSQL-tagged constructs that SQLite rejects
are classified by tag; remaining divergences must match
a reason in `tools/gen_divergences.txt`. Accepted
statements must also satisfy the round-trip invariant.
The default run generates 1,000,000 statements;
`--seed` and `--count` select other runs.

SQLite reports some semantic errors during parsing
(for example an unsupported frame specification or a
non-constant default). Such an error can mask a later
syntax error in the same statement: the harness
classifies those cases separately when sqlforge's
diagnostic points at the end of the input.

## Mutation fuzzing

```sh
zig build fuzz-scale
```

The mutation runner (`tools/mutation_fuzz.zig`) applies
seeded mutations to corpus statements: byte flips,
truncations, span deletions and duplications, token
swaps, splices, nesting bombs, and byte garbage. Every
mutation must produce a value or a positioned
diagnostic, and every accepted mutation must satisfy
the round-trip invariant. The default run performs
1,000,000 mutations; `-Dfuzz-count` and `-Dfuzz-seed`
select other runs. A failure prints the mutation index
and writes the input to `mutation-failure.sql`; the
same seed reproduces it.

The test suite runs a bounded seeded subset of the
same property (`tests/fuzz_test.zig`), so ordinary test
runs stay fast.

## Regressions

Every bug found by any surface above gets a regression
test in `tests/regressions/`, registered in
`tests/regressions.zig`. The file header names the bug,
the failing behavior, and the fix. A regression test is
valid only when it fails without the fix and passes
with it.
