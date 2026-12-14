#!/usr/bin/env python3
"""Harvest mysql-test statements into the MySQL corpus.

Usage:
    uv run --python 3.12 --with pymysql \\
        python3 tools/extract_mysql_test.py
        --source DIR --socket PATH
        [--check-bin PATH] [--extract-only]
        [--limit-files N]

The source is a mysql-server checkout at the oracle
version (MySQL 9.7.4.1 LTS), named by --source or
SQLFORGE_MYSQL_SOURCE (no implicit default); the
oracle socket is --socket or SQLFORGE_MYSQL_SOCKET.
Extraction reads every
mysql-test/t/*.test and mysql-test/suite/*/t/*.test
file in sorted path order and:

  1. Splits each file into statements, handling the
     mysqltest surface: --directive lines, bare MTR
     commands (let, eval, if, while, connect, ...),
     --delimiter / delimiter changes for stored
     program bodies, # and -- comments, and MySQL
     string, quoted-identifier, and comment rules.
  2. Excludes statements that are not singly
     classifiable: MTR $variables, oversized or
     non-ASCII statements, and statements whose
     execution would disturb the oracle or block
     (SHUTDOWN, KILL, SET GLOBAL, SELECT INTO
     OUTFILE, SLEEP-class calls, and the like).
     Each exclusion category is counted.
  3. Deduplicates by whitespace-normalized text
     (first source wins, in file order).
  4. Classifies every remaining statement against
     the real MySQL oracle and sqlforge (mysql mode,
     with round-trip), reusing
     tools/mysql_differential.py. Oracle verdicts
     are taken in a scratch database under the
     default sql_mode; session state a statement
     changes (sql_mode, charset, current database,
     locks, transactions) is reset after it, so a
     verdict never depends on file context.

Outputs:

  tests/corpus/mysql/statements-00.sql, ...
      The committed shard: statements where the
      verdicts agree (both accept with round-trip,
      or both reject). This is the implemented
      surface under differential gate;
      tools/mysql_differential.py must report zero
      unclassified divergences on it.
  tests/corpus/mysql/full_harvest.sql
      Every classified statement, including known
      gaps, for measurement runs
      (mysql_differential.py --full).
  tools/mysql_known_gaps.txt
      The gap inventory: divergent statements
      grouped by direction and leading keyword, with
      counts and examples. Gaps are recorded, never
      classified away; the shard grows as gaps are
      implemented and this extractor is re-run.

Statement text is from the MySQL test suite (GPL;
see the mysql-server source distribution). Shard
headers carry the attribution and the pinned source
version. Selection is a pure function of the pinned
files, the oracle verdicts, and the sqlforge
verdicts, so re-extraction is stable until one of
those changes.
"""

import argparse
import os
import re
import sys
from collections import Counter, defaultdict
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(Path(__file__).resolve().parent))
from oracle_env import check_bin_default, env_default, require  # noqa: E402
sys.path.insert(0, str(ROOT / "tools"))

from mysql_differential import (  # noqa: E402
    MysqlOracle,
    leading_keyword,
    sqlforge_verdicts,
    strip_comments,
)

VERSION = "9.7.4.1"
OUT_DIR = ROOT / "tests" / "corpus" / "mysql"
SHARD_SIZE = 2000
MAX_STATEMENT_CHARS = 16000

HEADER = """-- MySQL regression corpus shard.
-- Statements extracted from the MySQL 9.7.4.1
-- mysql-test suite by tools/extract_mysql_test.py.
-- GPL; see the mysql-server source distribution
-- for the license text.
-- Every statement here agrees with the MySQL
-- 9.7.4.1 oracle verdict (both accept with
-- round-trip, or both reject). Known gaps live in
-- full_harvest.sql and tools/mysql_known_gaps.txt.
"""

