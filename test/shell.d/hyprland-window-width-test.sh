#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
export HOME="$work" PATH="$work:$PATH"

cat >"$work/hyprctl" <<'EOF'
#!/bin/bash
set -euo pipefail

width=$(<"$HOME/width")
case "$1" in
activewindow)
  printf '{"address":"0x1234","class":"kitty","workspace":{"id":2},"size":[%s,700]}\n' "$width"
  ;;
clients)
  printf '[{"address":"0x1234","size":[%s,700]}]\n' "$width"
  ;;
dispatch)
  echo "Invalid dispatcher"
  ;;
--)
  [[ $2 == "dispatch" && $3 == "resizewindowpixel" && $4 =~ ^(-?[0-9]+)" 0,address:0x1234"$ ]] || exit 1
  echo $((width + BASH_REMATCH[1])) >"$HOME/width"
  echo "ok"
  ;;
esac
EOF
chmod +x "$work/hyprctl"
ln -s /usr/bin/true "$work/omarchy-notification-send"
ln -s /usr/bin/true "$work/omarchy-i18n"

echo 900 >"$work/width"
"$ROOT/bin/omarchy-hyprland-window-width" save >/dev/null
echo 1100 >"$work/width"
"$ROOT/bin/omarchy-hyprland-window-width" restore
[[ $(<"$work/width") == "900" ]] || fail "restore saved width" "got $(<"$work/width")"
pass "window width restore shrinks the addressed window when Lua dispatch is rejected"
