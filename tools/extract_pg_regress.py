#!/usr/bin/env python3
"""Harvest PostgreSQL regression statements into the PG corpus.

Usage:
    uv run --python 3.12 --with 'psycopg[binary]' \\
        python3 tools/extract_pg_regress.py [--fetch]
        [--check-bin PATH] [--dsn DSN]

--fetch downloads the pinned PostgreSQL 19.0 regression
files (src/test/regress/sql/*.sql at tag REL_19_0, the
oracle version) into .cache/pg-regress/ (gitignored),
following the fetch/extract split of the SQLLogicTest
corpus. Extraction then:

  1. Splits each file into statements (dollar quoting,
     E-strings, nested block comments, and psql meta
     commands handled; COPY ... FROM stdin data blocks
     consumed and their statements excluded).
  2. Excludes statements that are not singly
     classifiable: psql variables (:'name', :name), DO
     blocks (they execute a body), COPY to or from a
     file or program, and oversized statements. Each
     exclusion category is counted.
  3. Deduplicates by whitespace-normalized text (first
     source wins, in file order below).
  4. Classifies every remaining statement against the
     real PostgreSQL oracle and sqlforge (postgres mode,
     with round-trip), reusing tools/pg_differential.py.

Outputs:

  tests/corpus/pg/statements-00.sql, ...
      The committed shard: statements where the verdicts
      agree (both accept with round-trip, or both
      reject). This is the implemented surface under
      differential gate; tools/pg_differential.py must
      report zero unclassified divergences on it.
  tests/corpus/pg/full_harvest.sql
      Every classified statement, including known gaps,
      for measurement runs (pg_differential.py --full).
  tools/pg_known_gaps.txt
      The gap inventory: divergent statements grouped by
      direction and leading keyword, with counts and
      examples. Gaps are recorded, never classified
      away; the shard grows as gaps are implemented and
      this extractor is re-run.

Statement text is from the PostgreSQL regression suite
(PostgreSQL License); shard headers carry the attribution
and the pinned source tag. Selection is a pure function
of the pinned files, the oracle verdicts, and the
sqlforge verdicts, so re-extraction is stable until one
of those changes.
"""

import argparse
import re
import sys
import urllib.request
from collections import Counter, defaultdict
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "tools"))

from oracle_env import check_bin_default, env_default, require  # noqa: E402
from pg_differential import (  # noqa: E402
    PgOracle,
    leading_keyword,
    sqlforge_verdicts,
    strip_comments,
)

TAG = "REL_19_0"
FILES = [
    "select.sql",
    "create_table.sql",
    "insert.sql",
    "update.sql",
    "delete.sql",
    "with.sql",
    "partition_join.sql",
    "identity.sql",
    "merge.sql",
    "returning.sql",
    "sqljson.sql",
]
CACHE = ROOT / ".cache" / "pg-regress"
OUT_DIR = ROOT / "tests" / "corpus" / "pg"
SHARD_SIZE = 800
MAX_STATEMENT_CHARS = 16000
BASE_URL = (
    "https://raw.githubusercontent.com/postgres/postgres/"
    + TAG
    + "/src/test/regress/sql/"
)

HEADER = """-- PostgreSQL regression corpus shard.
-- Statements extracted from the PostgreSQL 19.0
-- regression suite (src/test/regress/sql, tag
-- REL_19_0) by tools/extract_pg_regress.py.
-- PostgreSQL License; see the PostgreSQL source
-- distribution for the license text.
-- Every statement here agrees with the PostgreSQL
-- 19.0 oracle verdict (both accept with round-trip,
-- or both reject). Known gaps live in
-- full_harvest.sql and tools/pg_known_gaps.txt.
"""

FULL_HEADER = """-- PostgreSQL regression full harvest.
-- Statements extracted from the PostgreSQL 19.0
-- regression suite (src/test/regress/sql, tag
-- REL_19_0) by tools/extract_pg_regress.py.
-- PostgreSQL License; see the PostgreSQL source
-- distribution for the license text.
-- Includes known gaps: tools/pg_differential.py
-- --full measures them as unclassified divergences.
-- The gated shard is statements-*.sql in this
-- directory; the gap inventory is
-- tools/pg_known_gaps.txt.
"""


def fetch(force: bool) -> None:
    CACHE.mkdir(parents=True, exist_ok=True)
    for name in FILES:
        dest = CACHE / name
        if dest.exists() and not force:
            print(f"cached {name}")
            continue
        url = BASE_URL + name
        print(f"downloading {url}")
        with urllib.request.urlopen(url) as response:
            dest.write_bytes(response.read())
    (CACHE / "TAG").write_text(TAG + "\n")


