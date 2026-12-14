#!/usr/bin/env python3
"""Schema differential oracle: compare sqlforge schema-check
verdicts against real SQLite prepare verdicts.

Each corpus case (tests/corpus/schema_corpus.json) pairs DDL that
builds a schema with one statement to check. The SQLite
side creates an in-memory database from the DDL and
asks for the verdict SQLite itself gives: queries and
DML are prepared with EXPLAIN (parse, name resolution,
and prepare-time semantic checks, without execution),
while DDL statements execute under a savepoint and
roll back, because EXPLAIN is not a faithful proxy for
DDL (it defers view-body resolution and accepts a
duplicate RENAME COLUMN that execution rejects).
Result column names come from executing the statement
under a savepoint and reading the cursor description.
The sqlforge side runs `sqlforge-check --schema` with
the same DDL and statement.

Fidelity rule: a sqlforge rejection where SQLite
accepts is a defect, never a classified divergence.
The only permitted classified divergences are
documented SQLite limits that sqlforge resource
budgets mirror and oracle-version skew; each entry in
tools/schema_divergences.txt states its source.

Verdicts compared:
- DDL acceptance (derivation vs SQLite executescript).
- Statement acceptance (checker status vs SQLite prepare).
- Result column names, when both sides accept and SQLite
  reports a description.

Every divergence must be classified in
tools/schema_divergences.txt; the harness exits nonzero
when an unclassified divergence exists.

Usage: python3 tools/schema_differential.py [--check-bin PATH]
"""

import argparse
import json
import re
import sqlite3
import subprocess
import sys
import tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "tools"))

from oracle_env import check_bin_default  # noqa: E402


def flatten(text: str) -> str:
    return " ".join(text.split())


def load_divergences() -> list[tuple[re.Pattern, str]]:
    path = ROOT / "tools" / "schema_divergences.txt"
    entries = []
    for line in path.read_text().splitlines():
        line = line.strip()
        if not line or line.startswith("#"):
            continue
        pattern, _, reason = line.partition("::")
        entries.append((re.compile(pattern.strip()), reason.strip()))
    return entries


def sqlite_side(ddl: str, sql: str) -> dict:
    con = sqlite3.connect(":memory:")
    try:
        if ddl.strip():
            try:
                con.executescript(ddl)
            except sqlite3.Error as e:
                return {"ddl_ok": False, "detail": str(e)}
        body = sql.strip().rstrip(";").strip()
        bindings = [1] * body.count("?")
        verdict_body = body
        upper_probe = flatten(body).upper()
        if upper_probe.startswith("EXPLAIN QUERY PLAN "):
            verdict_body = body[len("EXPLAIN QUERY PLAN "):]
        elif upper_probe.startswith("EXPLAIN "):
            verdict_body = body[len("EXPLAIN "):]
        first = flatten(verdict_body).upper().split(" ", 1)[0] if verdict_body.strip() else ""
        ddl_like = first in {"CREATE", "ALTER", "DROP", "REINDEX", "ANALYZE", "PRAGMA"}
        tx_like = first in {"BEGIN", "COMMIT", "END", "ROLLBACK", "SAVEPOINT", "RELEASE", "ATTACH", "DETACH"}
        try:
            if ddl_like:
                con.execute("SAVEPOINT probe")
                try:
                    con.execute(verdict_body, bindings).fetchall()
                finally:
                    con.execute("ROLLBACK TO probe")
                    con.execute("RELEASE probe")
            elif tx_like:
                pass
            else:
                con.execute("EXPLAIN " + verdict_body, bindings).fetchall()
        except sqlite3.Error as e:
            return {"ddl_ok": True, "ok": False, "detail": str(e)}
        columns = None
        upper = flatten(body).upper()
        query_like = upper.startswith(("SELECT", "WITH", "VALUES")) or "RETURNING" in upper
        if query_like:
            try:
                con.execute("SAVEPOINT probe")
                cur = con.execute(body, bindings)
                if cur.description is not None:
                    columns = [d[0] for d in cur.description]
                con.execute("ROLLBACK TO probe")
                con.execute("RELEASE probe")
            except sqlite3.Error:
                columns = None
        return {"ddl_ok": True, "ok": True, "columns": columns}
    finally:
        con.close()


def checker_side(check_bin: str, ddl: str, sql: str, tmp: Path) -> dict:
    ddl_file = tmp / "schema.sql"
    ddl_file.write_text(ddl)
    proc = subprocess.run(
        [check_bin, "--schema", str(ddl_file)],
        input=sql.encode(),
        capture_output=True,
    )
    lines = proc.stdout.decode().splitlines()
    if not lines:
        return {"tool_error": proc.stderr.decode()[:200]}
    if lines[0] == "DDL-REJECT":
        return {"ddl_ok": False, "detail": "; ".join(lines[1:])}
    ok = lines[0] == "OK"
    columns = [line[4:] for line in lines if line.startswith("COL ")]
    diags = [line[5:] for line in lines if line.startswith("DIAG ")]
    return {"ddl_ok": True, "ok": ok, "columns": columns, "detail": "; ".join(diags)}


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--check-bin", default=check_bin_default())
    args = parser.parse_args()

    cases = json.loads((ROOT / "tests" / "corpus" / "schema_corpus.json").read_text())
    divergences = load_divergences()

    agree = 0
    classified = 0
    unclassified: list[str] = []

    with tempfile.TemporaryDirectory() as tmp_name:
        tmp = Path(tmp_name)
        for case in cases:
            ddl, sql = case["ddl"], case["sql"]
            lite = sqlite_side(ddl, sql)
            chk = checker_side(args.check_bin, ddl, sql, tmp)
            problems = []
            if "tool_error" in chk:
                problems.append(f"tool error: {chk['tool_error']}")
            elif lite["ddl_ok"] != chk["ddl_ok"]:
                problems.append(
                    f"DDL verdict differs: sqlite={'accept' if lite['ddl_ok'] else 'reject'} "
                    f"checker={'accept' if chk['ddl_ok'] else 'reject'} ({chk.get('detail', '')})"
                )
            elif lite["ddl_ok"]:
                if lite["ok"] != chk["ok"]:
                    problems.append(
                        f"verdict differs: sqlite={'accept' if lite['ok'] else 'reject'} "
                        f"checker={'accept' if chk['ok'] else 'reject'} "
                        f"(sqlite: {lite.get('detail', 'ok')}; checker: {chk.get('detail', 'ok')})"
                    )
                elif lite["ok"] and lite["columns"] is not None:
                    if lite["columns"] != chk["columns"]:
                        problems.append(
                            f"result columns differ: sqlite={lite['columns']} checker={chk['columns']}"
                        )
            if not problems:
                agree += 1
                continue
            flat = flatten(sql)
            # Divergence patterns may target the statement or
            # the DDL that built the schema (derivation-level
            # divergences), so match against both.
            haystack = flatten(ddl) + " " + flat
            matched = None
            for pattern, reason in divergences:
                if pattern.search(haystack):
                    matched = reason
                    break
            if matched:
                classified += 1
                print(f"classified divergence ({matched}): {flat}")
            else:
                for p in problems:
                    unclassified.append(f"{flat} :: {p}")

    for u in unclassified:
        print(f"UNCLASSIFIED: {u}")
    print(f"cases={len(cases)} agree={agree} classified={classified} unclassified={len(unclassified)}")
    return 1 if unclassified else 0


if __name__ == "__main__":
    sys.exit(main())
