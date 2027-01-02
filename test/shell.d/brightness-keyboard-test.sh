#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

export LED_LEVEL="$test_tmp/level"
export XDG_RUNTIME_DIR="$test_tmp/runtime"
export LED_LOCK="$XDG_RUNTIME_DIR/omarchy-brightness-keyboard-test::kbd_backlight.lock"
mkdir -p "$test_tmp/bin" "$test_tmp/leds/test::kbd_backlight" "$XDG_RUNTIME_DIR"
cat >"$test_tmp/bin/brightnessctl" <<'SH'
#!/bin/bash
flock -n "$LED_LOCK" true && exit 1
case "$3" in
  get) cat "$LED_LEVEL" ;;
  max) echo 3 ;;
  set)
    [[ ${REJECT_SET:-} == "1" ]] && exit 1
    printf '%s\n' "$4" >"$LED_LEVEL"
    ;;
  *) exit 1 ;;
esac
SH
cat >"$test_tmp/bin/omarchy-osd" <<'SH'
#!/bin/bash
echo "$*" >"$LED_LEVEL.osd"
flock -n "$LED_LOCK" true
SH
chmod +x "$test_tmp/bin/"*
export PATH="$test_tmp/bin:$PATH"

keyboard="$test_tmp/omarchy-brightness-keyboard"
sed "s|/sys/class/leds|$test_tmp/leds|g" "$ROOT/bin/omarchy-brightness-keyboard" >"$keyboard"
run_keyboard() { bash "$keyboard" --no-osd "$@"; }

echo 2 >"$LED_LEVEL"
run_keyboard off
if REJECT_SET=1 bash "$keyboard" up; then
  fail "a rejected key step returns an error"
fi
[[ ! -e $LED_LEVEL.osd ]] || fail "a rejected key step skips the OSD"
run_keyboard restore
[[ $(<"$LED_LEVEL") == "2" ]] || fail "wake recovers the level after a rejected key step"
pass "a rejected key step skips the OSD and preserves the saved level"

echo 2 >"$LED_LEVEL"
run_keyboard off
[[ $(<"$LED_LEVEL") == "0" ]] || fail "off blanks the keyboard before the key step"
bash "$keyboard" up || fail "the key releases the lock before showing the OSD"
[[ -s $LED_LEVEL.osd ]] || fail "a successful key step shows the OSD"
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

