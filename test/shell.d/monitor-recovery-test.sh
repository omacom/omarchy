#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_command jq

external_tmp=$(mktemp -d)
trap 'rm -rf "$external_tmp"' EXIT
cat >"$external_tmp/hyprctl" <<'SH'
#!/bin/bash
if [[ -n ${OMARCHY_TEST_HYPRCTL_FAIL:-} ]]; then
  exit 1
fi
case "$1 $2" in
  "monitors all")
    printf '%s\n' "$OMARCHY_TEST_MONITORS"
    ;;
  dispatch*)
    [[ -n ${OMARCHY_TEST_WAKE_LOG:-} ]] && printf '%s\n' "$2" >>"$OMARCHY_TEST_WAKE_LOG"
    ;;
esac
SH
cat >"$external_tmp/omarchy-hyprland-session-locked" <<'SH'
#!/bin/bash
case ${OMARCHY_TEST_LOCKED:-1} in
  0) exit 0 ;;
  1) exit 1 ;;
  *) exit 2 ;;
esac
SH
cat >"$external_tmp/omarchy-restart-hyprctl" <<'SH'
#!/bin/bash
printf 'reload\n' >>"$HOME/reloads"
SH
chmod +x "$external_tmp/hyprctl" "$external_tmp/omarchy-hyprland-session-locked" "$external_tmp/omarchy-restart-hyprctl"

external_active() {
  PATH="$external_tmp:$PATH" OMARCHY_TEST_MONITORS="$1" "$ROOT/bin/omarchy-hyprland-monitor-external-active"
}

external_active '[{"name":"eDP-1","disabled":true},{"name":"HDMI-A-1","disabled":false}]' ||
  fail "active external monitor helper sees a connected external monitor"

# Unplugging the last external monitor while the panel is off leaves Hyprland's
# FALLBACK placeholder behind, which must exit 1 (confirmed undocked).
rc=0
external_active '[{"name":"eDP-1","disabled":true},{"name":"FALLBACK","disabled":false}]' || rc=$?
(( rc == 1 )) || fail "active external monitor helper ignores Hyprland's FALLBACK output" "got=$rc"
pass "active external monitor helper ignores Hyprland's FALLBACK output"

# Unanswered, non-array, or malformed compositor replies exit 2 so callers can
# distinguish a transient Hyprland IPC miss from a genuinely undocked session.
for bad in 'not-json' '[] trailing-garbage' '{}'; do
  rc=0
  external_active "$bad" || rc=$?
  (( rc == 2 )) || fail "malformed monitor payload exits 2: $bad" "got=$rc"
done

rc=0
OMARCHY_TEST_HYPRCTL_FAIL=1 external_active '' || rc=$?
(( rc == 2 )) || fail "unreachable hyprctl exits 2" "got=$rc"
pass "active external monitor helper exits 2 on unanswered or malformed queries"

internal_home="$external_tmp/internal-home"
internal_runtime="$external_tmp/internal-runtime"
internal_flag="$internal_home/.local/state/omarchy/toggles/hypr/internal-monitor-disable.lua"
internal_state="$internal_runtime/omarchy-monitor-internal-disconnected"
wake_log="$external_tmp/wake.log"
mkdir -p "$(dirname "$internal_flag")" "$internal_runtime"

seed_internal_flag() {
  mkdir -p "$(dirname "$internal_flag")"
  printf 'hl.monitor({ output = "eDP-1", disabled = true })\n' >"$internal_flag"
}

run_internal_recover() {
  local monitors="$1"
  HOME="$internal_home" XDG_RUNTIME_DIR="$internal_runtime" \
    PATH="$external_tmp:$ROOT/bin:$PATH" OMARCHY_TEST_MONITORS="$monitors" \
    OMARCHY_TEST_WAKE_LOG="$wake_log" OMARCHY_TEST_LOCKED="${OMARCHY_TEST_LOCKED:-1}" \
    OMARCHY_TEST_HYPRCTL_FAIL="${OMARCHY_TEST_HYPRCTL_FAIL:-}" \
    "$ROOT/bin/omarchy-hyprland-monitor-internal" recover
}

