#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

stub_bin="$test_tmp/bin"
home_dir="$test_tmp/home"
runtime_dir="$test_tmp/runtime"
monitor_lua="$home_dir/.config/hypr/monitors.lua"
eval_log="$test_tmp/hyprctl-eval.log"
state_dir="$home_dir/.local/state/omarchy/toggles/hypr"
scale_state="$state_dir/internal-monitor-scale"
internal_state="$runtime_dir/omarchy-monitor-internal-disconnected"

mkdir -p "$stub_bin" "$home_dir/.config/hypr" "$runtime_dir"

cat >"$stub_bin/hyprctl" <<'SH'
#!/bin/bash

if [[ $1 == "monitors" && $2 == "all" && $3 == "-j" ]]; then
  other=""
  [[ -n ${OMARCHY_TEST_OTHER_OUTPUT:-} ]] && other=$(printf ',{"name":"%s","disabled":false,"scale":1,"dpmsStatus":%s}' "$OMARCHY_TEST_OTHER_OUTPUT" "${OMARCHY_TEST_DPMS:-true}")
  if [[ ${OMARCHY_TEST_INTERNAL_DISABLED:-false} == "true" ]]; then
    printf '[{"name":"eDP-1","disabled":true,"scale":null,"dpmsStatus":%s}%s]' "${OMARCHY_TEST_DPMS:-true}" "$other"
  else
    printf '[{"name":"eDP-1","disabled":false,"scale":%s,"dpmsStatus":%s}%s]' "${OMARCHY_TEST_INTERNAL_SCALE:-2}" "${OMARCHY_TEST_DPMS:-true}" "$other"
  fi
elif [[ $1 == "eval" ]]; then
  printf '%s\n' "$2" >>"$OMARCHY_TEST_HYPRCTL_EVAL_LOG"
elif [[ $1 == "reload" ]]; then
  printf 'reload\n' >>"$OMARCHY_TEST_HYPRCTL_EVAL_LOG"
elif [[ $1 == "dispatch" ]]; then
  printf 'dispatch %s\n' "$2" >>"$OMARCHY_TEST_HYPRCTL_EVAL_LOG"
else
  exit 1
fi
SH

cat >"$stub_bin/omarchy-hyprland-monitor-internal-mirror" <<'SH'
#!/bin/bash
exit 0
SH

cat >"$stub_bin/omarchy-hyprland-monitor-laptop" <<'SH'
#!/bin/bash
echo eDP-1
SH

cat >"$stub_bin/omarchy-restart-hyprctl" <<'SH'
#!/bin/bash
printf 'reload\n' >>"$OMARCHY_TEST_HYPRCTL_EVAL_LOG"
SH

cat >"$stub_bin/omarchy-hyprland-monitor-external-active" <<'SH'
#!/bin/bash
[[ ${OMARCHY_TEST_EXTERNAL_ACTIVE:-false} == "unknown" ]] && exit 2
[[ ${OMARCHY_TEST_EXTERNAL_ACTIVE:-false} == "true" ]]
SH

cat >"$stub_bin/omarchy-hyprland-session-locked" <<'SH'
#!/bin/bash
case ${OMARCHY_TEST_LOCKED:-1} in
  0) exit 0 ;;
  1) exit 1 ;;
  *) exit 2 ;;
esac
SH

cat >"$stub_bin/omarchy-hw-laptop-closed" <<'SH'
#!/bin/bash
[[ ${OMARCHY_TEST_LAPTOP_CLOSED:-false} == "true" ]]
SH

cat >"$stub_bin/omarchy-hw-clamshell" <<'SH'
#!/bin/bash
[[ ${OMARCHY_TEST_CLAMSHELL:-false} == "true" ]]
SH

cat >"$stub_bin/omarchy-hw-external-monitors" <<'SH'
#!/bin/bash
[[ ${OMARCHY_TEST_EXTERNAL_CONNECTED:-false} == "true" ]]
SH

