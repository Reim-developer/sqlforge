#!/usr/bin/env python3
"""Grammar-based differential: generated SQL vs real SQLite.

Generates seeded statements with tools/gen_sql.py, compares
sqlforge and SQLite accept/reject verdicts, and verifies
the parse/print/parse round-trip invariant for every
statement sqlforge accepts.

Classification:
  - Verdicts agree: agree.
  - sqlforge accepts, SQLite rejects, and the statement
    carries PostgreSQL tags from the generator:
    classified (postgresql construct).
  - Round-trip failure: always a bug, reported
    unclassified.
  - Anything else: must match tools/gen_divergences.txt
    (regex :: reason) or it is unclassified and the run
    fails.

Usage:
    python3 tools/gen_differential.py [--seed N]
        [--count N] [--corrupt-rate F] [--check-bin PATH]

The scale run is --count 1000000. Verdicts batch through
one SQLite connection (EXPLAIN oracle) and one sqlforge
check process per slice.
"""

import argparse
import sqlite3
import subprocess
import sys
import time
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "tools"))

from differential import (  # noqa: E402
    classify,
    load_divergences,
    sqlite_verdict_multi,
)
from gen_sql import Generator  # noqa: E402

SCHEMA = [
    "CREATE TABLE t (a INTEGER, b TEXT, c REAL, d BLOB)",
    "CREATE TABLE u (x INTEGER, y TEXT)",
    "CREATE TABLE people (id INTEGER PRIMARY KEY, name TEXT, age INTEGER, salary REAL)",
    "CREATE TABLE posts (id INTEGER, author_id INTEGER, title TEXT, body TEXT)",
    "CREATE TABLE kv (k TEXT PRIMARY KEY, v TEXT)",
    "CREATE INDEX idx1 ON t (a)",
    "CREATE VIEW v_users AS SELECT id, name FROM people",
]


def sqlforge_batch(check_bin: str, stmts: list[str]):
    """Return (accepted, roundtrip_ok, detail) per statement."""
    payload = "\n--#\n".join(stmts)
    proc = subprocess.run(
        [check_bin, "--batch", "--multi", "--roundtrip", "--dialect", "sqlite"],
        input=payload.encode(),
        capture_output=True,
        timeout=3600,
    )
    lines = proc.stdout.decode().splitlines()
    if len(lines) != len(stmts):
        raise RuntimeError(
            f"batch verdict count {len(lines)} != {len(stmts)}"
        )
    out = []
    for line in lines:
        if line == "OK":
            out.append((True, True, "ok"))
        elif line.startswith("ERR roundtrip"):
            out.append((True, False, line[4:]))
        else:
            out.append((False, True, line[4:] if line.startswith("ERR ") else line))
    return out


def load_gen_divergences():
    path = ROOT / "tools" / "gen_divergences.txt"
    entries = []
    if path.exists():
        import re

        for raw in path.read_text().splitlines():
            line = raw.strip()
            if not line or line.startswith("#"):
                continue
            pattern, _, reason = line.partition(" :: ")
            entries.append((re.compile(pattern), reason))
    return entries


# SQLite raises some semantic errors while parsing
# (window DISTINCT, frame rules, collation lookup,
# foreign-key and generated-column checks, trigger
# header validation). Such an error masks a syntax
# error later in the statement: the oracle reports the
# semantic error and never reaches the syntax error
# sqlforge reports. A divergence is classified as
# masked only when sqlforge's diagnostic points past
# the construct that raised the semantic error; a
# diagnostic at or before that construct is not
# explained by masking and stays unclassified.
MASKING_CONSTRUCTS = [
    ("DISTINCT is not supported for window functions", r"\bDISTINCT\b"),
    ("IN(...) element has", r"\bIN\s*\("),
    ("unsupported frame specification", r"\b(ROWS|RANGE|GROUPS)\b"),
    ("no such collation sequence", r"\bCOLLATE\s+\w+"),
    ("should reference only one column", r"\bREFERENCES\b"),
    ("AUTOINCREMENT is only allowed", r"\bAUTOINCREMENT\b"),
    ("more than one primary key", r"\bPRIMARY\s+KEY\b"),
    ("error in generated column", r"\b(GENERATED|AS)\s*\("),
    ("is not constant", r"\bDEFAULT\b"),
    ("cannot create INSTEAD OF trigger", r"\bBEGIN\b"),
    ("cannot use DEFAULT on a generated column", r"\bDEFAULT\b"),
    ("generated columns cannot be part of", r"\b(GENERATED|AS)\s*\("),
    ("duplicate column name", r"\(\s*(\w+)\s*,\s*\1\s*\)"),
]


