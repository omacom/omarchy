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

run_brightness() {
  CALL_LOG="$call_log" XDG_RUNTIME_DIR="$runtime_dir" \
    OMARCHY_BACKLIGHT_PATH="${OMARCHY_BACKLIGHT_PATH:-$test_tmp/backlight}" \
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

# Perceptual brightness scaling for high-range internal backlights
# (max_brightness >= 1000) while leaving standard low-max panels linear.
perceptual_bin="$test_tmp/perceptual-bin"
osd_log="$test_tmp/osd.log"
mkdir -p "$perceptual_bin" "$test_tmp/backlight/mock_backlight"
cp "$mock_bin/omarchy-hyprland-monitor-focused-apple" \
   "$mock_bin/omarchy-hyprland-monitor-focused" \
   "$mock_bin/omarchy-hw-display" "$perceptual_bin/"

cat >"$perceptual_bin/omarchy-osd" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$OSD_LOG"
SH

cat >"$perceptual_bin/omarchy-shell" <<'SH'
#!/bin/bash
printf 'omarchy-shell %s\n' "$*" >>"$CALL_LOG"
SH

cat >"$perceptual_bin/hyprctl" <<'SH'
#!/bin/bash
printf 'hyprctl %s\n' "$*" >>"$CALL_LOG"
if [[ $1 == "monitors" ]]; then
  printf '[{"name":"eDP-1","disabled":false,"dpmsStatus":false}]\n'
fi
SH

# Stateful brightnessctl simulator matching brightnessctl's -e/-n/-m math.
cat >"$perceptual_bin/brightnessctl" <<'PY'
#!/usr/bin/env python3
import math, os, sys

with open(os.environ["CALL_LOG"], "a") as f:
    f.write("brightnessctl " + " ".join(sys.argv[1:]) + "\n")

args = sys.argv[1:]
dev = None
exp = 1.0
min_val = 0
machine = False
cmd = None
val_arg = None

i = 0
positionals = []
while i < len(args):
    a = args[i]
    if a == "-d":
        dev = args[i + 1]
        i += 2
    elif a.startswith("-e"):
        exp = float(a[2:]) if len(a) > 2 else 4.0
        i += 1
    elif a.startswith("-n"):
        # Match brightnessctl's getopt_long optional-argument parsing ("n::"):
        # an attached value (-n1) sets min_val; a bare "-n" defaults to 1 and
        # leaves the next token as a positional operation (breaking "set").
        min_val = int(a[2:]) if len(a) > 2 else 1
        i += 1
    elif a == "-m":
        machine = True
        i += 1
    else:
        positionals.append(a)
        i += 1

if positionals and positionals[0] == "set" and len(positionals) >= 2:
    cmd = "set"
    val_arg = positionals[1]

bl_dir = os.path.join(os.environ["OMARCHY_BACKLIGHT_PATH"], dev)
with open(os.path.join(bl_dir, "max_brightness")) as f:
    mx = int(f.read().strip())
with open(os.path.join(bl_dir, "brightness")) as f:
    cur = int(f.read().strip())

def val_to_pct_float(v):
    if v <= 0:
        return 0.0
    if exp == 1.0:
        return 100.0 * v / mx
    return ((v / mx) ** (1.0 / exp)) * 100.0

def pct_to_val(p):
    p = max(0.0, min(100.0, p))
    if exp == 1.0:
        v = round(mx * p / 100.0)
    else:
        v = round(mx * ((p / 100.0) ** exp))
    return max(min_val, min(mx, v))

if cmd == "set":
    if val_arg.startswith("+") and val_arg.endswith("%"):
        delta = float(val_arg[1:-1])
        cur = pct_to_val(val_to_pct_float(cur) + delta)
    elif val_arg.endswith("%-"):
        delta = float(val_arg[:-2])
        cur = pct_to_val(val_to_pct_float(cur) - delta)
    elif val_arg.endswith("%"):
        cur = pct_to_val(float(val_arg[:-1]))
    else:
        cur = max(min_val, min(mx, int(val_arg)))
    with open(os.path.join(bl_dir, "brightness"), "w") as f:
        f.write(f"{cur}\n")

pct = round(val_to_pct_float(cur))
if machine:
    print(f"{dev},backlight,{cur},{pct}%,{mx}")
PY

chmod +x "$perceptual_bin"/*

run_perceptual() {
  CALL_LOG="$call_log" OSD_LOG="$osd_log" XDG_RUNTIME_DIR="$runtime_dir" \
    OMARCHY_BACKLIGHT_PATH="$test_tmp/backlight" \
    PATH="$perceptual_bin:$ROOT/bin:$PATH" "$brightness_display" "$@"
}

read_raw() {
  cat "$test_tmp/backlight/mock_backlight/brightness"
}

set_panel() {
  printf '%s\n' "$1" >"$test_tmp/backlight/mock_backlight/max_brightness"
  printf '%s\n' "$2" >"$test_tmp/backlight/mock_backlight/brightness"
  : >"$call_log"
  : >"$osd_log"
}

# Standard low-max panel (max < 1000) stays linear with no -e2.5 / -n1 flags.
set_panel 255 128
brightness=$(run_perceptual --monitor eDP-1)
(( brightness == 50 )) || fail "low-max panel reads linear percentage" "actual: $brightness"
if grep -q -- '-e2\.5' "$call_log"; then
  fail "low-max panel must not use perceptual exponent" "$(<"$call_log")"
fi
run_perceptual --monitor eDP-1 50%
(( $(read_raw) == 128 )) || fail "low-max panel sets linear brightness" "actual raw: $(read_raw)"
if grep -q -- '-e2\.5\|-n1' "$call_log"; then
  fail "low-max panel write must stay linear" "$(<"$call_log")"
fi
pass "standard low-max panels stay linear"

# High-range 1000-nit panel uses -e2.5 -n1 perceptual scaling across the curve.
set_panel 1000 177
brightness=$(run_perceptual --monitor eDP-1)
(( brightness == 50 )) || fail "high-max panel reads perceptual percentage" "actual: $brightness"
grep -qF 'brightnessctl -d mock_backlight -e2.5 -m' "$call_log" || \
  fail "high-max panel queries brightnessctl with -e2.5" "$(<"$call_log")"

for pair in "100%:1000:100" "50%:177:50" "30%:49:30" "15%:9:15" "10%:3:10" "5%:1:6" "1%:1:6"; do
  IFS=: read -r req expected_raw expected_osd <<<"$pair"
  : >"$osd_log"
  run_perceptual --monitor eDP-1 "$req"
  actual_raw=$(read_raw)
  (( actual_raw == expected_raw )) || fail "high-max $req maps to expected raw level" "expected: $expected_raw, actual: $actual_raw"
  grep -qxF -- "-i brightness -p $expected_osd" "$osd_log" || \
    fail "high-max $req reports perceptual OSD percentage" "expected: $expected_osd, actual: $(<"$osd_log")"
done
pass "high-max panel maps absolute percentages along the -e2.5 perceptual curve"

# Explicit 0% omits -n1 so the backlight can still turn completely off.
: >"$call_log"
: >"$osd_log"
run_perceptual --monitor eDP-1 0%
(( $(read_raw) == 0 )) || fail "explicit 0% sets raw brightness to 0" "actual raw: $(read_raw)"
grep -qxF -- "-i brightness -p 0" "$osd_log" || fail "explicit 0% reports 0 in OSD" "$(<"$osd_log")"
if grep -q -- '-n1' "$call_log"; then
  fail "explicit 0% must not clamp with -n1" "$(<"$call_log")"
fi
pass "explicit 0% turns off the backlight without clamping"

# +5% from 0 lights up to raw=1 and climbs monotonically; 5%- never blanks to 0.
set_panel 1000 0
run_perceptual --monitor eDP-1 +5%
(( $(read_raw) == 1 )) || fail "+5% from 0 lights to raw=1" "actual raw: $(read_raw)"
run_perceptual --monitor eDP-1 +5%
(( $(read_raw) == 4 )) || fail "+5% from raw=1 climbs to raw=4" "actual raw: $(read_raw)"
run_perceptual --monitor eDP-1 5%-
(( $(read_raw) == 1 )) || fail "5%- from raw=4 drops to raw=1" "actual raw: $(read_raw)"
run_perceptual --monitor eDP-1 5%-
(( $(read_raw) == 1 )) || fail "5%- at raw=1 never blanks to 0" "actual raw: $(read_raw)"
pass "high-max +5% and 5%- step cleanly and never blank to 0"

# +1% and 1%- never stall on dark-end rounding plateaus and never blank to 0.
set_panel 1000 1
run_perceptual --monitor eDP-1 +1%
(( $(read_raw) == 2 )) || fail "+1% at raw=1 unsticks to raw=2" "actual raw: $(read_raw)"
run_perceptual --monitor eDP-1 +1%
(( $(read_raw) == 3 )) || fail "+1% at raw=2 advances to raw=3" "actual raw: $(read_raw)"
run_perceptual --monitor eDP-1 1%-
(( $(read_raw) == 2 )) || fail "1%- at raw=3 drops to raw=2" "actual raw: $(read_raw)"
run_perceptual --monitor eDP-1 1%-
(( $(read_raw) == 1 )) || fail "1%- at raw=2 drops to raw=1" "actual raw: $(read_raw)"
run_perceptual --monitor eDP-1 1%-
(( $(read_raw) == 1 )) || fail "1%- at raw=1 never blanks to 0" "actual raw: $(read_raw)"
pass "high-max +1% and 1%- never stick or blank to 0"

# Panels like max=2500 where raw=1 reads 4% and +5% targets 5% (which rounds back to 1)
# must still advance by at least 1 raw step.
set_panel 2500 1
run_perceptual --monitor eDP-1 +5%
(( $(read_raw) == 2 )) || fail "+5% on max=2500 at raw=1 unsticks to raw=2" "actual raw: $(read_raw)"
pass "high-max +5% unsticks rounding plateaus on panels above 1000"

# off and on keep using DPMS without touching brightnessctl.
set_panel 1000 177
run_perceptual --monitor eDP-1 off
run_perceptual --monitor eDP-1 on
if grep -q '^brightnessctl ' "$call_log"; then
  fail "off/on must not invoke brightnessctl" "$(<"$call_log")"
fi
pass "off and on remain untouched on high-max panels"

# Verify Quickshell's BrightnessModel.js matches omarchy-brightness-display.
require_command node
node - "$ROOT/shell/services/BrightnessModel.js" <<'JS'
const assert = require("assert")
const m = require(process.argv[2])

assert.strictEqual(m.usePerceptualScale(255), false)
assert.strictEqual(m.usePerceptualScale(999), false)
assert.strictEqual(m.usePerceptualScale(1000), true)

assert.strictEqual(m.levelToPercent(128, 255), 50)
assert.deepStrictEqual(
  m.brightnessKeyCommand("intel_backlight", "raise", 128, 255),
  ["brightnessctl", "-q", "-d", "intel_backlight", "set", "55%"]
)

assert.strictEqual(m.levelToPercent(0, 1000), 0)
assert.strictEqual(m.levelToPercent(1, 1000), 6)
assert.strictEqual(m.levelToPercent(3, 1000), 10)
assert.strictEqual(m.levelToPercent(9, 1000), 15)
assert.strictEqual(m.levelToPercent(49, 1000), 30)
assert.strictEqual(m.levelToPercent(177, 1000), 50)
assert.strictEqual(m.levelToPercent(1000, 1000), 100)

assert.deepStrictEqual(
  m.brightnessKeyCommand("apple-panel-bl", "raise", 177, 1000),
  ["brightnessctl", "-q", "-d", "apple-panel-bl", "-e2.5", "-n1", "set", "55%"]
)
assert.deepStrictEqual(
  m.brightnessKeyCommand("apple-panel-bl", "lower", 1, 1000),
  ["brightnessctl", "-q", "-d", "apple-panel-bl", "-e2.5", "-n1", "set", "1%"]
)
assert.deepStrictEqual(
  m.brightnessKeyCommand("panel_2500", "raise", 1, 2500),
  ["brightnessctl", "-q", "-d", "panel_2500", "set", "2"]
)
JS
pass "BrightnessModel.js matches perceptual scaling and unstick behavior"
