#!/bin/bash

set -euo pipefail
source "$(dirname "${BASH_SOURCE[0]}")/base-test.sh"

work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
export XDG_RUNTIME_DIR="$work" PATH="$work:$PATH"
sed "s|/sys/class/leds|$work/leds|g" "$ROOT/bin/omarchy-brightness-keyboard" >"$work/keyboard"
cat >"$work/brightnessctl" <<'SH'
#!/bin/bash
echo "$*" >>"$XDG_RUNTIME_DIR/calls"
if [[ $3 == "get" ]]; then echo "$LEVEL"; fi
if [[ $3 == "set" && $4 == "1" && -f $XDG_RUNTIME_DIR/fail-once ]]; then
  rm "$XDG_RUNTIME_DIR/fail-once"
  exit 1
fi
SH
chmod +x "$work/brightnessctl"

mkdir -p "$work/leds/other::kbd_backlight"
LEVEL=2 bash "$work/keyboard" relight
[[ ! -e $work/calls ]] || fail "relight leaves other keyboards alone"

mkdir "$work/leds/tpacpi::kbd_backlight"
touch "$work/leds/tpacpi::kbd_backlight/brightness"
LEVEL=0 bash "$work/keyboard" relight
[[ $(<"$work/calls") == "-d tpacpi::kbd_backlight get" ]] || fail "relight respects an unlit keyboard"

: >"$work/calls"
LEVEL=2 bash "$work/keyboard" relight
[[ $(<"$work/calls") == "-d tpacpi::kbd_backlight get
-d tpacpi::kbd_backlight set 0
-d tpacpi::kbd_backlight set 2" ]] || fail "relight cycles only the ThinkPad LED through zero"
pass "relight cycles only a lit ThinkPad keyboard even with another keyboard present"

touch "$work/fail-once"
LEVEL=1 bash "$work/keyboard" relight || fail "relight retries a failed restore"
[[ $(grep -c 'set 1$' "$work/calls") == "2" ]] || fail "relight retries the original level once"
pass "relight recovers from a transient failure restoring the level"
