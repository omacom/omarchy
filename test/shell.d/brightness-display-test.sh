#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

mock_bin="$test_tmp/bin"
call_log="$test_tmp/calls"
runtime_dir="$test_tmp/runtime"
drm_dir="$test_tmp/drm"
mkdir -p "$mock_bin" "$runtime_dir"

# DP-3 has a connector backlight and DP-1 only a non-backlight child. eDP-1's i915-style backlight must
# not override omarchy-hw-display, and card1's disconnected DP-3 backlight must be ignored. DP-4 is
# connected on two cards, so card2's backlight can't be told apart from card1's plain monitor.
mkdir -p "$drm_dir/card2-DP-3/apple-DP-3-bl" "$drm_dir/card2-DP-1/power" "$drm_dir/card0-eDP-1/intel_backlight" \
  "$drm_dir/card1-DP-3/other-DP-3-bl" "$drm_dir/card2-DP-4/apple-DP-4-bl" "$drm_dir/card1-DP-4"
ln -s ../../../../class/backlight "$drm_dir/card2-DP-3/apple-DP-3-bl/subsystem"
ln -s ../../../../class/backlight "$drm_dir/card0-eDP-1/intel_backlight/subsystem"
ln -s ../../../../bus/platform "$drm_dir/card2-DP-1/power/subsystem"
ln -s ../../../../class/backlight "$drm_dir/card1-DP-3/other-DP-3-bl/subsystem"
ln -s ../../../../class/backlight "$drm_dir/card2-DP-4/apple-DP-4-bl/subsystem"
for connector in card2-DP-3 card2-DP-1 card0-eDP-1 card2-DP-4 card1-DP-4; do
  printf 'connected\n' >"$drm_dir/$connector/status"
done
printf 'disconnected\n' >"$drm_dir/card1-DP-3/status"

cat >"$mock_bin/omarchy-hyprland-monitor-focused-apple" <<'SH'
#!/bin/bash
[[ ${LOG_APPLE_CHECK:-0} == "1" ]] && printf 'omarchy-hyprland-monitor-focused-apple %s\n' "$*" >>"$CALL_LOG"
[[ ${APPLE_DISPLAY:-0} == "1" ]]
SH

cat >"$mock_bin/omarchy-brightness-display-apple" <<'SH'
#!/bin/bash
printf 'omarchy-brightness-display-apple %s\n' "$*" >>"$CALL_LOG"
SH

cat >"$mock_bin/omarchy-osd" <<'SH'
#!/bin/bash
printf 'omarchy-osd %s\n' "$*" >>"$CALL_LOG"
[[ ${OSD_FAIL:-0} == "1" ]] && exit 1
exit 0
SH

cat >"$mock_bin/omarchy-hyprland-monitor-focused" <<'SH'
#!/bin/bash
printf '%s\n' "${FOCUSED_MONITOR:-eDP-1}"
SH

cat >"$mock_bin/omarchy-hw-display" <<'SH'
#!/bin/bash
printf 'mock_backlight\n'
SH

cat >"$mock_bin/brightnessctl" <<'SH'
#!/bin/bash
printf 'brightnessctl %s\n' "$*" >>"$CALL_LOG"
if [[ $* == *" set "* ]]; then
  [[ -n ${BRIGHTNESSCTL_WRITE_FAIL:-} && $* == "-d $BRIGHTNESSCTL_WRITE_FAIL "* ]] && exit 1
  if [[ $* == *" -m"* ]]; then
    pct="${*: -1}"
    pct="${pct%\%}"
    [[ $pct =~ ^[0-9]+$ ]] || pct=40
    printf 'mock_backlight,backlight,%s,%s%%\n' "$pct" "$pct"
  fi
elif [[ $* == *" -m"* ]]; then
  [[ -n ${BRIGHTNESSCTL_READ_FAIL:-} && $* == "-d $BRIGHTNESSCTL_READ_FAIL "* ]] && exit 1
  printf 'mock_backlight,backlight,40,40%%\n'
fi
SH

cat >"$mock_bin/ddcutil" <<'SH'
#!/bin/bash
printf 'ddcutil %s\n' "$*" >>"$CALL_LOG"

if [[ $* == *" detect --brief"* ]]; then
  cat <<EOF
