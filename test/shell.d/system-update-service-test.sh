#!/bin/bash

set -euo pipefail

# shellcheck source=test/shell.d/base-test.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_quickshell "system-update service test"
require_command flock

qml_fixture_scratch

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

# Stage a disposable copy of Service.qml wired to NetworkMock (matching
# network-panel-runtime-test.sh) so offline/online connectivity transitions can
# be driven deterministically without adding test seams to production code.
stage_dir="$QML_FIXTURE_TMP/system-update-service"
mkdir -p "$stage_dir"
cp -r "$SHELL_TEST_DIR/fixtures/network-panel/mocks" "$stage_dir/mocks"
awk '{
  if ($0 == "import Quickshell.Networking") {
    print
    print "import \"./mocks\""
    next
  }
  gsub(/\<Networking\./, "NetworkMock.")
  print
}' "$ROOT/shell/plugins/services/system-update/Service.qml" >"$stage_dir/ServiceUnderTest.qml"

# Detach from the host system bus so NetworkManager connectivity does not race
# or mark the fixture offline on disconnected developer machines.
DBUS_SYSTEM_BUS_ADDRESS=unix:path=/nonexistent \
OMARCHY_QML_TEST_CALLS="$calls_file" \
OMARCHY_QML_TEST_EXIT_SEQ="0,2,2,1,0,0,2,0,2,2,2,2,2,0,2,1,2,2,2,2,0,2,2,2" \
OMARCHY_QML_TEST_HOLD_IDX="2,4,5,14,17,19" \
OMARCHY_QML_TEST_HOLD_GATE="$gate_file" \
  run_qml_fixture system-update-service "system-update service shares state and bounds polling" Ui Commons

call_count=$(wc -l <"$calls_file")
(( call_count == 24 )) ||
  fail "system-update service made exactly 24 update checks (got $call_count)" "$(cat "$calls_file")"
pass "system-update service made exactly 24 update checks across multi-monitor, retry, backoff, lock, offline, and toggle lifecycle"
