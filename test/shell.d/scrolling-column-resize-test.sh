#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT
mkdir -p "$test_tmp/bin"
export PATH="$test_tmp/bin:$ROOT/bin:$PATH"

cat >"$test_tmp/bin/omarchy-hyprland-workspace-layout-current" <<'SH'
#!/bin/bash
[[ $1 == "8" ]] || exit 1
echo "$WORKSPACE_LAYOUT"
SH
cat >"$test_tmp/bin/hyprctl" <<'SH'
#!/bin/bash
case $1 in
  activewindow) printf '{"floating":%s,"workspace":{"id":8}}\n' "$FLOATING" ;;
  getoption) printf '{"str":"%s"}\n' "$SCROLL_DIRECTION" ;;
  monitors) printf '[{"focused":true,"width":1920,"height":1080,"scale":1,"transform":%s}]\n' "$TRANSFORM" ;;
  dispatch) printf '%s\n' "$2" >"${HYPRCTL_LOG:?}" ;;
esac
SH
chmod +x "$test_tmp/bin/"*
export HYPRCTL_LOG="$test_tmp/hyprctl.log"
export WORKSPACE_LAYOUT=scrolling FLOATING=false SCROLL_DIRECTION=right TRANSFORM=0

check_resize() {
  local dx=$1 expected=$2 description=$3
  : >"$HYPRCTL_LOG"
  "$ROOT/bin/omarchy-hyprland-window-resize" "$dx" 0
  [[ $(<"$HYPRCTL_LOG") == "$expected" ]] || fail "$description"
  pass "$description"
}

pixel_resize='hl.dsp.window.resize({ x = -100, y = 0, relative = true })'
check_resize -100 'hl.dsp.layout("colresize +0.052")' "Minus widens a scrolling column"
check_resize 100 'hl.dsp.layout("colresize -0.052")' "Equal narrows a scrolling column"
TRANSFORM=1 check_resize -100 'hl.dsp.layout("colresize +0.093")' "A portrait monitor uses its transformed width"
FLOATING=true check_resize -100 "$pixel_resize" "A floating window in a scrolling workspace uses pixel resize"
SCROLL_DIRECTION=down check_resize -100 "$pixel_resize" "Vertical scrolling keeps horizontal pixel resize"
WORKSPACE_LAYOUT=dwindle check_resize -100 "$pixel_resize" "Dwindle uses pixel resize"