undocked='[{"name":"eDP-1","disabled":true},{"name":"FALLBACK","disabled":false,"dpmsStatus":true}]'
docked='[{"name":"eDP-1","disabled":true},{"name":"HDMI-A-1","disabled":false,"dpmsStatus":true}]'
blanked='[{"name":"eDP-1","disabled":false,"dpmsStatus":false},{"name":"HDMI-A-1","disabled":false,"dpmsStatus":false}]'

# A brief wake-time HPD dropout looks like an unplug for about a second. Record
# the first absence without clearing the saved choice; reconnecting cancels it.
seed_internal_flag
rm -f "$internal_state" "$wake_log"
run_internal_recover "$undocked"
[[ -f $internal_flag && -f $internal_state && ! -s $wake_log ]] ||
  fail "a brief external disconnect preserves the manual display disable"
pass "a brief external disconnect preserves the manual display disable"

run_internal_recover "$docked"
[[ -f $internal_flag && ! -f $internal_state && ! -s $wake_log ]] ||
  fail "reconnecting cancels pending manual display recovery"
pass "reconnecting cancels pending manual display recovery"

# An unanswered query during logout, reboot, a reload, or a modeset must never
# be read as an unplug. A pending timer survives it untouched as well.
printf '%s\n' "$(( EPOCHSECONDS - 4 ))" >"$internal_state"
rm -f "$wake_log"
OMARCHY_TEST_HYPRCTL_FAIL=1 run_internal_recover ''
[[ -f $internal_flag && -f $internal_state && ! -s $wake_log ]] ||
  fail "an unanswered query during teardown leaves the flag and pending recovery intact"
pass "an unanswered query during teardown leaves the flag and pending recovery intact"

# Time spent locked or blanked is not evidence of an unplug. Discard a pending
# absence rather than firing it with a stale timestamp once the lock lifts.
printf '%s\n' "$(( EPOCHSECONDS - 4 ))" >"$internal_state"
rm -f "$wake_log"
OMARCHY_TEST_LOCKED=0 run_internal_recover "$undocked"
[[ -f $internal_flag && ! -f $internal_state && ! -s $wake_log ]] ||
  fail "a locked session does not clear the flag or wake the display"
pass "a locked session does not clear the flag or wake the display"

printf '%s\n' "$(( EPOCHSECONDS - 4 ))" >"$internal_state"
rm -f "$wake_log"
run_internal_recover "$blanked"
[[ -f $internal_flag && ! -f $internal_state && ! -s $wake_log ]] ||
  fail "a DPMS-blanked display does not count as an unplug"
pass "a DPMS-blanked display does not count as an unplug"

# A lasting unplug on an unlocked, lit desktop clears the flag and wakes once
# the absence has lasted the grace period.
printf '%s\n' "$(( EPOCHSECONDS - 4 ))" >"$internal_state"
rm -f "$wake_log"
run_internal_recover "$undocked"
[[ ! -e $internal_flag && ! -f $internal_state && -s $wake_log ]] ||
  fail "a lasting confirmed unplug clears the manual flag and wakes the display"
pass "a lasting confirmed unplug clears the manual flag and wakes the display"

# A stale or future timestamp starts a fresh grace period instead of acting.
seed_internal_flag
printf '%s\n' "$(( EPOCHSECONDS + 30 ))" >"$internal_state"
rm -f "$wake_log"
run_internal_recover "$undocked"
[[ -f $internal_flag && -s $internal_state && ! -s $wake_log ]] ||
  fail "a future timestamp is discarded without clearing the flag"
pass "a future timestamp is discarded without clearing the flag"

printf '%s\n' "$(( EPOCHSECONDS - 120 ))" >"$internal_state"
run_internal_recover "$undocked"
[[ -f $internal_flag && -s $internal_state && ! -s $wake_log ]] ||
  fail "a stale timestamp starts a fresh grace period"