def split_regress(text: str):
    """Yield (lineno, sql, excluded_reason_or_None).

    Handles the regression-file surface: psql meta
    commands on their own lines, COPY ... FROM stdin
    data blocks, dollar-quoted bodies, E-strings with
    backslash escapes, and nested block comments.
    """
    i = 0
    n = len(text)
    line = 1
    buf: list[str] = []
    buf_line = 1
    at_line_start = True
    while i < n:
        ch = text[i]
        if at_line_start and ch == "\\" and not "".join(buf).strip():
            # psql meta command: skip to end of line.
            end = text.find("\n", i)
            i = n if end < 0 else end
            continue
        at_line_start = ch == "\n"
        if ch == "\n":
            line += 1
            buf.append(ch)
            i += 1
            continue
        two = text[i : i + 2]
        if two == "--":
            end = text.find("\n", i)
            i = n if end < 0 else end
            continue
        if two == "/*":
            depth = 1
            j = i + 2
            while j < n and depth:
                if text[j : j + 2] == "/*":
                    depth += 1
                    j += 2
                elif text[j : j + 2] == "*/":
                    depth -= 1
                    j += 2
                else:
                    if text[j] == "\n":
                        line += 1
                    j += 1
            buf.append(" ")
            i = j
            continue
        if ch in "'\"":
            # E'...' strings escape with backslashes.
            is_e = ch == "'" and buf and buf[-1] in "eE" and (
                len(buf) < 2 or not (buf[-2].isalnum() or buf[-2] == "_")
            )
            j = i + 1
            while j < n:
                c = text[j]
                if c == "\n":
                    line += 1
                if is_e and c == "\\":
                    j += 2
                    continue
                if c == ch:
                    if text[j + 1 : j + 2] == ch:
                        j += 2
                        continue
                    j += 1
                    break
                j += 1
            buf.append(text[i:j])
            i = j
            continue
        if ch == "$":
            match = re.match(r"\$[A-Za-z_\x80-\xff][\w\x80-\xff]*\$|\$\$", text[i:])
            if match:
                tag = match.group(0)
                end = text.find(tag, i + len(tag))
                end = n if end < 0 else end + len(tag)
                buf.append(text[i:end])
                line += text[i:end].count("\n")
                i = end
                continue
            buf.append(ch)
            i += 1
            continue
        if ch == ";":
            buf.append(ch)
            sql = "".join(buf).strip()
            start = buf_line
            buf = []
            i += 1
            buf_line = line
            if not strip_comments(sql).strip().strip(";"):
                continue
            reason = exclusion_reason(sql)
            yield start, sql, reason
            if reason == "copy-stdin":
                # Consume the data block up to a lone \. line.
                while i < n:
                    end = text.find("\n", i)
                    end = n if end < 0 else end
                    data_line = text[i:end]
                    i = end + 1
                    line += 1
                    if data_line.strip() == "\\.":
                        break
                buf_line = line
            continue
        if not "".join(buf).strip():
            buf_line = line
        buf.append(ch)
        i += 1
    sql = "".join(buf).strip()
    if strip_comments(sql).strip().strip(";"):
        yield buf_line, sql, exclusion_reason(sql)


def exclusion_reason(sql: str) -> str | None:
    if len(sql) > MAX_STATEMENT_CHARS:
        return "oversized"
    head = leading_keyword(sql)
    body = strip_comments(sql)
    if head == "copy":
        if re.search(r"\bfrom\s+stdin\b", body, re.IGNORECASE):
            return "copy-stdin"
        return "copy-file-or-program"
    if head == "do":
        return "do-block-executes"
    # psql variables outside strings: :'name', :"name",
    # :name, :{?name}. String contents are blanked first
    # so a literal colon is not mistaken for a variable.
    blanked = re.sub(r"'(?:[^']|'')*'", "''", body)
    blanked = re.sub(r'"(?:[^"]|"")*"', '""', blanked)
    if re.search(r":['\"{]|[^\w:]:[A-Za-z_]", blanked):
        return "psql-variable"
    if "\\" in blanked and re.search(r"\\[a-zA-Z]", blanked):
        # psql meta command trailing a statement (\gset).
        return "psql-meta"
    return None


