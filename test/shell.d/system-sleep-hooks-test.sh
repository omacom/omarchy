#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

tmp_dir=$(mktemp -d)
trap 'rm -rf "$tmp_dir"' EXIT

hooks_dir="$ROOT/default/systemd/system-sleep"

# systemd-sleep only runs executable files from system-sleep directories, so a
# hook shipped without the bit is dead on arrival wherever it is copied with -p.
for hook in keyboard-backlight force-igpu unmount-fuse; do
  [[ -x $hooks_dir/$hook ]] || fail "$hook is executable in the repo"
  bash -n "$hooks_dir/$hook" || fail "$hook parses"
  pass "$hook is an executable, parseable sleep hook"
done

# Run the hook against fake sysfs and /run trees while keeping its installed
# paths fixed.
leds="$tmp_dir/leds"
state="$tmp_dir/kbd-state"
mkdir -p "$leds/asus::kbd_backlight" "$leds/tpacpi::kbd_backlight"
echo 3 >"$leds/asus::kbd_backlight/brightness"
echo 2 >"$leds/tpacpi::kbd_backlight/brightness"
keyboard_hook_copy() {
  sed -e "s|^leds_dir=/sys/class/leds$|leds_dir=$leds|" -e "s|^state_dir=/run/omarchy-kbd-backlight$|state_dir=$2|" \
    "$hooks_dir/keyboard-backlight" >"$1"
  chmod +x "$1"
  grep -q "^leds_dir=$leds$" "$1" && grep -q "^state_dir=$2$" "$1" || fail "keyboard-backlight test copy points at the fake trees"
}
keyboard_hook_copy "$tmp_dir/keyboard-backlight" "$state"
run_keyboard_hook() {
  "$tmp_dir/keyboard-backlight" "$@"
}

run_keyboard_hook pre suspend
[[ $(<"$leds/asus::kbd_backlight/brightness") == 3 ]] || fail "keyboard-backlight leaves the LEDs alone on suspend"
pass "keyboard-backlight ignores suspend"

mkdir -p "$leds/spi::kbd_backlight"
echo 7 >"$leds/spi::kbd_backlight/brightness"
run_keyboard_hook pre suspend
[[ $(<"$leds/spi::kbd_backlight/brightness") == 0 ]] || fail "keyboard-backlight blanks applespi on suspend"
[[ $(<"$leds/asus::kbd_backlight/brightness") == 3 ]] || fail "keyboard-backlight leaves ASUS alone on suspend"
[[ $(<"$leds/tpacpi::kbd_backlight/brightness") == 2 ]] || fail "keyboard-backlight leaves ThinkPad alone on suspend"
run_keyboard_hook pre suspend
run_keyboard_hook post suspend
[[ $(<"$leds/spi::kbd_backlight/brightness") == 7 ]] || fail "a repeated pre phase preserves the original applespi level"
[[ ! -e $state ]] || fail "keyboard-backlight clears its applespi state on resume"
pass "keyboard-backlight blanks and restores applespi across suspend"

run_keyboard_hook pre hibernate
[[ $(<"$leds/asus::kbd_backlight/brightness") == 0 ]] || fail "keyboard-backlight turns the ASUS keyboard off before hibernate"
[[ $(<"$leds/spi::kbd_backlight/brightness") == 0 ]] || fail "keyboard-backlight turns the applespi keyboard off before hibernate"
[[ $(<"$leds/tpacpi::kbd_backlight/brightness") == 2 ]] || fail "keyboard-backlight leaves the ThinkPad keyboard alone"
pass "keyboard-backlight turns off ASUS and applespi keyboards before hibernate"

run_keyboard_hook post hibernate
[[ $(<"$leds/asus::kbd_backlight/brightness") == 3 ]] || fail "keyboard-backlight restores the ASUS keyboard on resume"
[[ $(<"$leds/spi::kbd_backlight/brightness") == 7 ]] || fail "keyboard-backlight restores the applespi keyboard after hibernate"
[[ ! -e $state ]] || fail "keyboard-backlight clears its saved state on resume"
pass "keyboard-backlight restores the ASUS keyboard on resume"

# suspend-then-hibernate passes the phase in SYSTEMD_SLEEP_ACTION.
SYSTEMD_SLEEP_ACTION=hibernate run_keyboard_hook pre suspend-then-hibernate
[[ $(<"$leds/asus::kbd_backlight/brightness") == 0 ]] || fail "keyboard-backlight handles the hibernate phase of suspend-then-hibernate"
SYSTEMD_SLEEP_ACTION=hibernate run_keyboard_hook post suspend-then-hibernate
[[ $(<"$leds/asus::kbd_backlight/brightness") == 3 ]] || fail "keyboard-backlight restores after suspend-then-hibernate"
pass "keyboard-backlight handles suspend-then-hibernate"

# Other ASUS LED names (asus-wmi's RGB keyboards on older kernels) are covered too.
mkdir -p "$leds/asus:rgb:kbd_backlight"
echo 1 >"$leds/asus:rgb:kbd_backlight/brightness"
run_keyboard_hook pre hibernate
[[ $(<"$leds/asus:rgb:kbd_backlight/brightness") == 0 ]] || fail "keyboard-backlight turns off asus:rgb:kbd_backlight"
run_keyboard_hook post hibernate
[[ $(<"$leds/asus:rgb:kbd_backlight/brightness") == 1 ]] || fail "keyboard-backlight restores asus:rgb:kbd_backlight"
rm -rf "$leds/asus:rgb:kbd_backlight"
pass "keyboard-backlight handles other ASUS keyboard LED names"

# If the level can't be saved the keyboard still goes dark (an ASUS controller
# can hang S4 otherwise), the failure is logged, and resume restores nothing.
touch "$tmp_dir/not-a-dir"
keyboard_hook_copy "$tmp_dir/keyboard-backlight-unsaved" "$tmp_dir/not-a-dir/state"
save_error=$("$tmp_dir/keyboard-backlight-unsaved" pre hibernate 2>&1 >/dev/null)
[[ $(<"$leds/asus::kbd_backlight/brightness") == 0 ]] || fail "keyboard-backlight turns the keyboard off even when it cannot save it"
[[ $(<"$leds/spi::kbd_backlight/brightness") == 7 ]] || fail "keyboard-backlight leaves applespi lit if its level cannot be saved"
[[ $save_error == *"could not save asus::kbd_backlight"* ]] || fail "keyboard-backlight logs a failed save" "$save_error"
echo 3 >"$leds/asus::kbd_backlight/brightness"
pass "keyboard-backlight still turns off and logs when it cannot save the level"

mkdir -p "$state"
: >"$state/asus::kbd_backlight"
run_keyboard_hook post hibernate || fail "keyboard-backlight resume with an empty saved level succeeds"
[[ $(<"$leds/asus::kbd_backlight/brightness") == 3 ]] || fail "keyboard-backlight never restores an empty saved level"
[[ ! -e $state ]] || fail "keyboard-backlight clears an empty saved level"
pass "keyboard-backlight ignores an empty saved level"

run_keyboard_hook post hibernate || fail "keyboard-backlight resume without saved state succeeds"
[[ $(<"$leds/asus::kbd_backlight/brightness") == 3 ]] || fail "keyboard-backlight resume without saved state changes nothing"
pass "keyboard-backlight resume without saved state is a no-op"