pass "a stale timestamp starts a fresh grace period"

mirror_home="$external_tmp/mirror-home"
mirror_runtime="$external_tmp/mirror-runtime"
mirror_flag="$mirror_home/.local/state/omarchy/toggles/hypr/internal-monitor-mirror.lua"
mirror_state="$mirror_runtime/omarchy-monitor-mirror-disconnected"
mkdir -p "$(dirname "$mirror_flag")" "$mirror_runtime"
printf 'hl.monitor({ output = "HDMI-A-1", mirror = "eDP-1" })\n' >"$mirror_flag"

run_mirror() {
  local monitors="$1"
  shift
  HOME="$mirror_home" XDG_RUNTIME_DIR="$mirror_runtime" \
    PATH="$external_tmp:$ROOT/bin:$PATH" OMARCHY_TEST_MONITORS="$monitors" \
    OMARCHY_TEST_LOCKED="${OMARCHY_TEST_LOCKED:-1}" \
    OMARCHY_TEST_HYPRCTL_FAIL="${OMARCHY_TEST_HYPRCTL_FAIL:-}" \
    "$ROOT/bin/omarchy-hyprland-monitor-internal-mirror" "${1:-recover}"
}

no_external='[{"name":"eDP-1","disabled":false,"dpmsStatus":true},{"name":"FALLBACK","disabled":false,"dpmsStatus":true}]'
connected='[{"name":"eDP-1","disabled":false,"dpmsStatus":true},{"name":"HDMI-A-1","disabled":false,"dpmsStatus":true}]'
mirror_blanked='[{"name":"eDP-1","disabled":false,"dpmsStatus":false},{"name":"FALLBACK","disabled":false,"dpmsStatus":false}]'
rm -f "$mirror_state" "$mirror_home/reloads"
run_mirror "$no_external"
[[ -f $mirror_flag && -s $mirror_state && ! -e $mirror_home/reloads ]] ||
  fail "a brief external disconnect preserves mirroring"
pass "a brief external disconnect preserves mirroring"

printf '%s\n' "$(( EPOCHSECONDS - 4 ))" >"$mirror_state"
run_mirror "$connected"
[[ -f $mirror_flag && ! -f $mirror_state && ! -e $mirror_home/reloads ]] ||
  fail "reconnecting cancels pending mirror recovery"
pass "reconnecting cancels pending mirror recovery"

# Locked or blanked displays are standby, not an unplug. Preserve mirroring and
# discard the pending absence rather than firing it stale after unlock.
printf '%s\n' "$(( EPOCHSECONDS - 4 ))" >"$mirror_state"
rm -f "$mirror_home/reloads"
OMARCHY_TEST_LOCKED=0 run_mirror "$no_external"
[[ -f $mirror_flag && ! -f $mirror_state && ! -e $mirror_home/reloads ]] ||
  fail "a locked session preserves mirroring"
pass "a locked session preserves mirroring"

printf '%s\n' "$(( EPOCHSECONDS - 4 ))" >"$mirror_state"
rm -f "$mirror_home/reloads"
run_mirror "$mirror_blanked"
[[ -f $mirror_flag && ! -f $mirror_state && ! -e $mirror_home/reloads ]] ||
  fail "a DPMS-blanked display preserves mirroring"
pass "a DPMS-blanked display preserves mirroring"

printf '%s\n' "$(( EPOCHSECONDS - 4 ))" >"$mirror_state"
rm -f "$mirror_home/reloads"
OMARCHY_TEST_HYPRCTL_FAIL=1 run_mirror ''
[[ -f $mirror_flag && -f $mirror_state && ! -e $mirror_home/reloads ]] ||
  fail "an unanswered query preserves mirroring and its pending recovery"
pass "an unanswered query preserves mirroring and its pending recovery"

printf '%s\n' "$(( EPOCHSECONDS - 4 ))" >"$mirror_state"
rm -f "$mirror_home/reloads"
run_mirror "$connected" on
[[ -f $mirror_flag && ! -f $mirror_state ]] ||
  fail "explicit mirror on cancels a pending recovery"
