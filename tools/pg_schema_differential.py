#!/usr/bin/env python3
"""PostgreSQL schema differential oracle.

Each corpus case (tests/corpus/pg/schema_corpus.json) pairs
setup DDL with one statement to check. The oracle side runs
the setup DDL in a transaction that always rolls back, then
asks real PostgreSQL for the prepare-stage verdict:

- DDL and utility statements execute under a savepoint,
  because they cannot be PREPAREd and their validation is
  the execution-time catalog check.
- SELECT INTO and INSERT ... ON CONFLICT DO UPDATE use
  EXPLAIN, because PostgreSQL defers target-existence and
  conflict-target inference matching past PREPARE to
  planning; the checker mirrors the planning verdict for
  those constructs. Locking clauses use EXPLAIN for the
  same reason: PostgreSQL defers the materialized-view
  locking verdict past PREPARE to planning, and the
  checker mirrors the planning verdict.
- Everything else uses PREPARE, so runtime matters
  (constraint violations on data, division by zero, cast
  failures on values) are not verdicts.

The sqlforge side runs `sqlforge-check --schema` with
`--dialect postgres` on the same DDL and statement.

Fidelity rule: a sqlforge rejection where PostgreSQL
accepts is a defect, never a classified divergence. There
is no divergences file; any divergence exits nonzero.

Verdicts compared:
- Setup DDL acceptance (derivation vs execution).
- Statement acceptance (checker vs oracle verdict above).
- Result column names, when both sides accept, the
  statement returns rows, and it carries no parameters.

Usage:
  uv run --python 3.12 --with 'psycopg[binary]' \
      python3 tools/pg_schema_differential.py [--check-bin PATH]

The oracle DSN defaults to the local PostgreSQL 19.0
instance (socket /tmp, port 55432) and can be overridden
with the SQLFORGE_PG_DSN environment variable
(PG_DSN is accepted as a fallback).
"""

import argparse
import json
import os
import re
import subprocess
import sys
import tempfile
from collections import Counter
from pathlib import Path

import psycopg

ROOT = Path(__file__).resolve().parent.parent
DEFAULT_DSN = "host=/tmp port=55432 user=postgres dbname=postgres"

EXECUTE_PREFIXES = (
    "CREATE", "ALTER", "DROP", "ANALYZE", "VACUUM",
    "REINDEX", "BEGIN", "COMMIT", "ROLLBACK",
    "SAVEPOINT", "RELEASE", "EXPLAIN", "PRAGMA",
    "SET", "SHOW", "RESET", "TRUNCATE", "GRANT",
    "REVOKE", "COMMENT", "PREPARE", "EXECUTE",
    "DEALLOCATE", "REFRESH", "CALL", "DO",
    "DECLARE", "FETCH", "MOVE", "CLOSE", "LOCK",
    "LISTEN", "NOTIFY", "UNLISTEN", "DISCARD",
    "CHECKPOINT", "LOAD", "CLUSTER", "REPACK",
    "WAIT", "SECURITY", "REASSIGN", "IMPORT",
    "ABORT", "START", "ANALYSE", "COPY",
)


def flatten(text: str) -> str:
    return " ".join(text.split())


def oracle_verdict(cur, sql: str) -> tuple[bool, str]:
    """Return (accepted, detail) for one statement.

    Runs under a savepoint the caller rolls back.
    """
    body = sql.strip().rstrip(";").strip()
    upper = flatten(body).upper()
    cur.execute("SAVEPOINT sqlforge_case")
    try:
        if upper.startswith("COPY"):
            with cur.copy(body) as copy:
                if re.search(r"\bTO\s+(STDOUT|STDIN|PROGRAM|')", upper):
                    for _data in copy:
                        pass
        elif upper.startswith(EXECUTE_PREFIXES):
            cur.execute(body)
        elif re.search(r"\bON\s+CONFLICT\b.*\bDO\s+UPDATE\b", upper) or (
            re.search(r"\bSELECT\b.*\bINTO\b", upper)
            and not upper.startswith("INSERT")
        ) or re.search(
            r"\bFOR\s+(UPDATE|NO\s+KEY\s+UPDATE|SHARE|KEY\s+SHARE)\b",
            upper,
        ):
            cur.execute("EXPLAIN " + body)
            cur.fetchall()
        else:
            cur.execute("PREPARE sqlforge_case AS " + body)
            cur.execute("DEALLOCATE sqlforge_case")
    except psycopg.Error as e:
        cur.execute("ROLLBACK TO SAVEPOINT sqlforge_case")
        cur.execute("RELEASE SAVEPOINT sqlforge_case")
        return False, flatten(str(e))
    cur.execute("ROLLBACK TO SAVEPOINT sqlforge_case")
    cur.execute("RELEASE SAVEPOINT sqlforge_case")
    return True, "ok"


