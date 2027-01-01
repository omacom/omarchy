#!/bin/bash

set -euo pipefail

# shellcheck source=test/shell.d/base-test.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_quickshell "locked service and widget polling pause test"
require_command flock

qml_fixture_scratch
stub_login_shell "$QML_FIXTURE_TMP/bin"

mkdir -p "$QML_FIXTURE_TMP/input-root/dev/input" "$QML_FIXTURE_TMP/input-root/run/udev/data"
if ! command -v inotifywait >/dev/null 2>&1; then
  printf '#!/bin/bash\nexec sleep 60\n' >"$QML_FIXTURE_TMP/bin/inotifywait"
  chmod +x "$QML_FIXTURE_TMP/bin/inotifywait"
fi

update_calls="$QML_FIXTURE_TMP/update-calls.log"
update_gate="$QML_FIXTURE_TMP/update-gate"
hyprctl_calls="$QML_FIXTURE_TMP/hyprctl-calls.log"
hyprctl_mode="$QML_FIXTURE_TMP/hyprctl-mode"
omamox_calls="$QML_FIXTURE_TMP/omamox-calls.log"
omamox_mode="$QML_FIXTURE_TMP/omamox-mode"
omamox_gate="$QML_FIXTURE_TMP/omamox-gate"
omamox_events="$QML_FIXTURE_TMP/omamox-events.log"
systemctl_calls="$QML_FIXTURE_TMP/systemctl-calls.log"

: >"$update_calls"
: >"$hyprctl_calls"
: >"$omamox_calls"
: >"$omamox_events"
: >"$systemctl_calls"
printf 'empty\n' >"$hyprctl_mode"
printf 'ok\n' >"$omamox_mode"

cat >"$QML_FIXTURE_TMP/bin/omarchy-update-available" <<'STUB'
#!/bin/bash
set -euo pipefail
IFS=',' read -r -a seq <<<"${OMARCHY_QML_TEST_UPDATE_EXIT_SEQ:-0,2,1,0}"
exec 9>>"$OMARCHY_QML_TEST_UPDATE_CALLS"
flock 9
idx=$(wc -l <"$OMARCHY_QML_TEST_UPDATE_CALLS")
printf 'call %d\n' "$idx" >&9
flock -u 9
if [[ ,${OMARCHY_QML_TEST_UPDATE_HOLD_IDX:-}, == *",$idx,"* && -n ${OMARCHY_QML_TEST_UPDATE_GATE:-} ]]; then
  for _ in {1..250}; do
    [[ -f $OMARCHY_QML_TEST_UPDATE_GATE && $(<"$OMARCHY_QML_TEST_UPDATE_GATE") == "$idx" ]] && break
    sleep 0.02
  done
fi
exit "${seq[$idx]:-1}"
STUB

cat >"$QML_FIXTURE_TMP/bin/hyprctl" <<'STUB'
#!/bin/bash
set -euo pipefail
if [[ $* == "-j --batch getoption decoration:rounding ;"* ]]; then
  printf '%s\n\n' '{"option":"decoration:rounding","int":8}' '{"option":"general:gaps_out","css":"8 8 8 8"}' '{"option":"animations:enabled","bool":true}'
  exit 0
fi
if [[ $* == "-j devices" ]]; then
  mode=$(tr -d '\r\n' <"$OMARCHY_QML_TEST_HYPRCTL_MODE" 2>/dev/null || echo "empty")
  exec 9>>"$OMARCHY_QML_TEST_HYPRCTL_CALLS"
  flock 9
  printf 'devices:%s\n' "$mode" >&9
  flock -u 9
  if [[ $mode == "settled" ]]; then
    printf '{"keyboards":[{"name":"at-translated-set-2-keyboard","main":true,"layout":"us","active_keymap":"English (US)","active_layout_index":0}]}\n'
  else
    printf '{}\n'
  fi
  exit 0
fi
exec /usr/bin/hyprctl "$@"
STUB

printf '#!/bin/bash\nexit 0\n' >"$QML_FIXTURE_TMP/bin/xkbcli"

cat >"$QML_FIXTURE_TMP/bin/omamox" <<'STUB'
#!/bin/bash
set -euo pipefail
mode=$(tr -d '\r\n' <"$OMARCHY_QML_TEST_OMAMOX_MODE" 2>/dev/null || echo "ok")
exec 9>>"$OMARCHY_QML_TEST_OMAMOX_CALLS"
flock 9
printf '%s:%s\n' "$*" "$mode" >&9
flock -u 9
if [[ $mode == "hold_fail" || $mode == "hold_offline" ]]; then
  for _ in {1..250}; do
    [[ -f $OMARCHY_QML_TEST_OMAMOX_GATE && $(<"$OMARCHY_QML_TEST_OMAMOX_GATE") == "$mode" ]] && break
    sleep 0.02
  done
  exec 8>>"$OMARCHY_QML_TEST_OMAMOX_EVENTS"
  flock 8
  printf '%s\n' "$mode" >&8
  flock -u 8
  if [[ $mode == "hold_fail" ]]; then
    exit 1
  fi
  printf '{"daemon_running":false,"has_base_image":true,"vms":[],"pool":{"target":0,"ready":0,"warming":0},"host":{"mem_used_bytes":0,"mem_total_bytes":0}}\n'
  exit 0
fi
printf '{"daemon_running":true,"has_base_image":true,"vms":[{"name":"tiny-1","state":"running","mode":"tiny"}],"pool":{"target":1,"ready":1,"warming":0},"host":{"mem_used_bytes":1024,"mem_total_bytes":2048}}\n'
STUB

