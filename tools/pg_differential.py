#!/usr/bin/env python3
"""Differential oracle: sqlforge PostgreSQL verdicts vs real PostgreSQL.

Every corpus statement gets two verdicts:

  PostgreSQL: a prepare-stage verdict from a real server
  (pinned oracle: PostgreSQL 19.0; see docs/testing.md).
  The statement class decides how the verdict is obtained
  without execution side effects:

    SELECT / WITH / VALUES / TABLE / INSERT / UPDATE /
    DELETE / MERGE
        EXPLAIN (without ANALYZE) prefix. The server
        parses and analyzes but does not execute, so
        data-modifying CTEs and SELECT INTO are safe.
    DDL and utility statements (CREATE / ALTER / DROP /
    GRANT / EXPLAIN / PREPARE / SET / SHOW / ...)
        Executed inside a savepoint in a scratch schema
        and rolled back to the savepoint. Statements that
        cannot run in a transaction block (CREATE INDEX
        CONCURRENTLY, VACUUM, ...) fail with SQLSTATE
        25001 after parsing, which counts as parsed.
    Transaction control (BEGIN / COMMIT / ROLLBACK / ...)
        Executed on a throwaway connection (COMMIT and
        ROLLBACK get a BEGIN first), never on the corpus
        connection, so the scratch schema survives.

  A statement counts as PostgreSQL-rejected only on a
  syntax-class SQLSTATE (42601 syntax_error, 42602
  invalid_name, 22025 invalid_escape_sequence). Every
  other outcome - success, or a semantic error such as
  undefined_table, datatype_mismatch, or a statement
  timeout - means the grammar accepted the statement;
  name and type resolution are not grammar verdicts.

  sqlforge: the sqlforge-check tool in --batch
  --roundtrip --dialect postgres mode. Accepted
  statements must also print and reparse to an equal AST.

Setup: tests/corpus/pg/setup.sql runs once in a scratch
schema (dropped at the end); each case then runs under a
savepoint that is rolled back, so cases cannot see each
other's effects.

Every divergence must be classified in
tools/pg_divergences.txt, which is reserved for genuine
oracle-version or environment skew (for example a syntax
form whose verdict changed between PostgreSQL minor
releases). A form PostgreSQL accepts and sqlforge
rejects is a known gap, not a classification: it belongs
in the gap inventory (tools/pg_known_gaps.txt) and keeps
the full-harvest run red until implemented.

Usage:
    uv run --python 3.12 --with 'psycopg[binary]' \\
        python3 tools/pg_differential.py [--check-bin PATH]
        [--full] [--corpus PATH ...] [--limit N]

The default run covers the committed corpus:
tests/corpus/pg/basic.sql, tests/corpus/pg/reject.sql,
tests/corpus/pg/keyword_names.sql,
tests/corpus/pg_new/basic.sql, and the harvested shard
tests/corpus/pg/statements-*.sql.
--full replaces the shard with the complete harvest
(tests/corpus/pg/full_harvest.sql), which includes known
gaps and therefore reports unclassified divergences.
Connection: SQLFORGE_PG_DSN, defaulting to the local
oracle socket (host=/tmp port=55432 user=postgres
dbname=postgres).
"""

import argparse
import os
import re
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "tools"))

DEFAULT_DSN = "host=/tmp port=55432 user=postgres dbname=postgres"
SCRATCH_SCHEMA = "sqlforge_pg_diff"

# SQLSTATEs that mean the grammar itself rejected the
# statement. Everything else is a semantic verdict on a
# statement that parsed.
SYNTAX_SQLSTATES = {"42601", "42602", "22025"}

