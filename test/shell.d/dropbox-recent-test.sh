#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

scratch=$(mktemp -d)
trap 'rm -rf "$scratch"' EXIT
python3 - "$ROOT/shell/plugins/panels/dropbox/status.py" "$scratch" <<'PY'
import os, runpy, sys
from pathlib import Path

scan = runpy.run_path(sys.argv[1])["scan_dropbox"]
folder = Path(sys.argv[2])
for name in ["one", "two"]:
  (folder / name).write_bytes(b"x")

# Make the first file visited newer, with both writes in the same second.
newer, older = next(os.walk(folder))[2]
for name, stamp in [(newer, 100.75), (older, 100.25)]:
  os.utime(folder / name, (stamp, stamp))
total, rows = scan(str(folder), 1)
assert total == 2 and rows[0]["name"] == newer, rows
os.mkfifo(folder / "pipe")
assert {row["name"] for row in scan(str(folder), 3)[1]} == {"one", "two"}
PY
pass "Dropbox recent files rank subsecond writes and exclude special files"
