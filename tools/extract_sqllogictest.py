#!/usr/bin/env python3
"""Extract SQL statements from a SQLLogicTest checkout.

Usage:
    python3 tools/extract_sqllogictest.py <sqllogictest-test-dir> \
        [output-dir]

Reads .test files (plain text) and writes:
    <output-dir>/statements.sql   statements separated by --# lines

Block grammar (SQLLogicTest): a block starts with one of
`statement ok`, `statement error`, or `query <types> [label]`;
the SQL follows on the next lines up to a blank line or a
`----` result separator. `skipif <db>` / `onlyif <db>`
directives gate the following block; this extractor keeps
blocks that apply to SQLite. Statements are deduplicated by
exact text. The output is consumed by tools/differential.py
(verdict comparison against real SQLite) and by the Zig
corpus test (parse + round-trip).
"""

import sys
from pathlib import Path

# Files chosen for grammar coverage breadth: selects, joins,
# expressions, DDL, DML, indexes, subqueries, CTEs, windows.
DEFAULT_FILES = [
    "select1.test", "select2.test", "select3.test", "select4.test",
    "select5.test", "select6.test", "select7.test", "select8.test",
    "select9.test", "selectA.test", "selectB.test", "selectC.test",
    "insert.test", "insert2.test", "insert3.test", "insert4.test",
    "update.test", "delete.test", "delete2.test",
    "index.test", "index2.test", "index3.test", "index4.test",
    "index5.test", "index6.test", "index7.test", "index8.test",
    "index9.test",
    "join.test", "join2.test", "join3.test", "join4.test",
    "join5.test", "join6.test",
    "expr.test", "func.test", "func2.test", "func3.test",
    "func4.test",
    "limit.test", "orderby1.test", "orderby2.test",
    "orderby3.test", "orderby4.test", "orderby5.test",
    "orderby6.test", "orderby7.test", "orderby8.test",
    "orderby9.test",
    "subquery.test", "subselect.test", "with1.test", "with2.test",
    "window1.test", "window2.test", "window3.test", "window4.test",
    "create.test", "alter.test", "alter2.test", "alter3.test",
    "alter4.test", "altertab.test",
    "trigger1.test", "trigger2.test",
    "view.test", "tkt-9a8b09f8e6.test", "tkt-80e031a00f.test",
]


def extract(path: Path):
    """Yield (lineno, sql) for blocks applying to SQLite."""
    lines = path.read_text(errors="replace").splitlines()
    i = 0
    applies = True
    while i < len(lines):
        line = lines[i].strip()
        if line.startswith("skipif "):
            applies = line.split()[1] != "sqlite"
            i += 1
            continue
        if line.startswith("onlyif "):
            applies = line.split()[1] == "sqlite"
            i += 1
            continue
        if line.startswith(("statement ", "query ")):
            start = i + 1
            sql_lines = []
            i += 1
            while i < len(lines):
                cur = lines[i]
                if cur.strip() == "" or cur.strip() == "----":
                    break
                sql_lines.append(cur)
                i += 1
            if applies and sql_lines:
                sql = "\n".join(sql_lines).strip()
                if sql:
                    yield start + 1, sql
            applies = True
            continue
        i += 1


def main() -> int:
    if len(sys.argv) < 2:
        print(__doc__)
        return 2
    test_dir = Path(sys.argv[1])
    out_dir = Path(sys.argv[2]) if len(sys.argv) > 2 else Path(
        "tests/corpus/sqllogictest")
    out_dir.mkdir(parents=True, exist_ok=True)

    seen = set()
    statements = []
    missing = []
    for name in DEFAULT_FILES:
        path = test_dir / name
        if not path.exists():
            missing.append(name)
            continue
        for lineno, sql in extract(path):
            key = " ".join(sql.split())
            if key in seen:
                continue
            seen.add(key)
            statements.append((name, lineno, sql))

    out = out_dir / "statements.sql"
    with out.open("w") as f:
        f.write("-- SQLLogicTest statements extracted by\n")
        f.write("-- tools/extract_sqllogictest.py. Do not edit by hand.\n")
        for name, lineno, sql in statements:
            f.write("--#\n")
            f.write(f"-- source: {name}:{lineno}\n")
            f.write(sql + "\n")
    print(f"wrote {len(statements)} statements to {out}")
    if missing:
        print(f"missing files (skipped): {', '.join(missing)}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