def masked_reason(sql: str, sf_detail: str, sqlite_detail: str):
    import re as _re

    mpos = _re.match(r"1:(\d+):", sf_detail)
    if not mpos:
        return None
    sf_pos = int(mpos.group(1)) - 1
    for marker, pattern in MASKING_CONSTRUCTS:
        if marker not in sqlite_detail:
            continue
        m = _re.search(pattern, sql, _re.IGNORECASE)
        if m is None:
            continue
        construct_pos = m.start()
        if marker == "more than one primary key":
            second = _re.search(pattern, sql[m.end():], _re.IGNORECASE)
            if second is not None:
                construct_pos = m.end() + second.start()
        if sf_pos > construct_pos:
            return (
                "sqlite parse-time semantic error masks a "
                "later syntax error"
            )
        return None
    return None


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--seed", type=int, default=20261210)
    parser.add_argument("--count", type=int, default=1000000)
    parser.add_argument("--corrupt-rate", type=float, default=0.04)
    parser.add_argument(
        "--check-bin",
        default=str(ROOT / "zig-out" / "bin" / "sqlforge-check"),
    )
    args = parser.parse_args()

    print(f"sqlite3 library version: {sqlite3.sqlite_version}")
    print(
        f"seed={args.seed} count={args.count} "
        f"corrupt_rate={args.corrupt_rate}"
    )
    divergences = load_gen_divergences()
    con = sqlite3.connect(":memory:", isolation_level=None)
    for stmt in SCHEMA:
        con.execute(stmt)

    gen = Generator(args.seed, args.corrupt_rate)
    agree = 0
    classified = 0
    classified_by_reason: dict[str, list[str]] = {}
    unclassified: list[str] = []
    roundtrip_failures: list[str] = []
    total = 0
    started = time.monotonic()

    slice_size = 10000
    remaining = args.count
    while remaining > 0:
        n = min(slice_size, remaining)
        remaining -= n
        batch = [gen.statement() for _ in range(n)]
        stmts = [sql for sql, _ in batch]
        verdicts = sqlforge_batch(args.check_bin, stmts)
        for (sql, tags), (sf_ok, rt_ok, sf_detail) in zip(batch, verdicts):
            total += 1
            if total % 100000 == 0:
                elapsed = time.monotonic() - started
                print(f"progress: {total}/{args.count} ({elapsed:.1f}s)")
            if sf_ok and not rt_ok:
                roundtrip_failures.append(f"{sql}\n    {sf_detail}")
                continue
            sqlite_ok, sqlite_detail = sqlite_verdict_multi(con, sql)
            if not sqlite_ok and "unsupported frame specification" in sqlite_detail:
                # Frame restrictions (RANGE offsets need one
                # ORDER BY term) are analysis rules in both
                # dialects, not syntax; a parser accepts.
                sqlite_ok = True
            if sqlite_ok == sf_ok:
                agree += 1
                continue
            flat = " ".join(sql.split())
            pg_tags = sorted(t for t in tags if t != "corrupted")
            if sf_ok and not sqlite_ok and pg_tags:
                classified += 1
                reason = f"postgresql construct ({', '.join(pg_tags)})"
                classified_by_reason.setdefault(reason, []).append(flat)
                continue
            # SQLite raises some semantic errors during
            # parsing (window DISTINCT, frame rules, IN
            # term counts, trigger and key checks). Such an
            # error masks a later syntax error: the oracle
            # reports the semantic error and never reaches
            # the syntax error sqlforge reports. When
            # sqlforge's rejection is at end of input or at
            # the final token, the masked syntax error is
            # the missing or trailing token itself.
            reason = None
            if not sf_ok:
                reason = masked_reason(sql, sf_detail, sqlite_detail)
            if reason is None:
                reason = classify(sql, divergences)
            direction = (
                "sqlforge accepts, sqlite rejects"
                if sf_ok
                else "sqlforge rejects, sqlite accepts"
            )
            line = f"{direction}: {flat[:160]}"
            if reason is None:
                unclassified.append(
                    f"{line}\n    sqlite: {sqlite_detail}\n"
                    f"    sqlforge: {sf_detail}\n    tags: {sorted(tags)}"
                )
            else:
                classified += 1
                classified_by_reason.setdefault(reason, []).append(line)

    elapsed = time.monotonic() - started
    for reason, lines in sorted(classified_by_reason.items()):
        print(f"classified divergence ({reason}): {len(lines)} case(s)")
        print(f"  example: {lines[0][:160]}")
    print(
        f"cases={total} agree={agree} classified={classified} "
        f"unclassified={len(unclassified)} "
        f"roundtrip_failures={len(roundtrip_failures)} "
        f"elapsed={elapsed:.1f}s"
    )
    for entry in roundtrip_failures[:20]:
        print("ROUNDTRIP FAILURE:", entry)
    for entry in unclassified[:40]:
        print("UNCLASSIFIED:", entry)
    if len(unclassified) > 40:
        print(f"... and {len(unclassified) - 40} more unclassified")
    return 1 if (unclassified or roundtrip_failures) else 0


if __name__ == "__main__":
    sys.exit(main())