# Firmware-handled keys: the monitor follows UPower, whose signals these are as
# gdbus printed them on a ThinkPad X1 Carbon 6th.
cat >"$test_tmp/bin/busctl" <<'SH'
#!/bin/bash
echo "b ${LID_CLOSED:-false}"
SH
cat >"$test_tmp/bin/gdbus" <<'SH'
#!/bin/bash
echo "$UPOWER_SIGNALS"
SH
# The monitor only sleeps once the signals run out, so stop it there.
cat >"$test_tmp/bin/sleep" <<'SH'
#!/bin/bash
kill "$PPID"
SH
cp "$keyboard" "$test_tmp/bin/omarchy-brightness-keyboard"
chmod +x "$test_tmp/bin"/*

started="The name org.freedesktop.UPower is owned by :1.42"
lid_closes="/org/freedesktop/UPower: org.freedesktop.DBus.Properties.PropertiesChanged ('org.freedesktop.UPower', {'LidIsClosed': <true>}, @as [])"
lid_opens=${lid_closes/true/false}
light() { echo "/org/freedesktop/UPower/KbdBacklight/tpacpiookbd_backlight: org.freedesktop.UPower.KbdBacklight.BrightnessChanged ($1,)"; }
monitor() {
  (UPOWER_SIGNALS=$(printf '%s\n' "$@") timeout 10 "$ROOT/bin/omarchy-brightness-keyboard-monitor") 2>/dev/null || true
}
expect_level() {
  [[ $(<"$LED_LEVEL") == "$1" ]] || fail "$2 (got $(<"$LED_LEVEL"))"
  pass "$2"
}

echo 2 >"$LED_LEVEL"
monitor "$started"
echo 0 >"$LED_LEVEL"
run_keyboard off
monitor "$lid_closes" "$(light 0)" "$lid_opens"
expect_level 2 "opening the lid returns the level from login, past a blank and the firmware's own 0"

echo 1 >"$LED_LEVEL"
monitor "$(light 1)"
echo 0 >"$LED_LEVEL"
monitor "$lid_closes" "$(light 0)" "$lid_opens"
expect_level 1 "opening the lid returns the level chosen with the firmware key"

echo 0 >"$LED_LEVEL"
run_keyboard restore
expect_level 0 "a wake leaves a light just turned off with the firmware key, before its report arrives"

echo 2 >"$LED_LEVEL"
monitor "$(light 2)"
run_keyboard off
monitor "$(light 0)"
run_keyboard restore
expect_level 2 "the firmware's own 0 is ignored when it arrives after a blank"

echo 1 >"$LED_LEVEL"
monitor "$(light 1)"
echo 2 >"$LED_LEVEL"
run_keyboard off
monitor "$lid_closes" "$lid_opens"
expect_level 2 "a level chosen just before a blank returns after a lid close, though its report never arrives"

echo 2 >"$LED_LEVEL"
monitor "$(light 2)"
echo 0 >"$LED_LEVEL"
monitor "$lid_closes" "$(light 0)"
run_keyboard off
run_keyboard restore
expect_level 0 "a wake while docked does not light the keyboard inside a closed lid"

echo 1 >"$LED_LEVEL"
monitor "$(light 1)"

echo 0 >"$LED_LEVEL"
monitor "$lid_closes" "$lid_opens" "$(light 0)"
echo 0 >"$LED_LEVEL"
monitor "$lid_closes" "$lid_opens"
expect_level 1 "the firmware's own 0 is ignored when it arrives after the lid opens"

echo 0 >"$LED_LEVEL"
monitor "$(light 0)" "$lid_closes" "$lid_opens"
expect_level 0 "a light turned off with the firmware key stays off"

run_keyboard up
echo 0 >"$LED_LEVEL"
monitor "$lid_closes" "$(light 0)" "$lid_opens"
expect_level 1 "a level set by key binding returns after a lid close"

echo 2 >"$LED_LEVEL"
monitor "$(light 2)"
run_keyboard down
run_keyboard down
monitor "$lid_closes" "$lid_opens"
expect_level 0 "a light turned off by key binding stays off after a lid close"

for step in "down 0" "up 1" "cycle 1"; do
  echo 2 >"$LED_LEVEL"
  monitor "$(light 2)"
  echo 0 >"$LED_LEVEL"
  monitor "$lid_closes" "$(light 0)"
  run_keyboard "${step% *}"
  expect_level "${step#* }" "${step% *} while docked steps from the dark keyboard, not the remembered level"
done

echo 2 >"$LED_LEVEL"
monitor "$(light 2)"
run_keyboard off
monitor "$(light 2)"
run_keyboard restore
expect_level 2 "a report handled after a blank does not record the blank as the choice"

echo 1 >"$LED_LEVEL"
monitor "$started"
echo 0 >"$LED_LEVEL"
monitor "$started" "$lid_closes" "$lid_opens"
expect_level 1 "a level chosen while UPower restarted returns, past a restart while blanked"

echo 2 >"$LED_LEVEL"
monitor "$(light 2)"
echo 0 >"$LED_LEVEL"
monitor "$started"
expect_level 2 "logging back in returns the level a lid close at the greeter turned off"

echo 1 >"$LED_LEVEL"
monitor "$lid_closes" "$lid_opens"
echo 0 >"$LED_LEVEL"
monitor "$lid_closes" "$lid_opens"
expect_level 1 "opening the lid keeps, and remembers, a level that is already lit"

rm "$XDG_RUNTIME_DIR"/*.chosen
echo 0 >"$LED_LEVEL"
LID_CLOSED=true monitor "$started" "$lid_opens"
run_keyboard up
echo 0 >"$LED_LEVEL"
monitor "$lid_closes" "$lid_opens"
expect_level 1 "a level set after a login with the lid closed returns after a lid close"
