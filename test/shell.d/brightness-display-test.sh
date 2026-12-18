#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap '[[ -f $test_tmp/sunset/children ]] && xargs -r kill <"$test_tmp/sunset/children" 2>/dev/null; rm -rf "$test_tmp"' EXIT

mock_bin="$test_tmp/bin"
call_log="$test_tmp/calls"
runtime_dir="$test_tmp/runtime"
mkdir -p "$mock_bin" "$runtime_dir"

cat >"$mock_bin/omarchy-hyprland-monitor-focused-apple" <<'SH'
#!/bin/bash
exit 1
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
if [[ $* == *" -m"* ]]; then
  printf 'mock_backlight,backlight,%s,%s%%\n' "${BACKLIGHT:-40}" "${BACKLIGHT:-40}"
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
sed -i "s|/sys/class/drm|$test_tmp/drm|g" "$brightness_display"
grep -qF "$test_tmp/drm/card" "$brightness_display" || fail "omarchy-brightness-display reads DRM connectors from the fixture"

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
mkdir -p "$test_tmp/drm/card2-USB-1" "$test_tmp/drm/card2-eDP-1"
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

rm -f "$runtime_dir/omarchy-brightness-display-ddc/"*
: >"$test_tmp/drm/card2-USB-1/ddc"
brightness=$(DDC_CONNECTOR=USB-1 run_brightness --monitor USB-1)
(( brightness == 50 )) || fail "an external monitor with a ddc node uses DDC" "actual: $brightness"
pass "a platform without DDC channels still uses DDC where a connector has one"

# Without the directive, every external monitor is probed, ddc node or not.
rm -f "$runtime_dir/omarchy-brightness-display-ddc/"* "$test_tmp/drm/card2-USB-1/ddc"
for conf in "" "ddc-require-connector-ddc extra" "ddc-future"; do
  printf '%s\n' "$conf" >"$platform_root/displays.conf"
  rm -f "$runtime_dir/omarchy-brightness-display-ddc/"*
  brightness=$(DDC_CONNECTOR=USB-1 run_brightness --monitor USB-1)
  (( brightness == 50 )) || fail "an external monitor is probed without the directive" "conf: $conf, actual: $brightness"
done
rm -f "$platform_root/displays.conf"
pass "every external monitor is probed without the directive"

# Brightness boost: past a full backlight the laptop panel brightens with
# hyprsunset gamma. A fake hyprsunset keeps its pid, arguments, gamma and
# temperature in files, so no real one is started, read or stopped.
sunset="$test_tmp/sunset"
mkdir -p "$sunset" "$test_tmp/home"

cat >"$mock_bin/hyprctl" <<'SH'
#!/bin/bash
case "$1 ${2:-}" in
"monitors -j")
  monitors='[{"name":"eDP-1","disabled":false}]'
  printf '%s\n' "${MONITORS_JSON:-$monitors}"
  ;;
"hyprsunset gamma"|"hyprsunset temperature")
  [[ -f $SUNSET/pid ]] || exit 1
  if [[ -n ${3:-} ]]; then
    printf '%s\n' "$3" >"$SUNSET/$2"
    printf 'hyprsunset %s %s\n' "$2" "$3" >>"$CALL_LOG"
    if [[ $2 == "gamma" && -n ${HOLD_GAMMA_MARKER:-} ]]; then
      : >"$HOLD_GAMMA_MARKER"
      for _ in {1..100}; do
        [[ -f $HOLD_GAMMA_RELEASE ]] && break
        sleep 0.05
      done
    fi
    echo ok
  else
    cat "$SUNSET/$2"
  fi
  ;;
"hyprsunset identity")
  [[ -f $SUNSET/pid ]] || exit 1
  printf 'hyprsunset identity\n' >>"$CALL_LOG"
  echo ok
  ;;
esac
SH

# Night light's own hyprsunset, started without --gamma_max.
start_plain_hyprsunset() {
  printf '4242\n' >"$sunset/pid"
  printf '/usr/bin/hyprsunset\n' >"$sunset/args"
  printf '%s\n' "${1:-6000}" >"$sunset/temperature"
  printf '100\n' >"$sunset/gamma"
}

cat >"$mock_bin/pgrep" <<'SH'
#!/bin/bash
[[ -f $SUNSET/pid ]] && cat "$SUNSET/pid"
SH

cat >"$mock_bin/pkill" <<'SH'
#!/bin/bash
printf 'pkill hyprsunset\n' >>"$CALL_LOG"
rm -f "$SUNSET/pid"
SH

cat >"$mock_bin/ps" <<'SH'
#!/bin/bash
cat "$SUNSET/args"
SH

cat >"$mock_bin/setsid" <<'SH'
#!/bin/bash
exec "$@"
SH