chmod +x "$stub_bin"/*

remember_scale() {
  mkdir -p "$state_dir"
  printf '%s\n' "$1" >"$scale_state"
}

run_clamshell() {
  HOME="$home_dir" \
    XDG_RUNTIME_DIR="$runtime_dir" \
    PATH="$stub_bin:$ROOT/bin:$PATH" \
    OMARCHY_TEST_HYPRCTL_EVAL_LOG="$eval_log" \
    OMARCHY_TEST_INTERNAL_SCALE="${OMARCHY_TEST_INTERNAL_SCALE:-2}" \
    OMARCHY_TEST_INTERNAL_DISABLED="${OMARCHY_TEST_INTERNAL_DISABLED:-false}" \
    OMARCHY_TEST_DPMS="${OMARCHY_TEST_DPMS:-true}" \
    OMARCHY_TEST_EXTERNAL_ACTIVE="${OMARCHY_TEST_EXTERNAL_ACTIVE:-false}" \
    OMARCHY_TEST_LOCKED="${OMARCHY_TEST_LOCKED:-1}" \
    OMARCHY_TEST_LAPTOP_CLOSED="${OMARCHY_TEST_LAPTOP_CLOSED:-false}" \
    OMARCHY_TEST_CLAMSHELL="${OMARCHY_TEST_CLAMSHELL:-false}" \
    OMARCHY_TEST_EXTERNAL_CONNECTED="${OMARCHY_TEST_EXTERNAL_CONNECTED:-false}" \
    OMARCHY_TEST_OTHER_OUTPUT="${OMARCHY_TEST_OTHER_OUTPUT:-}" \
    OMARCHY_MONITOR_WAKE="${OMARCHY_MONITOR_WAKE:-}" \
    "$ROOT/bin/omarchy-hyprland-monitor-clamshell"
}

# Writes stdin as monitors.lua and runs a clamshell sync with the internal panel
# at scale $2 ("off" when it is disabled) and $3 remembered ("-" for nothing).
# Each remaining argument must appear in what was applied, or, with a leading
# "!", must not; "!scale = " means no scale was applied at all.
expect_sync() {
  local description=$1 active=$2 remembered=$3 expectation
  shift 3

  cat >"$monitor_lua"
  rm -f "$scale_state"
  [[ $remembered == "-" ]] || remember_scale "$remembered"
  : >"$eval_log"
  if [[ $active == "off" ]]; then
    OMARCHY_TEST_INTERNAL_DISABLED=true run_clamshell
  else
    OMARCHY_TEST_INTERNAL_SCALE=$active run_clamshell
  fi

  for expectation in "$@"; do
    if [[ $expectation == !* ]]; then
      ! grep -F -- "${expectation#!}" "$eval_log" >/dev/null || fail "$description" "$(<"$eval_log")"
    else
      grep -F -- "$expectation" "$eval_log" >/dev/null || fail "$description" "$(<"$eval_log")"
    fi
  done
  pass "$description"
}

auto_config='local omarchy_gdk_scale = 2
local omarchy_monitor_scale = "auto"'

internal_config='hl.monitor({ output = "eDP-1", mode = "preferred", position = "0x0", scale = 1.25 })
hl.monitor({ output = "", mode = "preferred", position = "auto-right", scale = 1 })'

# A local holding an expression rather than a scalar. Half of it is not a scale.
expression_config='local omarchy_monitor_scale = 3 / 2
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = omarchy_monitor_scale })'

# A local named after a quoted scale value. The quotes make the rule's "auto" a
# string, so the local must not be substituted for it.
shadowed_auto_config='local auto = 1.5
hl.monitor({ output = "eDP-1", mode = "preferred", position = "auto", scale = "auto" })'

# Regression (#7265, #7301): with scale = "auto" the compositor's resolution of
# it IS the configured scale, not a transient to correct. Forcing a number here
# made the scale flap: every idle-wake applied the fallback 2, every config
# reload resolved auto back to the panel's own value.
expect_sync "clamshell recovery leaves an auto-scaled panel alone" 3 - '!scale = ' <<<"$auto_config"
[[ ! -f $scale_state ]] || fail "clamshell recovery does not remember transient scale"

# The shipped default, where "auto" reaches the panel via the catch-all rule's
# bare-word reference to the local.
expect_sync "clamshell recovery leaves the shipped auto default alone" 3 - '!scale = ' <<'LUA'
local omarchy_gdk_scale = 2
local omarchy_monitor_scale = "auto"

hl.env("GDK_SCALE", tostring(omarchy_gdk_scale))
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = omarchy_monitor_scale })
LUA

# An expression or an explicit "auto" is Hyprland's to evaluate: it names no
# number to correct an enabled panel toward, remembered or not.
expect_sync "clamshell recovery leaves an expression-scaled panel alone" 3 1.75 '!scale = ' <<<"$expression_config"
expect_sync "clamshell recovery leaves an explicitly auto panel alone" 3 1.75 '!scale = ' <<<"$shadowed_auto_config"

# A numeric config keeps both sync behaviors: a matching active scale is not
# reapplied, and a drifted one is corrected back to the configured value.
expect_sync "clamshell recovery avoids redundant scale apply" 1.25 - '!scale = ' <<<"$internal_config"
expect_sync "clamshell recovery corrects a drifted numeric scale" 3 - 'scale = 1.25' <<<"$internal_config"

printf '%s\n' "$auto_config" >"$monitor_lua"
rm -f "$scale_state"
: >"$eval_log"
OMARCHY_TEST_INTERNAL_SCALE=1.6 OMARCHY_TEST_EXTERNAL_ACTIVE=true OMARCHY_TEST_CLAMSHELL=true OMARCHY_TEST_LAPTOP_CLOSED=true run_clamshell
[[ -f $scale_state ]] || fail "clamshell disable remembers internal scale"
[[ $(<"$scale_state") == "1.6" ]] || fail "clamshell disable remembers internal scale value"
pass "clamshell disable remembers internal scale"

# A wake or resume can relight the panel without touching the clamshell flag.
# Reapply the disable at runtime instead of reloading identical config.
clamshell_flag="$state_dir/internal-monitor-clamshell.lua"
printf 'hl.monitor({ output = "eDP-1", disabled = true })\n' >"$clamshell_flag"
: >"$eval_log"
OMARCHY_TEST_CLAMSHELL=true OMARCHY_TEST_LAPTOP_CLOSED=true OMARCHY_TEST_EXTERNAL_ACTIVE=true OMARCHY_TEST_INTERNAL_SCALE=1.6 run_clamshell
grep -Fx 'hl.monitor({ output = "eDP-1", disabled = true })' "$eval_log" >/dev/null ||
  fail "clamshell disable reapplies when a relit panel matches the flag" "$(<"$eval_log")"
! grep -Fx 'reload' "$eval_log" >/dev/null ||
  fail "clamshell disable applies a matching flag at runtime without a reload" "$(<"$eval_log")"
pass "clamshell disable reapplies when idle-wake relights the internal panel"

: >"$eval_log"
OMARCHY_TEST_CLAMSHELL=true OMARCHY_TEST_LAPTOP_CLOSED=true OMARCHY_TEST_EXTERNAL_ACTIVE=true OMARCHY_TEST_INTERNAL_DISABLED=true run_clamshell
[[ ! -s $eval_log ]] || fail "clamshell disable is a no-op when the panel is already off" "$(<"$eval_log")"
pass "clamshell disable is a no-op when the panel is already off"
rm -f "$clamshell_flag"

: >"$eval_log"
OMARCHY_TEST_INTERNAL_DISABLED=true run_clamshell
grep -F 'scale = 1.6' "$eval_log" >/dev/null || fail "clamshell recovery uses remembered internal scale"
! grep -F 'scale = "auto"' "$eval_log" >/dev/null || fail "clamshell recovery avoids auto after disabled internal display"
pass "clamshell recovery uses remembered internal scale"

# Recovery of a panel that is off, under an auto config with nothing
# remembered, still needs a number: the historical default 2.
expect_sync "clamshell recovery falls back to the default scale" off - 'scale = 2' <<<"$auto_config"

expect_sync "clamshell recovery uses configured internal monitor rule" off - 'position = "0x0"' 'scale = 1.25' <<<"$internal_config"

# A rule referencing a local resolves to the local's value, not the literal name.
expect_sync "clamshell recovery resolves omarchy_monitor_scale variable reference" off - 'scale = 1.5' <<'LUA'
local omarchy_gdk_scale = 1.5
local omarchy_monitor_scale = 1.5
hl.env("GDK_SCALE", tostring(omarchy_gdk_scale))
hl.monitor({ output = "eDP-1", mode = "preferred", position = "auto", scale = omarchy_monitor_scale })
LUA

# An explicit "auto" on the internal rule is a value, not a variable reference,
# so it must not pick up an unrelated omarchy_monitor_scale local.
expect_sync "clamshell recovery keeps auto scale off the omarchy_monitor_scale local" off 1.75 'scale = 1.75' <<'LUA'
local omarchy_monitor_scale = 2
hl.monitor({ output = "eDP-1", mode = "preferred", position = "auto", scale = "auto" })
LUA

# The internal rule names a local that does not exist. The catch-all rule never
# applies to an output that has its own rule, so it must not be read.
expect_sync "clamshell recovery ignores the catch-all rule when the internal panel has its own" off 1.75 'scale = 1.75' <<'LUA'
hl.monitor({ output = "eDP-1", mode = "preferred", position = "auto", scale = my_scale })
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1 })
LUA

# No rule for the internal panel, and the catch-all references the local:
# quoted here, and commented below.
expect_sync "clamshell recovery resolves a quoted scale through the catch-all rule" off - 'scale = 1.5' <<'LUA'
local omarchy_monitor_scale = "1.5"
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = omarchy_monitor_scale })
LUA

expect_sync "clamshell recovery ignores a trailing comment on the scale local" off - 'scale = 1.25' <<'LUA'
local omarchy_monitor_scale = 1.25 -- HiDPI panel
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = omarchy_monitor_scale })
LUA

expect_sync "clamshell recovery resolves a position variable reference" off - 'position = "0x0"' <<'LUA'
local omarchy_monitor_position = "0x0"
hl.monitor({ output = "eDP-1", mode = "preferred", position = omarchy_monitor_position, scale = 1.25 })
LUA

# An internal rule that names no scale leaves the catch-all to supply one. Only
# a rule that names a scale keeps the catch-all away from the internal panel.
expect_sync "clamshell recovery takes the catch-all scale when the internal rule omits one" off 1.75 'scale = 1' '!scale = 1.75' <<'LUA'
hl.monitor({ output = "eDP-1", mode = "preferred", position = "auto", transform = 1 })
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1 })
LUA

expect_sync "clamshell recovery leaves an expression scale unresolved" off 1.75 'scale = 1.75' <<<"$expression_config"
expect_sync "clamshell recovery does not resolve a quoted scale against a local" off 1.75 'scale = 1.75' <<<"$shadowed_auto_config"

expect_sync "clamshell recovery leaves an expression scale in a rule unresolved" off 1.75 'scale = 1.75' <<'LUA'
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 3 / 2 })
LUA

# Commented-out text after a rule is not a rule, and not one of its keys either.
expect_sync "clamshell recovery does not read a rule out of a trailing comment" off 1.75 'scale = 1.5' <<'LUA'
hl.monitor({ output = "DP-1", mode = "preferred", position = "auto", scale = 1 }) -- output = "eDP-1"
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1.5 })
LUA

expect_sync "clamshell recovery does not read a scale out of a trailing comment" off 1.75 'scale = 1.25' <<'LUA'
hl.monitor({ output = "eDP-1", mode = "preferred", position = "auto", scale = 1.25 }) -- scale = 3
LUA

# A nested table before the keys, a block comment, and semicolons for
# separators. All are Lua a user can reasonably write, and none ends the rule.
for rule in \
  'hl.monitor({ output = "eDP-1", reserved_area = { top = 24 }, position = "0x0", scale = 1.25 })' \
  'hl.monitor({ output = "eDP-1", --[[ internal panel ]] position = "0x0", scale = 1.25 })' \
  'hl.monitor({ output = "eDP-1"; position = "0x0"; scale = 1.25; transform = 1 })'; do
  expect_sync "clamshell recovery reads the position and scale out of: $rule" off 1.75 'position = "0x0"' 'scale = 1.25' <<<"$rule"
done

# A panel turned off from the Display panel is a runtime disabled = true with
# no flag. Once the external display is unplugged, the recovery's rule update
# has to say disabled = false, or the panel stays off behind Hyprland's
# FALLBACK (#16307). While an external display or a headless output is still
# there, the choice to run on it alone stands, and the docked poll reaches
# this every two seconds: it applies nothing, as a rule by connector name
# would turn back on a panel that a desc: rule turned off (#19176).
OMARCHY_TEST_OTHER_OUTPUT=FALLBACK \
  expect_sync "clamshell recovery turns a panel-disabled display back on once nothing external is connected" off - \
  'hl.monitor({ output = "eDP-1", disabled = false, mode = "preferred", position = "0x0", scale = 1.25 })' <<<"$internal_config"
OMARCHY_TEST_EXTERNAL_CONNECTED=true OMARCHY_TEST_EXTERNAL_ACTIVE=true OMARCHY_TEST_OTHER_OUTPUT=DP-1 \
  expect_sync "clamshell recovery leaves a panel-disabled display off while an external display is connected" off - \
  '!hl.monitor(' <<<"$internal_config"
OMARCHY_TEST_EXTERNAL_ACTIVE=true OMARCHY_TEST_OTHER_OUTPUT=HEADLESS-1 \
  expect_sync "clamshell recovery leaves a panel-disabled display off while a headless output is enabled" off - \
  '!hl.monitor(' <<<"$internal_config"

# A panel still off after removing the clamshell flag may be held off by
# a desc: rule added while the lid was closed.
mkdir -p "$state_dir"
printf 'hl.monitor({ output = "eDP-1", disabled = true })\n' >"$state_dir/internal-monitor-clamshell.lua"
OMARCHY_TEST_EXTERNAL_CONNECTED=true OMARCHY_TEST_EXTERNAL_ACTIVE=true OMARCHY_TEST_OTHER_OUTPUT=DP-1 \
  expect_sync "clamshell release preserves a panel still disabled beside an external display" off - \
  '!hl.monitor(' <<<"$internal_config"

# Closing the lid on a panel something else already turned off beside an
# external display does not make it the script's own, so opening the lid again
# applies no rule that would turn it back on (#19176).
rm -f "$state_dir/internal-monitor-clamshell.lua"
OMARCHY_TEST_CLAMSHELL=true OMARCHY_TEST_LAPTOP_CLOSED=true OMARCHY_TEST_EXTERNAL_CONNECTED=true OMARCHY_TEST_EXTERNAL_ACTIVE=true OMARCHY_TEST_OTHER_OUTPUT=DP-1 \
  expect_sync "clamshell leaves alone a panel already off when the lid closes" off - \
  '!hl.monitor(' <<<"$internal_config"
[[ ! -f $state_dir/internal-monitor-clamshell.lua ]] || fail "clamshell takes no flag for a panel already off"
OMARCHY_TEST_EXTERNAL_CONNECTED=true OMARCHY_TEST_EXTERNAL_ACTIVE=true OMARCHY_TEST_OTHER_OUTPUT=DP-1 \
  expect_sync "clamshell leaves a panel already off when the lid opens" off - \
  '!hl.monitor(' <<<"$internal_config"

# Super+Ctrl+Delete saves a manual choice. An unanswered query during a
# modeset must neither erase it nor re-enable the panel through scale sync.
manual="$state_dir/internal-monitor-disable.lua"
printf 'hl.monitor({ output = "eDP-1", disabled = true })\n' >"$manual"
: >"$eval_log"
for state in unknown true; do
  OMARCHY_TEST_EXTERNAL_ACTIVE=$state OMARCHY_TEST_INTERNAL_DISABLED=true run_clamshell
  [[ -f $manual && $(<"$manual") == 'hl.monitor({ output = "eDP-1", disabled = true })' && ! -s $eval_log ]] ||
    fail "manual panel disable survives external state $state without a wake or modeset" "$(<"$eval_log")"
done
# A confirmed unplug has to last through recovery's grace period before it
# clears the saved choice and wakes the display.
mkdir -p "$runtime_dir"
printf '%s\n' "$(( EPOCHSECONDS - 4 ))" >"$runtime_dir/omarchy-monitor-internal-disconnected"
: >"$eval_log"
OMARCHY_TEST_OTHER_OUTPUT=FALLBACK OMARCHY_TEST_INTERNAL_DISABLED=true run_clamshell
[[ ! -f $manual ]] && grep -Fq 'dispatch hl.dsp.dpms({ action = "enable" })' "$eval_log" ||
  fail "a confirmed unplug clears manual disable and wakes the display" "$(<"$eval_log")"
rm -f "$runtime_dir/omarchy-monitor-internal-disconnected"
pass "manual panel recovery waits for a confirmed unplug and clears it only after the grace period"

# A resume can relight the panel while the manual choice still stands. Both
# sync paths reapply that choice at runtime without reloading or waking.
printf 'hl.monitor({ output = "eDP-1", disabled = true })\n' >"$manual"
printf '%s\n' "$auto_config" >"$monitor_lua"
rm -f "$clamshell_flag" "$scale_state" "$internal_state"
for mode in clamshell open; do
  : >"$eval_log"
  if [[ $mode == clamshell ]]; then
    OMARCHY_TEST_CLAMSHELL=true OMARCHY_TEST_LAPTOP_CLOSED=true OMARCHY_TEST_EXTERNAL_ACTIVE=true \
      OMARCHY_TEST_INTERNAL_SCALE=2 run_clamshell
  else
    OMARCHY_TEST_CLAMSHELL=false OMARCHY_TEST_LAPTOP_CLOSED=false OMARCHY_TEST_EXTERNAL_ACTIVE=true \
      OMARCHY_TEST_INTERNAL_SCALE=2 run_clamshell
  fi
  [[ -f $manual ]] || fail "manual disable survives a relit-panel sync ($mode)" "$(<"$eval_log")"
  grep -Fx 'hl.monitor({ output = "eDP-1", disabled = true })' "$eval_log" >/dev/null &&
    ! grep -Eq '^(reload|dispatch hl\.dsp\.dpms|hl\.monitor\(\{ output = "eDP-1", mode)' "$eval_log" ||
    fail "manual disable reapplies at runtime without waking or reloading ($mode)" "$(<"$eval_log")"
done
rm -f "$manual"
pass "manual display disable reapplies after a wake relights the panel"

# The display panel's choices for the panel win over monitors.lua, as
# default/hypr/monitor-settings.lua applies them over it, so a scale chosen
# there isn't corrected back to the catch-all's on every idle-wake, and the
# panel comes back at its chosen mode and position.
settings_file="$home_dir/.local/state/omarchy/monitors/settings"
mkdir -p "${settings_file%/*}"
printf '%s\t%s\t%s\t%s\n' "2560x1600@60" "640x1440" "1.6" "eDP-1" >"$settings_file"
expect_sync "clamshell recovery keeps the scale chosen in the display panel" 1.6 - '!scale = ' <<<"$internal_config"
expect_sync "clamshell recovery brings the panel back as chosen in the display panel" off - \
  'mode = "2560x1600@60", position = "640x1440", scale = 1.6' <<<"$internal_config"

# With the panel's choices switched off, monitors.lua alone decides when the
# panel comes back, but a scale changed from the panel since lasts until reload
# rather than being corrected on every sync.
expect_sync "clamshell recovery follows monitors.lua when the panel's choices are off" off - \
  'mode = "preferred", position = "0x0", scale = 1.25' <<<"omarchy_monitor_panel_settings = false
$internal_config"
expect_sync "clamshell recovery leaves a panel-changed scale until reload when the panel's choices are off" 1.6 - \
  '!scale = ' <<<"omarchy_monitor_panel_settings = false
$internal_config"

# A switch inside a block comment spanning lines is commented out.
expect_sync "clamshell recovery ignores a switch inside a block comment" off - \
  'mode = "2560x1600@60", position = "640x1440", scale = 1.6' <<<"--[[
omarchy_monitor_panel_settings = false
]]
$internal_config"
rm -f "$settings_file"

# A closed lid must stay dark through an external standby dropout, a brief
# physical disconnect, or an undock; only opening the lid releases the hold.
clamshell_flag="$state_dir/internal-monitor-clamshell.lua"
printf '%s\n' "$auto_config" >"$monitor_lua"
rm -f "$scale_state" "$internal_state"

seed_clamshell_flag() {
  mkdir -p "$state_dir"
  printf 'hl.monitor({ output = "eDP-1", disabled = true })\n' >"$clamshell_flag"
}

seed_clamshell_flag
: >"$eval_log"
OMARCHY_TEST_CLAMSHELL=true OMARCHY_TEST_LAPTOP_CLOSED=true OMARCHY_TEST_INTERNAL_DISABLED=true \
  OMARCHY_TEST_EXTERNAL_ACTIVE=false run_clamshell
[[ -f $clamshell_flag && ! -s $eval_log ]] ||
  fail "a brief external standby dropout keeps the closed-lid hold" "$(<"$eval_log")"
pass "a brief external standby dropout keeps the closed-lid hold"

# Lid closed while the physical external display reports disconnected (so
# omarchy-hw-clamshell is false): an unlocked closed laptop still stays dark.
seed_clamshell_flag
: >"$eval_log"
OMARCHY_TEST_CLAMSHELL=false OMARCHY_TEST_LAPTOP_CLOSED=true OMARCHY_TEST_INTERNAL_DISABLED=true \
  OMARCHY_TEST_EXTERNAL_ACTIVE=false run_clamshell
[[ -f $clamshell_flag && ! -s $eval_log ]] ||
  fail "a closed laptop keeps its display off when the last external disconnects" "$(<"$eval_log")"
pass "a closed laptop keeps its display off when the last external disconnects"

OMARCHY_TEST_CLAMSHELL=true OMARCHY_TEST_LAPTOP_CLOSED=true OMARCHY_TEST_INTERNAL_DISABLED=true \
  OMARCHY_TEST_EXTERNAL_ACTIVE=true run_clamshell
[[ -f $clamshell_flag && ! -s $eval_log ]] ||
  fail "an external display returning keeps clamshell mode" "$(<"$eval_log")"
pass "an external display returning keeps clamshell mode"

# Opening the lid is the confirmed release: the flag goes, the panel comes
# back and DPMS is enabled.
seed_clamshell_flag
: >"$eval_log"
OMARCHY_TEST_CLAMSHELL=false OMARCHY_TEST_LAPTOP_CLOSED=false OMARCHY_TEST_INTERNAL_DISABLED=true \
  OMARCHY_TEST_EXTERNAL_ACTIVE=false OMARCHY_TEST_OTHER_OUTPUT=FALLBACK run_clamshell
[[ ! -f $clamshell_flag ]] && grep -Fq 'reload' "$eval_log" &&
  grep -Fq 'disabled = false' "$eval_log" &&
  grep -Fq 'dispatch hl.dsp.dpms({ action = "enable", monitor = "eDP-1" })' "$eval_log" ||
  fail "opening the lid releases the clamshell hold" "$(<"$eval_log")"
pass "opening the lid releases the clamshell hold"

# An unanswered compositor query must leave the clamshell hold untouched
# rather than releasing the panel.
seed_clamshell_flag
: >"$eval_log"
OMARCHY_TEST_CLAMSHELL=true OMARCHY_TEST_LAPTOP_CLOSED=true OMARCHY_TEST_INTERNAL_DISABLED=true \
  OMARCHY_TEST_EXTERNAL_ACTIVE=unknown run_clamshell
[[ -f $clamshell_flag && ! -s $eval_log ]] ||
  fail "an unanswered query during clamshell sync keeps the hold" "$(<"$eval_log")"
pass "an unanswered query during clamshell sync keeps the hold"

# Locked or blanked displays are standby, not an unplug: keep the closed-lid
# hold dark and do not wake the panel.
for state in locked blanked; do
  seed_clamshell_flag
  : >"$eval_log"
  if [[ $state == locked ]]; then
    OMARCHY_TEST_CLAMSHELL=true OMARCHY_TEST_LAPTOP_CLOSED=true OMARCHY_TEST_INTERNAL_DISABLED=true \
      OMARCHY_TEST_LOCKED=0 OMARCHY_TEST_EXTERNAL_ACTIVE=false run_clamshell
  else
    OMARCHY_TEST_CLAMSHELL=true OMARCHY_TEST_LAPTOP_CLOSED=true OMARCHY_TEST_INTERNAL_DISABLED=false \
      OMARCHY_TEST_INTERNAL_SCALE=2 OMARCHY_TEST_DPMS=false OMARCHY_TEST_EXTERNAL_ACTIVE=false run_clamshell
  fi
  [[ -f $clamshell_flag ]] && ! grep -Eq '^(reload|dispatch)' "$eval_log" &&
    ! grep -Fq 'disabled = false' "$eval_log" ||
    fail "a $state desktop does not release the clamshell hold" "$(<"$eval_log")"
done
pass "a locked or DPMS-blanked desktop does not release the clamshell hold"

# Releasing the clamshell flag while a manual disable survives must not wake
# the panel; recovery or an explicit wake alone clears that manual choice.
seed_clamshell_flag
printf 'hl.monitor({ output = "eDP-1", disabled = true })\n' >"$manual"
rm -f "$internal_state"
: >"$eval_log"
OMARCHY_TEST_CLAMSHELL=false OMARCHY_TEST_LAPTOP_CLOSED=false OMARCHY_TEST_INTERNAL_DISABLED=true \
  OMARCHY_TEST_EXTERNAL_ACTIVE=false run_clamshell
[[ ! -f $clamshell_flag && -f $manual ]] && grep -Fq 'reload' "$eval_log" &&
  ! grep -Fq 'dispatch hl.dsp.dpms' "$eval_log" &&
  ! grep -Fq 'hl.monitor(' "$eval_log" ||
  fail "releasing clamshell while manually disabled only drops the clamshell flag" "$(<"$eval_log")"
pass "releasing clamshell while manually disabled does not wake the panel"

# An explicit wake while an external is still active or the compositor cannot
# answer must keep the saved manual disable.
for state in true unknown; do
  : >"$eval_log"
  OMARCHY_MONITOR_WAKE=1 OMARCHY_TEST_CLAMSHELL=false OMARCHY_TEST_LAPTOP_CLOSED=false \
    OMARCHY_TEST_INTERNAL_DISABLED=true OMARCHY_TEST_EXTERNAL_ACTIVE=$state run_clamshell
  [[ -f $manual ]] && ! grep -Fq 'disabled = false' "$eval_log" ||
    fail "an explicit wake does not clear manual disable with external state $state" "$(<"$eval_log")"
done
pass "an explicit wake keeps manual disable while an external may be active"

# A connected external that is only blanked/held by the lock or renegotiating
# its link must not lose the external-only preference.
: >"$eval_log"
OMARCHY_MONITOR_WAKE=1 OMARCHY_TEST_CLAMSHELL=false OMARCHY_TEST_LAPTOP_CLOSED=false \
  OMARCHY_TEST_INTERNAL_DISABLED=true OMARCHY_TEST_EXTERNAL_ACTIVE=false \
  OMARCHY_TEST_EXTERNAL_CONNECTED=true run_clamshell
[[ -f $manual ]] && ! grep -Fq 'disabled = false' "$eval_log" ||
  fail "an explicit wake keeps manual disable while a connected external is inactive" "$(<"$eval_log")"
pass "an explicit wake keeps manual disable while a connected external is inactive"

# A wake with the lid still closed must not clear the manual disable.
: >"$eval_log"
OMARCHY_MONITOR_WAKE=1 OMARCHY_TEST_CLAMSHELL=false OMARCHY_TEST_LAPTOP_CLOSED=true \
  OMARCHY_TEST_INTERNAL_DISABLED=true OMARCHY_TEST_EXTERNAL_ACTIVE=false run_clamshell
[[ -f $manual ]] && ! grep -Fq 'disabled = false' "$eval_log" ||
  fail "an explicit wake cannot clear manual disable through a closed lid" "$(<"$eval_log")"
pass "an explicit wake cannot clear manual disable through a closed lid"

# Opening a locked laptop after unplugging the only external must show the
# unlock screen even with the manual disable set.
: >"$eval_log"
OMARCHY_MONITOR_WAKE=1 OMARCHY_TEST_LOCKED=0 OMARCHY_TEST_CLAMSHELL=false \
  OMARCHY_TEST_LAPTOP_CLOSED=false OMARCHY_TEST_EXTERNAL_ACTIVE=false \
  OMARCHY_TEST_INTERNAL_DISABLED=true OMARCHY_TEST_OTHER_OUTPUT=FALLBACK run_clamshell
[[ ! -f $manual ]] && grep -Fq 'disabled = false' "$eval_log" &&
  grep -Fq 'dispatch hl.dsp.dpms({ action = "enable", monitor = "eDP-1" })' "$eval_log" ||
  fail "an explicit wake with manual disable lights the panel for the unlock screen" "$(<"$eval_log")"
pass "an explicit wake with manual disable lights the panel for the unlock screen"

: >"$eval_log"
OMARCHY_TEST_LOCKED=0 OMARCHY_TEST_EXTERNAL_ACTIVE=false OMARCHY_TEST_INTERNAL_DISABLED=true \
  OMARCHY_TEST_OTHER_OUTPUT=FALLBACK run_clamshell
[[ ! -f $manual ]] && grep -Fq 'disabled = false' "$eval_log" ||
  fail "a subsequent sync keeps the wake unlock panel lit" "$(<"$eval_log")"
pass "a subsequent sync keeps the wake unlock panel lit"

# Manual disable still survives a later non-wake sync with an active external.
printf 'hl.monitor({ output = "eDP-1", disabled = true })\n' >"$manual"
: >"$eval_log"
OMARCHY_TEST_EXTERNAL_ACTIVE=true OMARCHY_TEST_INTERNAL_DISABLED=false OMARCHY_TEST_INTERNAL_SCALE=2 \
  OMARCHY_TEST_OTHER_OUTPUT=DP-1 run_clamshell
[[ -f $manual ]] && grep -Fx 'hl.monitor({ output = "eDP-1", disabled = true })' "$eval_log" >/dev/null &&
  ! grep -Fq 'disabled = false' "$eval_log" ||
  fail "an active external display keeps the manual disable applied" "$(<"$eval_log")"
pass "an active external display keeps the manual disable applied"

# Closing the lid keeps the panel dark with the manual disable intact, even
# when the wake path is what invokes the sync.
: >"$eval_log"
OMARCHY_MONITOR_WAKE=1 OMARCHY_TEST_CLAMSHELL=true OMARCHY_TEST_LAPTOP_CLOSED=true OMARCHY_TEST_INTERNAL_DISABLED=false \
  OMARCHY_TEST_INTERNAL_SCALE=2 OMARCHY_TEST_EXTERNAL_ACTIVE=true run_clamshell
[[ -f $manual ]] && ! grep -Fq 'disabled = false' "$eval_log" &&
  grep -Fx 'hl.monitor({ output = "eDP-1", disabled = true })' "$eval_log" >/dev/null ||
  fail "closing the lid keeps the manual disable dark through a wake" "$(<"$eval_log")"
pass "closing the lid keeps the manual disable dark through a wake"

# omarchy-system-wake is the explicit path: it marks its clamshell sync so a
# lid-open wake with no external can release the manual disable.
wake_bin="$test_tmp/wake-bin"
mkdir -p "$wake_bin"
wake_log="$test_tmp/wake-env.log"
cat >"$wake_bin/omarchy-hyprland-monitor-clamshell" <<'SH'
#!/bin/bash
printf '%s\n' "${OMARCHY_MONITOR_WAKE:-}" >"$OMARCHY_TEST_WAKE_LOG"
SH
for command in omarchy-brightness-display omarchy-brightness-keyboard; do
  printf '#!/bin/bash\nexit 0\n' >"$wake_bin/$command"
done
chmod +x "$wake_bin"/*
PATH="$wake_bin:$PATH" OMARCHY_TEST_WAKE_LOG="$wake_log" "$ROOT/bin/omarchy-system-wake"
[[ $(<"$wake_log") == 1 ]] ||
  fail "omarchy-system-wake marks the clamshell sync as an explicit wake" "$(<"$wake_log")"
pass "omarchy-system-wake marks the clamshell sync as an explicit wake"

rm -f "$manual" "$clamshell_flag" "$internal_state"
