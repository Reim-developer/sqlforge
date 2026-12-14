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
unclassified divergences. The corpus regenerates with
`tools/extract_pg_regress.py --fetch`.

No harness carries an implicit oracle connection
default. Each endpoint comes from a flag or its
`SQLFORGE_*` environment variable, and a missing value
is a usage error naming the flag and variable to set:

| Endpoint | Flag | Environment variable |
| --- | --- | --- |
| PostgreSQL DSN | `--dsn` | `SQLFORGE_PG_DSN` |
| MySQL source checkout (harvest) | `--source` | `SQLFORGE_MYSQL_SOURCE` |
| MySQL server socket | `--socket` | `SQLFORGE_MYSQL_SOCKET` |
| SQLancer directory | `--sqlancer-dir` | `SQLFORGE_SQLANCER_DIR` |
| Tablespace directories | `--tablespace-dirs` | `SQLFORGE_PG_TABLESPACE_DIRS` |

The check binary defaults to `zig-out/bin/sqlforge-check`
(`sqlforge-check.exe` on Windows) and is overridable
with `--check-bin` on every differential harness.

The schema corpus tablespace cases name the server
directories `/tmp/sqlforge-ts-a` and
`/tmp/sqlforge-ts-b`; those are Unix-server corpus
cases. Against a server without those paths, pass
`--tablespace-dirs DIR_A,DIR_B` (or set
`SQLFORGE_PG_TABLESPACE_DIRS`) naming two empty
server-side directories, and the harness substitutes
them into the corpus statements.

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
python3 tools/sqlancer_harvest.py --sqlancer-dir DIR --seed 20261211 --seconds 600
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
zig build fuzz-harness      # coverage-guided fuzz target (SQLite)
zig build fuzz-harness-postgres # coverage-guided fuzz target (PostgreSQL)
```

The mutation runner applies seeded byte-level and
structure-aware mutations (keyword, operator, literal,
and identifier replacement, token deletion and
duplication, clause-fragment insertion, parenthesis
edits, token-boundary splices) to corpus statements.
Every mutation must produce a value or a positioned
diagnostic; every accepted mutation must satisfy the
round-trip invariant (equal ASTs, stable printed text,
comment-preserving round-trip), serialize to a valid
sqlforge.json schema v1 document, and pass through the
schema checker without an out-of-bounds diagnostic
span; every rejected mutation must serialize to a
valid failure document. A failure prints the dialect,
shard, and mutation index and writes the input to
`mutation-failure.sql`; the same seed reproduces it.

The runner takes a dialect, a worker count, and a
shard layout. Shard k of S runs a fixed slice of the
count from a derived seed, so shards run in parallel
across workers, reproduce standalone, and resume one
shard at a time:

```sh
zig build fuzz-scale -Dfuzz-dialect=postgres -Dfuzz-count=20000000 -Dfuzz-workers=4
zig build fuzz-tool
./zig-out/bin/sqlforge-mutation-fuzz --dialect postgres --count 20000000 --shards 16 --shard 3
./zig-out/bin/sqlforge-mutation-fuzz --dialect postgres --roundtrip-corpus
```

The last form round-trips every harvested corpus
statement in the dialect and reports exact accepted,
rejected, and statement counters. The PostgreSQL seed
pool is the printed form of every accepted statement
in the PostgreSQL corpora (basic, pg_only, keyword
names, setup schema, and the regression statement
shards), deduplicated.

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

The coverage-guided harnesses export
`LLVMFuzzerTestOneInput` and run under libFuzzer, one
per dialect so each session spends its budget on one
grammar. The SQLite harness
(`tests/fuzz_harness.zig`) uses the seed files in
`tests/fuzz_seeds/`; the PostgreSQL harness
(`tests/fuzz_harness_postgres.zig`) additionally
exercises the JSON serializer and the schema checker
and uses `tests/fuzz_seeds_postgres/`, harvested from
the PostgreSQL corpora by
`tools/harvest_postgres_fuzz_seeds.py`:

```sh
clang++ -fsanitize=fuzzer,address -o sqlforge-fuzz zig-out/lib/libsqlforge-fuzz.a
./sqlforge-fuzz tests/fuzz_seeds -max_total_time=300
clang++ -fsanitize=fuzzer,address -o sqlforge-fuzz-postgres zig-out/lib/libsqlforge-fuzz-postgres.a
./sqlforge-fuzz-postgres tests/fuzz_seeds_postgres -max_total_time=300
```

Zig's own `std.testing.fuzz` runner is not the
coverage route on the pinned toolchain: on Zig
0.17.0, `zig build test --fuzz` panics inside the std
fuzz runner itself on an empty generated input (a
minimal probe whose body only slices and returns
reproduces it), so coverage-guided fuzzing runs
through libFuzzer and clang, and the std fuzz entry
points run their seed corpora in normal test mode.

## Regressions

Every bug found by any surface above gets a regression
test in `tests/regressions/`, registered in
`tests/regressions.zig`. The file header names the bug,
the failing behavior, and the fix. A regression test is
valid only when it fails without the fix and passes with
it.
