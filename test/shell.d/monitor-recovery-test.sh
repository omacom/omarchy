#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_command jq

external_tmp=$(mktemp -d)
trap 'rm -rf "$external_tmp"' EXIT
cat >"$external_tmp/hyprctl" <<'SH'
#!/bin/bash
case $1 in
  monitors)
    if [[ -n ${OMARCHY_TEST_HYPRCTL_FAIL:-} ]]; then
      exit 1
    fi
    if [[ -f ${OMARCHY_TEST_WAITED:-}.again ]]; then
      printf '%s\n' "${OMARCHY_TEST_LATE_MONITORS:-$OMARCHY_TEST_MONITORS_AFTER_WAIT}"
    elif [[ -f ${OMARCHY_TEST_WAITED:-} ]]; then
      printf '%s\n' "$OMARCHY_TEST_MONITORS_AFTER_WAIT"
    else
      printf '%s\n' "$OMARCHY_TEST_MONITORS"
    fi
    ;;
  -j) printf '%s\n' "$OMARCHY_TEST_ACTIVE" ;;
  dispatch | eval) touch "$OMARCHY_TEST_WOKE" ;;
esac
SH
chmod +x "$external_tmp/hyprctl"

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

test_home="$external_tmp/home"
flag="$test_home/.local/state/omarchy/toggles/hypr/internal-monitor-disable.lua"
mkdir -p "$(dirname "$flag")"
cat >"$external_tmp/sleep" <<'SH'
#!/bin/bash
[[ -f $OMARCHY_TEST_WAITED ]] && touch "$OMARCHY_TEST_WAITED.again"
printf '%s\n' "$1" >"$OMARCHY_TEST_WAITED"
if [[ ${OMARCHY_TEST_DISPLAY_TURNED_ON:-} == "1" ]]; then
  rm -f "$OMARCHY_TEST_DISPLAY_FLAG"
fi
SH
for command in omarchy-restart-hyprctl omarchy-brightness-display omarchy-brightness-keyboard; do
  printf '#!/bin/bash\n:\n' >"$external_tmp/$command"
done
cat >"$external_tmp/omarchy-shell" <<'SH'
#!/bin/bash
[[ $* == "lock status" ]] || exit 1
printf '{"blanked":%s}\n' "${OMARCHY_TEST_BLANKED:-true}"
SH
chmod +x "$external_tmp/sleep" "$external_tmp"/omarchy-*

locked='[{"name":"FALLBACK","solitaryBlockedBy":["LOCK"]}]'
mkdir -p "$external_tmp/lid/LID0"
echo open >"$external_tmp/lid/LID0/state"

undocked='[{"name":"eDP-1","disabled":true},{"name":"FALLBACK","disabled":false}]'
docked='[{"name":"eDP-1","disabled":true},{"name":"HDMI-A-1","disabled":false}]'
waited="$external_tmp/waited"
woke="$external_tmp/woke"

