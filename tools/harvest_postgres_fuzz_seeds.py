#!/usr/bin/env python3
"""Harvest PostgreSQL libFuzzer seed files.

Reads the PostgreSQL corpora (hand-written basic and
pg_only files, keyword names, setup schema, and the
regression statement shards), splits shard files on
their --# separators and whole files into statements
on top-level semicolons, strips source comments,
deduplicates, and writes a bounded, evenly sampled
seed set as text SQL under tests/fuzz_seeds_postgres/.
The sample is deterministic: statements keep corpus
order and every k-th statement is taken so the seed
set spans the whole grammar surface instead of one
regression file. Re-running the script reproduces
the committed seeds byte for byte.

Usage: python3 tools/harvest_postgres_fuzz_seeds.py
"""

from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
OUT = ROOT / "tests" / "fuzz_seeds_postgres"
MAX_SEEDS = 384
MAX_SEED_BYTES = 2048

SHARD_FILES = [
    "tests/corpus/pg/statements-00.sql",
    "tests/corpus/pg/statements-01.sql",
    "tests/corpus/pg/statements-02.sql",
    "tests/corpus/pg/statements-03.sql",
]
WHOLE_FILES = [
    "tests/corpus/pg/basic.sql",
    "tests/corpus/pg_only/basic.sql",
    "tests/corpus/pg/keyword_names.sql",
    "tests/corpus/pg/setup.sql",
]


def strip_comments(text: str) -> str:
    lines = []
    for line in text.splitlines():
        stripped = line.strip()
        if stripped.startswith("--"):
            continue
        lines.append(line.rstrip())
    return "\n".join(lines).strip()


def split_statements(text: str) -> list[str]:
    """Split on semicolons outside strings, quoted
    identifiers, dollar quotes, and comments. This is
    a seed harvester, not a parser: a missed split
    only makes a multi-statement seed, which the
    harness accepts."""
    parts = []
    buf = []
    i = 0
    n = len(text)
    dollar = None
    while i < n:
        c = text[i]
        if dollar is not None:
            if text.startswith(dollar, i):
                buf.append(dollar)
                i += len(dollar)
                dollar = None
            else:
                buf.append(c)
                i += 1
            continue
        if c == "$":
            j = i + 1
            while j < n and (text[j].isalnum() or text[j] == "_"):
                j += 1
            if j < n and text[j] == "$":
                dollar = text[i : j + 1]
                buf.append(dollar)
                i = j + 1
                continue
        if c in "'\"`":
            quote = c
            buf.append(c)
            i += 1
            while i < n:
                buf.append(text[i])
                if text[i] == quote:
                    if i + 1 < n and text[i + 1] == quote:
                        buf.append(text[i + 1])
                        i += 2
                        continue
                    i += 1
                    break
                i += 1
            continue
        if c == "-" and text.startswith("--", i):
            while i < n and text[i] != "\n":
                i += 1
            continue
        if c == "/" and text.startswith("/*", i):
            depth = 1
            i += 2
            while i < n and depth:
                if text.startswith("/*", i):
                    depth += 1
                    i += 2
                elif text.startswith("*/", i):
                    depth -= 1
                    i += 2
                else:
                    i += 1
            buf.append(" ")
            continue
        if c == ";":
            buf.append(c)
            parts.append("".join(buf))
            buf = []
            i += 1
            continue
        buf.append(c)
        i += 1
    tail = "".join(buf).strip()
    if tail:
        parts.append(tail)
    return parts


def collect() -> list[str]:
    statements: list[str] = []
    seen: set[str] = set()

    def add(raw: str) -> None:
        text = strip_comments(raw)
        if not text or len(text.encode()) > MAX_SEED_BYTES:
            return
        key = " ".join(text.split())
        if key in seen:
            return
        seen.add(key)
        statements.append(text if text.endswith(";") else text + ";")

    for rel in WHOLE_FILES:
        for stmt in split_statements((ROOT / rel).read_text()):
            add(stmt)
    for rel in SHARD_FILES:
        for chunk in (ROOT / rel).read_text().split("\n--#\n"):
            for stmt in split_statements(chunk):
                add(stmt)
    return statements


def main() -> None:
    statements = collect()
    if len(statements) > MAX_SEEDS:
        step = len(statements) / MAX_SEEDS
        sampled = [statements[int(i * step)] for i in range(MAX_SEEDS)]
    else:
        sampled = statements
    OUT.mkdir(parents=True, exist_ok=True)
    for old in OUT.glob("*.sql"):
        old.unlink()
    for index, stmt in enumerate(sampled):
        (OUT / f"seed-{index:03d}.sql").write_text(stmt + "\n")
    print(f"harvested={len(statements)} seeds={len(sampled)} dir={OUT}")


if __name__ == "__main__":
    main()
