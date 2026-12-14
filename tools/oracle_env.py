"""Shared oracle connection defaults for the tools/ harnesses.

No harness carries an implicit connection default: an oracle
endpoint (PostgreSQL DSN, MySQL client binary and socket,
SQLancer directory) comes from its command-line flag or its
SQLFORGE_* environment variable, and a missing value is a
usage error naming the exact flag and variable to set. The
check binary is the one default that stays: the in-tree build
output, with the .exe suffix Windows builds carry.
"""

import os
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent


def check_bin_default() -> str:
    """Default --check-bin: zig-out/bin/sqlforge-check[.exe]."""
    name = "sqlforge-check.exe" if sys.platform.startswith("win") else "sqlforge-check"
    return str(ROOT / "zig-out" / "bin" / name)


def env_default(name: str) -> str | None:
    """Flag default from a SQLFORGE_* variable, or None."""
    return os.environ.get(name) or None


def require(parser, value: str | None, flag: str, env: str) -> str:
    """Return value, or exit naming the flag/env that sets it."""
    if not value:
        parser.error(
            f"missing oracle connection: pass {flag} VALUE "
            f"or set {env} (no implicit default)"
        )
    return value
