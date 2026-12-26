#!/bin/bash

set -euo pipefail

# shellcheck source=test/shell.d/base-test.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_quickshell "idle probe race test"
require_command dbus-daemon

qml_fixture_scratch
bus_pid=""
cleanup() {
  [[ -n $bus_pid ]] && kill "$bus_pid" 2>/dev/null || true
  qml_fixture_cleanup
}
trap cleanup EXIT
mapfile -t bus < <(dbus-daemon --session --fork --print-address --print-pid --nopidfile)
[[ -n ${bus[0]:-} && ${bus[1]:-} =~ ^[0-9]+$ ]] || fail "private session bus started"
export DBUS_SESSION_BUS_ADDRESS=${bus[0]}
bus_pid=${bus[1]}
real_marker=$HOME/.local/state/omarchy/indicators/stay-awake
real_mtime=$(stat -c %Y "$real_marker")
mkdir -p "$QML_FIXTURE_TMP/home/.local/state/omarchy/indicators"
touch "$QML_FIXTURE_TMP/home/.local/state/omarchy/indicators/stay-awake"

cat >"$QML_FIXTURE_TMP/bin/bash" <<'STUB'
#!/bin/bash
if [[ ${1:-} == "-lc" && ${2:-} == *indicators/stay-awake* ]]; then
  # A login shell would reset HOME to the real account and edit its marker.
  exec /bin/bash -c "$2"
fi
if [[ ${1:-} == "-c" && ${2:-} == *'if [[ -f $HOME/.local/state/omarchy/indicators/stay-awake ]]'* ]]; then
  if [[ -f $HOME/.local/state/omarchy/indicators/stay-awake ]]; then value=yes; else value=no; fi
  printf '%s\n' "$value" >"$OMARCHY_QML_TEST_SAMPLED"
  for _ in {1..250}; do
    [[ -f $OMARCHY_QML_TEST_RELEASE ]] && break
    /usr/bin/sleep 0.02
  done
  printf '%s\n' "$value"
  exit 0
fi
exec /bin/bash "$@"
STUB
chmod +x "$QML_FIXTURE_TMP/bin/bash"

OMARCHY_QML_TEST_SAMPLED="$QML_FIXTURE_TMP/sampled" \
OMARCHY_QML_TEST_RELEASE="$QML_FIXTURE_TMP/release" \
  run_qml_fixture idle-probe-race "Stay Awake ignores stale probe output and converges after rapid IPC changes" Io Commons
[[ $(stat -c %Y "$real_marker") == "$real_mtime" ]] || fail "the fixture left the real stay-awake marker alone"
