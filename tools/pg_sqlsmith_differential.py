#!/usr/bin/env python3
"""SQLsmith differential: generated statements vs PostgreSQL.

Runs SQLsmith (anse1/sqlsmith) in dry-run mode against a
scratch PostgreSQL database carrying a rich schema, and
compares two verdicts for every generated statement:

  sqlforge: the sqlforge-check tool in --batch --multi
  --roundtrip --dialect postgres mode. Accepted
  statements must also print and reparse to an equal AST.

  PostgreSQL: a prepare-stage verdict from a real server
  (pinned oracle: PostgreSQL 19.0). Statements are sent
  through the extended query protocol in pipeline mode
  (Parse + Sync per statement, a bounded window in
  flight), so the server parses and analyzes without
  planning or executing, and one statement's error does
  not abort its neighbours. A statement counts as
  PostgreSQL-rejected only on a syntax-class SQLSTATE
  (see tools/pg_differential.py); semantic errors mean
  the grammar accepted the statement.

Throughput design: generation, sqlforge verdicts, and
oracle verdicts are all CPU-bound on multi-kilobyte
generated statements, so the run is sharded by seed
across worker processes. Each worker streams SQLsmith
output in bounded chunks (memory does not grow with the
count), keeps one oracle connection and one sqlforge
batch subprocess per chunk, and records its shard result
as JSON in the run directory. A rerun with the same
--run-dir skips shards that already finished, so a long
run is resumable shard by shard. Seeds are recorded in
every shard result and in every divergence record.

SQLsmith is a GPLv3 tool: it is run, never vendored.
Build it outside the repository (see docs/testing.md).

Usage:
    uv run --python 3.12 --with 'psycopg[binary]' \\
        python3 tools/pg_sqlsmith_differential.py
        [--sqlsmith PATH] [--seed N] [--count N]
        [--workers N] [--run-dir DIR] [--check-bin PATH]
        [--dsn DSN] [--keep-db]

Connection: SQLFORGE_PG_DSN, defaulting to the local
oracle socket (host=/tmp port=55433 user=postgres
dbname=postgres). The harness creates and drops its own
scratch database (sqlforge_sqlsmith) on that server; the
DSN database itself is only used to create it.
"""

import argparse
import json
import os
import select
import subprocess
import sys
import time
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "tools"))

from corpus_differential import load_divergences  # noqa: E402
from differential import classify  # noqa: E402
from pg_differential import is_syntax_reject, leading_keyword  # noqa: E402

DEFAULT_DSN = "host=/tmp port=55433 user=postgres dbname=postgres"
SCRATCH_DB = "sqlforge_sqlsmith"

# Statement heads the extended protocol can prepare.
# Anything else (SQLsmith does not generate utility
# statements today) falls back to a savepoint execution
# verdict on a side connection.
PREPARE_HEADS = {
    "select", "with", "values", "table",
    "insert", "update", "delete", "merge",
}