def write_shard(path: Path, header: str, entries) -> None:
    with path.open("w") as f:
        f.write(header)
        for source, sql in entries:
            f.write("--#\n")
            f.write(f"-- source: {source}\n")
            f.write(sql.rstrip() + "\n")


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--fetch", action="store_true")
    parser.add_argument("--force-fetch", action="store_true")
    parser.add_argument(
        "--check-bin",
        default=check_bin_default(),
    )
    parser.add_argument(
        "--dsn", default=env_default("SQLFORGE_PG_DSN")
    )
    args = parser.parse_args()
    args.dsn = require(parser, args.dsn, "--dsn", "SQLFORGE_PG_DSN")

    if args.fetch or args.force_fetch:
        fetch(args.force_fetch)
    missing = [name for name in FILES if not (CACHE / name).exists()]
    if missing:
        print(f"missing {missing} in {CACHE}; run with --fetch")
        return 2

    excluded: Counter[str] = Counter()
    seen: set[str] = set()
    entries: list[tuple[str, str]] = []  # (source, sql)
    duplicates = 0
    for name in FILES:
        text = (CACHE / name).read_text(errors="replace")
        for lineno, sql, reason in split_regress(text):
            if reason is not None:
                excluded[reason] += 1
                continue
            normalized = " ".join(sql.split())
            if normalized in seen:
                duplicates += 1
                continue
            seen.add(normalized)
            entries.append((f"{name}:{lineno}", sql))
    print(f"harvested={len(entries)} duplicates={duplicates} "
          f"excluded={dict(excluded)}")

    oracle = PgOracle(args.dsn)
    print(f"postgresql oracle version: {oracle.version}")
    sf_verdicts = sqlforge_verdicts(args.check_bin, [sql for _, sql in entries])
    agree: list[tuple[str, str]] = []
    gaps: list[tuple[str, str, str, str, str]] = []
    try:
        for (source, sql), (sf_ok, rt_ok, sf_detail) in zip(entries, sf_verdicts):
            pg_ok, pg_detail = oracle.verdict(sql)
            if pg_ok == sf_ok and rt_ok:
                agree.append((source, sql))
            else:
                if not rt_ok:
                    direction = "roundtrip-fails"
                elif sf_ok:
                    direction = "sqlforge-accepts-pg-rejects"
                else:
                    direction = "sqlforge-rejects-pg-accepts"
                gaps.append((direction, source, sql, pg_detail, sf_detail))
    finally:
        oracle.close()
    print(f"agree={len(agree)} gaps={len(gaps)}")

    # Shards: deterministic order is harvest order.
    for old in OUT_DIR.glob("statements-*.sql"):
        old.unlink()
    shard_count = 0
    for start in range(0, len(agree), SHARD_SIZE):
        path = OUT_DIR / f"statements-{shard_count:02d}.sql"
        write_shard(path, HEADER, agree[start : start + SHARD_SIZE])
        shard_count += 1
    write_shard(OUT_DIR / "full_harvest.sql", FULL_HEADER, entries)

    groups: dict[tuple[str, str], list] = defaultdict(list)
    for direction, source, sql, pg_detail, sf_detail in gaps:
        groups[(direction, leading_keyword(sql) or "?")].append(
            (source, sql, pg_detail, sf_detail)
        )
    with (ROOT / "tools" / "pg_known_gaps.txt").open("w") as f:
        f.write(
            "# Known PostgreSQL gaps: statements from the\n"
            "# PostgreSQL 19.0 regression harvest where the\n"
            "# sqlforge (postgres mode) verdict differs from\n"
            "# the oracle. Generated by\n"
            "# tools/extract_pg_regress.py; do not edit by\n"
            "# hand. These are gaps to implement, not\n"
            "# classifications: pg_differential.py --full\n"
            "# reports them as unclassified divergences.\n"
            f"# harvest={len(entries)} agree={len(agree)} "
            f"gaps={len(gaps)} duplicates={duplicates}\n"
            f"# excluded={dict(sorted(excluded.items()))}\n"
        )
        for (direction, head), items in sorted(
            groups.items(), key=lambda kv: (-len(kv[1]), kv[0])
        ):
            f.write(f"\n## {direction} / {head}: {len(items)} case(s)\n")
            for source, sql, pg_detail, sf_detail in items[:5]:
                flat = " ".join(sql.split())
                f.write(f"# {source}: {flat[:160]}\n")
                f.write(f"#   postgresql: {pg_detail[:160]}\n")
                f.write(f"#   sqlforge: {sf_detail[:160]}\n")
    print(f"shards={shard_count} full_harvest={len(entries)}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
