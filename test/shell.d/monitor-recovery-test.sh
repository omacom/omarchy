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
printf '%s\n' "$OMARCHY_TEST_MONITORS"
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

# With the lid closed and the cable still connected, losing one monitor reply
# must not remove the clamshell rule and recreate it on the next poll (#9368).
mkdir -p "$external_tmp/lid/LID" "$external_tmp/drm/card0-DP-1"
echo 'state: closed' >"$external_tmp/lid/LID/state"
echo connected >"$external_tmp/drm/card0-DP-1/status"
clamshell="${mirror%/*}/internal-monitor-clamshell.lua"
docked='[{"name":"eDP-1","disabled":true},{"name":"DP-1","disabled":false}]'

sync_clamshell() {
  HOME="$external_tmp" XDG_STATE_HOME="$external_tmp/.local/state" \
    OMARCHY_ACPI_LID_PATH="$external_tmp/lid" OMARCHY_DRM_PATH="$external_tmp/drm" \
    PATH="$external_tmp:$ROOT/bin:$PATH" OMARCHY_TEST_MONITORS="$1" "$ROOT/bin/omarchy-hyprland-monitor-clamshell"
}

sync_clamshell "$docked"
[[ -s $clamshell ]] || fail "clamshell mode disables the panel while docked"
: >"$external_tmp/reloads"
OMARCHY_TEST_HYPRCTL_FAIL=1 sync_clamshell ''
sync_clamshell ''
sync_clamshell "$docked"
[[ -s $clamshell && ! -s $external_tmp/reloads ]] ||
  fail "a missed monitor query must not cycle the panel while docked"
sync_clamshell '[{"name":"eDP-1","disabled":true},{"name":"FALLBACK","disabled":false}]'
[[ ! -e $clamshell && -s $external_tmp/reloads ]] ||
  fail "clamshell recovery restores the panel when no external display is active"

sync_clamshell "$docked"
: >"$external_tmp/reloads"
echo 'state: open' >"$external_tmp/lid/LID/state"
OMARCHY_TEST_HYPRCTL_FAIL=1 sync_clamshell ''
[[ ! -e $clamshell && -s $external_tmp/reloads ]] ||
  fail "opening the lid clears the clamshell rule even when Hyprland cannot answer"
pass "clamshell recovery keeps the panel off across missed monitor queries"