Display 1
   I2C bus:             /dev/i2c-${DDC_BUS:-7}
   DRM connector:       card1-${DDC_CONNECTOR:-DP-1}
EOF
elif [[ $* == *" getvcp 10 "* ]]; then
  [[ ${DDC_READ_FAIL:-0} == "1" ]] && exit 1
  printf 'VCP 10 C %s %s\n' "${DDC_CURRENT:-40}" "${DDC_MAXIMUM:-80}"
elif [[ $* == *" setvcp 10 "* && ${DDC_WRITE_FAIL:-0} == "1" ]]; then
  exit 1
fi
SH

chmod +x "$mock_bin"/*

# A copy of the command reads its platform file from a fixture root (none
# unless a case writes one, whatever the machine running the suite has
# installed) and its DRM connectors from a fixture directory.
platform_root="$test_tmp/platform"
mkdir -p "$platform_root" "$test_tmp/copy"
brightness_display="$test_tmp/copy/omarchy-brightness-display"
platform_root_copy "$ROOT/bin/omarchy-brightness-display" "$brightness_display" "$platform_root"
sed -i "s|/sys/class/drm|$drm_dir|g; s|/sys/bus/hid/devices|$test_tmp/hid|g" "$brightness_display"
grep -qF "$drm_dir/card" "$brightness_display" || fail "omarchy-brightness-display reads DRM connectors from the fixture"

run_brightness() {
  CALL_LOG="$call_log" XDG_RUNTIME_DIR="$runtime_dir" \
    PATH="$mock_bin:$ROOT/bin:$PATH" "$brightness_display" "$@"
}

brightness=$(run_brightness --monitor DP-1)
[[ $brightness == "50" ]] || fail "external brightness is converted to a percentage" "actual: $brightness"
pass "external brightness is converted to a percentage"

(( $(grep -c '^ddcutil --skip-ddc-checks detect --brief$' "$call_log") == 1 )) || fail "DDC bus is detected once"
run_brightness --monitor DP-1 >/dev/null
(( $(grep -c '^ddcutil --skip-ddc-checks detect --brief$' "$call_log") == 1 )) || fail "DDC bus mapping is cached"
pass "DDC bus mapping is cached"

run_brightness --no-osd --monitor DP-1 25%
grep -F 'ddcutil --bus 7 --skip-ddc-checks --noverify setvcp 10 20' "$call_log" >/dev/null || \
  fail "external percentage is converted to the monitor VCP range"
pass "external percentage is converted to the monitor VCP range"

get_count=$(grep -c ' getvcp 10 ' "$call_log")
run_brightness --no-osd --monitor DP-1 30%
(( $(grep -c ' getvcp 10 ' "$call_log") == get_count )) || \
  fail "absolute external brightness reuses the cached VCP range"
grep -F 'ddcutil --bus 7 --skip-ddc-checks --noverify setvcp 10 24' "$call_log" >/dev/null || \
  fail "absolute external brightness skips write verification"
pass "absolute external brightness reuses the cached VCP range"

brightness=$(run_brightness --monitor eDP-1)
[[ $brightness == "40" ]] || fail "internal monitor uses the kernel backlight" "actual: $brightness"
grep -F 'brightnessctl -d mock_backlight -m' "$call_log" >/dev/null || \
  fail "internal monitor queries brightnessctl"
pass "internal monitor uses the kernel backlight"

brightness=$(FOCUSED_MONITOR=DP-1 run_brightness)
[[ $brightness == "50" ]] || fail "brightness follows the focused external monitor" "actual: $brightness"
pass "brightness follows the focused external monitor"

detect_count=$(grep -c ' detect --brief' "$call_log")
if DDC_CONNECTOR=DP-1 run_brightness --monitor DP-2 >/dev/null 2>&1; then
  fail "unsupported external monitor has no brightness backend"
fi
if DDC_CONNECTOR=DP-1 run_brightness --monitor DP-2 >/dev/null 2>&1; then
  fail "cached unsupported external monitor has no brightness backend"
fi
(( $(grep -c ' detect --brief' "$call_log") == detect_count + 1 )) || \
  fail "unsupported external monitor detection is temporarily cached"
pass "unsupported external monitor has no brightness backend"

rm -f "$runtime_dir/omarchy-brightness-display-ddc/DP-1.bus"
detect_count=$(grep -c ' detect --brief' "$call_log")
get_count=$(grep -c ' getvcp 10 ' "$call_log")
if DDC_READ_FAIL=1 run_brightness --monitor DP-1 >/dev/null 2>&1; then
  fail "unreadable DDC brightness is reported"
fi
if DDC_READ_FAIL=1 run_brightness --monitor DP-1 >/dev/null 2>&1; then
  fail "cached unreadable DDC brightness is reported"
fi
(( $(grep -c ' detect --brief' "$call_log") == detect_count + 1 )) || \
  fail "unreadable DDC brightness is temporarily cached"
(( $(grep -c ' getvcp 10 ' "$call_log") == get_count + 1 )) || \
  fail "cached unreadable DDC brightness is not read again"
pass "unreadable DDC brightness is temporarily cached"

printf 'unavailable 0\n' >"$runtime_dir/omarchy-brightness-display-ddc/DP-1.bus"
brightness=$(run_brightness --monitor DP-1)
[[ $brightness == "50" ]] || fail "expired unreadable DDC brightness is retried" "actual: $brightness"
pass "expired unreadable DDC brightness is retried"

printf 'unavailable %s\n' "$(( $(date +%s) + 3600 ))" >"$runtime_dir/omarchy-brightness-display-ddc/DP-1.bus"
[[ $(run_brightness --monitor DP-1) == "50" ]] || fail "DDC retries after the clock moves backwards"
pass "DDC retries after the clock moves backwards"

detect_count=$(grep -c ' detect --brief' "$call_log")
if DDC_READ_FAIL=1 run_brightness --monitor DP-1 >/dev/null 2>&1; then
  fail "transient DDC read failure is reported"
fi
brightness=$(run_brightness --monitor DP-1)
[[ $brightness == "50" ]] || fail "transient DDC read failure on a known bus is retried on the next invocation" "actual: $brightness"
(( $(grep -c ' detect --brief' "$call_log") == detect_count + 1 )) || \
  fail "transient DDC read failure on a known bus detects the bus again"
pass "transient DDC read failure on a known bus is retried on the next invocation"

printf '7\n' >"$runtime_dir/omarchy-brightness-display-ddc/DP-1.bus"
if DDC_READ_FAIL=1 run_brightness --monitor DP-1 >/dev/null 2>&1; then
  fail "unread DDC bus failure is reported"
fi
read -r cached_entry _ <"$runtime_dir/omarchy-brightness-display-ddc/DP-1.bus"
[[ $cached_entry == "unavailable" ]] || fail "a bus never read successfully is temporarily cached" "actual: $cached_entry"
pass "a bus never read successfully is temporarily cached"
rm -f "$runtime_dir/omarchy-brightness-display-ddc/DP-1.bus"

printf '7 80 0\n' >"$runtime_dir/omarchy-brightness-display-ddc/DP-1.bus"
get_count=$(grep -c ' getvcp 10 ' "$call_log")
DDC_MAXIMUM=100 run_brightness --no-osd --monitor DP-1 50%
(( $(grep -c ' getvcp 10 ' "$call_log") == get_count + 1 )) || \
  fail "expired external brightness range is refreshed"
grep -F 'ddcutil --bus 7 --skip-ddc-checks --noverify setvcp 10 50' "$call_log" >/dev/null || \
  fail "expired external brightness range uses the refreshed maximum"
pass "expired external brightness range is refreshed"

rm -f "$runtime_dir/omarchy-brightness-display-ddc/DP-1.bus"
DDC_CURRENT=4 DDC_MAXIMUM=100 run_brightness --no-osd --monitor DP-1 +5%
grep -F 'ddcutil --bus 7 --skip-ddc-checks --noverify setvcp 10 5' "$call_log" >/dev/null || \
  fail "external low brightness writes the one-percent target"
pass "external low brightness uses a one-percent step"

: >"$call_log"
brightness=$(APPLE_DISPLAY=1 run_brightness --monitor DP-3)
[[ $brightness == "40" ]] || fail "connector backlight reports brightness" "actual: $brightness"
grep -F 'brightnessctl -d apple-DP-3-bl -m' "$call_log" >/dev/null || \
  fail "connector backlight is queried through brightnessctl"
pass "connector backlight reports brightness"

: >"$call_log"
APPLE_DISPLAY=1 LOG_APPLE_CHECK=1 run_brightness --monitor DP-3 +5%
grep -Fx 'brightnessctl -d apple-DP-3-bl -m set 45%' "$call_log" >/dev/null || \
  fail "connector backlight steps through brightnessctl" "$(cat "$call_log")"
(( $(grep -c '^brightnessctl ' "$call_log") == 2 )) || \
  fail "connector backlight reads once and parses the updated percentage from set" "$(cat "$call_log")"
grep -Fx 'omarchy-osd -i brightness -p 45' "$call_log" >/dev/null || \
  fail "connector backlight shows the updated level in the OSD" "$(cat "$call_log")"
if grep -E 'omarchy-brightness-display-apple|omarchy-hyprland-monitor-focused-apple|ddcutil' "$call_log"; then
  fail "connector backlight skips the Apple and DDC backends"
fi
pass "connector backlight wins over the Apple and DDC backends"

: >"$call_log"
FOCUSED_MONITOR=DP-3 run_brightness --no-osd 1%-
grep -Fx 'brightnessctl -d apple-DP-3-bl -m set 1%-' "$call_log" >/dev/null || \
  fail "focused monitor's connector backlight takes precise steps" "$(cat "$call_log")"
pass "focused monitor's connector backlight takes precise steps"

: >"$call_log"
APPLE_DISPLAY=1 run_brightness --no-osd --monitor DP-1 +5%
grep -Fx 'omarchy-brightness-display-apple --no-osd +5%' "$call_log" >/dev/null || \
  fail "Apple display without a connector backlight keeps asdcontrol" "$(cat "$call_log")"
pass "Apple display without a connector backlight keeps asdcontrol"

: >"$call_log"
if APPLE_DISPLAY=1 OSD_FAIL=1 run_brightness --monitor DP-3 +5% >/dev/null 2>&1; then
  fail "OSD failure after a connector backlight write is reported"
fi
grep -Fx 'brightnessctl -d apple-DP-3-bl -m set 45%' "$call_log" >/dev/null || \
  fail "OSD failure still wrote the connector backlight" "$(cat "$call_log")"
if grep -E 'omarchy-brightness-display-apple|ddcutil' "$call_log"; then
  fail "OSD failure after a connector backlight write never retries another backend" "$(cat "$call_log")"
fi
pass "OSD failure after a connector backlight write does not retry another backend"

: >"$call_log"
APPLE_DISPLAY=1 BRIGHTNESSCTL_WRITE_FAIL=apple-DP-3-bl run_brightness --monitor DP-3 +5%
grep -Fx 'omarchy-brightness-display-apple +5%' "$call_log" >/dev/null || \
  fail "unwritable connector backlight falls back to asdcontrol" "$(cat "$call_log")"
if grep -F 'omarchy-osd' "$call_log"; then
  fail "unwritable connector backlight shows no OSD of its own"
fi
pass "unwritable connector backlight falls back to asdcontrol"

: >"$call_log"
rm -f "$runtime_dir/omarchy-brightness-display-ddc/DP-3.bus"
DDC_CONNECTOR=DP-3 DDC_CURRENT=40 DDC_MAXIMUM=100 BRIGHTNESSCTL_WRITE_FAIL=apple-DP-3-bl \
  run_brightness --no-osd --monitor DP-3 30%
grep -F 'ddcutil --bus 7 --skip-ddc-checks --noverify setvcp 10 30' "$call_log" >/dev/null || \
  fail "unwritable connector backlight falls back to DDC with the requested step" "$(cat "$call_log")"
pass "unwritable connector backlight falls back to DDC with the requested step"

: >"$call_log"
APPLE_DISPLAY=1 BRIGHTNESSCTL_READ_FAIL=apple-DP-3-bl run_brightness --monitor DP-3 >/dev/null
grep -Fx 'omarchy-brightness-display-apple ' "$call_log" >/dev/null || \
  fail "unreadable connector backlight falls back to asdcontrol for its level" "$(cat "$call_log")"
pass "unreadable connector backlight falls back to asdcontrol for its level"

stderr=$(APPLE_DISPLAY=1 run_brightness --no-osd --monitor HEADLESS-1 +5% 2>&1 >/dev/null)
[[ -z $stderr ]] || fail "monitor without a DRM connector looks up its backlight quietly" "$stderr"
pass "monitor without a DRM connector looks up its backlight quietly"

: >"$call_log"
APPLE_DISPLAY=1 run_brightness --no-osd --monitor DP-4 +5%
if grep -F 'apple-DP-4-bl' "$call_log"; then
  fail "connector name shared by two connected cards uses neither backlight"
fi
grep -Fx 'omarchy-brightness-display-apple --no-osd +5%' "$call_log" >/dev/null || \
  fail "connector name shared by two connected cards keeps the other backends" "$(cat "$call_log")"
pass "connector name shared by two connected cards uses neither backlight"

# If another card's matching status file exists but cannot be read, treat the
# connector as ambiguous rather than guessing the readable card is unique.
mkdir -p "$drm_dir/card2-DP-5/apple-DP-5-bl" "$drm_dir/card1-DP-5"
ln -s ../../../../class/backlight "$drm_dir/card2-DP-5/apple-DP-5-bl/subsystem"
printf 'connected\n' >"$drm_dir/card2-DP-5/status"
printf 'connected\n' >"$drm_dir/card1-DP-5/status"
chmod 000 "$drm_dir/card1-DP-5/status"
if [[ ! -r "$drm_dir/card1-DP-5/status" ]]; then
  : >"$call_log"
  APPLE_DISPLAY=1 run_brightness --no-osd --monitor DP-5 +5%
  if grep -F 'apple-DP-5-bl' "$call_log"; then
    chmod 644 "$drm_dir/card1-DP-5/status"
    fail "unreadable sibling connector status disables the connector backlight"
  fi
  grep -Fx 'omarchy-brightness-display-apple --no-osd +5%' "$call_log" >/dev/null || {
    chmod 644 "$drm_dir/card1-DP-5/status"
    fail "unreadable sibling connector status falls back to the other backends" "$(cat "$call_log")"
  }
  chmod 644 "$drm_dir/card1-DP-5/status"
  pass "unreadable sibling connector status falls back safely"
else
  chmod 644 "$drm_dir/card1-DP-5/status"
fi

cat >"$mock_bin/hyprctl" <<'SH'
#!/bin/bash
printf '%s\n' '[
  {"name":"DP-1","focused":true,"make":"HPN","model":"OMEN X 25f"},
  {"name":"DP-2","focused":false,"make":"Apple Computer Inc","model":"StudioDisplay"}
]'
SH
chmod +x "$mock_bin/hyprctl"

PATH="$mock_bin:$PATH" "$ROOT/bin/omarchy-hyprland-monitor-focused-apple" DP-2 || \
  fail "named Apple display is detected independently of focus"
if PATH="$mock_bin:$PATH" "$ROOT/bin/omarchy-hyprland-monitor-focused-apple"; then
  fail "focused non-Apple display is not detected as Apple"
fi
pass "named Apple display is detected independently of focus"

# A platform whose display driver has no DDC channel says so: an external
# monitor whose connector has no ddc node is not probed and never dims the
# built-in panel in its place.
mkdir -p "$drm_dir/card2-USB-1" "$drm_dir/card2-eDP-1"
# The last line needs no newline.
printf '%s\n%s' '# no DDC channel on the display driver' 'ddc-require-connector-ddc' >"$platform_root/displays.conf"
: >"$call_log"
if run_brightness --monitor USB-1 >/dev/null 2>&1; then
  fail "an external monitor without a ddc node has no brightness backend"
fi
if run_brightness --no-osd --monitor USB-1 +5% >/dev/null 2>&1; then
  fail "setting an external monitor without a ddc node fails"
fi
printf 'ddc-require-connector-ddc\r\n' >"$platform_root/displays.conf"
if run_brightness --monitor USB-1 >/dev/null 2>&1; then
  fail "a displays.conf saved with CRLF line ends reads the same"
fi
printf '%s\n%s' '# no DDC channel on the display driver' 'ddc-require-connector-ddc' >"$platform_root/displays.conf"
[[ ! -s $call_log ]] || fail "an external monitor without a ddc node probes nothing" "$(<"$call_log")"
brightness=$(run_brightness --monitor eDP-1)
(( brightness == 40 )) || fail "the built-in panel still uses the kernel backlight" "actual: $brightness"
pass "a platform without DDC channels skips DDC for a connector without one"

# Even on a platform without DDC channels, a connector backlight still works,
# and a failing one fails instead of dimming the built-in panel.
: >"$call_log"
brightness=$(run_brightness --monitor DP-3)
(( brightness == 40 )) || fail "connector backlight works without a ddc node" "actual: $brightness"
run_brightness --no-osd --monitor DP-3 +5%
grep -Fx 'brightnessctl -d apple-DP-3-bl -m set 45%' "$call_log" >/dev/null || \
  fail "connector backlight steps without a ddc node" "$(cat "$call_log")"
: >"$call_log"
if BRIGHTNESSCTL_WRITE_FAIL=apple-DP-3-bl run_brightness --no-osd --monitor DP-3 +5% >/dev/null 2>&1; then
  fail "unwritable connector backlight without DDC fails instead of dimming the panel"
fi
if grep -E 'mock_backlight|ddcutil' "$call_log"; then
  fail "unwritable connector backlight without DDC never probes DDC or dims the built-in panel" "$(cat "$call_log")"
fi
pass "connector backlight works without DDC and never falls back to the built-in panel"

rm -f "$runtime_dir/omarchy-brightness-display-ddc/"*
: >"$drm_dir/card2-USB-1/ddc"
brightness=$(DDC_CONNECTOR=USB-1 run_brightness --monitor USB-1)
(( brightness == 50 )) || fail "an external monitor with a ddc node uses DDC" "actual: $brightness"
pass "a platform without DDC channels still uses DDC where a connector has one"

# An LG's USB bridge can work through a dock that forwards the EDID but no DDC/CI.
mkdir -p "$test_tmp/hid/0003:043E:9A39.0001/hidraw/hidraw8"
cat >"$mock_bin/omarchy-brightness-display-lg-usb" <<'SH'
#!/bin/bash
printf 'lg-usb %s\n' "$*" >>"$CALL_LOG"
echo 55
SH
chmod +x "$mock_bin/omarchy-brightness-display-lg-usb"
: >"$call_log"
[[ $(run_brightness --monitor USB-1) == "50" ]] || fail "working DDC wins over LG USB"
if DDC_WRITE_FAIL=1 run_brightness --monitor USB-1 60%; then
  fail "a failed DDC write is reported"
fi
if grep '^lg-usb' "$call_log"; then
  fail "an attempted DDC write never steps a second time over USB"
fi
DDC_CONNECTOR=USB-1 DDC_READ_FAIL=1 FOCUSED_MONITOR=USB-1 run_brightness +5% || fail "LG USB can step after a failed DDC read"
grep -Fx 'lg-usb USB-1 +5%' "$call_log" >/dev/null || fail "failed DDC reads allow LG USB"
grep -Fx 'omarchy-osd -i brightness -p 55' "$call_log" >/dev/null || fail "LG USB shows the confirmed brightness"
[[ $(run_brightness --monitor USB-2) == "55" ]] || fail "LG USB needs no DDC node"
pass "LG USB controls work without DDC and never retry a failed DDC write"

# Without the directive, every external monitor is probed, ddc node or not.
rm -f "$runtime_dir/omarchy-brightness-display-ddc/"* "$drm_dir/card2-USB-1/ddc"
for conf in "" "ddc-require-connector-ddc extra" "ddc-future"; do
  printf '%s\n' "$conf" >"$platform_root/displays.conf"
  rm -f "$runtime_dir/omarchy-brightness-display-ddc/"*
  brightness=$(DDC_CONNECTOR=USB-1 run_brightness --monitor USB-1)
  (( brightness == 50 )) || fail "an external monitor is probed without the directive" "conf: $conf, actual: $brightness"
done
rm -f "$platform_root/displays.conf"
pass "every external monitor is probed without the directive"

python3 - "$ROOT/bin/omarchy-brightness-display-lg-usb" "$test_tmp/usb-fixture" <<'PY'
import fcntl, os, runpy, socket, sys
from pathlib import Path
from unittest.mock import patch

lg = runpy.run_path(sys.argv[1])
hid = Path(sys.argv[2])
left = dict(name="DP-1", make="LG Electronics", model="LG HDR 4K", serial="ABC")
right = dict(left, name="DP-2", serial="XYZ")
find = lg["find_controller"]
for index, serial in enumerate(("ABC", "XYZ"), 1):
    usb = hid / serial
    device = usb / "interface" / "hid"
    (device / "hidraw" / f"hidraw{index}").mkdir(parents=True)
    (usb / "serial").write_text(serial)
    (usb / "bcdDevice").write_text("0203")
    (device / "report_descriptor").write_bytes(bytes.fromhex(
        "06 00 ff 09 01 a1 01 15 00 26 ff 00 75 08 95 40 09 01 81 02 95 40 09 01 91 02 95 08 09 01 b1 02 c0"))
    (hid / f"0003:043E:9A39.000{index}").symlink_to(device)
    if index == 1:
        assert find("DP-2", [right], hid).name == "hidraw1"  # Single LG with a different USB serial
        assert find("DP-2", [left, right], hid) is None
        assert find("DP-1", [dict(left, model="LG UltraFine")], hid) is None
assert find("DP-2", [left, right], hid).name == "hidraw2"
assert find("DP-1", [left, dict(right, serial="ABC")], hid) is None
assert find("DP-3", [left, right], hid) is None
(hid / "XYZ/bcdDevice").write_text("0101")
assert find("DP-2", [left, right], hid) is None
(hid / "ABC/interface/hid/report_descriptor").write_bytes(b"\x06\x00\xff")
assert find("DP-1", [left, right], hid) is None

# The panel can be reading while a brightness key is pressed. Wait for a
# short transaction, but give up if another client will not release the lock.
with (hid / "busy").open("wb") as owner:
    fcntl.flock(owner, fcntl.LOCK_EX)
    with patch("time.sleep", side_effect=lambda _: fcntl.flock(owner, fcntl.LOCK_UN)):
        os.close(lg["open_controller"](owner.name))
    fcntl.flock(owner, fcntl.LOCK_EX)
    with patch("time.monotonic", side_effect=[0, 2]):
        try:
            lg["open_controller"](owner.name)
        except BlockingIOError:
            pass
        else:
            raise AssertionError("a busy controller must time out")

# Feed synthetic hidraw reports through a packet socket. The first write is
# acknowledged but dropped. A retry must set the same absolute target.
ack, version = "", "32 2e 30 33"
half = "6e 88 02 00 10 00 00 50 00 28 dc"
raised = "6e 88 02 00 10 00 00 50 00 2c d8"
def run(replies, step, expected):
    client, panel = socket.socketpair(type=socket.SOCK_SEQPACKET)
    with client, panel, patch("time.sleep"):
        for seq, payload in enumerate(replies, 1):
            data = bytes.fromhex(payload)
            os.write(panel.fileno(), bytes([4 + len(data), seq, 0x55, 0]) + data)
        try:
            level = lg["adjust"](client.fileno(), step)
        except OSError:
            level = None
        assert level == expected, level
        client.close()
        packets = list(iter(lambda: os.read(panel.fileno(), 65), b""))
        assert all(len(p) == 65 and p[0] == 0 for p in packets)
        assert packets[0][1:13] == bytes.fromhex("0c 01 55 01 80 1a 06 00 01 00 00 00")
        assert packets[-1][4] == 2
        return [p[4:1 + p[1]] for p in packets]

packets = run([version, ack, half, ack, ack, half, ack, ack, raised, ack], "+5%", 55)
assert packets[1] == bytes.fromhex("03 05 00 03 37 51 82 01 10 ac")
assert packets[3] == packets[6] == bytes.fromhex("03 07 00 03 37 51 84 03 10 00 2c 84")
assert len(run([version, ack, half, ack], "", 50)) == 4
assert len(run([version, ack, half] + [ack, ack, half] * 3 + [ack], "30%", None)) == 13
assert len(run([version, ack, half[:-2] + "00", ack], "25%", None)) == 4
assert len(run(["31 2e 30 30", ack], "25%", None)) == 2
PY
pass "LG USB pairs by serial, checks controller and VCP replies and verifies absolute writes"
