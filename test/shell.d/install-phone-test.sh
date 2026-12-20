#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

grep -F 'omarchy-pkg-add scrcpy' "$ROOT/bin/omarchy-install-phone" >/dev/null ||
  fail "phone install still installs scrcpy on its own"
grep -F 'pacman -Si -- omarchy-android-control' "$ROOT/bin/omarchy-install-phone" >/dev/null ||
  fail "phone install checks whether omarchy-android-control is published"
grep -F 'omarchy-pkg-add scrcpy omarchy-android-control' "$ROOT/bin/omarchy-install-phone" >/dev/null &&
  fail "phone install no longer asks for both packages in one transaction"
pass "phone install keeps scrcpy available when omarchy-android-control is unpublished"
