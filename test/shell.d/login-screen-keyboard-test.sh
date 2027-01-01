#!/bin/bash
# omarchy:exclusive
# Its Hyprland opens a window, which could take the focus another test needs.

# A password begun at the login screen can be finished when a display is
# unplugged in between. This runs the real one, with a Hyprland of its own
# (greeter.lua), and a sudo that keeps the password it gets to check.

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_quickshell "the login screen's keyboard"
require_command wtype

# Its sockets' paths may not get longer than 108 characters.
tmpdir=$(mktemp -d /tmp/ol.XXXXXX)
pid=""
cleanup() {
  [[ -z $pid ]] || { kill "$pid" && wait "$pid"; } 2>/dev/null || true
  rm -rf "$tmpdir"
}
trap cleanup EXIT

mkdir "$tmpdir/bin"
printf '#!/bin/bash\nread -r password && echo "$password" >%q\n' "$tmpdir/typed" >"$tmpdir/bin/sudo"
chmod +x "$tmpdir/bin/sudo"
touch "$tmpdir/typed"
sed "s|/usr/share/omarchy|$ROOT|" "$ROOT/default/splash/greeter.lua" >"$tmpdir/greeter.lua"

outer=$WAYLAND_DISPLAY
[[ $outer == /* ]] || outer=$XDG_RUNTIME_DIR/$outer
env -u HYPRLAND_INSTANCE_SIGNATURE -u DISPLAY XDG_RUNTIME_DIR="$tmpdir" WAYLAND_DISPLAY="$outer" PATH="$tmpdir/bin:$PATH" \
  HYPRLAND_NO_SD_NOTIFY=1 HYPRLAND_NO_SD_VARS=1 HYPRLAND_NO_CRASHREPORTER=1 \
  Hyprland --config "$tmpdir/greeter.lua" >"$tmpdir/log" 2>&1 &
pid=$!

greeter() {
  XDG_RUNTIME_DIR="$tmpdir" HYPRLAND_INSTANCE_SIGNATURE=$(ls "$tmpdir/hypr" 2>/dev/null) WAYLAND_DISPLAY=wayland-1 "$@"
}

# Until this many displays show the login screen.
shown_on() {
  for _ in {1..100}; do
    [[ $(greeter hyprctl -j layers 2>/dev/null | jq '[.. | .namespace? | select(. == "omarchy-splash")] | length' 2>/dev/null) != "$1" ]] || return 0
    sleep 0.1
  done
  fail "the login screen shows on $1 displays" "$(tail -20 "$tmpdir/log")"
}

shown_on 1
greeter hyprctl output create headless SECOND >/dev/null
shown_on 2
greeter wtype pass
greeter hyprctl output remove SECOND >/dev/null
shown_on 1
greeter wtype word -k Return

for _ in {1..30}; do
  [[ ! -s $tmpdir/typed ]] || break
  sleep 0.1
done
[[ $(<"$tmpdir/typed") == "password" ]] ||
  fail "a password begun on two displays is finished on the one left" "arrived: $(<"$tmpdir/typed")"
pass "a password begun on two displays is finished on the one left"
