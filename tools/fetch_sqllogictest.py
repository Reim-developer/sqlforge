#!/usr/bin/env python3
"""Fetch the complete SQLLogicTest corpus.

Downloads the sqllogictest test suite from a pinned GitHub
mirror of the SQLite fossil repository and extracts its
test/ directory into .cache/sqllogictest/test/ (gitignored).
tools/extract_sqllogictest.py turns that checkout into the
committed corpus shards and the full local shard set.

The pinned mirror is gregrahn/sqllogictest, a git mirror of
https://www.sqlite.org/sqllogictest. The commit below pins
the exact corpus the committed shards were extracted from;
update it deliberately, then re-run the extractor and the
differential.

Usage: python3 tools/fetch_sqllogictest.py [--force]
"""

import io
import shutil
import sys
import tarfile
import urllib.request
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
CACHE = ROOT / ".cache" / "sqllogictest"
COMMIT = "c93ac416f05635ff5cc490009add936d9753d01d"
URL = (
    "https://codeload.github.com/gregrahn/sqllogictest/tar.gz/"
    + COMMIT
)


def main() -> int:
    force = "--force" in sys.argv[1:]
    test_dir = CACHE / "test"
    marker = CACHE / "COMMIT"
    if (
        not force
        and test_dir.is_dir()
        and marker.exists()
        and marker.read_text().strip() == COMMIT
    ):
        print(f"sqllogictest {COMMIT} already fetched in {CACHE}")
        return 0

    print(f"downloading {URL}")
    with urllib.request.urlopen(URL) as response:
        payload = response.read()
    print(f"downloaded {len(payload)} bytes")

    if CACHE.exists():
        shutil.rmtree(CACHE)
    CACHE.mkdir(parents=True)

    extracted = 0
    with tarfile.open(fileobj=io.BytesIO(payload), mode="r:gz") as tar:
        for member in tar.getmembers():
            parts = Path(member.name).parts
            # Layout: sqllogictest-<commit>/test/<...>
            if len(parts) < 3 or parts[1] != "test":
                continue
            if not member.isfile():
                continue
            dest = CACHE.joinpath(*parts[1:])
            dest.parent.mkdir(parents=True, exist_ok=True)
            source = tar.extractfile(member)
            if source is None:
                continue
            dest.write_bytes(source.read())
            extracted += 1

    marker.write_text(COMMIT + "\n")
    tests = sum(1 for _ in test_dir.rglob("*.test"))
    print(f"extracted {extracted} files ({tests} .test) into {test_dir}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
