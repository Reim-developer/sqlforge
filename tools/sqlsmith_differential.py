#!/usr/bin/env python3
"""SQLsmith differential: generated SELECT/DML vs SQLite.

Builds a scratch SQLite database with a rich schema,
runs SQLsmith (anse1/sqlsmith) against it in dry-run
mode with a fixed seed, and feeds every generated
statement to the corpus differential treatment:
sqlforge in sqlite mode (parse + round-trip) against
the SQLite EXPLAIN oracle, with divergences classified
by tools/sqlsmith_divergences.txt.

SQLsmith is a GPLv3 tool: it is run, never vendored.
Build it outside the repository (see docs/testing.md):

    curl -sL -o sqlsmith.tar.gz \\
        https://github.com/anse1/sqlsmith/archive/refs/heads/master.tar.gz
    tar xzf sqlsmith.tar.gz
    cmake -S sqlsmith-master -B build -DCMAKE_BUILD_TYPE=Release
    cmake --build build -j4

(system packages: libpq-dev, libpqxx-dev,
libsqlite3-dev, libboost-regex-dev)

Usage:
    python3 tools/sqlsmith_differential.py
        [--sqlsmith PATH] [--seed N] [--count N]
        [--shard-dir DIR] [--check-bin PATH]

With --shard-dir, the generated statements are also
written as committed corpus shards
(statements-NN.sql, --# separated) so CI can run the
same differential without building SQLsmith.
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

from corpus_differential import load_divergences, sqlforge_batch  # noqa: E402
from differential import classify, sqlite_verdict_multi  # noqa: E402
from oracle_env import check_bin_default  # noqa: E402

SCHEMA = [
    "CREATE TABLE t (a INTEGER, b TEXT, c REAL, d BLOB)",
    "CREATE TABLE u (x INTEGER, y TEXT)",
    "CREATE TABLE people (id INTEGER PRIMARY KEY, name TEXT, age INTEGER, salary REAL)",
    "CREATE TABLE posts (id INTEGER, author_id INTEGER, title TEXT, body TEXT)",
    "CREATE TABLE kv (k TEXT PRIMARY KEY, v TEXT)",
    "CREATE TABLE accounts (id INTEGER PRIMARY KEY, owner TEXT, balance NUMERIC(10,2), meta JSON)",
    "CREATE TABLE events (id INTEGER PRIMARY KEY, ts TEXT, kind TEXT, payload BLOB, n INTEGER)",
    "CREATE TABLE pairs (a INTEGER, b INTEGER, PRIMARY KEY (a, b))",
    "CREATE TABLE strict_t (a INTEGER, b TEXT, c REAL) STRICT",
    "CREATE TABLE wr (a TEXT PRIMARY KEY, b INTEGER) WITHOUT ROWID",
    "CREATE TABLE gen (a INTEGER, b INTEGER GENERATED ALWAYS AS (a * 2) STORED, c TEXT)",
    "CREATE TABLE fk_child (id INTEGER PRIMARY KEY, pid INTEGER REFERENCES people(id), note TEXT)",
    "CREATE INDEX idx1 ON t (a)",
    "CREATE INDEX idx2 ON people (name, age)",
    "CREATE INDEX idx3 ON posts (author_id)",
    "CREATE UNIQUE INDEX idx4 ON kv (k)",
    "CREATE INDEX idx5 ON events (kind, ts)",
    "CREATE VIEW v_users AS SELECT id, name FROM people",
    "CREATE VIEW v_totals AS SELECT author_id, count(*) AS n FROM posts GROUP BY author_id",
    "CREATE TRIGGER trg1 AFTER INSERT ON posts BEGIN UPDATE people SET age = age WHERE id = NEW.author_id; END",
    "CREATE VIRTUAL TABLE ft USING fts5(content)",
    "INSERT INTO t VALUES (1, 'one', 1.5, x'01'), (2, 'two', 2.5, x'02'), (3, 'three', 3.5, NULL)",
    "INSERT INTO people VALUES (1, 'amy', 30, 100.0), (2, 'bob', 40, 200.0)",
    "INSERT INTO posts VALUES (1, 1, 'hello', 'body'), (2, 2, 'world', 'text')",
]


def build_db(path: Path) -> None:
    if path.exists():
        path.unlink()
    con = sqlite3.connect(str(path))
    for stmt in SCHEMA:
        con.execute(stmt)
    con.commit()
    con.close()


def generate(sqlsmith: str, db: Path, seed: int, count: int, out_path: Path) -> int:
    # Stream to a file: at 200k statements the dump is
    # far too large to hold in memory alongside the
    # differential state.
    with out_path.open("wb") as out:
        proc = subprocess.run(
            [
                sqlsmith,
                f"--sqlite={db}",
                "--dry-run",
                "--dump-all-queries",
                f"--seed={seed}",
                f"--max-queries={count}",
            ],
            stdout=out,
            stderr=subprocess.PIPE,
            timeout=3600,
        )
    if proc.returncode != 0:
        raise RuntimeError(
            f"sqlsmith failed: {proc.stderr.decode(errors='replace')[:500]}"
        )
    n = 0
    for _ in iter_statements(out_path):
        n += 1
    return n


def iter_statements(path: Path):
    buf = ""
    with path.open(errors="replace") as f:
        for line in f:
            buf += line
            if line.rstrip().endswith(";"):
                stmt = buf.strip()
                if stmt:
                    yield stmt
                buf = ""
    if buf.strip():
        yield buf.strip()


def write_shards(path: Path, shard_dir: Path, shard_size: int = 4000) -> None:
    shard_dir.mkdir(parents=True, exist_ok=True)
    for old in shard_dir.glob("statements-*.sql"):
        old.unlink()
    shard_index = 0
    in_shard = 0
    out = None
    try:
        for stmt in iter_statements(path):
            if in_shard == 0:
                out = (shard_dir / f"statements-{shard_index:02d}.sql").open("w")
                out.write(
                    "-- SQLsmith corpus: statements generated by SQLsmith\n"
                    "-- (anse1/sqlsmith) against the rich schema in\n"
                    "-- tools/sqlsmith_differential.py with a fixed seed.\n"
                    "-- Regenerate with the command in docs/testing.md.\n"
                )
            out.write("--#\n")
            out.write(stmt.rstrip() + "\n")
            in_shard += 1
            if in_shard == shard_size:
                out.close()
                out = None
                in_shard = 0
                shard_index += 1
    finally:
        if out is not None:
            out.close()


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--sqlsmith", default="sqlsmith")
    parser.add_argument("--seed", type=int, default=20261211)
    parser.add_argument("--count", type=int, default=200000)
    parser.add_argument("--shard-dir", default="")
    parser.add_argument(
        "--check-bin", default=check_bin_default()
    )
    parser.add_argument(
        "--divergences", default=str(ROOT / "tools" / "sqlsmith_divergences.txt")
    )
    args = parser.parse_args()

    print(f"sqlite3 library version: {sqlite3.sqlite_version}")
    divergences = load_divergences(Path(args.divergences).resolve())
    check_bin = str(Path(args.check_bin).resolve())

    scratch = tempfile.TemporaryDirectory(prefix="sqlforge-sqlsmith-")
    db = Path(scratch.name) / "rich.db"
    build_db(db)
    dump = Path(scratch.name) / "dump.sql"
    total = generate(args.sqlsmith, db, args.seed, args.count, dump)
    print(f"sqlsmith generated {total} statements (seed {args.seed})")
    if args.shard_dir:
        write_shards(dump, Path(args.shard_dir))
        print(f"shards written to {args.shard_dir}")

    os.chdir(scratch.name)

    def fresh_con():
        con = sqlite3.connect(":memory:", isolation_level=None)
        for stmt in SCHEMA:
            if stmt.startswith("CREATE") and "VIRTUAL" not in stmt and "TRIGGER" not in stmt:
                try:
                    con.execute(stmt)
                except sqlite3.Error:
                    pass
        return con

    agree = 0
    classified = 0
    roundtrip_failures = 0
    unclassified: list[str] = []
    classified_by_reason: dict[str, int] = {}
    chunk: list[str] = []
    done = 0

    def run_chunk(chunk: list[str]) -> None:
        nonlocal agree, classified, roundtrip_failures, done
        con = fresh_con()
        sf_results = sqlforge_batch(check_bin, chunk)
        for stmt, (sf_ok, rt_ok, sf_detail) in zip(chunk, sf_results):
            done += 1
            if sf_ok and not rt_ok:
                roundtrip_failures += 1
                unclassified.append(f"ROUNDTRIP {sf_detail} :: {' '.join(stmt.split())}")
                continue
            sqlite_ok, sqlite_detail = sqlite_verdict_multi(con, stmt)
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
        con.close()
        print(f"progress: {done}/{total} agree={agree} unclassified={len(unclassified)}")

    for stmt in iter_statements(dump):
        chunk.append(stmt)
        if len(chunk) >= 5000:
            run_chunk(chunk)
            chunk = []
    if chunk:
        run_chunk(chunk)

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