def split_statements(text: str) -> list[str]:
    """Split setup DDL on statement-terminating
    semicolons at line ends. Autocommit cases
    keep their DDL simple (no semicolons inside
    literals or bodies), so this is exact for
    them."""
    parts = []
    current = ""
    for line in text.splitlines(keepends=True):
        current += line
        if line.rstrip().endswith(";"):
            parts.append(current.strip())
            current = ""
    if current.strip():
        parts.append(current.strip())
    return [part for part in parts if part.strip("; \n")]


def oracle_autocommit(con, ddl: str, sql: str,
                      cleanup: list[str]) -> tuple[bool, bool, str]:
    """Run one case outside a transaction block,
    for statements PostgreSQL forbids inside
    one (CREATE/DROP DATABASE, CREATE/DROP
    TABLESPACE, ALTER SYSTEM). Setup statements
    run one by one in autocommit mode; cleanup
    statements always run afterward, ignoring
    errors, so no object survives the case.
    Returns (ddl_ok, sql_ok, detail)."""
    ddl_ok = True
    sql_ok = False
    detail = "ok"
    try:
        with con.cursor() as cur:
            cur.execute("SET search_path = public, pg_catalog")
            cur.execute("SET statement_timeout = '10s'")
            for statement in split_statements(ddl):
                try:
                    cur.execute(statement)
                except psycopg.Error as e:
                    ddl_ok = False
                    detail = flatten(str(e))
                    break
            if ddl_ok:
                try:
                    cur.execute(sql)
                    sql_ok = True
                except psycopg.Error as e:
                    detail = flatten(str(e))
    finally:
        with con.cursor() as cur:
            for statement in cleanup:
                try:
                    cur.execute(statement)
                except psycopg.Error:
                    pass
    return ddl_ok, sql_ok, detail


def oracle_columns(cur, sql: str) -> list[str] | None:
    """Result column names from executing under a savepoint.

    Returns None when the statement returns no rows, carries
    parameters, or execution fails for a runtime reason
    (the prepare verdict already compared acceptance).
    """
    body = sql.strip().rstrip(";").strip()
    upper = flatten(body).upper()
    if "$" in body or upper.startswith(EXECUTE_PREFIXES):
        return None
    if re.search(r"\bSELECT\b.*\bINTO\b", upper) and not upper.startswith("INSERT"):
        return None
    cur.execute("SAVEPOINT sqlforge_cols")
    try:
        cur.execute(body)
        cols = [d.name for d in cur.description] if cur.description else None
        if cur.description:
            cur.fetchall()
    except psycopg.Error:
        cols = None
    cur.execute("ROLLBACK TO SAVEPOINT sqlforge_cols")
    cur.execute("RELEASE SAVEPOINT sqlforge_cols")
    return cols


