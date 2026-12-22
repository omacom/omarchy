#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT
stubs="$test_tmp/bin"
mkdir -p "$stubs"
export PATH="$stubs:$ROOT/bin:$PATH" PHONE_TEST="$test_tmp"

stub() {
  printf '#!/bin/bash\n%s\n' "$2" >"$stubs/$1"
  chmod +x "$stubs/$1"
}

# scrcpy fails as told by $PHONE_TEST/scrcpy-<audio flag or default>, logging each attempt.
stub scrcpy 'if [[ $* == *--list-apps* ]]; then cat "$PHONE_TEST/apps"; exit; fi
audio=default
for arg; do [[ $arg == --audio-codec=* || $arg == --no-audio ]] && audio=${arg#--}; done
echo "$audio" >>"$PHONE_TEST/attempts"
if [[ -f $PHONE_TEST/scrcpy-$audio ]]; then cat "$PHONE_TEST/scrcpy-$audio"; exit 1; fi'
stub omarchy-notification-send 'echo "$*" >>"$PHONE_TEST/notified"'

# A window command still running in the background finishes before the files it writes are cleared.
reset() {
  for _ in {1..100}; do
    [[ ! -f $test_tmp/window-started || -f $test_tmp/window-finished ]] && break
    sleep 0.1
  done
  rm -f "$test_tmp"/attempts "$test_tmp"/notified "$test_tmp"/scrcpy-* "$test_tmp"/launched "$test_tmp"/qr "$test_tmp"/reconnects \
    "$test_tmp"/window-started "$test_tmp"/window-finished "$test_tmp"/waits
}

reset
echo "[server] ERROR: Could not create default audio encoder for opus" >"$test_tmp/scrcpy-default"
omarchy-launch-phone window --window-title=Phone || fail "a phone without Opus opens with AAC"
[[ $(paste -sd' ' "$test_tmp/attempts") == "default audio-codec=aac" ]] || fail "a phone without Opus is retried with AAC only"
[[ ! -f $test_tmp/notified ]] || fail "a phone without Opus opens without a notice"
pass "a phone without Opus opens with AAC"

reset
echo "[server] ERROR: Could not create default audio encoder for opus" >"$test_tmp/scrcpy-default"
echo "ERROR: Demuxer 'audio': stream configuration error on the device" >"$test_tmp/scrcpy-audio-codec=aac"
omarchy-launch-phone window --window-title=Phone || fail "a phone without usable audio opens without sound"
[[ $(paste -sd' ' "$test_tmp/attempts") == "default audio-codec=aac no-audio" ]] || fail "a phone without usable audio falls back to no sound"
pass "a phone without usable audio opens without sound"

reset
printf 'ERROR: Could not create VA-API device: Input/output error\nERROR: Could not find any ADB device\n' >"$test_tmp/scrcpy-default"
if omarchy-launch-phone window --window-title=Phone; then
  fail "a failure other than audio is reported as a failure"
fi
[[ $(paste -sd' ' "$test_tmp/attempts") == "default" ]] || fail "a failure other than audio is not retried"
[[ $(cat "$test_tmp/notified") == *"Could not find any ADB device" ]] || fail "a failure other than audio names the error that stopped scrcpy"
pass "a failure other than audio is reported once, with scrcpy's error"

reset
echo "WARN: Device disconnected" >"$test_tmp/scrcpy-default"
omarchy-launch-phone window --window-title=Phone || true
[[ ! -f $test_tmp/notified ]] || fail "an unplugged phone ends without a notice"
pass "an unplugged phone ends without a notice"

# One phone reached by cable and over Wi-Fi, next to an emulator.
# The pairing service is advertised under the name in the QR code, once it is shown.
stub adb 'case "$*" in
  devices) printf "List of devices attached\n%s\n" "$(cat "$PHONE_TEST/devices")" ;;
  "-s 192.168.1.5:5555 shell getprop ro.serialno" | "-s R5CT shell getprop ro.serialno") echo R5CT ;;
  "-s emulator-5554 shell getprop ro.serialno") echo EMULATOR36X ;;
  *"getprop ro.product.model") echo Pixel ;;
  *"shell pm path com.missing") ;;
  *"shell pm path "*) echo "package:/data/app/base.apk" ;;
  "mdns services")
    if [[ -f $PHONE_TEST/qr && ! -f $PHONE_TEST/reconnects ]]; then
      name=$(grep -oP "S:\K[^;]+" "$PHONE_TEST/qr")
      printf "%s\t_adb-tls-pairing._tcp\t192.168.1.5:37000\n" "$name"
    fi ;;
  "pair 192.168.1.5:37000 "*) echo "Failed: Wrong password or connection was dropped." ;;
