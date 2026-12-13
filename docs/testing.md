# Testing

This document specifies the test surfaces of sqlforge: the
command that runs each surface and what a failure means. A
change is verified when every applicable surface passes.

## Test suite

```sh
zig build test
zig build examples
```

`zig build test` runs the unit tests, the corpus tests,
the dialect tests, the round-trip tests, the
hostile-input and allocation-failure tests, the seeded
mutation property, and the regression suite. `zig build
examples` builds and runs the examples in `examples/`.

The corpus tests parse every committed corpus statement
and require the parse/print/parse invariant: printing a
parsed statement and reparsing the printed text yields an
equal AST. The dialect tests pin the dialect contract:
PostgreSQL-only constructs reject in SQLite mode and
parse in PostgreSQL mode.

## Differential checks

The differential harnesses compare sqlforge's
accept/reject verdict with the real engine - SQLite
through Python's `sqlite3` module, PostgreSQL through a
real server - and require accepted statements to satisfy
the round-trip invariant.

The PostgreSQL harness needs a PostgreSQL 19.0 server
(the pinned oracle version) and the psycopg driver:

```sh
zig build check-tool
uv run --python 3.12 --with 'psycopg[binary]' \
    python3 tools/pg_differential.py
```

It covers the hand-written PostgreSQL corpus and the
harvested regression shard under `tests/corpus/pg/`. The
PostgreSQL schema differential compares schema-checker
verdicts and result column names against the same oracle:
setup DDL executes in a rolled-back transaction, cases are
prepared with `PREPARE` (DDL and utility statements
execute under a savepoint; `SELECT INTO` and
`ON CONFLICT DO UPDATE` use `EXPLAIN`, where PostgreSQL
decides target existence and conflict-target inference):

```sh
zig build check-tool
uv run --python 3.12 --with 'psycopg[binary]' \
    python3 tools/pg_schema_differential.py
```
`--full` measures the complete harvest, including known
gaps (tools/pg_known_gaps.txt), and reports them as
unclassified divergences. The connection comes from
`SQLFORGE_PG_DSN`. The corpus regenerates with
`tools/extract_pg_regress.py --fetch`.

```sh
zig build check-tool
python3 tools/differential.py --dialect sqlite
python3 tools/schema_differential.py
python3 tools/corpus_differential.py \
    --corpus tests/corpus/sqlite_tcl \
    --divergences tools/tcl_divergences.txt
```

A divergence is a case where the verdicts differ. Every
divergence must be classified in the surface's divergence
list with a reason; the harnesses fail on any
unclassified divergence and print the offending statement
with both verdicts. Semantic restrictions SQLite enforces
during preparation (for example `ORDER BY` on a compound
arm, or an unknown table option) count as agreement:
sqlforge parses them and the schema checker reports them.

The committed corpora under `tests/corpus/` are the CI
surface. Each corpus regenerates with one command:

```sh
python3 tools/fetch_sqllogictest.py && python3 tools/extract_sqllogictest.py
python3 tools/extract_sqlite_tcl.py DIR
python3 tools/sqlsmith_differential.py --sqlsmith PATH --seed 20261211 --count 100000 --shard-dir tests/corpus/sqlsmith
python3 tools/sqlancer_harvest.py --seed 20261211 --seconds 600
```

[SQLsmith](https://github.com/anse1/sqlsmith) and
[SQLancer](https://github.com/sqlancer/sqlancer) are external
generators, run and never vendored; build or fetch them
outside the repository following their own documentation.

The PostgreSQL SQLsmith differential generates statements
against a rich scratch schema on the pinned oracle and
compares prepare-stage verdicts: sqlforge in PostgreSQL
mode with the round-trip invariant against the server's
parse-analysis verdict, obtained through pipelined
extended-protocol Parse requests. The run is sharded by
seed across worker processes; each shard records its seed,
count, and verdict totals in the run directory, and a
rerun skips finished shards.

```sh
zig build check-tool -Doptimize=ReleaseFast
uv run --python 3.12 --with 'psycopg[binary]' \
    python3 tools/pg_sqlsmith_differential.py \
    --sqlsmith PATH --seed 20261213 --count 200000 \
    --workers 4
```

Divergences classify in
`tools/pg_sqlsmith_divergences.txt` under the same rule as
the corpus differential: classification is reserved for
oracle-version or environment skew, and a form PostgreSQL
accepts and sqlforge rejects is a defect to fix, with the
minimized form added to the PostgreSQL corpus.

## Fuzzing and attack surfaces

```sh
zig build fuzz-scale        # seeded mutation fuzzing
zig build test-hostile      # hostile structure
zig build test-bounds       # resource bounds
zig build test-compile-fail # comptime hostile input
zig build fuzz-harness      # coverage-guided fuzz target
```

The mutation runner applies seeded mutations to corpus
statements; every mutation must produce a value or a
positioned diagnostic, and every accepted mutation must
satisfy the round-trip invariant. A failure prints the
mutation index and writes the input to
`mutation-failure.sql`; the same seed reproduces it.

The hostile-structure suite feeds deterministic
structural attacks (nesting beyond the documented bounds,
giant literals and identifiers, unterminated constructs,
NUL bytes and invalid UTF-8, operator soup); every case
must end in a positioned diagnostic or a round-tripping
parse. The resource-bounds suite measures work through a
counting allocator and requires linear scaling; no
assertion uses wall-clock time. The compile-fail suite
requires snippets under `tests/compile_fail/` to fail
compilation with the expected diagnostic: malformed DDL
in `comptimeSchema`, an unknown column and an aggregate
misuse in a checked query, and a 20,000-table DDL volume
that must hit the comptime limit with a clean error.

The coverage-guided harness (`tests/fuzz_harness.zig`)
exports `LLVMFuzzerTestOneInput` and runs under
libFuzzer with the seed files in `tests/fuzz_seeds/`:

```sh
clang++ -fsanitize=fuzzer,address -o sqlforge-fuzz zig-out/lib/libsqlforge-fuzz.a
./sqlforge-fuzz tests/fuzz_seeds -max_total_time=300
```

## Regressions

Every bug found by any surface above gets a regression
test in `tests/regressions/`, registered in
`tests/regressions.zig`. The file header names the bug,
the failing behavior, and the fix. A regression test is
valid only when it fails without the fix and passes with
it.
