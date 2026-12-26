#!/bin/bash

set -euo pipefail

# shellcheck source=test/shell.d/base-test.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_quickshell "idle probe race test"
require_command dbus-run-session

# Keep the idle service's ScreenSaver helper off the desktop session bus.
quickshell() { exec dbus-run-session -- quickshell "$@"; }
qml_fixture_scratch
marker="$QML_FIXTURE_TMP/home/.local/state/omarchy/indicators/stay-awake"
mkdir -p "${marker%/*}"
touch "$marker"

cat >"$QML_FIXTURE_TMP/bin/bash" <<'STUB'
#!/bin/bash
# A login shell would reset HOME before the marker write.
[[ $HOME == "$OMARCHY_QML_TEST_DIR/home" ]] || exit 1
if [[ $1 == "-lc" ]]; then
  exec /bin/bash -c "$2"
fi
if [[ $1 == "-c" && $2 == *'if [[ -f $HOME/.local/state/omarchy/indicators/stay-awake ]]'* ]]; then
  value=$(/bin/bash "$@") || exit 1
  printf '%s\n' "$value" >>"$OMARCHY_QML_TEST_DIR/sampled"
  while [[ ! -f $OMARCHY_QML_TEST_DIR/release ]]; do
    (( SECONDS < 15 )) || exit 1
    sleep 0.02
  done
  printf '%s\n' "$value"
  exit 0
fi
exec /bin/bash "$@"
STUB
chmod +x "$QML_FIXTURE_TMP/bin/bash"

OMARCHY_QML_TEST_DIR="$QML_FIXTURE_TMP" \
  run_qml_fixture idle-probe-race "Stay Awake ignores stale probe output and converges after rapid IPC changes" Io Commons
[[ ! -f $marker ]] || fail "marker converges to the latest IPC choice"
grep -qx no "$QML_FIXTURE_TMP/sampled" || fail "the service reads the marker again after the stale probe"
