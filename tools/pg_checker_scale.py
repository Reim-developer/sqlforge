#!/usr/bin/env python3
"""PostgreSQL checker differential at scale.

Generates seeded DML/SELECT statements against a
fixed rich schema, streams them in bounded shards to
both verdict engines, and classifies agreement:

- sqlforge side: one `sqlforge-check --schema DDL
  --batch --dialect postgres` process per shard, so
  schema derivation is paid once per shard.
- oracle side: one PostgreSQL session per shard
  running a server-side verdict function over an
  array batch in a single transaction that rolls
  back. The function PREPAREs each statement (the
  prepare-stage verdict the checker mirrors) under
  an exception handler, so one round trip carries
  the whole shard and a rejection does not abort
  the batch.

Shards are deterministic from --seed and the shard
index. A JSON state file records completed shards,
so a run resumes where it stopped; divergence
samples append to a JSONL file beside the state.
Memory is bounded by the shard size. Workers run
shards in parallel, each with its own oracle
session and checker process.

Fidelity rule: any verdict divergence is
unclassified and exits nonzero. There is no
divergences file.

Usage:
  python3 tools/pg_checker_scale.py \
      --shards 100 --per-shard 100000 --workers 3 \
      --seed 20261213 [--state PATH]

The oracle connection uses psql (SQLFORGE_PSQL,
default psql on PATH) with --dsn / SQLFORGE_PG_DSN as
a libpq connection string; there is no implicit DSN
default. The state file defaults to
pg-checker-scale-state.json in the system temporary
directory (the path is printed at startup); pass
--state to resume a specific run. The check binary
defaults to zig-out/bin/sqlforge-check (.exe on
Windows).
"""

import argparse
import json
import os
import random
import subprocess
import sys
import tempfile
import time
from concurrent.futures import ProcessPoolExecutor
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "tools"))

from oracle_env import check_bin_default, env_default, require  # noqa: E402

DDL = """
CREATE TABLE people (
    id bigint PRIMARY KEY,
    name text NOT NULL,
    email text UNIQUE,
    age int CHECK (age >= 0),
    score numeric(10, 2) DEFAULT 0,
    active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT now(),
    tags text[],
    meta jsonb
);
CREATE TABLE posts (
    id bigint PRIMARY KEY,
    author_id bigint NOT NULL REFERENCES people (id),
    title text NOT NULL,
    body text,
    views int NOT NULL DEFAULT 0,
    published boolean NOT NULL DEFAULT false
);
CREATE INDEX posts_author_idx ON posts (author_id);
CREATE VIEW active_people AS
    SELECT id, name, age FROM people WHERE active;
CREATE TYPE mood AS ENUM ('sad', 'ok', 'happy');
CREATE TABLE feelings (
    person_id bigint REFERENCES people (id),
    mood mood,
    note text,
    PRIMARY KEY (person_id, mood)
);
"""

PEOPLE_COLS = ["id", "name", "email", "age", "score", "active", "created_at", "tags", "meta"]
INT_COLS = ["id", "age"]
TEXT_COLS = ["name", "email"]
BAD_COLS = ["nope", "missing_col", "zzz", "person_id", "title"]


