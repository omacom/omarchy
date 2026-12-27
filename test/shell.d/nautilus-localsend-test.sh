#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

/usr/bin/python3 - "$ROOT/default/nautilus-python/extensions/localsend.py" <<'PY'
import runpy
import sys
from types import SimpleNamespace
from unittest.mock import patch

import gi.repository

# Files replaced Nautilus on new installs. Only the menu provider needs a stand-in.
gi.repository.Nautilus = SimpleNamespace(MenuProvider=object)
with patch("gi.require_version"):
  extension = runpy.run_path(sys.argv[1], run_name="localsend")

action = extension["SendViaLocalSendAction"]()
app_id = "org.localsend.localsend_app"
assert action._has_flatpak_app("/usr/bin/false", app_id) is False
assert action._has_flatpak_app("/usr/bin/true", app_id) is True
assert action._has_flatpak_app("/no-such-flatpak", app_id) is False
PY

pass "LocalSend Nautilus extension handles missing Flatpak app without raising GLib.Error"
