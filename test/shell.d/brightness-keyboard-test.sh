#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT
export XDG_RUNTIME_DIR="$test_tmp/runtime" XDG_STATE_HOME="$test_tmp/state"
export LED_LEVEL="$test_tmp/level" PATH="$test_tmp/bin:$PATH"
mkdir -p "$XDG_RUNTIME_DIR" "$test_tmp/bin" "$test_tmp/leds/test::kbd_backlight"

cat >"$test_tmp/bin/brightnessctl" <<'SH'
#!/bin/bash
case "$3" in
  get) cat "$LED_LEVEL" ;;
  max) echo 2 ;;
  set) echo "$4" >"$LED_LEVEL" ;;
  *) exit 1 ;;
esac
SH
sed "s|/sys/class/leds|$test_tmp/leds|g" "$ROOT/bin/omarchy-brightness-keyboard" >"$test_tmp/bin/omarchy-brightness-keyboard"
chmod +x "$test_tmp/bin/"*

echo 2 >"$LED_LEVEL"
omarchy-brightness-keyboard off
omarchy-brightness-keyboard off
[[ $(<"$LED_LEVEL") == "0" ]] || fail "the lock blanks the keyboard"
export XDG_RUNTIME_DIR="$test_tmp/next-boot"
mkdir "$XDG_RUNTIME_DIR"
omarchy-brightness-keyboard restore
[[ $(<"$LED_LEVEL") == "2" ]] || fail "restore recovers the level after reboot"
pass "a repeated blank survives a fresh runtime directory"

omarchy-brightness-keyboard off
echo 1 >"$LED_LEVEL"
omarchy-brightness-keyboard restore
[[ $(<"$LED_LEVEL") == "1" ]] || fail "restore overwrote a firmware change"
echo 0 >"$LED_LEVEL"
omarchy-brightness-keyboard restore
[[ $(<"$LED_LEVEL") == "0" ]] || fail "a later wake reused the old record"
pass "restore preserves a newer level and discards the old one"

echo 2 >"$LED_LEVEL"
omarchy-brightness-keyboard off
echo 1 >"$LED_LEVEL"
omarchy-brightness-keyboard off
omarchy-brightness-keyboard restore
[[ $(<"$LED_LEVEL") == "1" ]] || fail "the second blank lost a firmware change"
pass "a second blank saves the relit level"

echo 2 >"$LED_LEVEL"
omarchy-brightness-keyboard off
omarchy-brightness-keyboard --no-osd down
[[ $(<"$LED_LEVEL") == "1" ]] || fail "the key stepped from the blanked level"
omarchy-brightness-keyboard off
omarchy-brightness-keyboard --no-osd down
omarchy-brightness-keyboard restore
[[ $(<"$LED_LEVEL") == "0" ]] || fail "wake undid a deliberate step to zero"
pass "a brightness key replaces the pending restore"
