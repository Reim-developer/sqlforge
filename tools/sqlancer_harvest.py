#!/usr/bin/env python3
"""SQLancer harvest: generated SQLite statements as a corpus.

Runs SQLancer's SQLite provider (sqlancer/sqlancer)
with statement logging against scratch databases,
extracts every generated statement from the logs,
deduplicates, and writes committed corpus shards
under tests/corpus/sqlancer. The differential
treatment is tools/corpus_differential.py over those
shards (sqlforge sqlite mode vs the SQLite oracle).

SQLancer is run, never vendored. Fetch the release
jar and its runtime dependencies outside the
repository (see docs/testing.md):

    curl -sL -o sqlancer.jar \\
        https://github.com/sqlancer/sqlancer/releases/download/v2.0.0/sqlancer-2.0.0.jar
    curl -sLO https://repo1.maven.org/maven2/com/beust/jcommander/1.82/jcommander-1.82.jar
    curl -sLO https://repo1.maven.org/maven2/org/xerial/sqlite-jdbc/3.45.3.0/sqlite-jdbc-3.45.3.0.jar
    curl -sLO https://repo1.maven.org/maven2/org/slf4j/slf4j-api/2.0.9/slf4j-api-2.0.9.jar

Usage:
    python3 tools/sqlancer_harvest.py
        [--sqlancer-dir DIR] [--java PATH]
        [--seed N] [--seconds N] [--shard-dir DIR]

The SQLancer directory (the fetched jars) comes from
--sqlancer-dir or SQLFORGE_SQLANCER_DIR; there is no
implicit default.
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

from oracle_env import env_default, require  # noqa: E402

CLASSPATH_JARS = (
    "sqlancer.jar",
    "jcommander-1.82.jar",
    "sqlite-jdbc-3.45.3.0.jar",
    "slf4j-api-2.0.9.jar",
)

SQL_START = re.compile(
    r"^\s*(SELECT|INSERT|UPDATE|DELETE|CREATE|DROP|ALTER|PRAGMA|"
    r"BEGIN|COMMIT|ROLLBACK|SAVEPOINT|RELEASE|VACUUM|ANALYZE|"
    r"REINDEX|ATTACH|DETACH|EXPLAIN|WITH|VALUES|REPLACE)\b",
    re.IGNORECASE,
)


def extract_statements(log_dir: Path) -> list[str]:
    seen: set[str] = set()
    out: list[str] = []
    # A run killed by its timeout leaves only the
    # -cur.log of the in-progress database; completed
    # databases have a plain .log twin. Read both;
    # deduplication absorbs any overlap.
    for path in sorted(log_dir.glob("database*.log")):
        text = path.read_text(errors="replace")
        # Strip SQLancer's trailing timing comments
        # ("-- 2ms;") and full-line comments, then split
        # into statements: log lines may carry several
        # statements, and statements may span lines.
        text = re.sub(r"-- \d+ms;", "", text)
        lines = [
            line for line in text.splitlines()
            if not line.lstrip().startswith("--")
        ]
        buf = ""
        for line in lines:
            buf += line + "\n"
            if sqlite3.complete_statement(buf):
                stmt = buf.strip()
                buf = ""
                if not SQL_START.match(stmt):
                    continue
                flat = " ".join(stmt.split())
                if flat in seen:
                    continue
                seen.add(flat)
                out.append(stmt)
    return out


def write_shards(stmts: list[str], shard_dir: Path, shard_size: int = 4000) -> None:
    shard_dir.mkdir(parents=True, exist_ok=True)
    for old in shard_dir.glob("statements-*.sql"):
        old.unlink()
    for start in range(0, len(stmts), shard_size):
        shard = stmts[start : start + shard_size]
        path = shard_dir / f"statements-{start // shard_size:02d}.sql"
        with path.open("w") as f:
            f.write(
                "-- SQLancer corpus: statements harvested from SQLancer's\n"
                "-- SQLite provider logs by tools/sqlancer_harvest.py.\n"
                "-- Regenerate with the command in docs/testing.md.\n"
            )
            for stmt in shard:
                f.write("--#\n")
                f.write(stmt.rstrip() + "\n")


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--sqlancer-dir",
                        default=env_default("SQLFORGE_SQLANCER_DIR"))
    parser.add_argument("--java", default="java")
    parser.add_argument("--seed", type=int, default=20261211)
    parser.add_argument("--seconds", type=int, default=600)
    parser.add_argument("--shard-dir", default=str(ROOT / "tests" / "corpus" / "sqlancer"))
    args = parser.parse_args()
    args.sqlancer_dir = require(
        parser, args.sqlancer_dir, "--sqlancer-dir", "SQLFORGE_SQLANCER_DIR")

    sqlancer_dir = Path(args.sqlancer_dir)
    classpath = os.pathsep.join(str(sqlancer_dir / jar) for jar in CLASSPATH_JARS)
    for jar in CLASSPATH_JARS:
        if not (sqlancer_dir / jar).exists():
            print(f"missing {sqlancer_dir / jar} (see docs/testing.md)", file=sys.stderr)
            return 2

    scratch = tempfile.TemporaryDirectory(prefix="sqlforge-sqlancer-")
    work = Path(scratch.name)
    proc = subprocess.run(
        [
            args.java,
            "-cp",
            classpath,
            "sqlancer.Main",
            "--num-threads",
            "1",
            "--random-seed",
            str(args.seed),
            "--timeout-seconds",
            str(args.seconds),
            "--log-each-select",
            "true",
            "sqlite3",
            "--oracle",
            "FUZZER",
        ],
        cwd=work,
        capture_output=True,
        timeout=args.seconds + 300,
    )
    log_dir = work / "logs" / "sqlite3"
    if not log_dir.is_dir():
        print(
            f"sqlancer produced no logs: {proc.stderr.decode(errors='replace')[:500]}",
            file=sys.stderr,
        )
        return 1
    stmts = extract_statements(log_dir)
    print(f"harvested {len(stmts)} unique statements (seed {args.seed})")
    write_shards(stmts, Path(args.shard_dir))
    print(f"shards written to {args.shard_dir}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
