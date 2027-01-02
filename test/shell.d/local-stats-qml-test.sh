#!/bin/bash

set -euo pipefail
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

/usr/bin/python3 "$SHELL_TEST_DIR/fixtures/local-stats-standalone.py"
pass "installed Local helper publishes a legacy ledger"

if [[ -x /usr/bin/qs && -x /usr/bin/magick ]]; then
  /usr/bin/python3 "$SHELL_TEST_DIR/fixtures/local-stats-qml.py"
  pass "native Local panel admits, watches and renders its own record"
else
  skip "native Local offscreen rendering requires Quickshell and ImageMagick"
fi
