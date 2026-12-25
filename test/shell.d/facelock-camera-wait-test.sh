#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_command python3
python3 - "$ROOT/default/camera/facelock-wait.py" <<'PY'
import io
import runpy
import sys
from unittest.mock import patch

device = "/dev/v4l/by-path/example-ir"
for config, expected in [(f'[device]\npath = "{device}"', device), ("[device]", None)]:
    with patch("builtins.open", return_value=io.BytesIO(config.encode())), patch("os.execl") as execute:
        runpy.run_path(sys.argv[1])
        if expected:
            execute.assert_called_once_with("/usr/bin/udevadm", "udevadm", "wait", "--timeout=15", "--", expected)
        else:
            execute.assert_not_called()
PY
pass "Facelock waits for the configured camera and skips the wait for auto-detection"