SCHEMA = [
    "CREATE TABLE t (a integer, b text, c double precision, d bytea,"
    " e boolean, f numeric(10,2), g timestamp, h date, i jsonb,"
    " j integer[], k text[], l uuid, m inet, n interval, o real,"
    " p bigint, q smallint, r char(5), s varchar(50), u time,"
    " v timestamptz, w money, x point, y xml)",
    "CREATE TABLE u (x integer, y text, z boolean)",
    "CREATE TABLE people (id integer PRIMARY KEY, name text,"
    " age integer, salary numeric, email text,"
    " created_at timestamptz, active boolean, tags text[],"
    " meta jsonb)",
    "CREATE TABLE posts (id integer, author_id integer, title text,"
    " body text, published boolean, views bigint,"
    " rating double precision)",
    "CREATE TABLE kv (k text PRIMARY KEY, v text, n integer)",
    "CREATE TABLE accounts (id integer PRIMARY KEY, owner text,"
    " balance numeric(12,2), meta jsonb, opened date)",
    "CREATE TABLE events (id integer PRIMARY KEY, ts timestamptz,"
    " kind text, payload bytea, n integer, ratio real, data jsonb)",
    "CREATE TABLE pairs (a integer, b integer, c text,"
    " PRIMARY KEY (a, b))",
    "CREATE TABLE orders (id bigint PRIMARY KEY, customer_id integer,"
    " total numeric, status text, placed_at timestamp,"
    " items integer[])",
    "CREATE TABLE products (sku text PRIMARY KEY, price numeric,"
    " stock integer, attrs jsonb, categories text[])",
    "CREATE TABLE measurements (sensor integer, at timestamptz,"
    " value double precision, quality smallint)",
    "CREATE TABLE geo (id integer, loc point, area box, path path,"
    " circle circle)",
    "CREATE TABLE ranges (id integer, span int4range,"
    " period tsrange, price numrange)",
    "CREATE TABLE docs (id integer, title text, body tsvector,"
    " lang regconfig)",
    "CREATE INDEX idx1 ON t (a)",
    "CREATE INDEX idx2 ON people (name, age)",
    "CREATE INDEX idx3 ON posts (author_id)",
    "CREATE UNIQUE INDEX idx4 ON kv (k)",
    "CREATE INDEX idx5 ON events (kind, ts)",
    "CREATE VIEW v_users AS SELECT id, name FROM people",
    "CREATE VIEW v_totals AS SELECT author_id, count(*) AS n"
    " FROM posts GROUP BY author_id",
    "CREATE VIEW v_rich AS SELECT p.id, p.name, a.balance, e.kind"
    " FROM people p JOIN accounts a ON a.id = p.id"
    " LEFT JOIN events e ON e.id = p.id",
    "INSERT INTO people VALUES"
    " (1, 'amy', 30, 100.0, 'amy@example.com', now(), true,"
    " ARRAY['a'], '{}'),"
    " (2, 'bob', 40, 200.0, 'bob@example.com', now(), false,"
    " ARRAY['b'], '{}')",
    "INSERT INTO posts VALUES (1, 1, 'hello', 'body', true, 10, 4.5),"
    " (2, 2, 'world', 'text', false, 20, 3.5)",
    "INSERT INTO u VALUES (1, 'x', true), (2, 'y', false)",
    "INSERT INTO kv VALUES ('k1', 'v1', 1), ('k2', 'v2', 2)",
]


def scratch_dsn(dsn: str) -> str:
    parts = []
    for part in dsn.split():
        if part.startswith("dbname="):
            part = f"dbname={SCRATCH_DB}"
        parts.append(part)
    if not any(p.startswith("dbname=") for p in parts):
        parts.append(f"dbname={SCRATCH_DB}")
    return " ".join(parts)


def setup_database(dsn: str) -> str:
    import psycopg

    admin = psycopg.connect(dsn, autocommit=True)
    admin.execute(f"DROP DATABASE IF EXISTS {SCRATCH_DB} WITH (FORCE)")
    admin.execute(f"CREATE DATABASE {SCRATCH_DB}")
    admin.close()
    target = scratch_dsn(dsn)
    con = psycopg.connect(target, autocommit=True)
    for stmt in SCHEMA:
        con.execute(stmt)
    con.close()
    return target


def drop_database(dsn: str) -> None:
    import psycopg

    admin = psycopg.connect(dsn, autocommit=True)
    admin.execute(f"DROP DATABASE IF EXISTS {SCRATCH_DB} WITH (FORCE)")
    admin.close()


