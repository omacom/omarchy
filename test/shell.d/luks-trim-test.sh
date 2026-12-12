#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_command cryptsetup
require_command python3

/usr/bin/python3 -B -m unittest discover -s "$ROOT/test/shell.d" -p "test_luks_trim.py" -v ||
  fail "luks_trim unit tests failed"
pass "luks_trim sets persistent LUKS2 flags cleanly"
