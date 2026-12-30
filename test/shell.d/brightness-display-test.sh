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
sed -i "s|/sys/class/drm|$drm_dir|g" "$brightness_display"
grep -qF "$drm_dir/card" "$brightness_display" || fail "omarchy-brightness-display reads DRM connectors from the fixture"

# The DDC command reads its I2C devices from a fixture directory too, so the
# suite never depends on whatever /dev/i2c-* the machine running it exposes.
i2c_dev_dir="$test_tmp/i2c"
mkdir -p "$i2c_dev_dir"
ddc_display="$mock_bin/omarchy-brightness-display-ddc"
sed "s|^i2c_dev_dir=.*|i2c_dev_dir=\"$i2c_dev_dir\"|" "$ROOT/bin/omarchy-brightness-display-ddc" >"$ddc_display"
chmod +x "$ddc_display"
grep -qF "$i2c_dev_dir" "$ddc_display" || fail "omarchy-brightness-display-ddc reads I2C devices from the fixture"
# The detection cases need a bus the suite can open, like an accessible
# /dev/i2c-* would be on a desktop with a PCI display controller.
: >"$i2c_dev_dir/i2c-7"

run_brightness() {
  CALL_LOG="$call_log" XDG_RUNTIME_DIR="$runtime_dir" \
    PATH="$mock_bin:$ROOT/bin:$PATH" "$brightness_display" "$@"
}