esac'
stub qrencode 'echo "$*" >"$PHONE_TEST/qr"
if [[ -f $PHONE_TEST/reconnects ]]; then printf "%s\n" "$(cat "$PHONE_TEST/devices")" "192.168.1.5:5555	device" >"$PHONE_TEST/devices"; fi'
# Records the window it was asked for, then opens it the way systemd-run would, noting when it is done.
stub omarchy-launch-app 'touch "$PHONE_TEST/window-started"; echo "$ANDROID_SERIAL $*" >"$PHONE_TEST/launched"; shift
status=0; "$@" || status=$?; touch "$PHONE_TEST/window-finished"; exit $status'
stub omarchy-launch-floating-terminal-with-presentation 'echo "$*" >"$PHONE_TEST/launched"'

wait_launched() {
  for _ in {1..50}; do
    [[ -s $test_tmp/launched ]] && return 0
    sleep 0.1
  done
  return 1
}

reset
printf '192.168.1.5:5555\tdevice\nR5CT\tdevice\n' >"$test_tmp/devices"
omarchy-launch-phone </dev/null
wait_launched || fail "a phone reached two ways opens a window"
[[ $(cat "$test_tmp/launched") == "R5CT -- omarchy-launch-phone window --window-title=Pixel --stay-awake" ]] || fail "a phone reached two ways opens by its cable"
pass "a phone reached by cable and Wi-Fi opens once, by its cable"

reset
printf 'emulator-5554\tdevice\n192.168.1.5:5555\tdevice\n' >"$test_tmp/devices"
omarchy-launch-phone </dev/null
[[ $(cat "$test_tmp/launched") == "omarchy-launch-phone" ]] || fail "two different devices ask which to open"
pass "two different devices ask which to open"

# Two apps share a name, so each is listed with its package and opens its own.
if script -qec true /dev/null >/dev/null 2>&1; then
  reset
  printf 'R5CT\tdevice\n' >"$test_tmp/devices"
  cat >"$test_tmp/apps" <<'APPS'
[server] INFO: List of apps:
 * Settings                    com.android.settings
 * Calendar                    com.android.calendar
 - Settings                    com.oem.settings
 - Uber                        com.ubercab
APPS
  stub gum 'cat >"$PHONE_TEST/offered"; echo "Settings (com.oem.settings)"'
  stub hyprctl 'echo "[{\"title\": \"Settings (com.oem.settings) on Pixel\"}]"'
  status=0
  script -qec "omarchy-launch-phone app" /dev/null >/dev/null || status=$?
  [[ $status == 130 ]] || fail "a picked app closes the picker once its window is up"
  [[ $(paste -sd'|' "$test_tmp/offered") == "Calendar|Settings (com.android.settings)|Settings (com.oem.settings)|Uber" ]] || fail "apps sharing a name are offered with their packages"
  wait_launched || fail "a picked app opens a window"
  [[ $(cat "$test_tmp/launched") == "R5CT -- omarchy-launch-phone window --window-title=Settings (com.oem.settings) on Pixel --new-display --flex-display --no-vd-system-decorations --start-app=com.oem.settings" ]] || fail "a picked app opens its own package"
  pass "apps sharing a name are told apart, and the picked one opens"
