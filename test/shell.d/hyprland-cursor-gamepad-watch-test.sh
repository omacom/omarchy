#!/bin/bash

# What omarchy-hyprland-cursor-gamepad-watch takes for a gamepad, and for a
# gamepad in use: a keyboard the user may read is not one, and stick drift or a
# released button must not hide the cursor.

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_dir=$(mktemp -d)
trap 'rm -rf "$test_dir"' EXIT

# Key capabilities as sysfs prints them: an Xbox controller, then a keyboard.
mkdir -p "$test_dir/sys/event1/device/capabilities" "$test_dir/sys/event2/device/capabilities"
printf '%s\n' "7cdb000000000000 0 0 0 0" >"$test_dir/sys/event1/device/capabilities/key"
printf '%s\n' "3c0000000000 0 0 0 0 0 0 1000000000007 ff9f207ac14057ff febeffdfffefffff fffffffffffffffe" >"$test_dir/sys/event2/device/capabilities/key"

if WATCH="$ROOT/bin/omarchy-hyprland-cursor-gamepad-watch" SYS_ROOT="$test_dir/sys" python3 - <<'PY'
import importlib.machinery, importlib.util, os, struct

loader = importlib.machinery.SourceFileLoader("watch", os.environ["WATCH"])
watch = importlib.util.module_from_spec(importlib.util.spec_from_loader("watch", loader))
loader.exec_module(watch)

sys_root = os.environ["SYS_ROOT"]
assert watch.is_gamepad("event1", sys_root), "controller is a gamepad"
assert not watch.is_gamepad("event2", sys_root), "keyboard is not a gamepad"
assert not watch.is_gamepad("event9", sys_root), "missing device is not a gamepad"

# No device behind it, so no axes are read; give it a stick and a trigger at rest.
gamepad = watch.Gamepad("/dev/null", os.open("/dev/null", os.O_RDONLY))
gamepad.axes = {0: (-457, 65535), 2: (0, 1023)}


def events(*items):
  return b"".join(struct.pack("llHHi", 0, 0, *item) for item in items)


assert gamepad.used(events((1, 0x130, 1))), "button press"
assert not gamepad.used(events((1, 0x130, 0))), "button release"
assert not gamepad.used(events((3, 0, 900), (0, 0, 0))), "stick drift"
assert gamepad.used(events((3, 0, 900), (3, 0, 20000))), "stick pushed"
assert gamepad.used(events((3, 2, 400))), "trigger pulled"
assert not gamepad.used(events((3, 40, 30000))), "axis the gamepad never declared"
assert not gamepad.used(b""), "nothing read"
PY
then
  pass "gamepad watch tells gamepads and real input from the rest"
else
  fail "gamepad watch tells gamepads and real input from the rest"
fi
