#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

for script in omarchy-capture-region omarchy-capture-text omarchy-capture-qr; do
  grep -F 'cursor:invisible true' "$ROOT/bin/$script" >/dev/null ||
    fail "$script hides the pointer before hyprpicker freezes the screen"
  grep -F 'sleep 0.3' "$ROOT/bin/$script" >/dev/null ||
    fail "$script waits for the hidden pointer to present"
done
pass "capture freeze hides the pointer so screenshots do not include it"
