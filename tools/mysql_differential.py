#!/usr/bin/env python3
"""Differential oracle: sqlforge MySQL verdicts vs real MySQL.

Oracle: MySQL 9.7.4.1 LTS (SELECT VERSION() reports
9.7.4), default sql_mode, reached through the mysql
client over the local oracle socket. Each corpus
statement runs in a scratch database created fresh
for the run, after tests/corpus/mysql/setup.sql.

A statement counts as oracle-rejected only on a
syntax-class error: 1064 (parse error), 1149 (syntax
error in a prepared-statement context), or 1221
(incorrect usage of ALL and DISTINCT). Every other
outcome - success, or a semantic error such as an
unknown column, a duplicate key, or a missing
table - means the grammar accepted the statement.

sqlforge verdicts come from sqlforge-check in
--batch --roundtrip --dialect mysql mode; accepted
statements must print and reparse to an equal AST.

The gated corpus (basic.sql, reject.sql) must have
zero unclassified divergences. gaps.sql holds forms
the oracle accepts that sqlforge does not parse yet;
--gaps reports them and regenerates the gap
inventory (tools/mysql_known_gaps.txt) with counts.
A gap that starts parsing is reported so it can
move into the gated corpus.

Usage:
    python3 tools/mysql_differential.py [--check-bin PATH]
        [--mysql-bin PATH] [--socket PATH] [--gaps]
        [--write-gaps]

Connection: --mysql-bin / SQLFORGE_MYSQL_BIN names the
mysql client binary and --socket / SQLFORGE_MYSQL_SOCKET
the server socket; user root, no password. There are no
implicit defaults.
"""

import argparse
import re
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "tools"))

from oracle_env import check_bin_default, env_default, require  # noqa: E402
SCRATCH_DB = "sqlforge_mysql_diff"
SYNTAX_ERRORS = {1064, 1149, 1221}


def split_statements(source: str) -> list[str]:
    statements = []
    for chunk in source.split(";\n"):
        lines = [
            line for line in chunk.splitlines()
            if not line.strip().startswith("--")
        ]
        text = "\n".join(lines).strip()
        if text:
            statements.append(text)
    return statements


class Oracle:
    def __init__(self, mysql_bin: str, socket: str):
        self.mysql_bin = mysql_bin
        self.socket = socket

    def run(self, sql: str, database: str | None = None) -> tuple[bool, str]:
        cmd = [
            self.mysql_bin, "--no-defaults", "-uroot",
            "-S", self.socket, "-N", "-B",
        ]
        if database:
            cmd.append(database)
        cmd += ["-e", sql]
        proc = subprocess.run(cmd, capture_output=True, text=True, timeout=30)
        output = (proc.stdout + proc.stderr).strip()
        return proc.returncode == 0, output

    def verdict(self, sql: str) -> tuple[bool, str]:
        """True when the grammar accepts the statement."""
        ok, output = self.run(sql, SCRATCH_DB)
        if ok:
            return True, ""
        match = re.search(r"ERROR (\d+)", output)
        code = int(match.group(1)) if match else -1
        if code in SYNTAX_ERRORS:
            return False, output.splitlines()[0] if output else ""
        return True, output.splitlines()[0] if output else ""