FULL_HEADER = """-- MySQL regression full harvest.
-- Statements extracted from the MySQL 9.7.4.1
-- mysql-test suite by tools/extract_mysql_test.py.
-- GPL; see the mysql-server source distribution
-- for the license text.
-- Includes known gaps: tools/mysql_differential.py
-- --full measures them as unclassified divergences.
-- The gated shard is statements-*.sql in this
-- directory; the gap inventory is
-- tools/mysql_known_gaps.txt.
"""

# Bare mysqltest commands that appear at the start of
# a line outside any statement. A line starting with
# one of these words (followed by whitespace, =, or
# end of line) is a test-harness command, not SQL.
# SQL statements starting with the same word do not
# occur in the suite for these names; `source` and
# `echo` are the notable overlaps and neither is a
# MySQL statement.
MTR_COMMANDS = {
    "append_file", "chmod", "connect", "connection",
    "copy_file", "dec", "die", "disconnect", "echo",
    "else", "enable_abort_on_error",
    "disable_abort_on_error", "enable_connect_log",
    "disable_connect_log", "enable_info",
    "disable_info", "enable_metadata",
    "disable_metadata", "enable_ps_protocol",
    "disable_ps_protocol", "enable_query_log",
    "disable_query_log", "enable_reconnect",
    "disable_reconnect", "enable_result_log",
    "disable_result_log", "enable_rpl_parse",
    "disable_rpl_parse", "enable_session_track_info",
    "disable_session_track_info", "enable_testcase",
    "disable_testcase", "enable_warnings",
    "disable_warnings", "end", "error", "eval",
    "exec", "execw", "exit", "file_exists",
    "horizontal_results", "vertical_results", "if",
    "inc", "let", "list_files", "list_files_append_file",
    "list_files_write_file", "mkdir", "move_file",
    "perl", "ping", "query", "query_get_value",
    "query_horizontal", "query_vertical", "reap",
    "remove_file", "replace_column", "replace_regex",
    "replace_result", "require", "rmdir", "save_master_pos",
    "send", "send_eval", "send_query", "send_quit",
    "send_shutdown", "shutdown_server", "sleep",
    "sorted_result", "source", "sync_slave_with_master",
    "system", "while", "write_file",
    "append_file", "change_user", "real_sleep",
    "getenv", "skip", "result", "print",
    "callmacro", "macro", "endmacro", "expecterror",
    "recvresult", "recv", "sendrecv",
}

# Statements excluded because executing them would
# disturb the oracle, block, or touch the filesystem.
# The verdict of an excluded statement is not
# measured; the category is counted in the inventory
# header. Syntax coverage for these forms comes from
# the hand-written corpus (basic.sql, gaps.sql).
DISTURBING_HEADS = {
    "shutdown", "kill", "restart", "clone", "install",
    "uninstall",
}
DISTURBING_PATTERNS = (
    (re.compile(r"\binto\s+(?:outfile|dumpfile)\b", re.I),
     "select-into-file"),
    (re.compile(r"^\s*load\s+(?:data|xml)\b", re.I),
     "load-file"),
    (re.compile(r"\b(?:sleep|benchmark|get_lock|"
                r"wait_for_executed_gtid_set|"
                r"master_pos_wait|wait_until_sql_thread_"
                r"after_gtids)\s*\(", re.I),
     "blocking-call"),
    (re.compile(r"^\s*set\s+(?:@@global\.|global\s|persist)",
                re.I),
     "set-global"),
    (re.compile(r"^\s*drop\s+database\s+(?:if\s+exists\s+)?"
                r"`?(?:mysql|sys|information_schema|"
                r"performance_schema|sqlforge_mysql_diff)`?\b",
                re.I),
     "drop-system-database"),
    (re.compile(r"^\s*alter\s+user\s+`?root`?\b", re.I),
     "alter-root"),
    (re.compile(r"^\s*set\s+password\b", re.I),
     "set-password"),
    (re.compile(r"^\s*(?:reset|purge)\b", re.I),
     "reset-or-purge"),
)


