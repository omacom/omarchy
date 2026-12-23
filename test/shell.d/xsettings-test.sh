#!/bin/bash

set -euo pipefail
source "$(dirname "${BASH_SOURCE[0]}")/base-test.sh"

require_compositor "XWayland GTK settings"
if ! command -v xsettingsd >/dev/null; then
  skip "xsettingsd not installed"
  exit 0
fi

# Never claim the desktop's X selection or write its dconf database.
home=$(mktemp -d)
trap 'rm -rf "$home"' EXIT
HOME="$home" dbus-run-session -- bash -eu <<'SH'
coproc XSERVER { exec Xwayland -rootless -noreset -nolisten tcp -displayfd 1; }
server=$XSERVER_PID
trap 'kill "$server"' EXIT
read -rt 5 display <&"${XSERVER[0]}"
export DISPLAY=:$display
bridge=(/usr/bin/python3 -I "$ROOT/default/hypr/xsettings.py")

wait_theme() {
  for i in {1..100}; do
    if dump_xsettings 2>/dev/null | grep -Fxq "Net/ThemeName \"$1\""; then return; fi
    sleep 0.05
  done
  dump_xsettings >&2
  exit 1
}

gsettings set org.gnome.desktop.interface gtk-theme Adwaita-dark
"${bridge[@]}" &
owner=$!
wait_theme Omarchy-Adwaita-dark
timeout 5 "${bridge[@]}"
gsettings set org.gnome.desktop.interface gtk-theme Adwaita
wait_theme Adwaita
kill "$owner"
wait "$owner"
if dump_xsettings >/dev/null 2>&1; then exit 1; fi
SH
pass "XWayland follows GTK theme switches and a second bridge leaves the first in charge"
