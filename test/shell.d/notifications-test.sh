#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# The plugin's JS modules, plus Service.qml's admission, close and replay
# functions run against a fake ListModel and fake senders.
require_command node

if output=$(node "$SHELL_TEST_DIR/notifications/logic.cjs" 2>&1); then
  pass "notification logic holds its policies"
else
  fail "notification logic holds its policies" "$output"
fi

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

service="$ROOT/shell/plugins/notifications/Service.qml"

# The startup step that makes the state directory, run as the service runs
# it, on a scratch HOME. It must keep the current files, replace a symlinked
# one rather than write through it, and leave the directory and the files the
# shell writes private.
prepare=$(node -e '
  const source = require("node:fs").readFileSync(process.argv[1], "utf8")
  const m = source.match(/id: storePrepare\s+command: \["bash", "-c",([^]*?),\s*"omarchy-notifications-state"/)
  process.stdout.write(require("node:vm").runInNewContext(m[1]))
' "$service")
state="$tmp/.local/state/omarchy/notifications"
mkdir -p "$state" "$tmp/outside"
touch "$tmp/outside/keep.json"
echo '[{"key":"n2"}]' >"$state/history.json"
chmod 644 "$state/history.json"
ln -s "$tmp/outside/keep.json" "$state/quiet.json"
bash -c "$prepare" omarchy-notifications-state "$state" || fail "the state directory is prepared"
left=$(cd "$state" && find . | sort | tr '\n' ' ')
[[ $left == ". ./history.json ./live.json ./quiet.json " ]] || fail "the state files are made" "$left"
[[ -f $tmp/outside/keep.json && $(cat "$state/history.json") == '[{"key":"n2"}]' && ! -L $state/quiet.json && ! -s $state/quiet.json ]] ||
  fail "current state is kept and a symlinked state file replaced"
[[ $(stat -c %a "$state" "$state/live.json" "$state/history.json" "$state/quiet.json" | tr '\n' ' ') == "700 600 600 600 " ]] ||
  fail "the state directory and its files are private"
pass "the state directory is prepared"

# Keybindings and commands call the notifications IPC target by method name.
# Every name they use must be one the service declares, or the key fires into
# "target not found".
declared=$(sed -n '/target: "notifications"/,/^  }/p' "$service" | grep -oE '^    function [A-Za-z]+' | awk '{print $2}' | sort -u)
used=$(
  {
    sed -nE 's/^ipc notifications\.([A-Za-z]+)$/\1/p' "$ROOT/default/omarchy/shortcuts"
    grep -rhoE 'ipc = "notifications\.[A-Za-z]+"' "$ROOT/default/hypr" | sed -E 's/.*notifications\.([A-Za-z]+)"/\1/'
    grep -rhoE 'omarchy-shell( -q)? notifications [A-Za-z]+' "$ROOT/bin" "$ROOT/install" "$ROOT/migrations" | awk '{print $NF}'
  } | sort -u
)
missing=$(comm -13 <(echo "$declared") <(echo "$used"))
[[ -z $missing ]] || fail "every notifications IPC method callers use is declared" "missing: $missing"
pass "every notifications IPC method callers use is declared"

# While startup-cover.qml holds WlrLayer.Overlay on boot, the notification
# surface must sit below it on WlrLayer.Top and promote to WlrLayer.Overlay
# once bootIntro.startupPending clears.
layers=$(node -e '
  const source = require("node:fs").readFileSync(process.argv[1], "utf8")
  const expr = source.match(/id: surface\n[^]*?WlrLayershell\.layer: (.+(?:\n\s+\?.+)?)/)[1]
  const layer = shell => require("node:vm").runInNewContext(expr, { service: { shell }, WlrLayer: { Top: "Top", Overlay: "Overlay" } })
  console.log([{ bootIntro: { startupPending: true } }, { bootIntro: { startupPending: false } }, {}, null].map(layer).join(" "))
' "$service")
[[ $layers == "Top Overlay Overlay Overlay" ]] || fail "notifications sit below the boot startup cover until reveal finishes" "$layers"
pass "notifications sit below the boot startup cover until reveal finishes"

python3 - "$ROOT/shell/plugins/notifications/storage.py" <<'PY' || fail "storage warnings escalate, rearm after recovery, and deduplicate mounts"
import json, os, runpy, sys, tempfile
from types import SimpleNamespace
from unittest.mock import patch

mod = runpy.run_path(sys.argv[1])
watch = mod["watch"]
monitored_mounts = mod["monitored_mounts"]
level = mod["level"]

def stat_entry(total_mib, free_mib, flags=0):
  return SimpleNamespace(f_blocks=total_mib, f_bavail=free_mib, f_frsize=1024**2, f_flag=flags)

# Standard >=50 GiB disk: warns <5 GiB, escalates <1 GiB, downgrades on partial recovery, dismisses on full recovery, rearms after 1 GiB recovery.
total_100g = 100 * 1024
readings = [
  stat_entry(total_100g, n)
  for n in (5120, 5100, 5200, 4900, 800, 1100, 900, 3000, 600, 7000, 4800)
]
with patch.dict(watch.__globals__, {"monitored_mounts": lambda: ["/"], "wait_interval": lambda s: True}), \
     patch("os.statvfs", side_effect=readings), \
     patch("builtins.print") as output:
  try:
    watch()
  except StopIteration:
    pass
  events = [json.loads(call.args[0]) for call in output.call_args_list]
  assert [(e["mount"], e["level"]) for e in events] == [
    ("/", "low"), ("/", "critical"), ("/", "low"), ("/", "critical"), ("/", ""), ("/", "low")
  ], events

# Small partition (<50 GiB): 10% low (2 GiB), 2% critical (409.6 MiB), 2% hysteresis (409.6 MiB).
total_20g = 20 * 1024**3
assert level(3 * 1024**3, total_20g, "") == ""
assert level(int(1.9 * 1024**3), total_20g, "") == "low"
assert level(int(2.2 * 1024**3), total_20g, "low") == "low"
assert level(int(2.5 * 1024**3), total_20g, "low") == ""
assert level(int(0.3 * 1024**3), total_20g, "low") == "critical"
assert level(int(0.6 * 1024**3), total_20g, "critical") == "critical"
assert level(int(0.9 * 1024**3), total_20g, "critical") == "low"

# Transient statvfs OSError and read-only superblock (ST_RDONLY) are handled safely.
st_rdonly = getattr(os, "ST_RDONLY", 1)
err_readings = [stat_entry(total_100g, 4000), OSError("transient"), stat_entry(total_100g, 4000, st_rdonly)]
with patch.dict(watch.__globals__, {"monitored_mounts": lambda: ["/"], "wait_interval": lambda s: True}), \
     patch("os.statvfs", side_effect=err_readings), \
     patch("builtins.print") as output:
  try:
    watch()
  except StopIteration:
    pass
  events = [json.loads(call.args[0]) for call in output.call_args_list]
  assert [(e["mount"], e["level"]) for e in events] == [("/", "low"), ("/", "")], events

# Unavailable mountinfo falls back conservatively to root only, and BrokenPipeError exits cleanly.
with patch.dict(watch.__globals__, {"monitored_mounts": lambda: None, "wait_interval": lambda s: True}), \
     patch("os.statvfs", side_effect=[stat_entry(total_100g, 4000)]), \
     patch("builtins.print", side_effect=BrokenPipeError):
  watch()

# Mount deduplication: Btrfs subvolumes collapse to /, separate /home & symlinked $HOME stay distinct,
# octal-escaped paths decode, and ro superblocks / pseudo-filesystems (tmpfs) are skipped.
with tempfile.TemporaryDirectory() as tmp:
  mi_btrfs = os.path.join(tmp, "mountinfo.btrfs")
  with open(mi_btrfs, "w") as f:
    f.write("35 2 0:32 /@ / rw,noatime - btrfs /dev/mapper/root rw\n")
    f.write("60 35 0:32 /@home /home rw,noatime - btrfs /dev/mapper/root rw\n")
  with patch("os.path.isdir", return_value=True), patch("os.path.realpath", side_effect=lambda p: p):
    assert monitored_mounts(mi_btrfs, home="/home/test") == ["/"]

  mi_sep = os.path.join(tmp, "mountinfo.sep")
  with open(mi_sep, "w") as f:
    f.write("35 2 259:2 / / rw,noatime - ext4 /dev/nvme0n1p2 rw\n")
    f.write("60 35 259:3 / /home rw,noatime - ext4 /dev/nvme0n1p3 rw\n")
    f.write("61 35 259:4 / /mnt/my\\040data rw,noatime - ext4 /dev/nvme0n1p4 rw\n")
  with patch("os.path.isdir", return_value=True), \
       patch("os.path.realpath", side_effect=lambda p: "/mnt/my data/user" if p == "/home/user" else p):
    assert monitored_mounts(mi_sep, home="/home/user") == ["/", "/home", "/mnt/my data"]

  mi_ro = os.path.join(tmp, "mountinfo.ro")
  with open(mi_ro, "w") as f:
    f.write("35 2 259:2 / / rw,noatime - ext4 /dev/nvme0n1p2 ro\n")
    f.write("60 35 0:50 / /home rw,noatime - tmpfs tmpfs rw\n")
  with patch("os.path.isdir", return_value=True), patch("os.path.realpath", side_effect=lambda p: p):
    assert monitored_mounts(mi_ro, home="/home/test") == []

  assert monitored_mounts(os.path.join(tmp, "missing"), home="/home/test") is None
PY
pass "storage warnings escalate, rearm after recovery, and deduplicate mounts"