# PostgreSQL reports some parse-analysis arity errors
# with the syntax_error SQLSTATE. The grammar accepted
# these statements; the rejection depends on resolved
# column counts, so they are semantic verdicts, like
# undefined_table. Each pattern is an observed oracle
# message (PostgreSQL 19.0).
ANALYSIS_42601 = (
    "subquery has too many columns",
    "subquery has too few columns",
    "subquery must return only one column",
    "INSERT has more expressions than target columns",
    "INSERT has more target columns than expressions",
    "VALUES lists must all be the same length",
    "each UNION query must have the same number of columns",
    "each INTERSECT query must have the same number of columns",
    "each EXCEPT query must have the same number of columns",
    "columns available but",
    "WHERE clause not allowed with COPY TO",
    "cannot specify DELIMITER in BINARY mode",
    "conflicting or redundant options",
    "positional argument cannot follow named argument",
    "requires a Boolean value",
    "COPY option",
    "unrecognized VACUUM option",
    "unrecognized ANALYZE option",
    "unrecognized REPACK option",
    "unrecognized CLUSTER option",
    "unrecognized WAIT option",
)


def is_syntax_reject(sqlstate: str, message: str) -> bool:
    if sqlstate not in SYNTAX_SQLSTATES:
        return False
    if sqlstate == "42601" and any(pat in message for pat in ANALYSIS_42601):
        return False
    return True

EXPLAIN_HEADS = {
    "select", "with", "values", "table",
    "insert", "update", "delete", "merge",
}
TXN_HEADS = {"begin", "start", "commit", "end", "rollback", "abort"}


def strip_comments(text: str) -> str:
    """Remove -- and /* */ comments outside strings.

    Only used to find the leading keyword and to test for
    emptiness, so string contents are preserved verbatim
    and comment text becomes a single space.
    """
    out: list[str] = []
    i = 0
    n = len(text)
    while i < n:
        ch = text[i]
        two = text[i : i + 2]
        if two == "--":
            end = text.find("\n", i)
            i = n if end < 0 else end
            out.append(" ")
        elif two == "/*":
            depth = 1
            i += 2
            while i < n and depth:
                if text[i : i + 2] == "/*":
                    depth += 1
                    i += 2
                elif text[i : i + 2] == "*/":
                    depth -= 1
                    i += 2
                else:
                    i += 1
            out.append(" ")
        elif ch in "'\"":
            quote = ch
            out.append(ch)
            i += 1
            while i < n:
                out.append(text[i])
                if text[i] == quote:
                    if text[i + 1 : i + 2] == quote:
                        out.append(quote)
                        i += 2
                        continue
                    i += 1
                    break
                i += 1
        elif ch == "$":
            match = re.match(r"\$[A-Za-z_\x80-\xff][\w\x80-\xff]*\$|\$\$", text[i:])
            if match:
                tag = match.group(0)
                end = text.find(tag, i + len(tag))
                end = n if end < 0 else end + len(tag)
                out.append(text[i:end])
                i = end
            else:
                out.append(ch)
                i += 1
        else:
            out.append(ch)
            i += 1
    return "".join(out)


def leading_keyword(stmt: str) -> str:
    body = strip_comments(stmt).strip()
    body = body.lstrip("(").strip()
    match = re.match(r"[A-Za-z]+", body)
    return match.group(0).lower() if match else ""


def split_shard(text: str) -> list[tuple[str, str]]:
    """Split a --#-separated corpus file into (source, sql)."""
    cases: list[tuple[str, str]] = []
    for chunk in text.split("\n--#\n"):
        source = ""
        lines = []
        for line in chunk.splitlines():
            if line.startswith("-- source:"):
                source = line[len("-- source:") :].strip()
            else:
                lines.append(line)
        sql = "\n".join(lines).strip()
        if strip_comments(sql).strip().strip(";"):
            cases.append((source, sql))
    return cases


