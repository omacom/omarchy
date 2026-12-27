#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

scratch=$(mktemp -d)
trap 'rm -rf "$scratch"' EXIT

/usr/bin/python3 - "$ROOT" "$scratch" <<'PY'
import importlib.util
import os
import sys
import types
from pathlib import Path
from unittest.mock import patch

root = Path(sys.argv[1])
scratch = Path(sys.argv[2])

import gi
from gi.repository import GObject, Gio, GLib

fake_nautilus = types.ModuleType("gi.repository.Nautilus")
class _MenuProvider:
  pass
fake_nautilus.MenuProvider = _MenuProvider

orig_require = gi.require_version
def _require(namespace, version):
  if namespace == "Nautilus":
    return
  return orig_require(namespace, version)

with patch.object(gi, "require_version", side_effect=_require):
  sys.modules["gi.repository.Nautilus"] = fake_nautilus
  import gi.repository
  setattr(gi.repository, "Nautilus", fake_nautilus)
  spec = importlib.util.spec_from_file_location("localsend_ext", root / "default/nautilus-python/extensions/localsend.py")
  mod = importlib.util.module_from_spec(spec)
  spec.loader.exec_module(mod)

action = mod.SendViaLocalSendAction()

missing_flatpak = scratch / "flatpak-missing"
missing_flatpak.write_text("#!/bin/sh\nexit 1\n")
missing_flatpak.chmod(0o755)
assert action._has_flatpak_app(str(missing_flatpak), "org.localsend.localsend_app") is False

present_flatpak = scratch / "flatpak-present"
present_flatpak.write_text("#!/bin/sh\nexit 0\n")
present_flatpak.chmod(0o755)
assert action._has_flatpak_app(str(present_flatpak), "org.localsend.localsend_app") is True

assert action._has_flatpak_app(str(scratch / "no-such-binary"), "org.localsend.localsend_app") is False
PY

pass "LocalSend Nautilus extension handles missing Flatpak app without raising GLib.Error"
