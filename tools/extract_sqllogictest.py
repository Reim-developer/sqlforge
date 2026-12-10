#!/usr/bin/env python3
"""Extract SQL statements from the complete SQLLogicTest corpus.

Usage:
    python3 tools/fetch_sqllogictest.py   # once, fills .cache/
    python3 tools/extract_sqllogictest.py

Reads every .test file under .cache/sqllogictest/test/
(recursively), extracts the statement/query blocks that
apply to SQLite, and deduplicates by whitespace-normalized
text (first source wins).

Block grammar (SQLLogicTest): a block starts with one of
`statement ok`, `statement error`, or `query <types> [label]`;
the SQL follows on the next lines up to a blank line or a
`----` result separator. `skipif <db>` / `onlyif <db>`
directives gate the following block; this extractor keeps
blocks that apply to SQLite.

Outputs, all with statements separated by --# lines and a
-- source: <file>:<line> comment per statement:

  tests/corpus/sqllogictest/statements-00.sql .. -07.sql
      The committed corpus: every deduplicated statement
      from the hand-written files (select1-5.test,
      evidence/, ddl/) plus a deterministic hash sample
      (1 in SAMPLE_DENOMINATOR) of the generated index/
      and random/ statements. Eight shards keep each file
      near 1 MB. Consumed by the Zig corpus test and by
      tools/differential.py.

  tests/corpus/sqllogictest/full/statements-NNN.sql
      The complete deduplicated set (several million
      statements, hundreds of MB), gitignored, for local
      scale runs: tools/differential.py --full.

The sample and the shard assignment are pure functions of
the normalized statement text (SHA-256), so re-extraction
is stable: a statement never moves shards or enters/leaves
the sample unless its text changes.
"""

import hashlib
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
TEST_DIR = ROOT / ".cache" / "sqllogictest" / "test"
OUT_DIR = ROOT / "tests" / "corpus" / "sqllogictest"
FULL_DIR = OUT_DIR / "full"

SHARDS = 8
SAMPLE_DENOMINATOR = 96
FULL_SHARD_SIZE = 25000

# Hand-written files whose statements are all committed.
# Everything else (index/, random/) is generated at scale
# and enters the committed corpus only through the sample.
HANDWRITTEN_TOP = {"evidence", "ddl"}
HANDWRITTEN_FILES = {
    "select1.test",
    "select2.test",
    "select3.test",
    "select4.test",
    "select5.test",
}


def extract(path: Path):
    """Yield (lineno, sql) for blocks applying to SQLite."""
    lines = path.read_text(errors="replace").splitlines()
    i = 0
    applies = True
    while i < len(lines):
        line = lines[i].strip()
        if line.startswith("skipif "):
            applies = line.split()[1] != "sqlite"
            i += 1
            continue
        if line.startswith("onlyif "):
            applies = line.split()[1] == "sqlite"
            i += 1
            continue
        if line.startswith(("statement ", "query ")):
            start = i + 1
            sql_lines = []
            i += 1
            while i < len(lines):
                cur = lines[i]
                if cur.strip() == "" or cur.strip() == "----":
                    break
                sql_lines.append(cur)
                i += 1
            if applies and sql_lines:
                sql = "\n".join(sql_lines).strip()
                if sql:
                    yield start + 1, sql
            applies = True
            continue
        i += 1


def digest(normalized: str) -> int:
    return int.from_bytes(
        hashlib.sha256(normalized.encode()).digest()[:8], "big"
    )


def is_handwritten(rel: Path) -> bool:
    return rel.name in HANDWRITTEN_FILES or rel.parts[0] in HANDWRITTEN_TOP


def write_shard(path: Path, entries, header: str) -> None:
    with path.open("w") as f:
        f.write(header)
    with path.open("a") as f:
        for source, lineno, sql in entries:
            f.write("--#\n")
            f.write(f"-- source: {source}:{lineno}\n")
            f.write(sql + "\n")


def main() -> int:
    if not TEST_DIR.is_dir():
        print("missing .cache/sqllogictest/test; run tools/fetch_sqllogictest.py")
        return 2

    files = sorted(TEST_DIR.rglob("*.test"))
    seen: dict[str, tuple[str, int, str]] = {}
    raw = 0
    for path in files:
        rel = path.relative_to(TEST_DIR)
        for lineno, sql in extract(path):
            raw += 1
            key = " ".join(sql.split())
            if key not in seen:
                seen[key] = (str(rel), lineno, sql)

    entries = list(seen.values())
    print(f"files={len(files)} raw={raw} deduped={len(entries)}")

    committed: list[list[tuple[str, int, str]]] = [[] for _ in range(SHARDS)]
    for key, entry in seen.items():
        rel = Path(entry[0])
        d = digest(key)
        # Sample on the low bits, shard on the high bits:
        # using the same bits for both would correlate the
        # sample with shard 0 (96 is a multiple of 8).
        if is_handwritten(rel) or d % SAMPLE_DENOMINATOR == 0:
            committed[(d >> 32) % SHARDS].append(entry)

    OUT_DIR.mkdir(parents=True, exist_ok=True)
    header = (
        "-- SQLLogicTest statements extracted by\n"
        "-- tools/extract_sqllogictest.py. Do not edit by hand.\n"
    )
    total_committed = 0
    for idx, shard in enumerate(committed):
        write_shard(OUT_DIR / f"statements-{idx:02d}.sql", shard, header)
        total_committed += len(shard)
    print(f"committed={total_committed} in {SHARDS} shards")

    FULL_DIR.mkdir(parents=True, exist_ok=True)
    for old in FULL_DIR.glob("statements-*.sql"):
        old.unlink()
    shard_count = 0
    for start in range(0, len(entries), FULL_SHARD_SIZE):
        write_shard(
            FULL_DIR / f"statements-{shard_count:03d}.sql",
            entries[start : start + FULL_SHARD_SIZE],
            header,
        )
        shard_count += 1
    print(f"full={len(entries)} in {shard_count} shards under {FULL_DIR}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