cat >"$QML_FIXTURE_TMP/bin/systemctl" <<'STUB'
#!/bin/bash
set -euo pipefail
exec 9>>"$OMARCHY_QML_TEST_SYSTEMCTL_CALLS"
flock 9
printf '%s\n' "$*" >&9
flock -u 9
printf 'loaded\n'
STUB

chmod +x \
  "$QML_FIXTURE_TMP/bin/omarchy-update-available" \
  "$QML_FIXTURE_TMP/bin/hyprctl" \
  "$QML_FIXTURE_TMP/bin/xkbcli" \
  "$QML_FIXTURE_TMP/bin/omamox" \
  "$QML_FIXTURE_TMP/bin/systemctl"

if command -v dbus-run-session >/dev/null 2>&1; then
  quickshell() { exec dbus-run-session -- quickshell "$@"; }
fi

# The keyboard widget also reads the layout on Hyprland's events, which the tests
# running beside this one on the same desktop cause, so keep it from hearing them.
HYPRLAND_INSTANCE_SIGNATURE="" \
OMARCHY_INPUT_ROOT="$QML_FIXTURE_TMP/input-root" \
OMARCHY_QML_TEST_UPDATE_CALLS="$update_calls" \
OMARCHY_QML_TEST_UPDATE_EXIT_SEQ="0,2,1,0" \
OMARCHY_QML_TEST_UPDATE_HOLD_IDX="1" \
OMARCHY_QML_TEST_UPDATE_GATE="$update_gate" \
OMARCHY_QML_TEST_HYPRCTL_CALLS="$hyprctl_calls" \
OMARCHY_QML_TEST_HYPRCTL_MODE="$hyprctl_mode" \
OMARCHY_QML_TEST_OMAMOX_CALLS="$omamox_calls" \
OMARCHY_QML_TEST_OMAMOX_MODE="$omamox_mode" \
OMARCHY_QML_TEST_OMAMOX_GATE="$omamox_gate" \
OMARCHY_QML_TEST_OMAMOX_EVENTS="$omamox_events" \
OMARCHY_QML_TEST_SYSTEMCTL_CALLS="$systemctl_calls" \
  run_qml_fixture locked-service-polling \
  "system-update, notifications, keyboard-layout, and vm pause timers and polling while locked or hidden" \
  Ui Commons plugins

unset -f quickshell 2>/dev/null || true

if grep -q 'Binding loop detected' "$QML_FIXTURE_LOG"; then
  grep -A 1 'Binding loop detected' "$QML_FIXTURE_LOG" >&2
  fail "locked service polling fixture avoids QML binding loops"
fi
pass "locked service polling fixture avoids QML binding loops"

usage_dir="$QML_FIXTURE_TMP/home/.local/state/omarchy/agents/usage"
mkdir -p "$usage_dir"
printf '{"id":"claude","retryAdvised":true}\n' >"$usage_dir/claude.json"

agents_update_calls="$QML_FIXTURE_TMP/agents-update-calls.log"
busctl_gate="$QML_FIXTURE_TMP/busctl-gate"
: >"$agents_update_calls"

cat >"$QML_FIXTURE_TMP/bin/omarchy-agent-usage-update" <<'STUB'
#!/bin/bash
set -euo pipefail
exec 9>>"$OMARCHY_QML_TEST_UPDATE_CALLS"
flock 9
printf 'call:%s\n' "$*" >&9
flock -u 9
exit 0
STUB

cat >"$QML_FIXTURE_TMP/bin/busctl" <<'STUB'
#!/bin/bash
set -euo pipefail
if [[ $* == *"ActiveProfile"* ]]; then
  for _ in {1..250}; do
    [[ -s $OMARCHY_QML_TEST_BUSCTL_GATE ]] && break
    sleep 0.02
  done
  printf '{"type":"s","data":"power-saver"}\n'
  exit 0
fi
exit 0
STUB

for noop in \
  omarchy-default-agent \
  omarchy-agent-account-add \
  omarchy-battery-limit \
  omarchy-battery-low \
  omarchy-powerprofiles-set \
  omarchy-models \
  omarchy-shell
do
  printf '#!/bin/bash\nexit 0\n' >"$QML_FIXTURE_TMP/bin/$noop"
  chmod +x "$QML_FIXTURE_TMP/bin/$noop"
done

chmod +x "$QML_FIXTURE_TMP/bin/omarchy-agent-usage-update" "$QML_FIXTURE_TMP/bin/busctl"

if command -v dbus-run-session >/dev/null 2>&1; then
  quickshell() { exec dbus-run-session -- quickshell "$@"; }
fi

# Point away from the host's live system bus so Quickshell's PowerProfiles
# singleton cannot resolve early and mask the in-flight busctl startup read.
DBUS_SYSTEM_BUS_ADDRESS="unix:path=$QML_FIXTURE_TMP/no-system-bus" \
HYPRLAND_INSTANCE_SIGNATURE="" \
OMARCHY_QML_TEST_UPDATE_CALLS="$agents_update_calls" \
OMARCHY_QML_TEST_BUSCTL_GATE="$busctl_gate" \
  run_qml_fixture agents-power-saver-refresh \
  "agents panel pauses startup and periodic refreshes in power-saver and resumes in balanced" \
  Ui Commons plugins

unset -f quickshell 2>/dev/null || true

if grep -q 'Binding loop detected' "$QML_FIXTURE_LOG"; then
  grep -A 1 'Binding loop detected' "$QML_FIXTURE_LOG" >&2
  fail "agents power-saver refresh fixture avoids QML binding loops"
fi
pass "agents power-saver refresh fixture avoids QML binding loops"
