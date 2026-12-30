#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_command cryptsetup
require_command python3

/usr/bin/python3 -B -m unittest discover -s "$ROOT/test/shell.d" -p "test_luks_workqueue.py" -v ||
  fail "luks_workqueue unit tests failed"
pass "luks_workqueue persists dm-crypt workqueue bypass flags cleanly"
