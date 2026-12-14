#!/usr/bin/env python3
"""Generate the MySQL function catalog from the oracle.

Source: mysql.help_topic joined with
mysql.help_category on the MySQL 9.7.4.1 LTS oracle.
Function categories are kept; statement, data-type,
and administration topics are not functions and are
skipped. Each kept topic carries a Syntax line in
its description, from which the argument count
range is derived: bracketed arguments are optional
and a trailing ... makes the call variadic.

The output is src/schema/mysql_catalog.zig. The
catalog records name, category, arity range, and
whether the function is an aggregate or a window
function. Return classes are not in the help
tables; the checker treats catalog results as
untyped (any) until a return-class table is
verified against the oracle.

Usage:
    python3 tools/gen_mysql_catalog.py [--mysql-bin PATH]
        [--socket PATH] [--out PATH]

Connection: --mysql-bin / SQLFORGE_MYSQL_BIN and
--socket / SQLFORGE_MYSQL_SOCKET; there are no implicit
defaults.
"""

import argparse
import re
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "tools"))

from oracle_env import env_default, require  # noqa: E402

FUNCTION_CATEGORIES = {
    "Aggregate Functions and Modifiers": "aggregate",
    "Bit Functions": "scalar",
    "Cast Functions and Operators": "scalar",
    "Comparison Operators": "scalar",
    "Date and Time Functions": "scalar",
    "Encryption Functions": "scalar",
    "Enterprise Encryption Functions": "scalar",
    "Flow Control Functions": "scalar",
    "Geometry Constructors": "scalar",
    "Geometry Property Functions": "scalar",
    "Geometry Relation Functions": "scalar",
    "GeometryCollection Property Functions": "scalar",
    "Information Functions": "scalar",
    "Internal Functions": "scalar",
    "LineString Property Functions": "scalar",
    "Locking Functions": "scalar",
    "MBR Functions": "scalar",
    "Miscellaneous Functions": "scalar",
    "Numeric Functions": "scalar",
    "Performance Schema Functions": "scalar",
    "Point Property Functions": "scalar",
    "Polygon Property Functions": "scalar",
    "Spatial Functions": "scalar",
    "String Functions": "scalar",
    "Utility": "scalar",
    "Window Functions": "window",
    "WKB Functions": "scalar",
    "WKT Functions": "scalar",
    "XML": "scalar",
}

# Help topics whose names are not callable function
# names in this spelling.
SKIP_NAMES = {
    "CASE OPERATOR", "IF FUNCTION", "+", "-", "- BINARY",
    "- UNARY", "*", "/", "DIV", "%",
}


def arity(syntax: str) -> tuple[int, int]:
    """(min, max) argument counts; max -1 is variadic."""
    start = syntax.find("(")
    if start < 0:
        return (0, -1)
    depth = 0
    end = None
    for i in range(start, len(syntax)):
        if syntax[i] == "(":
            depth += 1
        elif syntax[i] == ")":
            depth -= 1
            if depth == 0:
                end = i
                break
    if end is None:
        return (0, -1)
    inner = syntax[start + 1:end].strip()
    if not inner:
        return (0, 0)
    variadic = "..." in inner
    # Split top-level commas, tracking bracket depth
    # for optional groups and nested parentheses.
    parts = []
    depth = 0
    current = ""
    for ch in inner:
        if ch in "([{":
            depth += 1
        elif ch in ")]}":
            depth -= 1
        if ch == "," and depth == 0:
            parts.append(current)
            current = ""
        else:
            current += ch
    if current.strip():
        parts.append(current)
    required = 0
    total = 0
    for part in parts:
        text = part.strip()
        if text == "...":
            variadic = True
            continue
        total += 1
        if not (text.startswith("[") and text.endswith("]")):
            required += 1
    if variadic:
        return (required, -1)
    return (required, total)


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument(
        "--mysql-bin",
default=env_default("SQLFORGE_MYSQL_BIN"),
    )
    parser.add_argument(
        "--socket",
        default=env_default("SQLFORGE_MYSQL_SOCKET"),
    )
    parser.add_argument("--out", default=str(ROOT / "src/schema/mysql_catalog.zig"))
    args = parser.parse_args()
    args.mysql_bin = require(
        parser, args.mysql_bin, "--mysql-bin", "SQLFORGE_MYSQL_BIN")
    args.socket = require(
        parser, args.socket, "--socket", "SQLFORGE_MYSQL_SOCKET")

    query = (
        "SELECT c.name, t.name, "
        "SUBSTRING_INDEX(SUBSTRING_INDEX(t.description, '\\n', 2), '\\n', -1) "
        "FROM mysql.help_topic t "
        "JOIN mysql.help_category c ON t.help_category_id = c.help_category_id "
        "ORDER BY t.name"
    )
    proc = subprocess.run(
        [args.mysql_bin, "--no-defaults", "-uroot", "-S", args.socket,
         "-N", "-B", "-e", query],
        capture_output=True, text=True, timeout=60,
    )
    if proc.returncode != 0:
        print(proc.stderr)
        return 2

    entries = {}
    for line in proc.stdout.splitlines():
        fields = line.split("\t")
        if len(fields) != 3:
            continue
        category, name, syntax = fields
        kind = FUNCTION_CATEGORIES.get(category)
        if kind is None or name in SKIP_NAMES:
            continue
        if not re.fullmatch(r"[A-Z][A-Z0-9_]*", name):
            continue
        low, high = arity(syntax)
        key = name.lower()
        # A name in several categories keeps the
        # strongest kind: aggregate, then window.
        existing = entries.get(key)
        rank = {"scalar": 0, "window": 1, "aggregate": 2}
        if existing is None or rank[kind] > rank[existing[1]]:
            entries[key] = (category, kind, low, high)

    lines = [
        "//! MySQL built-in function catalog, generated from",
        "//! the MySQL 9.7.4.1 LTS oracle help tables by",
        "//! tools/gen_mysql_catalog.py. Do not edit by hand;",
        "//! regenerate against the oracle instead.",
        "//!",
        "//! Arity comes from each topic's Syntax line:",
        "//! `max_args` -1 means variadic. Return classes",
        "//! are not in the help tables, so catalog results",
        "//! are untyped until a return-class table is",
        "//! verified against the oracle.",
        "",
        "pub const Kind = enum { scalar, aggregate, window };",
        "",
        "pub const Entry = struct {",
        "    name: []const u8,",
        "    kind: Kind,",
        "    min_args: u32,",
        "    max_args: i32,",
        "};",
        "",
        f"pub const entries = [_]Entry{{",
    ]
    for name in sorted(entries):
        _, kind, low, high = entries[name]
        lines.append(
            f'    .{{ .name = "{name}", .kind = .{kind}, '
            f".min_args = {low}, .max_args = {high} }},"
        )
    lines.append("};")
    lines.append("")
    lines.append("/// Look up a function by lowercased name.")
    lines.append("pub fn lookup(name: []const u8) ?Entry {")
    lines.append("    for (entries) |entry| {")
    lines.append("        if (@import(\"std\").mem.eql(u8, entry.name, name)) return entry;")
    lines.append("    }")
    lines.append("    return null;")
    lines.append("}")
    Path(args.out).write_text("\n".join(lines) + "\n")
    print(f"wrote {args.out}: {len(entries)} functions")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
