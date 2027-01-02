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
if [[ $* == "monitors -j" && -n ${OMARCHY_TEST_ACTIVE_MONITORS:-} ]]; then
  printf '%s\n' "$OMARCHY_TEST_ACTIVE_MONITORS"
  exit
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
for bad in 'not-json' '[] trailing-garbage' '{}' '[{"name":"","disabled":false}]' '[{"name":"DP-1","disabled":"false"}]'; do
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

OMARCHY_TEST_ACTIVE_MONITORS='[{"name":"eDP-1","disabled":false}]' \
  recover_mirror '[{"name":"eDP-1","disabled":false},{"name":"DP-1","disabled":false,"mirrorOf":"0"}]'
OMARCHY_TEST_HYPRCTL_FAIL=1 recover_mirror ''
recover_mirror '[{"name":"eDP-1","disabled":false},{"name":"DP-1"}]'
recover_mirror '[{"name":"HDMI-A-1","disabled":false}]'
[[ -f $mirror && $(<"$mirror") == "saved" && ! -e $external_tmp/reloads ]] ||
  fail "mirror recovery keeps the rule on unanswered or incomplete queries and active external monitors"
recover_mirror '[{"name":"FALLBACK","disabled":false}]'
[[ ! -e $mirror && -s $external_tmp/reloads ]] || fail "mirror recovery clears the rule after a confirmed unplug"
pass "mirror recovery waits for a confirmed unplug"

# An external monitor can retain its mode in the full inventory after an
# unsuccessful modeset while the laptop is the only active output (#21380).
printf '#!/bin/bash\n:\n' >"$external_tmp/omarchy-notification-send"
chmod +x "$external_tmp/omarchy-notification-send"
disable="${mirror%/*}/internal-monitor-disable.lua"
all='[{"name":"eDP-1","disabled":false},{"name":"DP-1","disabled":false,"width":3840,"height":2160}]'
disable_laptop() {
  HOME="$external_tmp" PATH="$external_tmp:$ROOT/bin:$PATH" OMARCHY_TEST_MONITORS="$all" \
    OMARCHY_TEST_ACTIVE_MONITORS="$1" "$ROOT/bin/omarchy-hyprland-monitor-internal" off
}

if disable_laptop '[{"name":"eDP-1","disabled":false}]' || [[ -e $disable ]]; then
  fail "laptop display off refuses an external output missing from the active list"
fi
disable_laptop "$all"
[[ -s $disable ]] || fail "laptop display off accepts an active external output"
pass "laptop display off requires an active external output"
