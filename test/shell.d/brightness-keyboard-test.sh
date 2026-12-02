#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

mock_bin="$test_tmp/bin"
led_root="$test_tmp/leds"
led_dir="$led_root/dell::kbd_backlight"
runtime_dir="$test_tmp/runtime"
call_log="$test_tmp/calls"
mkdir -p "$mock_bin" "$led_dir" "$runtime_dir" "$test_tmp/copy"

cat >"$mock_bin/brightnessctl" <<'SH'
#!/bin/bash
printf 'brightnessctl %s\n' "$*" >>"$CALL_LOG"
case "${3:-}" in
  get) cat "$LED_DIR/brightness" ;;
  max) cat "$LED_DIR/max_brightness" ;;
  set) printf '%s\n' "$4" >"$LED_DIR/brightness" ;;
esac
SH
chmod +x "$mock_bin/brightnessctl"

kbd_cmd="$test_tmp/copy/omarchy-brightness-keyboard"
cp "$ROOT/bin/omarchy-brightness-keyboard" "$kbd_cmd"
chmod +x "$kbd_cmd"
sed -i "s|/sys/class/leds|$led_root|g" "$kbd_cmd"
grep -qF "$led_root/*kbd_backlight*" "$kbd_cmd" || fail "omarchy-brightness-keyboard reads LEDs from the fixture"

run_kbd() {
  CALL_LOG="$call_log" LED_DIR="$led_dir" XDG_RUNTIME_DIR="$runtime_dir" \
    PATH="$mock_bin:$ROOT/bin:$PATH" "$kbd_cmd" "$@"
}

printf '2\n' >"$led_dir/max_brightness"

# When firmware ALS manages the keyboard backlight (als_enabled=1), writing 0
# disables ALS in firmware with no unprivileged way to turn it back on.
printf '2\n' >"$led_dir/brightness"
printf '1\n' >"$led_dir/als_enabled"
: >"$call_log"
run_kbd off
[[ ! -s $call_log ]] || fail "off skips brightnessctl when firmware ALS is enabled" "$(<"$call_log")"
[[ ! -e $runtime_dir/omarchy-brightness-keyboard-dell::kbd_backlight ]] ||
  fail "off does not save a level when firmware ALS is enabled"
pass "off leaves firmware ALS untouched when als_enabled is 1"

printf '1\n' >"$runtime_dir/omarchy-brightness-keyboard-dell::kbd_backlight"
: >"$call_log"
run_kbd restore
[[ ! -s $call_log ]] || fail "restore skips brightnessctl when firmware ALS is enabled" "$(<"$call_log")"
[[ ! -e $runtime_dir/omarchy-brightness-keyboard-dell::kbd_backlight ]] ||
  fail "restore clears any stale saved level when firmware ALS is enabled"
pass "restore leaves firmware ALS untouched when als_enabled is 1"

# Without firmware ALS (als_enabled=0), off saves the pre-blank level once,
# blanks to 0, and restore returns it.
printf '0\n' >"$led_dir/als_enabled"
printf '2\n' >"$led_dir/brightness"
: >"$call_log"
run_kbd off
[[ $(<"$led_dir/brightness") == "0" ]] || fail "off blanks the keyboard backlight when ALS is disabled"
[[ $(<"$runtime_dir/omarchy-brightness-keyboard-dell::kbd_backlight") == "2" ]] ||
  fail "off saves the pre-blank keyboard backlight level"

run_kbd off
[[ $(<"$runtime_dir/omarchy-brightness-keyboard-dell::kbd_backlight") == "2" ]] ||
  fail "a second off keeps the original pre-blank level"

run_kbd restore
[[ $(<"$led_dir/brightness") == "2" ]] || fail "restore returns the saved keyboard backlight level"
[[ ! -e $runtime_dir/omarchy-brightness-keyboard-dell::kbd_backlight ]] ||
  fail "restore removes the saved level once applied"
pass "off and restore blank and restore the backlight when ALS is disabled"