run_ddc() {
  CALL_LOG="$call_log" XDG_RUNTIME_DIR="$runtime_dir" \
    PATH="$mock_bin:$ROOT/bin:$PATH" "$ddc_display" "$@"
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

detect_count=$(grep -c ' detect --brief' "$call_log" || true)
if DDC_CONNECTOR=DP-1 run_brightness --monitor DP-2 >/dev/null 2>&1; then
  fail "unsupported external monitor has no brightness backend"
fi
if DDC_CONNECTOR=DP-1 run_brightness --monitor DP-2 >/dev/null 2>&1; then
  fail "cached unsupported external monitor has no brightness backend"
fi
(( $(grep -c ' detect --brief' "$call_log" || true) == detect_count + 1 )) || \
  fail "unsupported external monitor detection is temporarily cached"
pass "unsupported external monitor has no brightness backend"

rm -f "$runtime_dir/omarchy-brightness-display-ddc/DP-1.bus"
detect_count=$(grep -c ' detect --brief' "$call_log" || true)
get_count=$(grep -c ' getvcp 10 ' "$call_log")
if DDC_READ_FAIL=1 run_brightness --monitor DP-1 >/dev/null 2>&1; then
  fail "unreadable DDC brightness is reported"
fi
if DDC_READ_FAIL=1 run_brightness --monitor DP-1 >/dev/null 2>&1; then
  fail "cached unreadable DDC brightness is reported"
fi
(( $(grep -c ' detect --brief' "$call_log" || true) == detect_count + 1 )) || \
  fail "unreadable DDC brightness is temporarily cached"
(( $(grep -c ' getvcp 10 ' "$call_log") == get_count + 1 )) || \
  fail "cached unreadable DDC brightness is not read again"
pass "unreadable DDC brightness is temporarily cached"

printf 'unavailable 0\n' >"$runtime_dir/omarchy-brightness-display-ddc/DP-1.bus"
brightness=$(run_brightness --monitor DP-1)
[[ $brightness == "50" ]] || fail "expired unreadable DDC brightness is retried" "actual: $brightness"
pass "expired unreadable DDC brightness is retried"

<<<<<<< HEAD
printf 'unavailable %s\n' "$(( $(date +%s) + 3600 ))" >"$runtime_dir/omarchy-brightness-display-ddc/DP-1.bus"
[[ $(run_brightness --monitor DP-1) == "50" ]] || fail "DDC retries after the clock moves backwards"
pass "DDC retries after the clock moves backwards"

detect_count=$(grep -c ' detect --brief' "$call_log")
=======
detect_count=$(grep -c ' detect --brief' "$call_log" || true)
>>>>>>> d819b1db52 (Guard DDC brightness probes against unreadable I2C buses)
if DDC_READ_FAIL=1 run_brightness --monitor DP-1 >/dev/null 2>&1; then
  fail "transient DDC read failure is reported"
fi
brightness=$(run_brightness --monitor DP-1)
[[ $brightness == "50" ]] || fail "transient DDC read failure on a known bus is retried on the next invocation" "actual: $brightness"
(( $(grep -c ' detect --brief' "$call_log" || true) == detect_count + 1 )) || \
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
# With no I2C device node at all, as on platform-bus SoCs whose buses stay
# root-only, detection is short-circuited before ddcutil can stall and trace
# EACCES retries into the journal.
rm -f "$runtime_dir/omarchy-brightness-display-ddc/DP-1.bus" "$i2c_dev_dir/i2c-7"
detect_count=$(grep -c ' detect --brief' "$call_log" || true)
if run_ddc DP-1 >/dev/null 2>&1; then
  fail "DDC brightness is refused without any I2C device"
fi
(( $(grep -c ' detect --brief' "$call_log" || true) == detect_count )) || \
  fail "missing I2C devices never reach ddcutil"
read -r cached_entry _ <"$runtime_dir/omarchy-brightness-display-ddc/DP-1.bus"
[[ $cached_entry == "unavailable" ]] || fail "a machine without I2C devices caches DDC as unavailable" "actual: $cached_entry"
pass "missing I2C devices never reach ddcutil"

# A bus cached while access existed must not let reads or writes reach ddcutil
# after the device becomes unreadable. Once access returns, discard the
# no-access marker and restore brightness control on the very next call.
printf '7 80 %s\n' "$(date +%s)" >"$runtime_dir/omarchy-brightness-display-ddc/DP-1.bus"
calls_before=$(wc -l <"$call_log")
if run_ddc DP-1 >/dev/null 2>&1; then
  fail "cached DDC read is refused without I2C access"
fi
(( $(wc -l <"$call_log") == calls_before )) || fail "cached DDC read never reaches ddcutil" "$(( $(wc -l <"$call_log") - calls_before )) calls were made"
# Restore a fresh cached range so the write takes the fast path directly to
# setvcp rather than the cache-miss path after the failed read above.
printf '7 80 %s\n' "$(date +%s)" >"$runtime_dir/omarchy-brightness-display-ddc/DP-1.bus"
if run_ddc DP-1 25% >/dev/null 2>&1; then
  fail "cached DDC write is refused without I2C access"
fi
(( $(wc -l <"$call_log") == calls_before )) || fail "cached DDC write never reaches ddcutil" "$(( $(wc -l <"$call_log") - calls_before )) calls were made"
read -r cached_entry _ cached_reason <"$runtime_dir/omarchy-brightness-display-ddc/DP-1.bus"
[[ $cached_entry == "unavailable" && $cached_reason == "no-access" ]] || \
  fail "cached DDC bus is replaced by a no-access marker"
pass "cached DDC reads and writes are refused without I2C access"

# Access must recover immediately; a cached no-access result cannot delay the
# next bus detection for the normal unavailable-cache interval.
: >"$i2c_dev_dir/i2c-7"
detect_count=$(grep -c ' detect --brief' "$call_log" || true)
brightness=$(DDC_CONNECTOR=DP-1 run_ddc DP-1)
[[ $brightness == "50" ]] || fail "DDC brightness recovers when I2C access returns" "actual: $brightness"
(( $(grep -c ' detect --brief' "$call_log" || true) == detect_count + 1 )) || \
  fail "I2C recovery immediately re-detects the bus"
pass "DDC brightness recovers immediately when I2C access returns"

# A device node that exists but is not writable by the desktop user (EACCES,
# the upstream udev gap) is refused the same way. Root can still write to a
# 0444 node, so this case only applies to non-root users.
if (( EUID != 0 )); then
  rm -f "$i2c_dev_dir/i2c-7"
  : >"$i2c_dev_dir/i2c-9"
  chmod 444 "$i2c_dev_dir/i2c-9"
  detect_count=$(grep -c ' detect --brief' "$call_log" || true)
  if run_ddc DP-3 >/dev/null 2>&1; then
    fail "DDC brightness is refused an unwritable I2C device"
  fi
  (( $(grep -c ' detect --brief' "$call_log" || true) == detect_count )) || \
    { tail -n 3 "$call_log" >&2; ls -la "$i2c_dev_dir" >&2; fail "unwritable I2C devices never reach ddcutil"; }
  pass "unwritable I2C devices never reach ddcutil"
else
  skip "an unwritable I2C node cannot be tested as root"
fi

rm -f "$i2c_dev_dir/i2c-9"
: >"$i2c_dev_dir/i2c-7"
brightness=$(DDC_CONNECTOR=DP-4 run_ddc DP-4)
[[ $brightness == "50" ]] || fail "an accessible I2C device restores DDC brightness" "actual: $brightness"
pass "an accessible I2C device restores DDC brightness"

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