def expr(rng, depth=0):
    """A scalar expression over people columns, with
    a seeded share of invalid forms."""
    r = rng.random()
    if depth > 2 or r < 0.30:
        return rng.choice([
            rng.choice(PEOPLE_COLS),
            str(rng.randint(-100, 100000)),
            f"'text{rng.randint(0, 999)}'",
            "true", "false", "NULL",
            f"{rng.randint(0, 100)}.{rng.randint(0, 99):02d}",
            "$1::int", "$2::text",
        ])
    if r < 0.45:
        op = rng.choice(["+", "-", "*", "/", "%", "||", "=", "<>", "<", ">", "<=", ">=", "AND", "OR"])
        return f"({expr(rng, depth + 1)} {op} {expr(rng, depth + 1)})"
    if r < 0.55:
        fn = rng.choice(["abs", "length", "upper", "lower", "coalesce", "nullif", "greatest", "least", "round", "nosuchfn", "count"])
        nargs = rng.choice([0, 1, 1, 1, 2, 3])
        args = ", ".join(expr(rng, depth + 1) for _ in range(nargs))
        return f"{fn}({args})"
    if r < 0.62:
        return f"CASE WHEN {expr(rng, depth + 1)} THEN {expr(rng, depth + 1)} ELSE {expr(rng, depth + 1)} END"
    if r < 0.69:
        ty = rng.choice(["int", "bigint", "text", "numeric", "boolean", "date", "nosuchtype", "mood"])
        return f"({expr(rng, depth + 1)})::{ty}"
    if r < 0.75:
        col = rng.choice(PEOPLE_COLS + BAD_COLS)
        vals = ", ".join(str(rng.randint(0, 100)) for _ in range(rng.randint(0, 5)))
        return f"{col} IN ({vals})"
    if r < 0.80:
        return f"{rng.choice(TEXT_COLS + BAD_COLS)} LIKE 'a{rng.randint(0, 9)}%'"
    if r < 0.85:
        return f"{rng.choice(PEOPLE_COLS)} IS {'NOT ' if rng.random() < 0.5 else ''}NULL"
    if r < 0.90:
        return f"EXISTS (SELECT 1 FROM posts WHERE author_id = people.id AND views > {rng.randint(0, 1000)})"
    if r < 0.95:
        return f"(SELECT max(views) FROM posts WHERE author_id = people.id)"
    return f"NOT ({expr(rng, depth + 1)})"


def select_stmt(rng):
    cols = ", ".join(expr(rng) for _ in range(rng.randint(1, 4)))
    sql = f"SELECT {cols} FROM people"
    r = rng.random()
    if r < 0.15:
        sql += " JOIN posts ON posts.author_id = people.id"
    elif r < 0.20:
        sql += " LEFT JOIN feelings ON feelings.person_id = people.id"
    elif r < 0.23:
        sql += ", active_people"
    if rng.random() < 0.7:
        sql += f" WHERE {expr(rng)}"
    if rng.random() < 0.25:
        sql += f" GROUP BY {rng.choice(PEOPLE_COLS + BAD_COLS)}"
        if rng.random() < 0.5:
            sql += f" HAVING count(*) > {rng.randint(0, 10)}"
    if rng.random() < 0.3:
        sql += f" ORDER BY {rng.choice(PEOPLE_COLS + BAD_COLS + ['1', '2'])}"
    if rng.random() < 0.3:
        sql += f" LIMIT {rng.choice(['10', '0', '-1', "'x'", 'ALL'])}"
    if rng.random() < 0.10:
        sql += f" UNION {'ALL ' if rng.random() < 0.5 else ''}SELECT {', '.join(expr(rng) for _ in range(rng.randint(1, 4)))} FROM people"
    if rng.random() < 0.08:
        sql = f"WITH c AS (SELECT id, age FROM people WHERE age > {rng.randint(0, 90)}) " + sql.replace("FROM people", "FROM c", 1)
    return sql


def dml_stmt(rng):
    r = rng.random()
    if r < 0.35:
        cols = rng.sample(PEOPLE_COLS, rng.randint(1, 4))
        vals = ", ".join(expr(rng) for _ in cols)
        sql = f"INSERT INTO people ({', '.join(cols)}) VALUES ({vals})"
        if rng.random() < 0.25:
            sql += " ON CONFLICT (id) DO UPDATE SET age = EXCLUDED.age"
        if rng.random() < 0.25:
            sql += " RETURNING id"
        return sql
    if r < 0.60:
        col = rng.choice(PEOPLE_COLS + BAD_COLS)
        sql = f"UPDATE people SET {col} = {expr(rng)}"
        if rng.random() < 0.7:
            sql += f" WHERE {expr(rng)}"
        if rng.random() < 0.2:
            sql += " RETURNING id, age"
        return sql
    if r < 0.80:
        sql = "DELETE FROM posts"
        if rng.random() < 0.8:
            sql += f" WHERE views < {rng.randint(0, 10000)}"
            if rng.random() < 0.2:
                sql += f" AND {rng.choice(BAD_COLS)} = 1"
        if rng.random() < 0.2:
            sql += " RETURNING id"
        return sql
    if r < 0.90:
        return (f"INSERT INTO feelings (person_id, mood) VALUES "
                f"({rng.randint(1, 1000)}, '{rng.choice(['sad', 'ok', 'happy', 'bogus'])}'::mood)")
    return select_stmt(rng)


