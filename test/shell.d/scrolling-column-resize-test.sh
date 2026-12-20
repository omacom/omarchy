#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT
mkdir -p "$test_tmp/bin"
export PATH="$test_tmp/bin:$ROOT/bin:$PATH"

cat >"$test_tmp/bin/omarchy-hyprland-workspace-layout-current" <<'SH'
#!/bin/bash
echo scrolling
SH
cat >"$test_tmp/bin/hyprctl" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"${HYPRCTL_LOG:?}"
if [[ $1 == monitors ]]; then
  printf '%s\n' '[{"focused":true,"width":1920,"scale":1}]'
fi
SH
chmod +x "$test_tmp/bin/"*
export HYPRCTL_LOG="$test_tmp/hyprctl.log"

"$ROOT/bin/omarchy-hyprland-window-resize" -100 0
grep -F 'colresize +0.052' "$HYPRCTL_LOG" >/dev/null ||
  fail "a scrolling workspace widens the focused column"
pass "a scrolling workspace widens the focused column"

: >"$HYPRCTL_LOG"
cat >"$test_tmp/bin/omarchy-hyprland-workspace-layout-current" <<'SH'
#!/bin/bash
echo dwindle
SH
chmod +x "$test_tmp/bin/omarchy-hyprland-workspace-layout-current"
"$ROOT/bin/omarchy-hyprland-window-resize" -100 0
grep -F 'window.resize' "$HYPRCTL_LOG" >/dev/null ||
  fail "a dwindle workspace still uses pixel resize"
pass "a dwindle workspace still uses pixel resize"

grep -F 'omarchy-hyprland-window-resize -100 0' "$ROOT/default/hypr/bindings/tiling.lua" >/dev/null ||
  fail "the expand-left binding uses the scrolling-aware resize helper"
pass "the expand-left binding uses the scrolling-aware resize helper"
