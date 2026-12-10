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
the dialect tests, the round-trip tests, the
hostile-input and allocation-failure tests, the seeded
mutation property, and the regression suite. `zig build
examples` builds and runs the examples.

The corpus tests parse every committed corpus statement
and require the parse/print/parse invariant: printing a
parsed statement and reparsing the printed text yields
an equal AST. The dialect tests pin the dialect
contract: PostgreSQL-only constructs reject in SQLite
mode, and selecting `.postgres` returns
`error.NotImplemented`.

## Differential verification

Every differential compares sqlforge's accept/reject
verdict (SQLite mode) with real SQLite through Python's
`sqlite3` module, and requires accepted statements to
satisfy the round-trip invariant. A divergence is a
case where the verdicts differ. Every divergence must
be classified in the surface's divergence list with a
reason; the harnesses fail on any unclassified
divergence. Semantic restrictions SQLite enforces
during preparation (for example `ORDER BY` on a
compound arm, or an unknown table option) count as
agreement: sqlforge parses them and the schema checker
reports them.

```sh
zig build check-tool
python3 tools/differential.py --dialect sqlite
python3 tools/schema_differential.py
```

`tools/differential.py` runs the curated accept and
reject corpora and the committed SQLLogicTest shards.
The PostgreSQL corpus under `tests/corpus/pg/` is parked
future material and takes no part in any gate.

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
`tests/corpus/sqllogictest/full/` (not committed). The
full run is a local regeneration command; CI runs the
committed shards.

### SQLite TCL corpus

Statements extracted from SQLite's public TCL test
files (`test/*.test` in the SQLite source distribution)
live in `tests/corpus/sqlite_tcl/`. Regenerate with:

```sh
python3 tools/extract_sqlite_tcl.py DIR
python3 tools/corpus_differential.py \
    --corpus tests/corpus/sqlite_tcl \
    --divergences tools/tcl_divergences.txt
```

The extractor reads `execsql`, `do_execsql_test`,
`do_catchsql_test`, `catchsql`, and `db eval` SQL
strings, skips statements with TCL substitutions or
template placeholders, and deduplicates. The oracle
runs each statement in an isolated worker process, so
statements that crash or corrupt a scratch database
cannot contaminate later verdicts.

### SQLsmith corpus

SQLsmith (anse1/sqlsmith) generates SELECT and DML
statements against a rich scratch schema. SQLsmith is
run, never vendored; build it outside the repository:

```sh
git clone https://github.com/anse1/sqlsmith
cmake -S sqlsmith -B sqlsmith-build
cmake --build sqlsmith-build
python3 tools/sqlsmith_differential.py \
    --sqlsmith sqlsmith-build/sqlsmith \
    --seed 20261211 --count 100000 \
    --shard-dir tests/corpus/sqlsmith
```

The committed shards are the CI surface. The local
full-scale run repeats the differential across seeds
until the cumulative statement count reaches the
target in the release notes; the harness reports the
actual generated count per seed. Divergences classify
in `tools/sqlsmith_divergences.txt`.

### SQLancer corpus

SQLancer's SQLite provider generates DDL and utility
statements (virtual tables, pragmas, triggers,
transactions, ALTER, REINDEX, ANALYZE, VACUUM,
EXPLAIN) that the other generators do not reach.
SQLancer is run, never vendored. Fetch the release jar
and its runtime dependencies outside the repository:

```sh
curl -sL -o sqlancer.jar \
    https://github.com/sqlancer/sqlancer/releases/download/v2.0.0/sqlancer-2.0.0.jar
curl -sLO https://repo1.maven.org/maven2/com/beust/jcommander/1.82/jcommander-1.82.jar
curl -sLO https://repo1.maven.org/maven2/org/xerial/sqlite-jdbc/3.45.3.0/sqlite-jdbc-3.45.3.0.jar
curl -sLO https://repo1.maven.org/maven2/org/slf4j/slf4j-api/2.0.9/slf4j-api-2.0.9.jar
python3 tools/sqlancer_harvest.py --seed 20261211 --seconds 600
python3 tools/corpus_differential.py \
    --corpus tests/corpus/sqlancer \
    --divergences tools/sqlancer_divergences.txt
```

### Generator coverage audit

There is no hand-written statement generator. A
coverage audit of the documented SQLite forms against
the SQLsmith, SQLancer, and TCL harvests found every
form present in at least one harvest, so the harvested
corpora carry the generation surface. The audit is
repeated when a dialect or a harvest source is added:
a form absent from every harvest reopens the question
of a hand generator for exactly that form.

## Mutation fuzzing

```sh
zig build fuzz-scale
```

The mutation runner (`tools/mutation_fuzz.zig`) applies
seeded mutations to corpus statements (the accept
corpus and the first TCL and SQLsmith shards): byte
flips, truncations, span deletions and duplications,
token swaps, splices, nesting bombs, and byte garbage.
Every mutation must produce a value or a positioned
diagnostic, and every accepted mutation must satisfy
the round-trip invariant. The default run performs
1,000,000 mutations; `-Dfuzz-count` and `-Dfuzz-seed`
select other runs. A failure prints the mutation index
and writes the input to `mutation-failure.sql`; the
same seed reproduces it.

The test suite runs a bounded seeded subset of the
same property (`tests/fuzz_test.zig`), so ordinary test
runs stay fast.

## Continuous integration

The `fuzz` CI job runs the mutation runner at
5,000,000 mutations and the corpus differentials
(SQLLogicTest shards, TCL, SQLsmith, SQLancer) at
committed scale. Full-scale local runs (the complete
SQLLogicTest set, multi-seed SQLsmith) remain
regeneration commands, documented above.

## Regressions

Every bug found by any surface above gets a regression
test in `tests/regressions/`, registered in
`tests/regressions.zig`. The file header names the bug,
the failing behavior, and the fix. A regression test is
valid only when it fails without the fix and passes
with it.