else
  skip "apps sharing a name are told apart (no util-linux script for a pty)"
fi

# A picked app whose window cannot open says so at once rather than waiting it out.
if script -qec true /dev/null >/dev/null 2>&1; then
  reset
  echo "Uber" >"$test_tmp/pick"
  stub gum 'cat >/dev/null; cat "$PHONE_TEST/pick"'
  stub hyprctl 'echo "[]"'
  echo "[server] ERROR: Could not start app com.ubercab" >"$test_tmp/scrcpy-default"
  # Counts the picker's half-second waits for the window, of which waiting it out takes 30.
  stub sleep '[[ $* == 0.5 ]] && echo >>"$PHONE_TEST/waits"; exec /usr/bin/sleep "$@"'
  status=0
  output=$(script -qec "omarchy-launch-phone app" /dev/null | tr -d '\r') || status=$?
  rm "$stubs/sleep"
  [[ $status != 0 && $status != 130 ]] || fail "an app that cannot open is reported as a failure"
  [[ $output == *"Uber did not open."* ]] || fail "an app that cannot open says so in the picker"
  (($(wc -l <"$test_tmp/waits" 2>/dev/null || echo 0) < 5)) || fail "an app that cannot open is reported without waiting it out"
  [[ $(cat "$test_tmp/notified") == *"Could not start app com.ubercab" ]] || fail "an app that cannot open names the error"
  pass "an app that cannot open says so at once, with scrcpy's error"
fi

reset
printf 'R5CT\tno permissions (missing udev rules? user is in the plugdev group)\n' >"$test_tmp/devices"
status=0
output=$(timeout 10 omarchy-setup-phone usb 2>&1) || status=$?
[[ $status == 1 && $output == *"cannot reach it"* ]] || fail "a phone this user cannot reach is reported at once"
pass "a phone this user cannot reach is reported at once"

reset
printf '' >"$test_tmp/devices"
status=0
output=$(timeout 10 omarchy-setup-phone wifi 2>&1) || status=$?
[[ $status == 1 && $output == *"Pairing failed: Failed: Wrong password"* ]] || fail "a failed pairing is reported with adb's reason"
pass "a failed pairing is reported with adb's reason"

# Asked for Wi-Fi with a phone already on its cable, setup still shows the code,
# and finishes when the phone reconnects over Wi-Fi without pairing again.
reset
printf 'R5CT\tdevice\n' >"$test_tmp/devices"
touch "$test_tmp/reconnects"
status=0
output=$(timeout 10 omarchy-setup-phone wifi 2>&1) || status=$?
[[ -f $test_tmp/qr ]] || fail "asking for Wi-Fi shows the code even with a phone on its cable"
[[ $status == 0 && $output == *"Your phone is connected."* ]] || fail "a paired phone reconnecting over Wi-Fi finishes setup"
pass "a paired phone reconnecting over Wi-Fi finishes setup"

reset
printf 'R5CT\tdevice\n' >"$test_tmp/devices"
if omarchy-launch-phone app com.missing </dev/null; then
  fail "an app the phone does not have is refused"
fi
[[ ! -f $test_tmp/launched && $(cat "$test_tmp/notified") == *"com.missing"* ]] || fail "an app the phone does not have is named, not opened"
pass "an app the phone does not have is named, not opened as an empty window"

# A command to run once connected takes over the terminal, so a picker after
# setup can use it, and its exit status is setup's.
reset
printf 'R5CT\tdevice\n' >"$test_tmp/devices"
status=0
output=$(timeout 10 omarchy-setup-phone usb -- bash -c 'echo picker here; exit 130' 2>&1) || status=$?
[[ $status == 130 && $output == *"picker here"* ]] || fail "the command after setup runs in the terminal, with its status"
pass "a phone already on its cable finishes USB setup, and the command after it takes the terminal"