def split_plain(text: str) -> list[tuple[str, str]]:
    """Split a plain .sql corpus file into statements.

    Semicolons inside strings, dollar-quoted strings, and
    comments do not split. Comment lines are dropped.
    """
    cases: list[tuple[str, str]] = []
    buf: list[str] = []
    i = 0
    n = len(text)
    start_line = 1
    line = 1
    while i < n:
        ch = text[i]
        two = text[i : i + 2]
        if ch == "\n":
            line += 1
            buf.append(ch)
            i += 1
        elif two == "--":
            end = text.find("\n", i)
            i = n if end < 0 else end
        elif two == "/*":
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
        elif ch in "'\"":
            quote = ch
            j = i + 1
            while j < n:
                if text[j] == "\n":
                    line += 1
                if text[j] == quote:
                    if text[j + 1 : j + 2] == quote:
                        j += 2
                        continue
                    j += 1
                    break
                j += 1
            buf.append(text[i:j])
            i = j
        elif ch == "$":
            match = re.match(r"\$[A-Za-z_\x80-\xff][\w\x80-\xff]*\$|\$\$", text[i:])
            if match:
                tag = match.group(0)
                end = text.find(tag, i + len(tag))
                end = n if end < 0 else end + len(tag)
                buf.append(text[i:end])
                line += text[i:end].count("\n")
                i = end
            else:
                buf.append(ch)
                i += 1
        elif ch == ";":
            buf.append(ch)
            sql = "".join(buf).strip()
            if strip_comments(sql).strip().strip(";"):
                cases.append((f"line {start_line}", sql))
            buf = []
            i += 1
            start_line = line
        else:
            if not "".join(buf).strip():
                start_line = line
            buf.append(ch)
            i += 1
    sql = "".join(buf).strip()
    if strip_comments(sql).strip().strip(";"):
        cases.append((f"line {start_line}", sql))
    return cases


