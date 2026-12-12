#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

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

# Software screen_shader fallback when no kernel backlight exists on the sole
# active internal panel.
soft_bin="$test_tmp/soft-bin"
soft_state="$test_tmp/state"
soft_log="$test_tmp/soft-calls"
mkdir -p "$soft_bin" "$soft_state"

cat >"$soft_bin/omarchy-hw-display" <<'SH'
#!/bin/bash
exit 1
SH

cat >"$soft_bin/omarchy-osd" <<'SH'
#!/bin/bash
printf 'omarchy-osd %s\n' "$*" >>"$SOFT_LOG"
SH

cat >"$soft_bin/hyprctl" <<'SH'
#!/bin/bash
printf 'hyprctl %s\n' "$*" >>"$SOFT_LOG"
case "${1:-}" in
  monitors)
    if [[ ${SOFT_CLAMSHELL_EXTERNAL:-0} == "1" ]]; then
      printf '%s\n' '[{"name":"eDP-1","focused":false,"disabled":true},{"name":"DP-1","focused":true,"disabled":false}]'
    elif [[ ${SOFT_MULTI_MONITOR:-0} == "1" ]]; then
      printf '%s\n' '[{"name":"eDP-1","focused":true,"disabled":false},{"name":"DP-1","focused":false,"disabled":false}]'
    else
      printf '%s\n' '[{"name":"eDP-1","focused":true,"disabled":false}]'
    fi
    ;;
  getoption)
    printf 'str: %s\nset: true\n' "${SOFT_ACTIVE_SHADER:-[[EMPTY]]}"
    ;;
  eval)
    printf 'ok\n'
    ;;
esac
SH