# Like the real one, the fake stays running with whatever descriptors it
# inherits, so a lock leaked into it would drop every later key press.
cat >"$mock_bin/uwsm-app" <<'SH'
#!/bin/bash
shift
printf 'start %s\n' "$*" >>"$CALL_LOG"
sleep 30 >/dev/null 2>&1 &
printf '%s\n' "$!" >>"$SUNSET/children"
printf '5151\n' >"$SUNSET/pid"
printf '%s\n' "$*" >"$SUNSET/args"
printf '1000\n' >"$SUNSET/temperature"
printf '100\n' >"$SUNSET/gamma"
SH

cat >"$mock_bin/omarchy-osd" <<'SH'
#!/bin/bash
printf 'osd %s\n' "$*" >>"$CALL_LOG"
SH

cat >"$mock_bin/omarchy-shell" <<'SH'
#!/bin/bash
exit 0
SH

chmod +x "$mock_bin"/*

run_boost_key() {
  BACKLIGHT="${BACKLIGHT:-100}" SUNSET="$sunset" HOME="$test_tmp/home" run_brightness --monitor eDP-1 "$@"
}

boost_toggle="$test_tmp/home/.local/state/omarchy/toggles/brightness-boost"

: >"$call_log"
run_boost_key +5%
grep -q '^start' "$call_log" && fail "brightness up at 100% starts no boost while the toggle is off"
[[ -f $sunset/pid ]] && fail "brightness up at 100% leaves hyprsunset alone while the toggle is off"
pass "the boost is opt-in"

mkdir -p "$(dirname "$boost_toggle")"
touch "$boost_toggle"

: >"$call_log"
BACKLIGHT=95 run_boost_key +5%
grep -q '^start' "$call_log" && fail "brightness up below 100% steps the backlight, not the boost"
pass "below a full backlight the keys step the backlight"

: >"$call_log"
run_boost_key +5%
grep -qx 'start hyprsunset --gamma_max 200' "$call_log" || fail "boost starts hyprsunset with room above 100%" "$(<"$call_log")"
[[ $(<"$sunset/gamma") == "110" ]] || fail "brightness up at 100% boosts gamma one step" "gamma: $(<"$sunset/gamma")"
[[ $(<"$sunset/temperature") == "6000" ]] || fail "a fresh hyprsunset is set to night light's off temperature" "temperature: $(<"$sunset/temperature")"
grep -qx 'osd -i brightness -m Boost 110%' "$call_log" || fail "the OSD shows the boost" "$(<"$call_log")"
pass "brightness up at 100% starts the boost"

for _ in {1..12}; do run_boost_key +5%; done
[[ $(<"$sunset/gamma") == "200" ]] || fail "the boost stops at 200%" "gamma: $(<"$sunset/gamma")"
pass "the boost stops at 200%"

: >"$call_log"
for _ in {1..10}; do run_boost_key 5%-; done
[[ $(<"$sunset/gamma") == "100" ]] || fail "brightness down walks the boost back to 100%" "gamma: $(<"$sunset/gamma")"
[[ -f $sunset/pid ]] && fail "a hyprsunset the boost started is stopped again at 100%"
grep -q '^brightnessctl -d mock_backlight -m set' "$call_log" && fail "brightness down leaves the backlight at 100% while boosted"
pass "brightness down walks the boost back to exactly the screen before it"

: >"$call_log"
start_plain_hyprsunset 4000
run_boost_key +5%
grep -qx 'start hyprsunset --gamma_max 200' "$call_log" || fail "night light's hyprsunset is restarted with room above 100%"
[[ $(<"$sunset/temperature") == "4000" ]] || fail "night light survives the restart" "temperature: $(<"$sunset/temperature")"
run_boost_key 5%-
[[ -f $sunset/pid ]] || fail "night light's hyprsunset keeps running once the boost ends"
[[ $(<"$sunset/gamma") == "100" ]] || fail "night light's gamma is restored" "gamma: $(<"$sunset/gamma")"
pass "the boost keeps night light running and warm"

run_boost_key +5%
printf '130\n' >"$sunset/gamma"
run_boost_key 100%
[[ $(<"$sunset/gamma") == "130" ]] || fail "a gamma changed outside the boost is not overwritten" "gamma: $(<"$sunset/gamma")"
[[ -f $runtime_dir/omarchy-brightness-display-boost ]] && fail "a direct brightness change clears the boost state"
pass "the boost never overwrites a gamma someone else set"
printf '100\n' >"$sunset/gamma"

: >"$call_log"
rm -f "$sunset/pid"
MONITORS_JSON='[{"name":"eDP-1","disabled":false},{"name":"DP-1","disabled":false}]' run_boost_key +5%
grep -q '^start' "$call_log" && fail "no boost while an external monitor would brighten too"
pass "the boost only runs while the laptop panel is the sole display"

: >"$call_log"
start_plain_hyprsunset 6500
run_boost_key +5%
grep -qx 'start hyprsunset --gamma_max 200' "$call_log" || fail "custom daylight hyprsunset is restarted with room above 100%"
[[ $(<"$sunset/temperature") == "6500" ]] || fail "custom daylight temperature survives the restart" "temperature: $(<"$sunset/temperature")"
grep -qx 'hyprsunset identity' "$call_log" && fail "restarting a custom daylight hyprsunset does not overwrite it with identity"
run_boost_key 5%-
[[ -f $sunset/pid && $(<"$sunset/temperature") == "6500" && $(<"$sunset/gamma") == "100" ]] || fail "ending the boost keeps a custom daylight profile intact"
pass "the boost preserves custom daylight temperatures on restart"

rm -f "$sunset/pid" "$runtime_dir/omarchy-brightness-display-boost"
run_boost_key +5%
run_boost_key +5%
printf '119.99999\n' >"$sunset/gamma"
run_boost_key 5%-
[[ $(<"$sunset/gamma") == "110" ]] || fail "a float gamma just below an integer still counts as owned" "gamma: $(<"$sunset/gamma")"
run_boost_key 5%-
[[ ! -f $sunset/pid ]] || fail "walking down after float-down rounding stops hyprsunset cleanly"
pass "float gamma readouts round instead of truncating"

# Disabling the toggle mid-step must not race between applying gamma and saving
# state: the shared boost lock serializes step and reset.
run_boost_key +5%
flock -n "$runtime_dir/omarchy-brightness-display-boost.lock" true || fail "started hyprsunset must not hold the boost lock"
hold_marker="$test_tmp/gamma-written"
hold_release="$test_tmp/gamma-release"
rm -f "$hold_marker" "$hold_release"
HOLD_GAMMA_MARKER="$hold_marker" HOLD_GAMMA_RELEASE="$hold_release" run_boost_key +5% &
step_pid=$!
for _ in {1..100}; do
  [[ -f $hold_marker ]] && break
  sleep 0.05
done
[[ -f $hold_marker ]] || fail "step did not reach gamma write"
rm -f "$boost_toggle"
PATH="$mock_bin:$ROOT/bin:$PATH" XDG_RUNTIME_DIR="$runtime_dir" SUNSET="$sunset" HOME="$test_tmp/home" CALL_LOG="$call_log" \
  "$ROOT/bin/omarchy-brightness-display-boost" reset &
reset_pid=$!
sleep 0.1
: >"$hold_release"
wait "$step_pid" || true
wait "$reset_pid"
[[ ! -f $runtime_dir/omarchy-brightness-display-boost ]] || fail "reset cleared the boost state after racing a step"
[[ ! -f $sunset/pid ]] || fail "reset stopped hyprsunset after racing a step"
[[ $(<"$sunset/gamma") == "100" ]] || fail "reset restored gamma after racing a step" "gamma: $(<"$sunset/gamma")"
pass "switching boost off mid-step reliably restores the screen"

# A step that waited on the boost lock while the toggle was turned off must not
# start a new boost once it gets the lock.
touch "$boost_toggle"
lock_held="$test_tmp/lock-held"
lock_release="$test_tmp/lock-release"
rm -f "$lock_held" "$lock_release"
(
  exec {fd}>"$runtime_dir/omarchy-brightness-display-boost.lock"
  flock "$fd"
  : >"$lock_held"
  for _ in {1..100}; do
    [[ -f $lock_release ]] && break
    sleep 0.05
  done
) &
holder_pid=$!
for _ in {1..100}; do
  [[ -f $lock_held ]] && break
  sleep 0.05
done
[[ -f $lock_held ]] || fail "lock holder did not acquire boost lock"
step_rc=0
PATH="$mock_bin:$ROOT/bin:$PATH" XDG_RUNTIME_DIR="$runtime_dir" SUNSET="$sunset" HOME="$test_tmp/home" CALL_LOG="$call_log" \
  "$ROOT/bin/omarchy-brightness-display-boost" step 10 >/dev/null &
waiting_pid=$!
sleep 0.1
rm -f "$boost_toggle"
: >"$lock_release"
wait "$holder_pid"
wait "$waiting_pid" || step_rc=$?
(( step_rc != 0 )) || fail "a step waiting on the lock should abort once the toggle is off"
[[ ! -f $sunset/pid && ! -f $runtime_dir/omarchy-brightness-display-boost ]] || fail "a waiting step must not start boost after toggle is off"
pass "a waiting step aborts when boost is disabled before it acquires the lock"
