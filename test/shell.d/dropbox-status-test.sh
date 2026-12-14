#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_command jq
require_command python3

# Arch/Omarchy mounts /tmp on tmpfs, which rejects user.* xattrs; prefer /var/tmp.
test_tmp=""
for base in /var/tmp "${TMPDIR:-/tmp}" "$HOME"; do
  [[ -d $base && -w $base ]] || continue
  candidate=$(mktemp -d "$base/dropbox-status-test.XXXXXX")
  if python3 -c 'import os, sys; os.setxattr(sys.argv[1], "user.com.dropbox.ignored", b"1"); os.removexattr(sys.argv[1], "user.com.dropbox.ignored")' "$candidate" 2>/dev/null; then
    test_tmp=$candidate
    break
  fi
  rm -rf "$candidate"
done

if [[ -z $test_tmp ]]; then
  skip "no writable filesystem with user.* xattr support; skipping dropbox xattr scan test"
  exit 0
fi
trap 'rm -rf "$test_tmp"' EXIT

mkdir -p \
  "$test_tmp/home/.dropbox" \
  "$test_tmp/home/Dropbox/project/src" \
  "$test_tmp/home/Dropbox/project/node_modules/pkg" \
  "$test_tmp/home/Dropbox/project/unignored"

jq -n --arg path "$test_tmp/home/Dropbox" '{personal: {path: $path, subscription_type: "Plus"}}' \
  >"$test_tmp/home/.dropbox/info.json"

printf 'hello' >"$test_tmp/home/Dropbox/project/src/app.py"
printf 'x%.0s' {1..1000} >"$test_tmp/home/Dropbox/project/node_modules/pkg/index.js"
printf 'y%.0s' {1..500} >"$test_tmp/home/Dropbox/project/ignored.bin"
printf 'keep' >"$test_tmp/home/Dropbox/project/unignored/keep.txt"
printf 'normal' >"$test_tmp/home/Dropbox/project/normal.txt"

python3 - "$test_tmp/home/Dropbox" <<'PY'
import os
import sys

db = sys.argv[1]
os.setxattr(os.path.join(db, "project", "node_modules"), "user.com.dropbox.ignored", b"1")
os.setxattr(os.path.join(db, "project", "ignored.bin"), "user.com.dropbox.ignored", b"1")
os.setxattr(os.path.join(db, "project", "unignored"), "user.com.dropbox.ignored", b"0")
PY

status=$(HOME="$test_tmp/home" python3 "$ROOT/shell/plugins/panels/dropbox/status.py" 25)
jq -e '.usedBytes == 15 and ([.files[].name] | sort) == ["app.py", "keep.txt", "normal.txt"]' <<<"$status" >/dev/null ||
  fail "dropbox status skips xattr-ignored folders and files while keeping non-ignored entries" "$status"
pass "dropbox status skips xattr-ignored folders and files while keeping non-ignored entries"

python3 - "$ROOT/shell/plugins/panels/dropbox/status.py" "$test_tmp/home/Dropbox" <<'PY'
import errno
import importlib.util
import os
import sys

spec = importlib.util.spec_from_file_location("dropbox_status", sys.argv[1])
mod = importlib.util.module_from_spec(spec)
spec.loader.exec_module(mod)

db = sys.argv[2]

# Confirm os.walk never descends into an ignored directory.
visited = []
real_walk = os.walk
def tracking_walk(*args, **kwargs):
  for root, dirs, files in real_walk(*args, **kwargs):
    visited.append(root)
    yield root, dirs, files

mod.os.walk = tracking_walk
try:
  mod.scan_dropbox(db, 25)
finally:
  mod.os.walk = real_walk

assert not any("node_modules" in root for root in visited), f"descended into ignored folder: {visited}"

# Confirm filesystems without xattr support fall back cleanly without failing the scan.
real_getxattr = os.getxattr
def unsupported_getxattr(*args, **kwargs):
  raise OSError(errno.EOPNOTSUPP, "Operation not supported")

mod.os.getxattr = unsupported_getxattr
try:
  total, rows = mod.scan_dropbox(db, 25)
finally:
  mod.os.getxattr = real_getxattr

assert total == 1515 and len(rows) == 5, f"expected full fallback scan, got total={total}, count={len(rows)}"
PY
pass "dropbox status prunes ignored directories before descending and handles missing xattr support"
