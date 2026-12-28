#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_command cryptsetup
require_command python3

/usr/bin/python3 -B -m unittest discover -s "$ROOT/test/shell.d" -p "test_luks_trim.py" -v ||
  fail "luks_trim unit tests failed"

probe=$(/usr/bin/python3 -B "$ROOT/install/helpers/luks_trim.py" --probe) ||
  fail "luks_trim --probe did not classify the root"
case $probe in
  none | ready | pending) ;;
  *) fail "luks_trim --probe printed an unknown state" "$probe" ;;
esac
pass "luks_trim persists flags, discovers root devices, and probes trim state"