def split_test_file(text: str):
    """Yield (lineno, sql) statements from a .test file.

    Handles --directive lines and bare MTR commands
    at line starts outside statements, delimiter
    changes, # and -- line comments, /* */ block
    comments (including /*!...*/ conditional
    comments, whose body is SQL), and MySQL string
    and quoted-identifier rules (backslash escapes,
    doubled quotes). The delimiter itself is not
    part of the yielded statement; a trailing ;
    is kept when the delimiter is ;.
    """
    i = 0
    n = len(text)
    line = 1
    delimiter = ";"
    buf: list[str] = []
    buf_line = 1

    def buf_empty() -> bool:
        return not any(part.strip() for part in buf)

    while i < n:
        # Line-start harness surface, only when no
        # statement is being accumulated.
        if (i == 0 or text[i - 1] == "\n") and buf_empty():
            end = text.find("\n", i)
            end = n if end < 0 else end
            raw_line = text[i:end]
            stripped = raw_line.strip()
            if not stripped:
                i = end + 1
                line += 1
                continue
            if stripped.startswith("#"):
                i = end + 1
                line += 1
                continue
            if stripped in ("{", "}"):
                # mysqltest if/while block braces.
                i = end + 1
                line += 1
                continue
            # --directive, but -- followed by space is
            # an SQL comment; both are skipped here.
            # --delimiter changes the delimiter.
            match = re.match(r"--\s*delimiter\s+(\S+)\s*$",
                             stripped, re.I)
            if match:
                delimiter = match.group(1)
                i = end + 1
                line += 1
                continue
            if stripped.startswith("--"):
                # --perl and --write_file/--append_file
                # open a heredoc block closed by a lone
                # EOF (or END) line; the block body is
                # not SQL.
                directive = re.match(r"--([A-Za-z_]+)", stripped)
                i = end + 1
                line += 1
                if directive and directive.group(1).lower() in (
                        "perl", "write_file", "append_file"):
                    while i < n:
                        e2 = text.find("\n", i)
                        e2 = n if e2 < 0 else e2
                        done = text[i:e2].strip() in ("EOF", "END")
                        i = e2 + 1
                        line += 1
                        if done:
                            break
                continue
            match = re.match(r"delimiter\s+(\S+)\s*$",
                             stripped, re.I)
            if match:
                delimiter = match.group(1)
                i = end + 1
                line += 1
                continue
            word = re.match(r"([A-Za-z_][A-Za-z0-9_]*)",
                            stripped)
            if word and word.group(1).lower() in MTR_COMMANDS:
                rest = stripped[word.end():]
                if not rest or rest[0] in " \t=;(":
                    # perl ... END blocks span lines.
                    if word.group(1).lower() in (
                            "perl", "write_file", "append_file"):
                        i = end + 1
                        line += 1
                        while i < n:
                            e2 = text.find("\n", i)
                            e2 = n if e2 < 0 else e2
                            if text[i:e2].strip() in ("EOF", "END"):
                                i = e2 + 1
                                line += 1
                                break
                            i = e2 + 1
                            line += 1
                        continue
                    i = end + 1
                    line += 1
                    continue
            buf_line = line
        ch = text[i]
        if ch == "\n":
            line += 1
            buf.append(ch)
            i += 1
            continue
        two = text[i:i + 2]
        if two == "--" and text[i + 2:i + 3] in " \t\r\n\x00":
            end = text.find("\n", i)
            i = n if end < 0 else end
            continue
        if ch == "#":
            end = text.find("\n", i)
            i = n if end < 0 else end
            continue
        if two == "/*":
            if text[i + 2:i + 3] == "!":
                # Conditional comment: the body is SQL.
                # Keep it verbatim; both parsers see the
                # same text. Scan to the closing */.
                end = text.find("*/", i + 3)
                end = n if end < 0 else end + 2
                chunk = text[i:end]
                buf.append(chunk)
                line += chunk.count("\n")
                i = end
                continue
            end = text.find("*/", i + 2)
            end = n if end < 0 else end + 2
            line += text[i:end].count("\n")
            buf.append(" ")
            i = end
            continue
        if ch in "'\"`":
            j = i + 1
            while j < n:
                c = text[j]
                if c == "\n":
                    line += 1
                if ch != "`" and c == "\\":
                    j += 2
                    continue
                if c == ch:
                    if text[j + 1:j + 2] == ch:
                        j += 2
                        continue
                    j += 1
                    break
                j += 1
            buf.append(text[i:j])
            i = j
            continue
        if delimiter != ";" and text.startswith(delimiter, i):
            sql = "".join(buf).strip()
            buf = []
            i += len(delimiter)
            if strip_comments(sql).strip().strip(";"):
                yield buf_line, sql + ";"
            buf_line = line
            continue
        if ch == ";" and delimiter == ";":
            buf.append(ch)
            sql = "".join(buf).strip()
            buf = []
            i += 1
            if strip_comments(sql).strip().strip(";"):
                yield buf_line, sql
            buf_line = line
            continue
        buf.append(ch)
        i += 1
    sql = "".join(buf).strip()
    if strip_comments(sql).strip().strip(";"):
        yield buf_line, sql