recover() {
  printf 'hl.monitor({ output = "eDP-1", disabled = true })\n' >"$flag"
  rm -f "$waited" "$waited.again" "$woke"
  local after=$1
  shift
  (( $# )) || set -- omarchy-hyprland-monitor-internal recover
  HOME="$test_home" PATH="$external_tmp:$ROOT/bin:$PATH" OMARCHY_PATH="$ROOT" \
    OMARCHY_DRM_PATH="$external_tmp/drm" \
    OMARCHY_TEST_MONITORS="$undocked" OMARCHY_TEST_MONITORS_AFTER_WAIT="$after" \
    OMARCHY_TEST_ACTIVE="${active:-$undocked}" OMARCHY_ACPI_LID_PATH="$external_tmp/lid" \
    OMARCHY_TEST_WAITED="$waited" OMARCHY_TEST_WOKE="$woke" OMARCHY_TEST_DISPLAY_FLAG="$flag" \
    "$@"
}

recover "$docked"
[[ -f $flag && ! -e $woke ]] || fail "transient HDMI dropout cleared Laptop Display Off or woke displays"
awk '$1 > 1.15 { settled = 1 } END { exit !settled }' "$waited" || fail "recheck came before HDMI could return"
pass "transient HDMI dropout keeps Laptop Display Off"

recover "$undocked"
[[ -f $waited && ! -e $waited.again && ! -e $flag && -f $woke ]] || fail "real unplug did not restore the display after one wait"
pass "real unplug restores the laptop display after the wait"

active=$locked recover "$undocked" omarchy-hyprland-monitor-clamshell
[[ -f $flag && ! -e $woke ]] || fail "locked standby lost the panel setting or enabled it through scale sync"
active='[{"name":"eDP-1","dpmsStatus":false}]' recover "$undocked"
[[ -f $flag && ! -e $woke ]] || fail "recovery woke a blanked panel"
pass "passive recovery leaves locked or blanked displays alone"

OMARCHY_TEST_BLANKED=false active=$locked recover "$undocked" omarchy-hyprland-monitor-clamshell
[[ -f $waited && ! -e $flag && -f $woke ]] || fail "unplugging a lit lock screen left no unlock screen"
pass "unplugging a lit lock screen restores the laptop panel without another wake"

active=$locked recover "$docked" omarchy-system-wake
[[ -f $flag && ! -e $woke ]] || fail "wake during a dropout lost Laptop Display Off"
active=$locked recover "$undocked" omarchy-system-wake
[[ -f $waited && ! -e $flag && -f $woke ]] || fail "wake after undocking left no unlock screen"
echo closed >"$external_tmp/lid/LID0/state"
active=$locked recover "$undocked" omarchy-system-wake
[[ -f $flag && ! -e $woke ]] || fail "wake lit the closed laptop"
echo open >"$external_tmp/lid/LID0/state"
pass "explicit wake restores the unlock screen only after a confirmed unplug with the lid open"

mkdir -p "$external_tmp/drm/card0-HDMI-A-1"
echo connected >"$external_tmp/drm/card0-HDMI-A-1/status"
OMARCHY_TEST_LATE_MONITORS="$docked" active=$locked recover "$undocked" omarchy-system-wake
[[ -f $flag && ! -e $woke ]] || fail "slow HDMI wake cleared Laptop Display Off"
active=$locked recover "$undocked" omarchy-system-wake
[[ ! -e $flag && -f $woke ]] || fail "connected but inactive HDMI left no unlock screen"
echo disconnected >"$external_tmp/drm/card0-HDMI-A-1/status"
pass "wake gives a connected HDMI display another chance before restoring the laptop panel"

recover 'not-json'
[[ -f $flag && ! -e $woke ]] || fail "unanswered monitor recheck cleared Laptop Display Off or woke displays"
pass "unanswered monitor recheck keeps Laptop Display Off"

OMARCHY_TEST_DISPLAY_TURNED_ON=1 recover "$undocked"
[[ ! -e $flag && ! -e $woke ]] || fail "recovery woke displays after the user already turned the panel on"
pass "recovery leaves an already restored laptop display alone"

mirror="$external_tmp/.local/state/omarchy/toggles/hypr/internal-monitor-mirror.lua"
mkdir -p "$(dirname "$mirror")"
echo "saved" >"$mirror"
printf '#!/bin/bash\necho reload >>"$HOME/reloads"\n' >"$external_tmp/omarchy-restart-hyprctl"
chmod +x "$external_tmp/omarchy-restart-hyprctl"

recover_mirror() {
  HOME="$external_tmp" PATH="$external_tmp:$ROOT/bin:$PATH" OMARCHY_TEST_MONITORS="$1" \
    "$ROOT/bin/omarchy-hyprland-monitor-internal-mirror" recover
}

OMARCHY_TEST_HYPRCTL_FAIL=1 recover_mirror ''
recover_mirror '[{"name":"HDMI-A-1","disabled":false}]'
[[ -f $mirror && $(<"$mirror") == "saved" && ! -e $external_tmp/reloads ]] ||
  fail "mirror recovery keeps the rule when Hyprland is unreachable or still sees an external monitor"
recover_mirror '[{"name":"FALLBACK","disabled":false}]'
[[ ! -e $mirror && -s $external_tmp/reloads ]] || fail "mirror recovery clears the rule after a confirmed unplug"
pass "mirror recovery waits for a confirmed unplug"
