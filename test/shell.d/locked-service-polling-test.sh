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

: >"$update_calls"
: >"$hyprctl_calls"
printf 'empty\n' >"$hyprctl_mode"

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
  elif [[ $mode == layout:* ]]; then
    printf '{"keyboards":[{"name":"at-translated-set-2-keyboard","main":true,"layout":"us,dk","active_keymap":"Danish","active_layout_index":%d}]}\n' "${mode#layout:}"
  else
    printf '{}\n'
  fi
  exit 0
fi
exec /usr/bin/hyprctl "$@"
STUB

printf '#!/bin/bash\nexit 0\n' >"$QML_FIXTURE_TMP/bin/xkbcli"

chmod +x \
  "$QML_FIXTURE_TMP/bin/omarchy-update-available" \
  "$QML_FIXTURE_TMP/bin/hyprctl" \
  "$QML_FIXTURE_TMP/bin/xkbcli"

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
  run_qml_fixture locked-service-polling \
  "system-update, notifications, and keyboard-layout pause while locked or hidden, and a secondary layout is highlighted" \
  Ui Commons

unset -f quickshell 2>/dev/null || true

if grep -q 'Binding loop detected' "$QML_FIXTURE_LOG"; then
  grep -A 1 'Binding loop detected' "$QML_FIXTURE_LOG" >&2
  fail "locked service polling fixture avoids QML binding loops"
fi
pass "locked service polling fixture avoids QML binding loops"