def generate(seed, shard, count):
    rng = random.Random(seed * 1000003 + shard)
    out = []
    for _ in range(count):
        sql = dml_stmt(rng) if rng.random() < 0.45 else select_stmt(rng)
        # A seeded share of syntax mutations.
        if rng.random() < 0.03:
            sql = sql.replace(" FROM ", " FORM ", 1) if " FROM " in sql else sql + " ("
        out.append(sql)
    return out


def checker_verdicts(check_bin, ddl_path, statements):
    payload = "\n--#\n".join(statements)
    proc = subprocess.run(
        [check_bin, "--schema", ddl_path, "--batch", "--dialect", "postgres"],
        input=payload.encode(),
        capture_output=True,
        timeout=3600,
    )
    if proc.returncode != 0:
        raise RuntimeError(
            f"checker exit {proc.returncode}: {proc.stderr.decode(errors='replace')[:500]}")
    verdicts = proc.stdout.decode().split()
    if len(verdicts) != len(statements):
        raise RuntimeError(
            f"checker verdicts {len(verdicts)} != statements {len(statements)}")
    return [v == "OK" for v in verdicts]


def oracle_verdicts(psql, dsn, statements):
    def esc(q):
        return "'" + q.replace("'", "''") + "'"

    script = (
        "BEGIN;\n" + DDL + "\n"
        # ON CONFLICT DO UPDATE inference is a
        # planning verdict in PostgreSQL, deferred
        # past PREPARE; the checker mirrors planning
        # there, so those statements also EXPLAIN.
        # Only the inference verdict (SQLSTATE
        # 42P10) counts from EXPLAIN: planning also
        # constant-folds, and a fold error such as
        # (false::text)::numeric is an execution
        # verdict PREPARE accepts, not a checker
        # rejection.
        "CREATE FUNCTION verdict(q text) RETURNS boolean "
        "LANGUAGE plpgsql AS $f$ BEGIN "
        "EXECUTE 'PREPARE qq AS ' || q; "
        "EXECUTE 'DEALLOCATE qq'; "
        "IF q ~* 'on conflict.*do update' THEN "
        "BEGIN "
        # EXPLAIN takes no parameters: typed
        # parameters become typed NULLs.
        "EXECUTE 'EXPLAIN ' || regexp_replace(q, "
        "'\\$[0-9]+::([a-z]+)', 'NULL::\\1', 'g'); "
        "EXCEPTION WHEN invalid_column_reference THEN "
        "RETURN false; "
        "WHEN OTHERS THEN NULL; "
        "END; "
        "END IF; "
        "RETURN true; "
        "EXCEPTION WHEN OTHERS THEN RETURN false; END $f$;\n"
        "SELECT string_agg(CASE WHEN verdict(q) THEN '1' ELSE '0' END, '' "
        "ORDER BY ord) FROM unnest(ARRAY["
        + ",".join(esc(q) for q in statements)
        + "]) WITH ORDINALITY AS u(q, ord);\n"
        "ROLLBACK;\n"
    )
    cmd = [psql, "-At", "-v", "ON_ERROR_STOP=1"]
    if dsn:
        cmd.append(dsn)
    proc = subprocess.run(
        cmd, input=script.encode(), capture_output=True, timeout=3600)
    if proc.returncode != 0:
        raise RuntimeError(
            f"oracle exit {proc.returncode}: {proc.stderr.decode(errors='replace')[:500]}")
    bits = None
    for line in proc.stdout.decode().splitlines():
        line = line.strip()
        if len(line) == len(statements) and set(line) <= {"0", "1"}:
            bits = line
    if bits is None:
        raise RuntimeError("oracle verdict line not found")
    return [c == "1" for c in bits]


