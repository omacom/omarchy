#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

export LED_LEVEL="$test_tmp/level"
export XDG_RUNTIME_DIR="$test_tmp/runtime"
mkdir -p "$test_tmp/bin" "$test_tmp/leds/test::kbd_backlight" "$XDG_RUNTIME_DIR"
cat >"$test_tmp/bin/brightnessctl" <<'SH'
#!/bin/bash
case "$3" in
  get) cat "$LED_LEVEL" ;;
  max) echo 3 ;;
  set) printf '%s\n' "$4" >"$LED_LEVEL" ;;
  *) exit 1 ;;
esac
SH
chmod +x "$test_tmp/bin/brightnessctl"
export PATH="$test_tmp/bin:$PATH"

keyboard="$test_tmp/omarchy-brightness-keyboard"
sed "s|/sys/class/leds|$test_tmp/leds|g" "$ROOT/bin/omarchy-brightness-keyboard" >"$keyboard"
run_keyboard() { bash "$keyboard" --no-osd "$@"; }

echo 2 >"$LED_LEVEL"
run_keyboard off
[[ $(<"$LED_LEVEL") == "0" ]] || fail "off blanks the keyboard before the key step"
run_keyboard up
[[ $(<"$LED_LEVEL") == "3" ]] || fail "the key steps from the saved level while blanked"
run_keyboard restore
[[ $(<"$LED_LEVEL") == "3" ]] || fail "wake preserves the key step"
pass "a key before wake steps from the level wake would restore"

echo 1 >"$LED_LEVEL"
run_keyboard off
run_keyboard down
run_keyboard restore
[[ $(<"$LED_LEVEL") == "0" ]] || fail "wake keeps a deliberate step to zero"
pass "wake keeps a deliberate step to zero"

echo 3 >"$LED_LEVEL"
run_keyboard off
echo 1 >"$LED_LEVEL"
run_keyboard restore
[[ $(<"$LED_LEVEL") == "1" ]] || fail "wake preserves a firmware relight"
pass "wake preserves a firmware relight"

echo 2 >"$LED_LEVEL"
run_keyboard off
run_keyboard off
run_keyboard restore
[[ $(<"$LED_LEVEL") == "2" ]] || fail "a repeated blank retains the saved level"
pass "a repeated blank retains the saved level"

echo 3 >"$LED_LEVEL"
run_keyboard off
echo 1 >"$LED_LEVEL"
run_keyboard off
run_keyboard restore
[[ $(<"$LED_LEVEL") == "1" ]] || fail "a second blank saves a recently relit level"
pass "a second blank saves a recently relit level"