class Oracle:
    """Pipelined prepare-stage verdicts from PostgreSQL."""

    def __init__(self, dsn: str):
        import psycopg
        from psycopg import pq

        self._pq = pq
        self.con = psycopg.connect(dsn, autocommit=True)
        self.pg = self.con.pgconn
        self.pg.nonblocking = 1
        self.pg.exec_(b"SET statement_timeout = '30s'")
        self.version = (
            self.pg.exec_(b"SHOW server_version")
            .get_value(0, 0)
            .decode()
        )

    def verdicts(self, stmts: list[str]) -> list[tuple[bool, str]]:
        """One (accepted, detail) per statement, pipelined.

        Each statement is one pipeline segment (Parse +
        Sync). Results arrive in order; a PIPELINE_SYNC
        result closes a segment. A bounded window of
        segments is kept in flight so the socket buffers
        stay bounded regardless of chunk size.
        """
        pq = self._pq
        pg = self.pg
        out: list[tuple[bool, str] | None] = [None] * len(stmts)
        pg.enter_pipeline_mode()
        sent = 0
        done = 0
        window = 512
        seg = []
        try:
            while done < len(stmts):
                while sent < len(stmts) and sent - done < window:
                    body = stmts[sent].strip().rstrip(";").strip()
                    pg.send_prepare(b"", body.encode())
                    pg.pipeline_sync()
                    sent += 1
                pg.flush()
                pg.consume_input()
                if pg.is_busy():
                    select.select([pg.socket], [], [], 0.05)
                    continue
                res = pg.get_result()
                if res is None:
                    continue
                if res.status == pq.ExecStatus.PIPELINE_SYNC:
                    verdict = (True, "ok")
                    for r in seg:
                        if r.status not in (
                            pq.ExecStatus.COMMAND_OK,
                            pq.ExecStatus.TUPLES_OK,
                            pq.ExecStatus.EMPTY_QUERY,
                        ):
                            state = r.error_field(
                                pq.DiagnosticField.SQLSTATE
                            )
                            state = state.decode() if state else "?????"
                            msg = (
                                r.error_message.decode(errors="replace")
                                .strip()
                                .splitlines()
                            )
                            msg = msg[0] if msg else ""
                            verdict = (
                                not is_syntax_reject(state, msg),
                                f"{state} {msg}",
                            )
                    out[done] = verdict
                    done += 1
                    seg = []
                else:
                    seg.append(res)
            while True:
                pg.consume_input()
                if pg.is_busy():
                    select.select([pg.socket], [], [], 0.05)
                    continue
                if pg.get_result() is None:
                    break
        finally:
            pg.exit_pipeline_mode()
        return out  # type: ignore[return-value]


def sqlforge_verdicts(
    check_bin: str, stmts: list[str]
) -> list[tuple[bool, bool, str]]:
    payload = "\n--#\n".join(stmts)
    proc = subprocess.run(
        [check_bin, "--batch", "--multi", "--roundtrip",
         "--dialect", "postgres"],
        input=payload.encode(),
        capture_output=True,
        timeout=3600,
    )
    lines = proc.stdout.decode().splitlines()
    if len(lines) != len(stmts):
        raise RuntimeError(
            f"batch verdict count {len(lines)} != {len(stmts)}: "
            f"{proc.stderr.decode(errors='replace')[:500]}"
        )
    out = []
    for line in lines:
        if line == "OK":
            out.append((True, True, "ok"))
        elif line.startswith("ERR roundtrip"):
            out.append((True, False, line))
        else:
            out.append((False, True, line))
    return out


def iter_sqlsmith_statements(stream):
    """Yield statements from SQLsmith --dry-run output.

    Each generated statement is printed once and
    terminated by ';' at the end of its last line.
    """
    buf: list[str] = []
    for line in stream:
        buf.append(line)
        if line.rstrip().endswith(";"):
            stmt = "".join(buf).strip()
            if stmt:
                yield stmt
            buf = []
    stmt = "".join(buf).strip()
    if stmt:
        yield stmt