def exclusion_reason(sql: str) -> str | None:
    if len(sql) > MAX_STATEMENT_CHARS:
        return "oversized"
    if any(ord(c) > 127 for c in sql):
        return "non-ascii"
    body = strip_comments(sql)
    # MTR $variables outside strings and quoted
    # identifiers. String contents are blanked first
    # so a literal $ is not mistaken for a variable.
    blanked = re.sub(r"'(?:[^'\\]|\\.|'')*'", "''", body)
    blanked = re.sub(r'"(?:[^"\\]|\\.|"")*"', '""', blanked)
    blanked = re.sub(r"`(?:[^`]|``)*`", "``", blanked)
    if re.search(r"\$[A-Za-z_{]", blanked):
        return "mtr-variable"
    head = leading_keyword(sql)
    if head in {"where", "from", "join", "group", "order",
                "limit", "having", "and", "or", "on"}:
        return "mtr-fragment"
    if body.lstrip()[:1] in ("`", "{", "}"):
        return "mtr-fragment"
    if head in DISTURBING_HEADS:
        return f"disturbing-{head}"
    for pattern, reason in DISTURBING_PATTERNS:
        if pattern.search(body):
            return reason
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
    parser.add_argument(
        "--source",
        default=env_default("SQLFORGE_MYSQL_SOURCE"),
        help="mysql-server checkout (or SQLFORGE_MYSQL_SOURCE)",
    )
    parser.add_argument(
        "--socket",
        default=env_default("SQLFORGE_MYSQL_SOCKET"),
        help="MySQL oracle socket (or SQLFORGE_MYSQL_SOCKET)",
    )
    parser.add_argument("--check-bin", default=check_bin_default())
    parser.add_argument("--extract-only", action="store_true",
                        help="extract and count, no classification")
    parser.add_argument("--limit-files", type=int, default=0)
    args = parser.parse_args()
    source = require(
        parser, args.source, "--source", "SQLFORGE_MYSQL_SOURCE")
    socket = None
    if not args.extract_only:
        socket = require(
            parser, args.socket, "--socket",
            "SQLFORGE_MYSQL_SOCKET")

    test_root = Path(source) / "mysql-test"
    files = sorted(test_root.glob("t/*.test"))
    # suite/x speaks the X protocol test language, not
    # SQL; its statements are not classifiable here.
    files += [p for p in sorted(test_root.glob("suite/*/t/*.test"))
              if p.relative_to(test_root).parts[1] != "x"]
    if args.limit_files:
        files = files[:args.limit_files]
    if not files:
        print(f"no .test files under {test_root}", file=sys.stderr)
        return 2

    excluded: Counter[str] = Counter()
    seen: set[str] = set()
    entries: list[tuple[str, str]] = []
    duplicates = 0
    for path in files:
        text = path.read_bytes().decode("utf-8", errors="replace")
        rel = path.relative_to(test_root)
        for lineno, sql in split_test_file(text):
            reason = exclusion_reason(sql)
            if reason is not None:
                excluded[reason] += 1
                continue
            normalized = " ".join(sql.split())
            if normalized in seen:
                duplicates += 1
                continue
            seen.add(normalized)
            entries.append((f"{rel}:{lineno}", sql))
    print(f"files={len(files)} harvested={len(entries)} "
          f"duplicates={duplicates} excluded={dict(sorted(excluded.items()))}")
    heads = Counter(leading_keyword(sql) or "?" for _, sql in entries)
    print("leading keywords:",
          ", ".join(f"{k}={v}" for k, v in heads.most_common(80)))
    if args.extract_only:
        return 0

    oracle = MysqlOracle(socket)
    print(f"mysql oracle version: {oracle.version}")
    sf_verdicts = sqlforge_verdicts(
        args.check_bin, [sql for _, sql in entries])
    agree: list[tuple[str, str]] = []
    gaps: list[tuple[str, str, str, str, str]] = []
    try:
        oracle.reset_scratch()
        for idx, ((source, sql), (sf_ok, rt_ok, sf_detail)) in enumerate(
                zip(entries, sf_verdicts)):
            my_ok, my_detail = oracle.verdict(sql)
            if my_ok == sf_ok and rt_ok:
                agree.append((source, sql))
            else:
                if not rt_ok:
                    direction = "roundtrip-fails"
                elif sf_ok:
                    direction = "sqlforge-accepts-mysql-rejects"
                else:
                    direction = "sqlforge-rejects-mysql-accepts"
                gaps.append((direction, source, sql, my_detail, sf_detail))
            if (idx + 1) % 10000 == 0:
                print(f"classified {idx + 1}/{len(entries)} "
                      f"agree={len(agree)} gaps={len(gaps)}")
    finally:
        oracle.close()
    print(f"agree={len(agree)} gaps={len(gaps)}")

    for old in OUT_DIR.glob("statements-*.sql"):
        old.unlink()
    shard_count = 0
    for start in range(0, len(agree), SHARD_SIZE):
        path = OUT_DIR / f"statements-{shard_count:02d}.sql"
        write_shard(path, HEADER, agree[start:start + SHARD_SIZE])
        shard_count += 1
    write_shard(OUT_DIR / "full_harvest.sql", FULL_HEADER, entries)

    groups: dict[tuple[str, str], list] = defaultdict(list)
    for direction, source, sql, my_detail, sf_detail in gaps:
        groups[(direction, leading_keyword(sql) or "?")].append(
            (source, sql, my_detail, sf_detail))
    with (ROOT / "tools" / "mysql_known_gaps.txt").open("w") as f:
        f.write(
            "# Known MySQL gaps: statements from the\n"
            "# MySQL 9.7.4.1 mysql-test harvest where the\n"
            "# sqlforge (mysql mode) verdict differs from\n"
            "# the oracle. Generated by\n"
            "# tools/extract_mysql_test.py; do not edit by\n"
            "# hand. MySQL support is partial until this\n"
            "# inventory is empty. These are gaps to\n"
            "# implement, not classifications:\n"
            "# mysql_differential.py --full reports them\n"
            "# as unclassified divergences.\n"
            f"# harvest={len(entries)} agree={len(agree)} "
            f"gaps={len(gaps)} duplicates={duplicates}\n"
            f"# excluded={dict(sorted(excluded.items()))}\n"
        )
        for (direction, head), items in sorted(
                groups.items(), key=lambda kv: (-len(kv[1]), kv[0])):
            f.write(f"\n## {direction} / {head}: {len(items)} case(s)\n")
            for source, sql, my_detail, sf_detail in items[:5]:
                flat = " ".join(sql.split())
                f.write(f"# {source}: {flat[:160]}\n")
                f.write(f"#   mysql: {my_detail[:160]}\n")
                f.write(f"#   sqlforge: {sf_detail[:160]}\n")
    print(f"shards={shard_count} full_harvest={len(entries)}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
