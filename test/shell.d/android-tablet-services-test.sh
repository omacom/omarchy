#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

python3 - "$ROOT/default/android/xiaomi-yingtian/usr/lib/loa" <<'PY'
import subprocess
import sys
from pathlib import Path

child = """
import os
import runpy
import selectors
import signal
import socket
import sys
from types import SimpleNamespace

script = sys.argv[1]
sys.modules["evdev"] = SimpleNamespace(InputDevice=object, ecodes=None)
main = runpy.run_path(script)["main"]
helpers = main.__globals__

# Supply idle file descriptors so the real selector blocks without tablet hardware.
idle_read, idle_write = os.pipe()
uevent_read, uevent_write = socket.socketpair()
helpers.update(
    InotifyWatcher=lambda: SimpleNamespace(fd=idle_read, close=lambda: None),
    want_osk=lambda: True,
    enter_tablet_osk=lambda: None,
    open_uevent_socket=lambda: uevent_read,
    sync_touch_devices=lambda _, trackers: trackers.update({idle_read: None}),
)
class IdleSelector(selectors.DefaultSelector):
    def select(self, timeout=None):
        assert timeout is None
        os.kill(os.getpid(), signal.SIGTERM)
        return super().select(timeout)

selectors.DefaultSelector = IdleSelector
sys.exit(main())
"""

failures = []
for name in ("osk-supervisor.py", "touch-gestures.py"):
    path = Path(sys.argv[1]) / name
    try:
        subprocess.run([sys.executable, "-c", child, str(path)], check=True, timeout=5)
    except subprocess.TimeoutExpired:
        failures.append(f"{name} blocked in its idle selector after SIGTERM")
if failures:
    sys.exit("\n".join(failures))
PY

pass "Android tablet services stop while idle"

test_tmp=$(mktemp -d)
trap 'rm -rf -- "$test_tmp"' EXIT

firmware_path="$test_tmp/firmware-path"
loader="$test_tmp/load-modules.sh"
sed "s|/sys/module/firmware_class/parameters/path|$firmware_path|" \
  "$ROOT/default/android/xring-o3/usr/lib/loa/load-modules.sh" >"$loader"

run_loader() {
  # Stop at the first module load so the test only exercises the firmware path.
  bash -c 'modprobe() { exit 0; }; source "$1"' bash "$loader"
}

printf '%s' /opt/vendor-firmware >"$firmware_path"
run_loader
cmp -s "$firmware_path" <(printf '%s' /opt/vendor-firmware) ||
  fail "XRING module loading preserves a custom firmware path"
pass "XRING module loading preserves a custom firmware path"

: >"$firmware_path"
run_loader
cmp -s "$firmware_path" <(printf '%s' /usr/lib/firmware) ||
  fail "XRING sets the default firmware path without a trailing newline"
pass "XRING sets the default firmware path without a trailing newline"
