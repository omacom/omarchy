#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

mock_bin="$test_tmp/bin"
leds="$test_tmp/leds"
level_file="$test_tmp/level"
mkdir -p "$mock_bin" "$leds/asus::kbd_backlight"

cat >"$mock_bin/brightnessctl" <<SH
#!/bin/bash
[[ \$1 == "-d" && \$2 == "asus::kbd_backlight" ]] || exit 1
case "\$3" in
get) cat "$level_file" ;;
max) echo 3 ;;
set) echo "\$4" >"$level_file" ;;
*) exit 1 ;;
esac
SH
chmod +x "$mock_bin/brightnessctl"

keyboard="$test_tmp/omarchy-brightness-keyboard"
echo first >"$test_tmp/boot-id"
sed -e "s|/sys/class/leds|$leds|g" -e "s|/proc/sys/kernel/random/boot_id|$test_tmp/boot-id|g" \
  "$ROOT/bin/omarchy-brightness-keyboard" >"$keyboard"
chmod +x "$keyboard"

run_keyboard() {
  local state_home=$1
  shift
  env -u XDG_RUNTIME_DIR XDG_STATE_HOME="$state_home" PATH="$mock_bin:$PATH" "$keyboard" --no-osd "$@"
}

fallback_state="$test_tmp/fallback-state"
echo 3 >"$level_file"
run_keyboard "$fallback_state" off
saved="$fallback_state/omarchy/omarchy-brightness-keyboard-asus::kbd_backlight"
[[ -f $saved && ! -L $saved && $(<"$saved") == "3" ]] || fail "blank saves the keyboard level in private fallback state"
[[ $(<"$level_file") == "0" ]] || fail "blank turns the keyboard backlight off"
run_keyboard "$fallback_state" restore
[[ $(<"$level_file") == "3" ]] || fail "restore uses the fallback record"
pass "keyboard brightness saves and restores the level without a session runtime dir"

run_keyboard "$fallback_state" off
echo second >"$test_tmp/boot-id"
echo 1 >"$level_file"
run_keyboard "$fallback_state" off
run_keyboard "$fallback_state" off
run_keyboard "$fallback_state" restore
[[ $(<"$level_file") == "1" ]] || fail "a previous boot's blank must not override this boot's first level"
pass "repeated blanks restore the first level from the current boot"

echo 1 >"$level_file"
: >"$test_tmp/unavailable-state"
if ! run_keyboard "$test_tmp/unavailable-state" up; then
  fail "keyboard brightness can be raised without saved-state storage"
fi
[[ $(<"$level_file") == "2" ]] || fail "raising brightness without saved-state storage changes the level"
pass "brightness keys work without saved-state storage"