rm -f "$mirror_home/reloads"
run_mirror "$no_external"
[[ -f $mirror_flag && -s $mirror_state && ! -e $mirror_home/reloads ]] ||
  fail "explicit mirror on resets the next disconnect's grace period"
pass "explicit mirror on cancels pending recovery"

replacement='[{"name":"eDP-1","disabled":false},{"name":"DP-2","disabled":false},{"name":"HDMI-A-2","disabled":false,"mirrorOf":"eDP-1"},{"name":"DP-3","disabled":true},{"name":"FALLBACK","disabled":false}]'
run_mirror "$replacement" on
for output in DP-2 HDMI-A-2; do
  grep -F "output = \"$output\"" "$mirror_flag" >/dev/null ||
    fail "mirror on refreshes a retained rule for $output"
done
! grep -E 'HDMI-A-1|DP-3|FALLBACK' "$mirror_flag" >/dev/null ||
  fail "mirror on drops absent and disabled outputs"
pass "mirror on refreshes rules for the current active outputs"

printf '%s\n' "$(( EPOCHSECONDS - 4 ))" >"$mirror_state"
rm -f "$mirror_home/reloads"
run_mirror "$no_external"
[[ ! -f $mirror_flag && ! -f $mirror_state && -s $mirror_home/reloads ]] ||
  fail "a lasting disconnect clears the mirror rule after the grace period"
pass "a lasting disconnect clears the mirror rule after the grace period"

# omarchy-hw-recover-internal-monitor clears both the manual disable toggle and
# the clamshell toggle when no external display is connected (#20169), including
# empty husks, and leaves both when one is connected.
recover_tmp=$(mktemp -d)
trap 'rm -rf "$external_tmp" "$recover_tmp"' EXIT
mkdir -p "$recover_tmp/home/.local/state/omarchy/toggles/hypr" \
  "$recover_tmp/drm/card0-eDP-1" "$recover_tmp/drm/card1-DP-1"
printf disconnected >"$recover_tmp/drm/card0-eDP-1/status"

recover() {
  PATH="$ROOT/bin:$PATH" HOME="$recover_tmp/home" OMARCHY_DRM_PATH="$recover_tmp/drm" \
    "$ROOT/bin/omarchy-hw-recover-internal-monitor"
}

toggles_home="$recover_tmp/home/.local/state/omarchy/toggles/hypr"

printf 'hl.monitor({ output = "eDP-1", disabled = true })\n' >"$toggles_home/internal-monitor-clamshell.lua"
recover
if [[ -f $toggles_home/internal-monitor-clamshell.lua ]]; then
  fail "recovery clears a clamshell toggle left by a lid-closed shutdown"
fi
pass "recovery clears a clamshell toggle left by a lid-closed shutdown"

: >"$toggles_home/internal-monitor-clamshell.lua"
: >"$toggles_home/internal-monitor-disable.lua"
recover
if [[ -f $toggles_home/internal-monitor-clamshell.lua || -f $toggles_home/internal-monitor-disable.lua ]]; then
  fail "recovery clears both toggles with no external display connected, including empty husks"
fi
pass "recovery clears both toggles with no external display connected"

printf x >"$toggles_home/internal-monitor-clamshell.lua"
printf x >"$toggles_home/internal-monitor-disable.lua"
printf connected >"$recover_tmp/drm/card1-DP-1/status"
recover
if [[ ! -f $toggles_home/internal-monitor-clamshell.lua || ! -f $toggles_home/internal-monitor-disable.lua ]]; then
  fail "recovery keeps both toggles while an external display is connected"
fi
pass "recovery keeps both toggles while an external display is connected"

rm -f "$toggles_home/internal-monitor-clamshell.lua" "$toggles_home/internal-monitor-disable.lua"
printf disconnected >"$recover_tmp/drm/card1-DP-1/status"
recover
pass "recovery succeeds with no toggles present"