chmod +x "$soft_bin"/*

run_soft_brightness() {
  SOFT_LOG="$soft_log" CALL_LOG="$call_log" \
    XDG_RUNTIME_DIR="$runtime_dir" XDG_STATE_HOME="$soft_state" \
    PATH="$soft_bin:$mock_bin:$ROOT/bin:$PATH" "$brightness_display" "$@"
}

brightness=$(run_soft_brightness --monitor eDP-1)
[[ $brightness == "100" ]] || fail "software fallback defaults to 100%" "actual: $brightness"
pass "software fallback defaults to 100%"

: >"$soft_log"
run_soft_brightness --monitor eDP-1 5%-
brightness=$(run_soft_brightness --monitor eDP-1)
[[ $brightness == "95" ]] || fail "software fallback steps down by 5%" "actual: $brightness"
shader_a="$soft_state/omarchy/shaders/software-brightness-a.frag"
toggle_lua="$soft_state/omarchy/toggles/hypr/software-brightness.lua"
[[ -f $shader_a ]] || fail "software fallback writes GLES3 shader file"
grep -qF '#version 300 es' "$shader_a" || fail "software fallback shader uses GLSL ES 3.00"
grep -qF '0.950' "$shader_a" || fail "software fallback shader applies 95% multiplier"
[[ -f $toggle_lua ]] || fail "software fallback persists state toggle"
grep -qF "screen_shader = \"$shader_a\"" "$toggle_lua" || fail "state toggle points to active shader"
grep -qF 'hyprctl eval hl.config({ decoration = { screen_shader =' "$soft_log" || fail "software fallback applies shader via hyprctl eval"
if grep -qF 'hyprctl reload' "$soft_log"; then
  fail "software fallback does not call hyprctl reload"
fi
grep -qF 'omarchy-osd -i brightness -p 95' "$soft_log" || fail "software fallback shows OSD with new brightness"
pass "software fallback dims via GLES3 shader and state toggle without reload"

if command -v lua >/dev/null; then
  TOGGLE_LUA="$toggle_lua" SHADER_A="$shader_a" lua - <<'LUA' || fail "saved Lua toggle guards custom shaders and multi-monitor setups"
local toggle = os.getenv("TOGGLE_LUA")
local shader_a = os.getenv("SHADER_A")

local function run_toggle(existing_shader, monitors)
  local applied = nil
  _G.hl = {
    get_config = function(key)
      assert(key == "decoration.screen_shader")
      return existing_shader
    end,
    get_monitors = function()
      return monitors
    end,
    config = function(tbl)
      applied = tbl.decoration and tbl.decoration.screen_shader
    end,
  }
  dofile(toggle)
  return applied
end

assert(run_toggle("", { { name = "eDP-1", disabled = false } }) == shader_a, "restores on solo internal panel")
assert(run_toggle("[[EMPTY]]", { { name = "eDP-1", disabled = false } }) == shader_a, "restores when shader is [[EMPTY]]")
assert(run_toggle("/tmp/custom-crt.frag", { { name = "eDP-1", disabled = false } }) == nil, "preserves custom shader from looknfeel.lua")
assert(run_toggle("", { { name = "eDP-1", disabled = false }, { name = "DP-1", disabled = false } }) == nil, "skips restore when multiple monitors are active")
LUA
  pass "saved Lua toggle preserves custom shaders and skips multi-monitor setups"
fi

SOFT_ACTIVE_SHADER="$shader_a" run_soft_brightness --no-osd --monitor eDP-1 5%-
shader_b="$soft_state/omarchy/shaders/software-brightness-b.frag"
[[ -f $shader_b ]] || fail "subsequent step alternates shader filename"
grep -qF '0.900' "$shader_b" || fail "second step updates shader multiplier to 90%"
pass "software fallback alternates shader filename across steps"

SOFT_ACTIVE_SHADER="$shader_b" run_soft_brightness --no-osd --monitor eDP-1 1%
brightness=$(SOFT_ACTIVE_SHADER="$shader_a" run_soft_brightness --monitor eDP-1)
[[ $brightness == "15" ]] || fail "software fallback clamps minimum brightness to 15%" "actual: $brightness"
pass "software fallback clamps minimum brightness to 15%"

: >"$soft_log"
SOFT_ACTIVE_SHADER="$shader_a" run_soft_brightness --no-osd --monitor eDP-1 100%
[[ ! -e $toggle_lua && ! -e $shader_a && ! -e $shader_b ]] || fail "100% removes toggle and shader files"
grep -qF 'hyprctl eval hl.config({ decoration = { screen_shader = "" } })' "$soft_log" || fail "100% clears decoration.screen_shader"
pass "100% clears screen shader and removes state toggle"

if SOFT_MULTI_MONITOR=1 run_soft_brightness --no-osd --monitor eDP-1 5%- >/dev/null 2>&1; then
  fail "software fallback refuses to run when another monitor is enabled"
fi
pass "software fallback skips when multiple monitors are active"

if SOFT_CLAMSHELL_EXTERNAL=1 run_soft_brightness --no-osd --monitor eDP-1 50% >/dev/null 2>&1; then
  fail "software fallback refuses to run when the sole enabled monitor is not the requested internal panel"
fi
pass "software fallback verifies the sole enabled monitor matches the target"

# Zero-padded percentages are parsed in base 10, never octal.
run_soft_brightness --no-osd --monitor eDP-1 050%
brightness=$(SOFT_ACTIVE_SHADER="$shader_a" run_soft_brightness --monitor eDP-1)
[[ $brightness == "50" ]] || fail "zero-padded 050% is stored as decimal 50" "actual: $brightness"
SOFT_ACTIVE_SHADER="$shader_a" run_soft_brightness --no-osd --monitor eDP-1 5%-
brightness=$(SOFT_ACTIVE_SHADER="$shader_b" run_soft_brightness --monitor eDP-1)
[[ $brightness == "45" ]] || fail "stepping down from 050% lands on 45%" "actual: $brightness"
SOFT_ACTIVE_SHADER="$shader_b" run_soft_brightness --no-osd --monitor eDP-1 08%
brightness=$(SOFT_ACTIVE_SHADER="$shader_a" run_soft_brightness --monitor eDP-1)
[[ $brightness == "15" ]] || fail "zero-padded 08% parses in base 10 and clamps to 15%" "actual: $brightness"
pass "software fallback parses zero-padded percentages in base 10"

# reconcile suspends the owned shader when an external monitor becomes active
# and restores it once the internal panel is alone again.
run_soft_reconcile() {
  SOFT_LOG="$soft_log" XDG_RUNTIME_DIR="$runtime_dir" XDG_STATE_HOME="$soft_state" \
    PATH="$soft_bin:$mock_bin:$ROOT/bin:$PATH" "$ROOT/bin/omarchy-brightness-display-soft" reconcile
}

: >"$soft_log"
SOFT_MULTI_MONITOR=1 SOFT_ACTIVE_SHADER="$shader_a" run_soft_reconcile
grep -qF 'hyprctl eval hl.config({ decoration = { screen_shader = "" } })' "$soft_log" || \
  fail "reconcile suspends owned shader when a second monitor connects"
[[ -f $toggle_lua ]] || fail "reconcile keeps toggle saved while external monitor is connected"
pass "reconcile suspends owned shader when an external monitor connects"

: >"$soft_log"
SOFT_ACTIVE_SHADER="[[EMPTY]]" run_soft_reconcile
grep -qF "hyprctl eval hl.config({ decoration = { screen_shader = \"$shader_a\" } })" "$soft_log" || \
  fail "reconcile restores saved shader when back to solo internal panel"
pass "reconcile restores saved shader when internal panel is alone again"

# reconcile waits on the shared brightness lock so it reads state written by an
# in-flight keypress rather than applying a stale shader path.
: >"$soft_log"
(
  exec {hold_fd}>"$runtime_dir/omarchy-brightness-display.lock"
  flock "$hold_fd"
  SOFT_ACTIVE_SHADER="[[EMPTY]]" run_soft_reconcile &
  rec_pid=$!
  sleep 0.15
  printf 'b\n' >"$soft_state/omarchy/shaders/software-brightness.slot"
  flock -u "$hold_fd"
  wait "$rec_pid"
)
grep -qF "hyprctl eval hl.config({ decoration = { screen_shader = \"$shader_b\" } })" "$soft_log" || \
  fail "reconcile waits for the shared brightness lock before reading saved shader state"
pass "reconcile shares the brightness lock with keypresses"

: >"$soft_log"
SOFT_LOG="$soft_log" XDG_RUNTIME_DIR="$runtime_dir" XDG_STATE_HOME="$soft_state" \
  SOFT_ACTIVE_SHADER="$shader_a" PATH="$mock_bin:$soft_bin:$ROOT/bin:$PATH" \
  "$ROOT/bin/omarchy-brightness-display-soft" reconcile
[[ ! -e $toggle_lua && ! -e $shader_a && ! -e $shader_b ]] || \
  fail "reconcile cleans up software brightness files once a hardware backlight exists"
pass "reconcile cleans up once a hardware backlight is available"

if SOFT_ACTIVE_SHADER="/tmp/custom-crt.frag" run_soft_brightness --no-osd --monitor eDP-1 5%- >/dev/null 2>&1; then
  fail "software fallback refuses to overwrite a custom screen shader"
fi
pass "software fallback preserves unrelated custom screen shaders"

if run_soft_brightness --no-osd --monitor eDP-1 bogus >/dev/null 2>&1; then
  fail "software fallback rejects invalid step syntax"
fi
pass "software fallback rejects invalid step syntax"