def run_shard(args_tuple):
    seed, shard, count, check_bin, ddl_path, psql, dsn = args_tuple
    statements = generate(seed, shard, count)
    t0 = time.time()
    checker = checker_verdicts(check_bin, ddl_path, statements)
    t_checker = time.time() - t0
    t0 = time.time()
    oracle = oracle_verdicts(psql, dsn, statements)
    t_oracle = time.time() - t0
    divergences = [
        {"shard": shard, "index": i, "sql": statements[i],
         "postgres": oracle[i], "checker": checker[i]}
        for i in range(count) if oracle[i] != checker[i]
    ]
    return {
        "shard": shard,
        "count": count,
        "agree": count - len(divergences),
        "divergences": divergences[:50],
        "divergence_count": len(divergences),
        "checker_seconds": t_checker,
        "oracle_seconds": t_oracle,
    }


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--shards", type=int, default=10)
    parser.add_argument("--per-shard", type=int, default=10000)
    parser.add_argument("--workers", type=int, default=3)
    parser.add_argument("--seed", type=int, default=20261213)
    parser.add_argument(
        "--state",
        default=str(Path(tempfile.gettempdir())
                    / "pg-checker-scale-state.json"))
    parser.add_argument("--check-bin", default=check_bin_default())
    parser.add_argument("--psql", default=os.environ.get("SQLFORGE_PSQL", "psql"))
    parser.add_argument("--dsn", default=env_default("SQLFORGE_PG_DSN"))
    args = parser.parse_args()
    args.dsn = require(parser, args.dsn, "--dsn", "SQLFORGE_PG_DSN")

    state_path = Path(args.state)
    print(f"state: {state_path}", flush=True)
    state = {"seed": args.seed, "per_shard": args.per_shard, "done": {}}
    if state_path.exists():
        state = json.loads(state_path.read_text())
        if state["seed"] != args.seed or state["per_shard"] != args.per_shard:
            print("state seed/per-shard mismatch; refusing to resume", file=sys.stderr)
            return 2
    divergence_path = state_path.with_suffix(".divergences.jsonl")

    ddl_fd, ddl_path = tempfile.mkstemp(
        prefix="pg-checker-scale-ddl-", suffix=".sql")
    with os.fdopen(ddl_fd, "w") as ddl_file:
        ddl_file.write(DDL)

    todo = [s for s in range(args.shards) if str(s) not in state["done"]]
    print(f"seed={args.seed} shards={args.shards} per_shard={args.per_shard} "
          f"todo={len(todo)} workers={args.workers}", flush=True)
    t_start = time.time()
    total_divergences = sum(v["divergence_count"] for v in state["done"].values())
    with ProcessPoolExecutor(max_workers=args.workers) as pool:
        futures = [
            pool.submit(run_shard, (args.seed, shard, args.per_shard,
                                     args.check_bin, ddl_path,
                                     args.psql, args.dsn))
            for shard in todo
        ]
        for future in futures:
            result = future.result()
            state["done"][str(result["shard"])] = {
                "count": result["count"],
                "agree": result["agree"],
                "divergence_count": result["divergence_count"],
                "checker_seconds": result["checker_seconds"],
                "oracle_seconds": result["oracle_seconds"],
            }
            total_divergences += result["divergence_count"]
            if result["divergences"]:
                with divergence_path.open("a") as f:
                    for d in result["divergences"]:
                        f.write(json.dumps(d) + "\n")
            state_path.write_text(json.dumps(state, indent=1))
            done_cases = sum(v["count"] for v in state["done"].values())
            elapsed = time.time() - t_start
            print(f"shard {result['shard']} agree={result['agree']}/{result['count']} "
                  f"divergences={result['divergence_count']} "
                  f"checker={result['checker_seconds']:.1f}s "
                  f"oracle={result['oracle_seconds']:.1f}s "
                  f"total_cases={done_cases} "
                  f"rate={done_cases / max(elapsed, 0.001):.0f}/s", flush=True)
    done_cases = sum(v["count"] for v in state["done"].values())
    agree = sum(v["agree"] for v in state["done"].values())
    print(f"cases={done_cases} agree={agree} unclassified={total_divergences}")
    return 1 if total_divergences else 0


if __name__ == "__main__":
    sys.exit(main())