def checker_side(check_bin: str, ddl: str, sql: str) -> dict:
    with tempfile.NamedTemporaryFile(
        "w", suffix=".sql", delete=False
    ) as f:
        f.write(ddl)
        ddl_path = f.name
    try:
        proc = subprocess.run(
            [check_bin, "--schema", ddl_path, "--dialect", "postgres"],
            input=sql,
            capture_output=True,
            text=True,
            timeout=60,
        )
    finally:
        os.unlink(ddl_path)
    lines = proc.stdout.splitlines()
    result = {
        "ddl_ok": True,
        "ok": False,
        "cols": [],
        "diags": [],
        "unchecked": [],
    }
    for line in lines:
        if line == "DDL-REJECT":
            result["ddl_ok"] = False
        elif line == "OK":
            result["ok"] = True
        elif line.startswith("COL "):
            result["cols"].append(line[4:])
        elif line.startswith("DIAG "):
            result["diags"].append(line[5:])
        elif line.startswith("UNCHECKED "):
            result["unchecked"].append(line[10:])
    if proc.returncode not in (0, 1) or not lines:
        result["diags"].append(
            f"checker exit {proc.returncode}: {flatten(proc.stderr)}"
        )
    return result


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument(
        "--check-bin",
        default=str(ROOT / "zig-out" / "bin" / "sqlforge-check"),
    )
    parser.add_argument(
        "--corpus",
        default=str(ROOT / "tests" / "corpus" / "pg" / "schema_corpus.json"),
    )
    args = parser.parse_args()

    cases = json.loads(Path(args.corpus).read_text())
    dsn = os.environ.get(
        "SQLFORGE_PG_DSN", os.environ.get("PG_DSN", DEFAULT_DSN)
    )
    divergences = []
    unchecked_counter: Counter = Counter()
    agree = 0

    with psycopg.connect(dsn, autocommit=True) as con:
        with con.cursor() as cur:
            # Tablespace corpus cases name server
            # directories; create them on the
            # server filesystem when absent.
            for directory in ("/tmp/sqlforge-ts-a", "/tmp/sqlforge-ts-b"):
                try:
                    cur.execute(
                        "COPY (SELECT 1) TO PROGRAM %s",
                        (f"mkdir -p {directory}",),
                    )
                except Exception:
                    pass
            cur.execute("SHOW server_version")
            version = cur.fetchone()[0]
            if isinstance(version, bytes):
                version = version.decode()
        print(f"oracle: PostgreSQL {version}")
        for index, case in enumerate(cases):
            ddl = case["ddl"]
            sql = case["sql"]
            checker = checker_side(args.check_bin, ddl, sql)
            for construct in checker["unchecked"]:
                unchecked_counter[construct] += 1

            if case.get("autocommit"):
                ddl_ok, pg_ok, detail = oracle_autocommit(
                    con, ddl, sql, case.get("cleanup", []))
                if ddl_ok != checker["ddl_ok"]:
                    divergences.append(
                        (index, sql, f"DDL verdict differs: "
                         f"postgres={'accept' if ddl_ok else 'reject'} "
                         f"checker={'accept' if checker['ddl_ok'] else 'reject'} "
                         f"(postgres: {detail}; checker: "
                         f"{'; '.join(checker['diags']) or 'ok'})")
                    )
                    continue
                if not ddl_ok:
                    agree += 1
                    continue
                if pg_ok != checker["ok"]:
                    divergences.append(
                        (index, sql, f"verdict differs: "
                         f"postgres={'accept' if pg_ok else 'reject'} "
                         f"checker={'accept' if checker['ok'] else 'reject'} "
                         f"(postgres: {detail}; checker: "
                         f"{'; '.join(checker['diags']) or 'ok'})")
                    )
                    continue
                agree += 1
                continue

            with con.cursor() as cur:
                cur.execute("BEGIN")
                try:
                    cur.execute("SET LOCAL search_path = public, pg_catalog")
                    cur.execute("SET LOCAL statement_timeout = '10s'")
                    ddl_ok = True
                    ddl_detail = "ok"
                    if ddl.strip():
                        cur.execute("SAVEPOINT sqlforge_ddl")
                        try:
                            cur.execute(ddl)
                        except psycopg.Error as e:
                            ddl_ok = False
                            ddl_detail = flatten(str(e))
                            cur.execute("ROLLBACK TO SAVEPOINT sqlforge_ddl")
                        cur.execute("RELEASE SAVEPOINT sqlforge_ddl")
                    if ddl_ok != checker["ddl_ok"]:
                        divergences.append(
                            (index, sql, f"DDL verdict differs: "
                             f"postgres={'accept' if ddl_ok else 'reject'} "
                             f"checker={'accept' if checker['ddl_ok'] else 'reject'} "
                             f"(postgres: {ddl_detail}; checker: "
                             f"{'; '.join(checker['diags']) or 'ok'})")
                        )
                        continue
                    if not ddl_ok:
                        agree += 1
                        continue
                    pg_ok, pg_detail = oracle_verdict(cur, sql)
                    if pg_ok != checker["ok"]:
                        divergences.append(
                            (index, sql, f"verdict differs: "
                             f"postgres={'accept' if pg_ok else 'reject'} "
                             f"checker={'accept' if checker['ok'] else 'reject'} "
                             f"(postgres: {pg_detail}; checker: "
                             f"{'; '.join(checker['diags']) or 'ok'})")
                        )
                        continue
                    if pg_ok:
                        cols = oracle_columns(cur, sql)
                        if any(
                            "unknown columns" in u or "catalog relation" in u
                            for u in checker["unchecked"]
                        ):
                            cols = None
                        if cols is not None and cols != checker["cols"]:
                            divergences.append(
                                (index, sql, f"result columns differ: "
                                 f"postgres={cols} checker={checker['cols']}")
                            )
                            continue
                    agree += 1
                finally:
                    cur.execute("ROLLBACK")

    for index, sql, detail in divergences:
        print(f"UNCLASSIFIED [{index}]: {flatten(sql)} :: {detail}")
    if unchecked_counter:
        print("unchecked constructs:")
        for construct, count in unchecked_counter.most_common():
            print(f"  {count}x {construct}")
    print(
        f"cases={len(cases)} agree={agree} "
        f"unclassified={len(divergences)}"
    )
    return 1 if divergences else 0


if __name__ == "__main__":
    sys.exit(main())