def run_worker(args) -> int:
    run_dir = Path(args.run_dir)
    run_dir.mkdir(parents=True, exist_ok=True)
    result_path = run_dir / f"shard-{args.worker_index:02d}.json"
    div_path = run_dir / f"shard-{args.worker_index:02d}.divergences"
    if result_path.exists() and not args.force:
        prior = json.loads(result_path.read_text())
        if (
            prior.get("seed") == args.seed
            and prior.get("count") == args.count
        ):
            print(f"shard {args.worker_index}: already done, skipping")
            return 0

    divergences = load_divergences(Path(args.divergences).resolve())
    oracle = Oracle(args.dsn)
    proc = subprocess.Popen(
        [
            args.sqlsmith,
            f"--target={args.dsn}",
            # Dry-run alone prints each statement once,
            # terminated by ';'. Adding --dump-all-queries
            # would print every statement a second time
            # through the query_dumper logger.
            "--dry-run",
            f"--seed={args.seed}",
            f"--max-queries={args.count}",
        ],
        stdout=subprocess.PIPE,
        stderr=subprocess.DEVNULL,
        text=True,
        errors="replace",
    )
    assert proc.stdout is not None

    total = 0
    agree = 0
    classified = 0
    roundtrip_failures = 0
    pg_rejected = 0
    sf_rejected = 0
    unclassified: list[str] = []
    classified_by_reason: dict[str, int] = {}
    t_sqlforge = 0.0
    t_oracle = 0.0
    started = time.time()

    def run_chunk(chunk: list[str]) -> None:
        nonlocal total, agree, classified, roundtrip_failures
        nonlocal pg_rejected, sf_rejected, t_sqlforge, t_oracle
        t0 = time.time()
        sf_results = sqlforge_verdicts(args.check_bin, chunk)
        t_sqlforge += time.time() - t0
        t0 = time.time()
        pg_results = oracle.verdicts(chunk)
        t_oracle += time.time() - t0
        for stmt, (sf_ok, rt_ok, sf_detail), (pg_ok, pg_detail) in zip(
            chunk, sf_results, pg_results
        ):
            total += 1
            if not pg_ok:
                pg_rejected += 1
            if not sf_ok:
                sf_rejected += 1
            if sf_ok and not rt_ok:
                roundtrip_failures += 1
                unclassified.append(
                    f"seed={args.seed} ROUNDTRIP {sf_detail}"
                    f" :: {' '.join(stmt.split())}"
                )
                continue
            if sf_ok == pg_ok:
                agree += 1
                continue
            reason = classify(stmt, divergences)
            flat = " ".join(stmt.split())
            if reason is not None:
                classified += 1
                classified_by_reason[reason] = (
                    classified_by_reason.get(reason, 0) + 1
                )
            else:
                unclassified.append(
                    f"seed={args.seed} "
                    f"sqlforge={'accept' if sf_ok else 'reject'}"
                    f"({sf_detail}) "
                    f"postgres={'accept' if pg_ok else 'reject'}"
                    f"({pg_detail}) :: {flat}"
                )

    chunk: list[str] = []
    for stmt in iter_sqlsmith_statements(proc.stdout):
        chunk.append(stmt)
        if len(chunk) >= 500:
            run_chunk(chunk)
            chunk = []
            if total % 10000 < 500:
                elapsed = time.time() - started
                print(
                    f"shard {args.worker_index} seed={args.seed}: "
                    f"{total}/{args.count} agree={agree} "
                    f"unclassified={len(unclassified)} "
                    f"{total / max(elapsed, 1e-9):.0f}/s",
                    flush=True,
                )
    if chunk:
        run_chunk(chunk)
    proc.wait()
    if proc.returncode != 0:
        raise RuntimeError(f"sqlsmith exited {proc.returncode}")
    if total != args.count:
        raise RuntimeError(
            f"statement count {total} != --max-queries {args.count};"
            " the dump splitting is out of sync with SQLsmith output"
        )
    elapsed = time.time() - started

    result = {
        "worker": args.worker_index,
        "seed": args.seed,
        "count": args.count,
        "total": total,
        "agree": agree,
        "classified": classified,
        "classified_by_reason": classified_by_reason,
        "roundtrip_failures": roundtrip_failures,
        "pg_rejected": pg_rejected,
        "sf_rejected": sf_rejected,
        "unclassified": len(unclassified),
        "elapsed_s": round(elapsed, 2),
        "sqlforge_s": round(t_sqlforge, 2),
        "oracle_s": round(t_oracle, 2),
        "server_version": oracle.version,
    }
    div_path.write_text("\n".join(unclassified) + ("\n" if unclassified else ""))
    result_path.write_text(json.dumps(result, indent=2) + "\n")
    print(
        f"shard {args.worker_index} done: {json.dumps(result)}",
        flush=True,
    )
    return 1 if unclassified else 0


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--sqlsmith", default="sqlsmith")
    parser.add_argument("--seed", type=int, default=20261213)
    parser.add_argument("--count", type=int, default=200000,
                        help="total statements across all workers")
    parser.add_argument("--workers", type=int, default=4)
    parser.add_argument("--run-dir", default="")
    parser.add_argument(
        "--check-bin",
        default=str(ROOT / "zig-out" / "bin" / "sqlforge-check"),
    )
    parser.add_argument(
        "--divergences",
        default=str(ROOT / "tools" / "pg_sqlsmith_divergences.txt"),
    )
    parser.add_argument(
        "--dsn",
        default=os.environ.get("SQLFORGE_PG_DSN", DEFAULT_DSN),
    )
    parser.add_argument("--keep-db", action="store_true")
    parser.add_argument("--force", action="store_true",
                        help="rerun shards even if results exist")
    # Worker mode (spawned by the parent, one per shard).
    parser.add_argument("--worker-index", type=int, default=-1)
    args = parser.parse_args()
    args.check_bin = str(Path(args.check_bin).resolve())
    args.sqlsmith = str(Path(args.sqlsmith).resolve()) \
        if "/" in args.sqlsmith else args.sqlsmith

    if args.worker_index >= 0:
        # In worker mode --dsn is the scratch database and
        # --count/--seed are this shard's share.
        return run_worker(args)

    if not args.run_dir:
        args.run_dir = str(
            ROOT / ".sqlsmith-pg-run" / f"seed{args.seed}-n{args.count}"
        )
    run_dir = Path(args.run_dir)
    run_dir.mkdir(parents=True, exist_ok=True)
    target_dsn = setup_database(args.dsn)
    print(f"scratch database ready: {target_dsn}")
    print(f"run dir: {run_dir}")

    per_worker = [
        args.count // args.workers
        + (1 if i < args.count % args.workers else 0)
        for i in range(args.workers)
    ]
    started = time.time()
    procs = []
    for i in range(args.workers):
        cmd = [
            sys.executable,
            str(Path(__file__).resolve()),
            "--worker-index", str(i),
            "--seed", str(args.seed + i),
            "--count", str(per_worker[i]),
            "--run-dir", str(run_dir),
            "--sqlsmith", args.sqlsmith,
            "--check-bin", args.check_bin,
            "--divergences", args.divergences,
            "--dsn", target_dsn,
        ]
        if args.force:
            cmd.append("--force")
        procs.append(subprocess.Popen(cmd))
    codes = [p.wait() for p in procs]
    elapsed = time.time() - started
    if not args.keep_db:
        drop_database(args.dsn)

    totals = {
        "total": 0, "agree": 0, "classified": 0,
        "roundtrip_failures": 0, "pg_rejected": 0,
        "sf_rejected": 0, "unclassified": 0,
    }
    sqlforge_s = 0.0
    oracle_s = 0.0
    for i in range(args.workers):
        result = json.loads(
            (run_dir / f"shard-{i:02d}.json").read_text()
        )
        for key in totals:
            totals[key] += result[key]
        sqlforge_s += result["sqlforge_s"]
        oracle_s += result["oracle_s"]
    total = totals["total"]
    print(
        f"cases={total} agree={totals['agree']} "
        f"classified={totals['classified']} "
        f"roundtrip_failures={totals['roundtrip_failures']} "
        f"pg_rejected={totals['pg_rejected']} "
        f"sf_rejected={totals['sf_rejected']} "
        f"unclassified={totals['unclassified']}"
    )
    print(
        f"elapsed={elapsed:.1f}s end_to_end={total / max(elapsed, 1e-9):.0f}/s "
        f"sqlforge_stage={total / max(sqlforge_s / args.workers, 1e-9):.0f}/s "
        f"oracle_stage={total / max(oracle_s / args.workers, 1e-9):.0f}/s "
        f"(stage rates are per-worker means scaled to the pool)"
    )
    if totals["unclassified"]:
        shown = 0
        for i in range(args.workers):
            div = run_dir / f"shard-{i:02d}.divergences"
            for line in div.read_text().splitlines():
                if shown < 20:
                    print(f"UNCLASSIFIED: {line[:400]}")
                shown += 1
        if shown > 20:
            print(f"... and {shown - 20} more in {run_dir}")
    return 1 if (totals["unclassified"] or any(codes)) else 0


if __name__ == "__main__":
    sys.exit(main())
