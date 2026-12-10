#!/usr/bin/env python3
"""Extract SQL statements from SQLite's TCL test files.

Reads test/*.test from an unpacked SQLite source tree
(sqlite.org source zip), extracts the SQL argument of
execsql / do_execsql_test / catchsql / db eval style
commands, splits multi-statement strings, and writes
committed corpus shards under
tests/corpus/sqlite_tcl/statements-NN.sql using the
--# separator convention.

Statements containing TCL substitutions ($variable or
[command] outside string literals) are skipped: they
are not literal SQL. Expected-result arguments are
never extracted.

Usage:
    python3 tools/extract_sqlite_tcl.py <sqlite-src-dir>
        [--shard-size N] [--out-dir DIR]
"""

import argparse
import re
import sqlite3
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent

COMMANDS = (
    "do_execsql_test",
    "do_catchsql_test",
    "execsql",
    "catchsql",
    "db eval",
    "db2 eval",
    "db3 eval",
)

SQL_START = re.compile(
    r"^\s*(SELECT|INSERT|UPDATE|DELETE|CREATE|DROP|ALTER|PRAGMA|"
    r"BEGIN|COMMIT|ROLLBACK|SAVEPOINT|RELEASE|VACUUM|ANALYZE|"
    r"REINDEX|ATTACH|DETACH|EXPLAIN|WITH|VALUES|REPLACE|TABLE)\b",
    re.IGNORECASE,
)


def braced(text: str, i: int) -> tuple[str, int] | None:
    """Parse a TCL braced string at text[i] == '{'.

    Returns (content, index_after_closing_brace) or
    None when unbalanced. Backslash-escaped braces do
    not count toward nesting, per TCL rules.
    """
    assert text[i] == "{"
    depth = 0
    j = i
    while j < len(text):
        c = text[j]
        if c == "\\":
            j += 2
            continue
        if c == "{":
            depth += 1
        elif c == "}":
            depth -= 1
            if depth == 0:
                return text[i + 1 : j], j + 1
        j += 1
    return None


def skip_ws(text: str, i: int) -> int:
    while i < len(text) and text[i] in " \t\r\n":
        i += 1
    return i


def skip_token(text: str, i: int) -> int:
    """Skip one TCL word (bare, quoted, or braced)."""
    i = skip_ws(text, i)
    if i >= len(text):
        return i
    if text[i] == "{":
        parsed = braced(text, i)
        return parsed[1] if parsed else len(text)
    if text[i] == '"':
        j = i + 1
        while j < len(text) and text[j] != '"':
            if text[j] == "\\":
                j += 1
            j += 1
        return min(j + 1, len(text))
    j = i
    while j < len(text) and text[j] not in " \t\r\n":
        j += 1
    return j


def has_tcl_substitution(sql: str) -> bool:
    """True when $var or [cmd] appears outside SQL
    string literals and quoted identifiers."""
    i = 0
    while i < len(sql):
        c = sql[i]
        if c in "'\"`":
            quote = c
            i += 1
            while i < len(sql):
                if sql[i] == quote:
                    if i + 1 < len(sql) and sql[i + 1] == quote:
                        i += 2
                        continue
                    i += 1
                    break
                i += 1
            continue
        if c == "$" and i + 1 < len(sql) and (sql[i + 1].isalnum() or sql[i + 1] in "_{:"):
            return True
        if c == "[":
            # Bracket-quoted identifiers are SQL, not
            # TCL: [name] with no spaces or nested
            # brackets. Anything else is a substitution.
            end = sql.find("]", i + 1)
            if end == -1:
                return True
            inner = sql[i + 1 : end]
            if any(ch in inner for ch in " \t\n["):
                return True
            i = end + 1
            continue
        i += 1
    return False


def split_statements(sql: str) -> list[str]:
    stmts: list[str] = []
    buf = ""
    for line in sql.splitlines(True):
        buf += line
        if sqlite3.complete_statement(buf):
            stmts.append(buf)
            buf = ""
    if buf.strip():
        stmts.append(buf)
    return [s.strip() for s in stmts if s.strip()]


def extract_from_text(text: str) -> list[str]:
    out: list[str] = []
    for cmd in COMMANDS:
        for m in re.finditer(r"(?<![\w:])" + re.escape(cmd) + r"\b", text):
            i = m.end()
            if cmd.startswith("do_"):
                i = skip_token(text, i)  # test name
            i = skip_ws(text, i)
            if i >= len(text) or text[i] != "{":
                continue
            parsed = braced(text, i)
            if not parsed:
                continue
            sql = parsed[0]
            if not SQL_START.match(sql):
                continue
            if has_tcl_substitution(sql):
                continue
            if re.search(r"%[A-Z][A-Z0-9_]*%", sql):
                # TCL template placeholder (%WO% and kin),
                # substituted by the test harness.
                continue
            out.extend(split_statements(sql))
    return out


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("src_dir", help="unpacked SQLite source tree")
    parser.add_argument("--shard-size", type=int, default=4000)
    parser.add_argument(
        "--out-dir",
        default=str(ROOT / "tests" / "corpus" / "sqlite_tcl"),
    )
    args = parser.parse_args()

    test_dir = Path(args.src_dir) / "test"
    if not test_dir.is_dir():
        print(f"no test dir under {args.src_dir}", file=sys.stderr)
        return 2

    seen: set[str] = set()
    statements: list[str] = []
    for path in sorted(test_dir.glob("*.test")):
        text = path.read_text(errors="replace")
        for stmt in extract_from_text(text):
            flat = " ".join(stmt.split())
            if flat in seen:
                continue
            seen.add(flat)
            statements.append(stmt)

    out_dir = Path(args.out_dir)
    out_dir.mkdir(parents=True, exist_ok=True)
    for old in out_dir.glob("statements-*.sql"):
        old.unlink()
    shard_count = 0
    for start in range(0, len(statements), args.shard_size):
        shard = statements[start : start + args.shard_size]
        path = out_dir / f"statements-{shard_count:02d}.sql"
        with path.open("w") as f:
            f.write(
                "-- SQLite TCL test corpus: statements extracted from\n"
                "-- SQLite's public test/*.test files by\n"
                "-- tools/extract_sqlite_tcl.py. One statement per\n"
                "-- chunk, separated by --# lines.\n"
            )
            for stmt in shard:
                f.write("--#\n")
                f.write(stmt.rstrip() + "\n")
        shard_count += 1
    print(f"extracted {len(statements)} statements into {shard_count} shards")
    return 0


if __name__ == "__main__":
    sys.exit(main())