class PgOracle:
    """Prepare-stage verdicts from a real PostgreSQL server."""

    def __init__(self, dsn: str):
        try:
            import psycopg
            from psycopg import pq
        except ImportError:
            raise SystemExit(
                "psycopg is required: uv run --python 3.12 "
                "--with 'psycopg[binary]' python3 tools/pg_differential.py"
            )
        self._psycopg = psycopg
        self._pq = pq
        self.dsn = dsn
        self.con = psycopg.connect(dsn, autocommit=False)
        self.version = self._scalar("SHOW server_version")
        self._exec(f"DROP SCHEMA IF EXISTS {SCRATCH_SCHEMA} CASCADE")
        self._exec(f"CREATE SCHEMA {SCRATCH_SCHEMA}")
        self._exec(f"SET search_path = {SCRATCH_SCHEMA}, pg_catalog")
        self._exec("SET statement_timeout = '10s'")
        self._exec("SET lock_timeout = '2s'")
        setup = (ROOT / "tests" / "corpus" / "pg" / "setup.sql").read_text()
        for _source, sql in split_plain(setup):
            ok, detail = self._run(sql)
            if not ok:
                raise SystemExit(f"setup.sql failed: {sql}\n{detail}")
        self.con.commit()
        # The libpq exec path bypasses psycopg transaction
        # management, so the corpus transaction is explicit.
        self._exec("BEGIN")
        # Re-apply session settings after the setup commit.
        self._exec(f"SET search_path = {SCRATCH_SCHEMA}, pg_catalog")
        self._exec("SET statement_timeout = '10s'")
        self._exec("SET lock_timeout = '2s'")

    def close(self) -> None:
        try:
            self.con.rollback()
            self._exec(f"DROP SCHEMA IF EXISTS {SCRATCH_SCHEMA} CASCADE")
            self.con.commit()
        finally:
            self.con.close()

    def _scalar(self, sql: str) -> str:
        result = self.con.pgconn.exec_(sql.encode())
        return result.get_value(0, 0).decode()

    def _exec(self, sql: str) -> None:
        result = self.con.pgconn.exec_(sql.encode())
        if result.status not in (
            self._pq.ExecStatus.COMMAND_OK,
            self._pq.ExecStatus.TUPLES_OK,
        ):
            raise RuntimeError(
                f"{sql}: {result.error_message.decode(errors='replace')}"
            )

    def _run(self, sql: str) -> tuple[bool, str]:
        """Execute one statement; return (parsed, detail).

        Uses the libpq exec path so % placeholders and
        dollar quoting in corpus text are never rewritten
        by the driver.
        """
        pgconn = self.con.pgconn
        result = pgconn.exec_(sql.encode())
        status = result.status
        if status == self._pq.ExecStatus.COPY_OUT:
            while True:
                nbytes, _data = pgconn.get_copy_data()
                if nbytes < 0:
                    break
            return True, "ok (copy out)"
        if status == self._pq.ExecStatus.COPY_IN:
            pgconn.put_copy_end()
            result = pgconn.get_result()
            while result is not None:
                status = result.status
                result = pgconn.get_result()
            return True, "ok (copy in, no data fed)"
        if status in (
            self._pq.ExecStatus.COMMAND_OK,
            self._pq.ExecStatus.TUPLES_OK,
            self._pq.ExecStatus.EMPTY_QUERY,
        ):
            return True, "ok"
        sqlstate = result.error_field(self._pq.DiagnosticField.SQLSTATE)
        sqlstate = sqlstate.decode() if sqlstate else "?????"
        message = result.error_message.decode(errors="replace").strip()
        message = " ".join(message.splitlines()[:1])
        if is_syntax_reject(sqlstate, message):
            return False, f"{sqlstate} {message}"
        return True, f"semantic {sqlstate} {message}"

    def verdict(self, stmt: str) -> tuple[bool, str]:
        head = leading_keyword(stmt)
        body = stmt.strip().rstrip(";").strip()
        if head in TXN_HEADS:
            return self._txn_verdict(head, body)
        self._exec("SAVEPOINT sqlforge_pg_case")
        try:
            if head in EXPLAIN_HEADS:
                return self._run("EXPLAIN " + body)
            return self._run(body)
        finally:
            # Roll back whatever the case did, including a
            # failed statement's aborted subtransaction.
            self._exec("ROLLBACK TO SAVEPOINT sqlforge_pg_case")
            self._exec("RELEASE SAVEPOINT sqlforge_pg_case")

    def _txn_verdict(self, head: str, body: str) -> tuple[bool, str]:
        con = self._psycopg.connect(self.dsn, autocommit=True)
        try:
            if head in ("commit", "end", "rollback", "abort"):
                con.pgconn.exec_(b"BEGIN")
            result = con.pgconn.exec_(body.encode())
            if result.status in (
                self._pq.ExecStatus.COMMAND_OK,
                self._pq.ExecStatus.TUPLES_OK,
            ):
                return True, "ok (throwaway connection)"
            sqlstate = result.error_field(self._pq.DiagnosticField.SQLSTATE)
            sqlstate = sqlstate.decode() if sqlstate else "?????"
            message = result.error_message.decode(errors="replace").strip()
            message = " ".join(message.splitlines()[:1])
            if is_syntax_reject(sqlstate, message):
                return False, f"{sqlstate} {message}"
            return True, f"semantic {sqlstate} {message}"
        finally:
            con.close()


