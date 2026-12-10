#!/usr/bin/env python3
"""Differential oracle: compare sqlforge accept/reject verdicts
against real SQLite for every corpus statement.

SQLite verdict: execute the statement under a SAVEPOINT on an
in-memory database and roll back. Errors whose message indicates
a syntax problem count as reject; every other outcome (success,
or a semantic error such as "no such table") counts as accept,
because the statement parsed.

sqlforge verdict: run the sqlforge-check tool (parseOne).

Every divergence must be classified in tools/divergences.txt;
the harness exits nonzero when an unclassified divergence exists.

Usage: python3 tools/differential.py [--check-bin PATH]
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

SYNTAX_MARKERS = (
    "syntax error",
    "unrecognized token",
    "incomplete input",
    "near \"",
    "unrecognized",
    "unsupported",
)


def split_statements(source: str) -> list[str]:
    stmts: list[str] = []
    buf = ""
    for line in source.splitlines(True):
        buf += line
        if sqlite3.complete_statement(buf):
            stmts.append(buf)
            buf = ""
    if buf.strip():
        stmts.append(buf)
    return [s for s in stmts if s.strip()]


def split_reject(source: str) -> list[str]:
    chunks = source.split("\n--#\n")
    out = []
    for chunk in chunks:
        trimmed = chunk.strip()
        if not trimmed or trimmed.startswith("-- Reject"):
            continue
        out.append(trimmed)
    return out


def sqlite_verdict(con: sqlite3.Connection, stmt: str) -> tuple[bool, str]:
    """Return (accepted, detail) for one statement.

    The statement is prepared with EXPLAIN, which forces a full
    parse without execution side effects. Statements that cannot
    take an EXPLAIN prefix (EXPLAIN itself, some PRAGMAs) fall
    back to execution under a savepoint. Syntax-class errors are
    rejects; semantic errors mean the statement parsed.
    """
    body = stmt.strip().rstrip(";").strip()
    if not body:
        return True, "empty"
    upper = body.upper()
    if not upper.startswith("EXPLAIN"):
        try:
            con.execute("EXPLAIN " + body).fetchall()
            return True, "ok"
        except sqlite3.Error as exc:
            msg = str(exc).lower()
            if any(marker in msg for marker in SYNTAX_MARKERS):
                return False, str(exc)
            if "incorrect number of bindings" in msg:
                return True, f"semantic: {exc}"
            # EXPLAIN inapplicable or semantic failure: fall
            # through to execution for a second opinion only when
            # the error is not clearly semantic.
            if "no such" in msg or "already exists" in msg:
                return True, f"semantic: {exc}"
    try:
        con.execute("SAVEPOINT sf")
    except sqlite3.Error:
        pass
    try:
        cur = con.execute(stmt)
        cur.fetchall()
        return True, "ok"
    except sqlite3.Error as exc:
        msg = str(exc).lower()
        if any(marker in msg for marker in SYNTAX_MARKERS):
            return False, str(exc)
        return True, f"semantic: {exc}"
    finally:
        try:
            con.execute("ROLLBACK TO sf")
            con.execute("RELEASE sf")
        except sqlite3.Error:
            pass


def split_all(text: str) -> list[str]:
    """Split SQL text into statements by scanning for complete
    statements character by character (handles several statements
    on one line and an unterminated tail)."""
    parts: list[str] = []
    buf = ""
    for ch in text:
        buf += ch
        if ch == ";" and sqlite3.complete_statement(buf):
            parts.append(buf)
            buf = ""
    if buf.strip():
        parts.append(buf)
    return [p for p in parts if p.strip()]


def sqlite_verdict_multi(con: sqlite3.Connection, text: str) -> tuple[bool, str]:
    """Verdict for a chunk that may hold several statements."""
    parts = split_all(text)
    if not parts:
        return sqlite_verdict(con, text)
    for part in parts:
        ok, detail = sqlite_verdict(con, part)
        if ok and "already exists" in detail:
            # SQLite checks object existence before finishing
            # syntax validation for CREATE statements; retry on a
            # bare connection so syntax errors surface.
            bare = sqlite3.connect(":memory:", isolation_level=None)
            ok, detail = sqlite_verdict(bare, part)
            bare.close()
        if not ok:
            return ok, detail
    return True, "ok"


def sqlforge_verdict(check_bin: str, stmt: str) -> tuple[bool, str]:
    proc = subprocess.run(
        [check_bin], input=stmt.encode(), capture_output=True, timeout=30
    )
    return proc.returncode == 0, proc.stdout.decode().strip()


def load_divergences() -> list[tuple[re.Pattern[str], str]]:
    path = ROOT / "tools" / "divergences.txt"
    entries: list[tuple[re.Pattern[str], str]] = []
    if not path.exists():
        return entries
    for raw in path.read_text().splitlines():
        line = raw.strip()
        if not line or line.startswith("#"):
            continue
        pattern, _, reason = line.partition(" :: ")
        entries.append((re.compile(pattern), reason))
    return entries


def classify(stmt: str, divergences: list[tuple[re.Pattern[str], str]]) -> str | None:
    flat = " ".join(stmt.split())
    for pattern, reason in divergences:
        if pattern.search(flat):
            return reason
    return None


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--check-bin", default=str(ROOT / "zig-out" / "bin" / "sqlforge-check"))
    args = parser.parse_args()

    print(f"sqlite3 library version: {sqlite3.sqlite_version}")
    # Run inside a scratch directory: corpus ATTACH statements
    # create database files relative to the working directory.
    scratch = tempfile.TemporaryDirectory(prefix="sqlforge-diff-")
    os.chdir(scratch.name)
    divergences = load_divergences()
    con = sqlite3.connect(":memory:", isolation_level=None)
    # Dummy tables so that name resolution succeeds and syntax
    # errors surface instead of "no such table" (SQLite resolves
    # some names before finishing syntax validation, e.g. in
    # ALTER TABLE and CREATE TRIGGER).
    dummy_cols = (
        "a, b, c, id, x, y, z, n, s, v, full_name, age, email, "
        "owner, balance, meta, user_id, title, body, name, ref_id"
    )
    for table in (
        "t", "u", "people", "posts", "accounts", "other",
        "t1", "t2", "t3", "t4", "sub", "v", "moved", "adults",
    ):
        con.execute(f"CREATE TABLE {table} ({dummy_cols})")

    accept_src = (ROOT / "tests" / "corpus" / "accept" / "basic.sql").read_text()
    reject_src = (ROOT / "tests" / "corpus" / "reject" / "basic.sql").read_text()

    cases: list[tuple[str, str]] = []
    for stmt in split_statements(accept_src):
        cases.append(("accept", stmt))
    for stmt in split_reject(reject_src):
        cases.append(("reject", stmt))
    # SQLLogicTest statements (generated by
    # tools/extract_sqllogictest.py): verdicts compared the
    # same way; divergences classified in divergences.txt.
    slt_path = ROOT / "tests" / "corpus" / "sqllogictest" / "statements.sql"
    if slt_path.exists():
        for stmt in split_reject(slt_path.read_text()):
            body = "\n".join(
                line for line in stmt.splitlines()
                if not line.strip().startswith("--")
            ).strip()
            if body:
                cases.append(("sqllogictest", stmt))

    unclassified: list[str] = []
    classified = 0
    agree = 0
    for kind, stmt in cases:
        sqlite_ok, sqlite_detail = sqlite_verdict_multi(con, stmt)
        sf_ok, sf_detail = sqlforge_verdict(args.check_bin, stmt)
        if sqlite_ok == sf_ok:
            agree += 1
            continue
        flat = " ".join(stmt.split())
        reason = classify(stmt, divergences)
        direction = (
            "sqlforge accepts, sqlite rejects"
            if sf_ok
            else "sqlforge rejects, sqlite accepts"
        )
        line = f"[{kind}] {direction}: {flat[:140]}"
        if reason is None:
            unclassified.append(
                f"{line}\n    sqlite: {sqlite_detail}\n    sqlforge: {sf_detail}"
            )
        else:
            classified += 1
            print(f"classified divergence ({reason}): {line}")

    print(
        f"cases={len(cases)} agree={agree} classified={classified} "
        f"unclassified={len(unclassified)}"
    )
    for entry in unclassified:
        print("UNCLASSIFIED:", entry)
    return 1 if unclassified else 0


if __name__ == "__main__":
    sys.exit(main())