def sqlforge_verdicts(check_bin: str, statements: list[str]) -> list[tuple[bool, str]]:
    payload = "\n--#\n".join(statements)
    proc = subprocess.run(
        [check_bin, "--dialect", "mysql", "--batch", "--roundtrip"],
        input=payload, capture_output=True, text=True, timeout=120,
    )
    lines = proc.stdout.splitlines()
    if len(lines) != len(statements):
        raise SystemExit(
            f"sqlforge-check returned {len(lines)} verdicts "
            f"for {len(statements)} statements: {proc.stderr}"
        )
    verdicts = []
    for line in lines:
        if line == "OK":
            verdicts.append((True, ""))
        else:
            verdicts.append((False, line[4:] if line.startswith("ERR ") else line))
    return verdicts


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--check-bin", default=check_bin_default())
    parser.add_argument(
        "--mysql-bin",
default=env_default("SQLFORGE_MYSQL_BIN"),
    )
    parser.add_argument(
        "--socket",
        default=env_default("SQLFORGE_MYSQL_SOCKET"),
    )
    parser.add_argument("--gaps", action="store_true",
                        help="also run the known-gap corpus")
    parser.add_argument("--write-gaps", action="store_true",
                        help="regenerate tools/mysql_known_gaps.txt")
    args = parser.parse_args()
    args.mysql_bin = require(
        parser, args.mysql_bin, "--mysql-bin", "SQLFORGE_MYSQL_BIN")
    args.socket = require(
        parser, args.socket, "--socket", "SQLFORGE_MYSQL_SOCKET")

    oracle = Oracle(args.mysql_bin, args.socket)
    ok, version = oracle.run("SELECT VERSION()")
    if not ok:
        print(f"oracle unreachable: {version}", file=sys.stderr)
        return 2
    print(f"oracle: MySQL {version}")

    oracle.run(f"DROP DATABASE IF EXISTS {SCRATCH_DB}")
    oracle.run(f"CREATE DATABASE {SCRATCH_DB}")
    setup = (ROOT / "tests/corpus/mysql/setup.sql").read_text()
    for stmt in split_statements(setup):
        ok, output = oracle.run(stmt, SCRATCH_DB)
        if not ok:
            print(f"setup failed: {stmt}: {output}", file=sys.stderr)
            return 2

    gated: list[tuple[str, str]] = []
    for name in ("basic.sql", "reject.sql"):
        source = (ROOT / "tests/corpus/mysql" / name).read_text()
        gated += [(name, stmt) for stmt in split_statements(source)]

    statements = [stmt for _, stmt in gated]
    mine = sqlforge_verdicts(args.check_bin, statements)
    unclassified = 0
    for (name, stmt), (my_ok, my_err) in zip(gated, mine):
        oracle_ok, oracle_err = oracle.verdict(stmt)
        if oracle_ok != my_ok:
            unclassified += 1
            print(f"DIVERGENCE {name}: {stmt}")
            print(f"  oracle: {'accept' if oracle_ok else 'reject'} {oracle_err}")
            print(f"  sqlforge: {'accept' if my_ok else 'reject'} {my_err}")
    print(f"gated corpus: {len(gated)} statements, "
          f"{unclassified} unclassified divergences")

    gap_count = 0
    if args.gaps or args.write_gaps:
        source = (ROOT / "tests/corpus/mysql/gaps.sql").read_text()
        gap_statements = split_statements(source)
        gap_mine = sqlforge_verdicts(args.check_bin, gap_statements)
        lines = [
            "# MySQL known gaps: forms the MySQL 9.7.4.1 oracle",
            "# accepts that sqlforge does not parse yet.",
            "# Generated by tools/mysql_differential.py --write-gaps.",
            "# MySQL support is partial; see docs/grammar.md.",
            "",
        ]
        closed = 0
        for stmt, (my_ok, my_err) in zip(gap_statements, gap_mine):
            oracle_ok, oracle_err = oracle.verdict(stmt)
            if oracle_ok and not my_ok:
                gap_count += 1
                lines.append(stmt + ";")
                lines.append(f"#   sqlforge: {my_err}")
            elif oracle_ok and my_ok:
                closed += 1
                print(f"gap closed, move to gated corpus: {stmt}")
            else:
                print(f"gap corpus statement the oracle rejects: {stmt}: {oracle_err}")
        lines.insert(4, f"# gap count: {gap_count}")
        print(f"gap corpus: {len(gap_statements)} statements, "
              f"{gap_count} known gaps, {closed} closed")
        if args.write_gaps:
            (ROOT / "tools/mysql_known_gaps.txt").write_text("\n".join(lines) + "\n")
            print("wrote tools/mysql_known_gaps.txt")

    oracle.run(f"DROP DATABASE IF EXISTS {SCRATCH_DB}")
    return 1 if unclassified else 0


if __name__ == "__main__":
    raise SystemExit(main())