def sqlforge_verdicts(
    check_bin: str, stmts: list[str]
) -> list[tuple[bool, bool, str]]:
    """(accepted, roundtrip_ok, detail) per statement, batched."""
    out: list[tuple[bool, bool, str]] = []
    slice_size = 2000
    for start in range(0, len(stmts), slice_size):
        batch = stmts[start : start + slice_size]
        if any("\n--#\n" in s for s in batch):
            for stmt in batch:
                proc = subprocess.run(
                    [check_bin, "--roundtrip", "--dialect", "postgres"],
                    input=stmt.encode(),
                    capture_output=True,
                    timeout=60,
                )
                detail = proc.stdout.decode().strip()
                if proc.returncode == 0:
                    out.append((True, True, "ok"))
                elif detail.startswith("roundtrip"):
                    out.append((True, False, detail))
                else:
                    out.append((False, True, detail))
            continue
        payload = "\n--#\n".join(batch)
        proc = subprocess.run(
            [check_bin, "--batch", "--roundtrip", "--dialect", "postgres"],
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


def load_divergences() -> list[tuple[re.Pattern[str], str]]:
    path = ROOT / "tools" / "pg_divergences.txt"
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


def classify(stmt: str, divergences) -> str | None:
    flat = " ".join(stmt.split())
    for pattern, reason in divergences:
        if pattern.search(flat):
            return reason
    return None


def load_cases(full: bool, corpus_paths: list[str]) -> list[tuple[str, str, str]]:
    """(kind, source, sql) for the selected corpus."""
    cases: list[tuple[str, str, str]] = []
    if corpus_paths:
        for raw in corpus_paths:
            path = Path(raw)
            files = sorted(path.glob("statements-*.sql")) if path.is_dir() else [path]
            for file in files:
                text = file.read_text()
                if "\n--#\n" in text:
                    for source, sql in split_shard(text):
                        cases.append((file.name, source, sql))
                else:
                    for source, sql in split_plain(text):
                        cases.append((file.name, source, sql))
        return cases
    for rel in (
        "tests/corpus/pg/basic.sql",
        "tests/corpus/pg/reject.sql",
        "tests/corpus/pg/keyword_names.sql",
        "tests/corpus/pg_new/basic.sql",
    ):
        for source, sql in split_plain((ROOT / rel).read_text()):
            cases.append((rel, source, sql))
    if full:
        shard = ROOT / "tests" / "corpus" / "pg" / "full_harvest.sql"
        for source, sql in split_shard(shard.read_text()):
            cases.append(("full_harvest", source, sql))
    else:
        for shard in sorted((ROOT / "tests" / "corpus" / "pg").glob("statements-*.sql")):
            for source, sql in split_shard(shard.read_text()):
                cases.append((shard.name, source, sql))
    return cases


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument(
        "--check-bin",
        default=str(ROOT / "zig-out" / "bin" / "sqlforge-check"),
    )
    parser.add_argument("--full", action="store_true",
                        help="run the full harvest (known gaps included)")
    parser.add_argument("--corpus", action="append", default=[],
                        help="corpus file or shard directory (repeatable)")
    parser.add_argument("--limit", type=int, default=0)
    parser.add_argument("--dsn", default=os.environ.get("SQLFORGE_PG_DSN", DEFAULT_DSN))
    args = parser.parse_args()

    cases = load_cases(args.full, args.corpus)
    if args.limit:
        cases = cases[: args.limit]
    oracle = PgOracle(args.dsn)
    print(f"postgresql oracle version: {oracle.version}")
    divergences = load_divergences()
    sf_verdicts = sqlforge_verdicts(args.check_bin, [sql for _, _, sql in cases])

    agree = 0
    classified = 0
    unclassified: list[str] = []
    classified_by_reason: dict[str, list[str]] = {}
    try:
        for (kind, source, sql), (sf_ok, rt_ok, sf_detail) in zip(cases, sf_verdicts):
            pg_ok, pg_detail = oracle.verdict(sql)
            if pg_ok == sf_ok and rt_ok:
                agree += 1
                continue
            flat = " ".join(sql.split())
            if not rt_ok:
                direction = "sqlforge roundtrip fails"
            elif sf_ok:
                direction = "sqlforge accepts, postgresql rejects"
            else:
                direction = "sqlforge rejects, postgresql accepts"
            line = f"[{kind} {source}] {direction}: {flat[:160]}"
            reason = classify(sql, divergences) if rt_ok else None
            if reason is None:
                unclassified.append(
                    f"{line}\n    postgresql: {pg_detail}\n    sqlforge: {sf_detail}"
                )
            else:
                classified += 1
                classified_by_reason.setdefault(reason, []).append(line)
    finally:
        oracle.close()

    for reason, lines in sorted(classified_by_reason.items()):
        print(f"classified divergence ({reason}): {len(lines)} case(s)")
        print(f"  example: {lines[0]}")
    print(
        f"cases={len(cases)} agree={agree} classified={classified} "
        f"unclassified={len(unclassified)}"
    )
    for entry in unclassified:
        print("UNCLASSIFIED:", entry)
    return 1 if unclassified else 0


if __name__ == "__main__":
    sys.exit(main())
