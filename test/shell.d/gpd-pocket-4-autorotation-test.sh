#!/bin/bash
set -euo pipefail
source "$(dirname "$0")/base-test.sh"
rotate="$ROOT/bin/omarchy-hw-gpd-pocket-4-rotate"

python3 - "$rotate" <<'PY'
import importlib.machinery
import importlib.util
import sys

loader = importlib.machinery.SourceFileLoader("gpd_rotate", sys.argv[1])
spec = importlib.util.spec_from_loader(loader.name, loader)
mod = importlib.util.module_from_spec(spec)
loader.exec_module(mod)

class Variant:
    def __init__(self, value):
        self._value = value

    def unpack(self):
        return self._value

if mod.dbus_unpack("right-up") != "right-up":
    raise SystemExit("dbus_unpack must accept an already-unpacked string")
if mod.dbus_unpack(Variant("left-up")) != "left-up":
    raise SystemExit("dbus_unpack must unpack a Variant")
if mod.dbus_unpack(None) is not None:
    raise SystemExit("dbus_unpack must pass None through")
if mod.dbus_unpack(Variant({"AccelerometerOrientation": "bottom-up"})) != {
    "AccelerometerOrientation": "bottom-up"
}:
    raise SystemExit("dbus_unpack must unpack a properties dict Variant")

if mod.lua_escape('nvtk0603:00-0603:f001') != 'nvtk0603:00-0603:f001':
    raise SystemExit("lua_escape must leave plain device names alone")
if mod.lua_escape('evil"}, os.execute("id"), x("') != 'evil\\"}, os.execute(\\"id\\"), x(\\"':
    raise SystemExit("lua_escape must neutralize quotes in device names")
if mod.lua_escape('a\\b') != 'a\\\\b':
    raise SystemExit("lua_escape must escape backslashes before quotes")
if mod.lua_escape('a\x01b\x7fc') != 'abc':
    raise SystemExit("lua_escape must strip control characters")
PY
pass "properties-changed accepts both Variant and unpacked dbus values"

python3 "$ROOT/test/shell.d/fixtures/gpd-autorotation-recovery.py" "$rotate"
pass "production startup, reload, sensor restart and compositor fallback recovery pass"
