#!/bin/bash

set -euo pipefail
cd "$(dirname "$0")/../.."
python3 - <<'PY'
import io
import runpy
from unittest.mock import patch

device = "/dev/v4l/by-path/example-ir"
for config, expected in [(f'[device]\npath = "{device}"', device), ("[device]", None)]:
    with patch("builtins.open", return_value=io.BytesIO(config.encode())), patch("os.execl") as execute:
        runpy.run_path("default/camera/facelock-wait.py")
        if expected:
            execute.assert_called_once_with("/usr/bin/udevadm", "udevadm", "wait", "--timeout=15", "--", expected)
        else:
            execute.assert_not_called()
PY
