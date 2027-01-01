#!/bin/bash

set -euo pipefail

# shellcheck source=test/shell.d/base-test.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_quickshell "agents power-saver refresh pause test"
require_command flock

qml_fixture_scratch
stub_login_shell "$QML_FIXTURE_TMP/bin"

usage_dir="$QML_FIXTURE_TMP/home/.local/state/omarchy/agents/usage"
mkdir -p "$usage_dir"
printf '{"id":"claude","retryAdvised":true}\n' >"$usage_dir/claude.json"

update_calls="$QML_FIXTURE_TMP/update-calls.log"
busctl_gate="$QML_FIXTURE_TMP/busctl-gate"
: >"$update_calls"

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
OMARCHY_QML_TEST_UPDATE_CALLS="$update_calls" \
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
