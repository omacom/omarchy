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

# Wake must send the enable request, not merely contain the command text.
# A panel that already reports lit is the stale-status case: plain on skips it.
wake_tmp=$(mktemp -d)
mkdir -p "$wake_tmp/bin"
cat >"$wake_tmp/bin/hyprctl" <<'SH'
#!/bin/bash
printf 'hyprctl %s\n' "$*" >>"$WAKE_LOG"
if [[ $* == "monitors -j" ]]; then
  printf '%s\n' '[{"name":"eDP-1","disabled":false,"dpmsStatus":true}]'
fi
SH
cat >"$wake_tmp/bin/omarchy-brightness-keyboard" <<'SH'
#!/bin/bash
exit 0
SH
cat >"$wake_tmp/bin/omarchy-hyprland-monitor-clamshell" <<'SH'
#!/bin/bash
exit 0
SH
chmod +x "$wake_tmp/bin/"*
WAKE_LOG="$wake_tmp/calls" PATH="$wake_tmp/bin:$ROOT/bin:$PATH" "$ROOT/bin/omarchy-system-wake"
grep -F 'dispatch hl.dsp.dpms({ action = "enable" })' "$WAKE_LOG" >/dev/null ||
  fail "system wake sends a DPMS enable when every panel already reports lit" "$(<"$WAKE_LOG")"
pass "system wake sends a DPMS enable when every panel already reports lit"
