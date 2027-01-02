#!/bin/bash

set -euo pipefail

# shellcheck source=test/shell.d/base-test.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_quickshell "system-update service test"
require_command flock

qml_fixture_scratch

# Keep the compositor socket reachable without loading the user's update session.
if [[ -n ${WAYLAND_DISPLAY:-} && $WAYLAND_DISPLAY != /* ]]; then
  export WAYLAND_DISPLAY="${XDG_RUNTIME_DIR:-/run/user/$UID}/$WAYLAND_DISPLAY"
fi
export XDG_RUNTIME_DIR="$QML_FIXTURE_TMP/run"
mkdir -m 700 "$XDG_RUNTIME_DIR"

calls_file="$QML_FIXTURE_TMP/calls.log"
gate_file="$QML_FIXTURE_TMP/release-gate"
: >"$calls_file"

cat >"$QML_FIXTURE_TMP/bin/omarchy-update-available" <<'STUB'
#!/bin/bash
set -euo pipefail
IFS=',' read -r -a seq <<<"${OMARCHY_QML_TEST_EXIT_SEQ:-1}"
exec 9>>"$OMARCHY_QML_TEST_CALLS"
flock 9
idx=$(wc -l <"$OMARCHY_QML_TEST_CALLS")
printf 'call %d\n' "$idx" >&9
flock -u 9
if [[ ,${OMARCHY_QML_TEST_HOLD_IDX:-}, == *",$idx,"* && -n ${OMARCHY_QML_TEST_HOLD_GATE:-} ]]; then
  for _ in {1..250}; do
    [[ -f $OMARCHY_QML_TEST_HOLD_GATE && $(<"$OMARCHY_QML_TEST_HOLD_GATE") == "$idx" ]] && break
    sleep 0.02
  done
fi
code="${seq[$idx]:-1}"
exit "$code"
STUB
chmod +x "$QML_FIXTURE_TMP/bin/omarchy-update-available"

OMARCHY_QML_TEST_CALLS="$calls_file" \
OMARCHY_QML_TEST_EXIT_SEQ="0,2,2,1,0,0" \
OMARCHY_QML_TEST_HOLD_IDX="2,4,5" \
OMARCHY_QML_TEST_HOLD_GATE="$gate_file" \
  run_qml_fixture system-update-service "system-update service shares state and bounds polling" Ui Commons

call_count=$(wc -l <"$calls_file")
(( call_count == 6 )) ||
  fail "system-update service made exactly 6 update checks (got $call_count)" "$(cat "$calls_file")"
pass "system-update service made exactly 6 update checks across multi-monitor, retry, and toggle lifecycle"
