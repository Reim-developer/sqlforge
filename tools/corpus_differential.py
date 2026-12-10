#!/usr/bin/env python3
"""Corpus differential: committed statement shards vs SQLite.

Runs every statement of a --#-separated corpus
directory through sqlforge (sqlite mode, with the
parse/print/parse round-trip invariant) and SQLite
(EXPLAIN oracle), and classifies every divergence
against a divergences file (regex :: reason).

Usage:
    python3 tools/corpus_differential.py
        --corpus tests/corpus/sqlite_tcl
        --divergences tools/tcl_divergences.txt
        [--check-bin PATH] [--limit N]
"""

import argparse
import os
import re
import sqlite3
import subprocess
import sys
import tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "tools"))

from differential import classify, split_all, sqlite_verdict_multi  # noqa: E402


def load_divergences(path: Path):
    entries = []
    if path.exists():
        for raw in path.read_text().splitlines():
            line = raw.strip()
            if not line or line.startswith("#"):
                continue
            pattern, _, reason = line.partition(" :: ")
            entries.append((re.compile(pattern), reason))
    return entries


def strip_comments(text: str) -> str:
    text = re.sub(r"/\*.*?\*/", " ", text, flags=re.DOTALL)
    return "\n".join(
        line for line in text.splitlines()
        if not line.strip().startswith("--")
    ).strip()


def read_shards(corpus_dir: Path) -> list[str]:
    stmts: list[str] = []
    for shard in sorted(corpus_dir.glob("statements-*.sql")):
        for chunk in shard.read_text().split("\n--#\n"):
            if strip_comments(chunk):
                stmts.append(chunk.strip())
    return stmts


def sqlforge_batch(check_bin: str, stmts: list[str]):
    """Return (accepted, roundtrip_ok, detail) per statement."""
    out = []
    slice_size = 5000
    for start in range(0, len(stmts), slice_size):
        batch = stmts[start : start + slice_size]
        payload = "\n--#\n".join(batch)
        proc = subprocess.run(
            [check_bin, "--batch", "--multi", "--roundtrip", "--dialect", "sqlite"],
            input=payload.encode(),
            capture_output=True,
            timeout=3600,
        )
        lines = proc.stdout.decode().splitlines()
        if len(lines) != len(batch):
            raise RuntimeError(
                f"batch verdict count {len(lines)} != {len(batch)}"
            )
        for line in lines:
            if line == "OK":
                out.append((True, True, "ok"))
            elif line.startswith("ERR roundtrip"):
                out.append((True, False, line[4:]))
            else:
                out.append((False, True, line[4:] if line.startswith("ERR ") else line))
    return out


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--corpus", required=True)
    parser.add_argument("--divergences", required=True)
    parser.add_argument(
        "--check-bin", default=str(ROOT / "zig-out" / "bin" / "sqlforge-check")
    )
    parser.add_argument("--limit", type=int, default=0)
    args = parser.parse_args()

    print(f"sqlite3 library version: {sqlite3.sqlite_version}")
    corpus_dir = Path(args.corpus).resolve()
    divergences_path = Path(args.divergences).resolve()
    scratch = tempfile.TemporaryDirectory(prefix="sqlforge-corpus-diff-")
    os.chdir(scratch.name)

    stmts = read_shards(corpus_dir)
    if args.limit:
        stmts = stmts[: args.limit]
    divergences = load_divergences(divergences_path)

    # A fresh connection per statement: TCL regression
    # inputs include schema-corrupting statements whose
    # execution poisons a shared connection (and can
    # crash the oracle library). Dummy tables let name
    # resolution succeed so syntax errors surface.
    dummy_cols = (
        "a, b, c, id, x, y, z, n, s, v, full_name, age, email, "
        "owner, balance, meta, user_id, title, body, name, ref_id"
    )
    dummy_tables = (
        "t", "u", "people", "posts", "accounts", "other",
        "t1", "t2", "t3", "t4", "sub", "v", "moved", "adults",
    )

    def fresh_con():
        con = sqlite3.connect(":memory:", isolation_level=None)
        for table in dummy_tables:
            con.execute(f"CREATE TABLE {table} ({dummy_cols})")
        return con

    # Oracle input: drop trailing comment-only tails
    # after the terminating semicolon; SQLite's
    # single-statement execute rejects them as
    # incomplete input although the statement itself
    # is complete.
    oracle_stmts = []
    for stmt in stmts:
        parts = split_all(stmt)
        if len(parts) > 1:
            tail = "".join(parts[1:])
            if not strip_comments(tail):
                stmt = parts[0]
        oracle_stmts.append(stmt)

    sf_results = sqlforge_batch(args.check_bin, stmts)

    agree = 0
    classified = 0
    roundtrip_failures = 0
    unclassified: list[str] = []
    classified_by_reason: dict[str, int] = {}
    for stmt, oracle_stmt, (sf_ok, rt_ok, sf_detail) in zip(stmts, oracle_stmts, sf_results):
        if sf_ok and not rt_ok:
            roundtrip_failures += 1
            unclassified.append(
                f"ROUNDTRIP {sf_detail} :: {' '.join(stmt.split())}"
            )
            continue
        con = fresh_con()
        sqlite_ok, sqlite_detail = sqlite_verdict_multi(con, oracle_stmt)
        con.close()
        if sqlite_ok == sf_ok:
            agree += 1
            continue
        reason = classify(stmt, divergences)
        if reason is None and "parser stack overflow" in sqlite_detail:
            reason = "sqlite parser stack overflow (resource limit, not grammar)"
        flat = " ".join(stmt.split())
        if reason is not None:
            classified += 1
            classified_by_reason[reason] = classified_by_reason.get(reason, 0) + 1
        else:
            unclassified.append(
                f"sqlforge={'accept' if sf_ok else 'reject'}({sf_detail}) "
                f"sqlite={'accept' if sqlite_ok else 'reject'}({sqlite_detail}) "
                f":: {flat}"
            )

    total = len(stmts)
    print(
        f"cases={total} agree={agree} classified={classified} "
        f"roundtrip_failures={roundtrip_failures} "
        f"unclassified={len(unclassified)}"
    )
    for reason, count in sorted(classified_by_reason.items()):
        print(f"  classified[{count}]: {reason}")
    for item in unclassified[:40]:
        print(f"UNCLASSIFIED: {item}")
    if len(unclassified) > 40:
        print(f"... and {len(unclassified) - 40} more")
    return 1 if unclassified else 0


if __name__ == "__main__":
    sys.exit(main())
