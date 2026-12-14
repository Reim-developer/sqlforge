# Benchmarking guide

This document specifies how sqlforge performance is measured:
the workloads, the exact commands, the environment to record,
and the comparison methodology. It contains no measured
results; results vary by device and belong in the change
description that reports them.

## Workloads

`zig build bench` runs four workloads through zbench:

| Workload | Input |
| --- | --- |
| parse accept corpus | `tests/corpus/accept/basic.sql` (SQLite-oriented statements) |
| parse tcl corpus | `tests/corpus/sqlite_tcl/statements-00.sql` (SQLite TCL statements, parsed one by one) |
| parse typical query | One representative join/aggregate query, embedded in `bench/parse_bench.zig` |
| round-trip accept corpus | Parse, print, and reparse the accept corpus |

After the timed runs, the bench prints allocation counts for
one accept-corpus parse and one typical-query parse, measured
with a counting allocator: allocation calls, allocated bytes,
and calls per statement. Small-buffer changes are evaluated
by allocation counts; algorithmic changes are evaluated by
time.

## Commands

```sh
zig build bench
```

The bench executable and the library modules it imports are
built in ReleaseFast regardless of the build's optimize
option. To run a single workload repeatedly,
use zbench's filtering through the bench binary arguments
(`--help` lists them).

The following correctness gates must pass before a
measurement is reported:

```sh
zig build test
zig build check-tool
python3 tools/differential.py
```

## Environment to record

Record with every reported measurement:

- CPU model and core count, memory size.
- Operating system and version.
- Zig version (`zig version`).
- The sqlforge commit measured.
- Whether the machine was otherwise idle.

## Comparison methodology

- Compare before/after in the same session on the same
  machine, alternating runs when practical.
- Report the zbench average and spread (the `time/run` column),
  not a single run.
- A change counts as an improvement only when the improvement
  exceeds run-to-run spread on the same session and the
  correctness gates above still pass.
- Allocation-count changes are exact (no spread) and may be
  reported as integers.
- Throughput in statements per second or megabytes per second
  is derived: divide the workload's statement count or input
  byte count by the measured time per run. State the derived
  quantity and its inputs when reporting it.

## Design guarantees

Device-independent properties the implementation maintains:

- Lexing is a single left-to-right pass; token text borrows the
  source (no per-token allocation).
- Keyword classification is a comptime hash-table lookup run
  once per word token during lexing and cached on the token;
  parser keyword checks read the cached value.
- Expression parsing is Pratt parsing: each token is consumed
  once, and operator dispatch is table-driven.
- Statement dispatch is a comptime handler table indexed by
  leading keyword.
- Identifier interning is one hash-map lookup per name;
  repeated names cost no additional storage.
- Usually-small AST child lists use inline storage
  (`SmallVector`) and allocate only past their inline capacity.
- Parsing allocates from one arena; `deinit` releases the
  whole parse in time proportional to the arena's chunk count.
