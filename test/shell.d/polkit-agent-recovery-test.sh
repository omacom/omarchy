#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

TMPDIR=""
QS_PID=""

cleanup() {
  if [[ -n $QS_PID ]] && kill -0 "$QS_PID" 2>/dev/null; then
    kill "$QS_PID" 2>/dev/null || true
    wait "$QS_PID" 2>/dev/null || true
  fi
  if [[ -n $TMPDIR && -d $TMPDIR ]]; then
    rm -rf "$TMPDIR"
  fi
}
trap cleanup EXIT

require_quickshell "polkit agent recovery test"

TMPDIR=$(mktemp -d)
result="$TMPDIR/result.json"
log="$TMPDIR/quickshell.log"
config_dir="$TMPDIR/polkit-agent-recovery"
mkdir -p "$config_dir" "$TMPDIR/home"
cp "$SHELL_TEST_DIR/fixtures/polkit-agent-recovery/shell.qml" "$config_dir/shell.qml"
ln -s "$ROOT/shell/Ui" "$config_dir/Ui"
ln -s "$ROOT/shell/Commons" "$config_dir/Commons"

# With no system bus every registration fails, and Quickshell logs each attempt
# it actually makes; a replacement agent it never bound makes none.
DBUS_SYSTEM_BUS_ADDRESS="unix:path=$TMPDIR/no-system-bus" \
OMARCHY_PATH="$ROOT" \
OMARCHY_QML_TEST_RESULT="$result" \
HOME="$TMPDIR/home" \
XDG_CONFIG_HOME="$TMPDIR/home/.config" \
XDG_CACHE_HOME="$TMPDIR/home/.cache" \
XDG_STATE_HOME="$TMPDIR/home/.local/state" \
QML2_IMPORT_PATH="$ROOT/shell${QML2_IMPORT_PATH:+:$QML2_IMPORT_PATH}" \
QML_IMPORT_PATH="$ROOT/shell${QML_IMPORT_PATH:+:$QML_IMPORT_PATH}" \
PATH="$ROOT/bin:$PATH" \
  quickshell -p "$config_dir" --no-color >"$log" 2>&1 &
QS_PID=$!

# The fixture waits out the agent's own startup poll and reregister timers
# before reporting, so it needs longer than a load-and-check pass.
for _ in {1..200}; do
  [[ -s $result ]] && break
  if ! kill -0 "$QS_PID" 2>/dev/null; then
    sed -n '1,220p' "$log" >&2
    fail "polkit agent recovery quickshell exited before writing result"
  fi
  sleep 0.1
done

[[ -s $result ]] || {
  sed -n '1,220p' "$log" >&2
  fail "polkit agent recovery test timed out"
}

if ! jq -e '.loaded == true' "$result" >/dev/null; then
  jq . "$result" >&2
  sed -n '1,220p' "$log" >&2
  fail "polkit agent loads for the recovery test"
fi

if ! jq -e '.autoRetried == true' "$result" >/dev/null; then
  jq . "$result" >&2
  sed -n '1,220p' "$log" >&2
  fail "the polkit agent retries registration on its own after a failed attempt"
fi

if ! jq -e '.cappedRetried == true' "$result" >/dev/null; then
  jq . "$result" >&2
  sed -n '1,220p' "$log" >&2
  fail "the polkit agent keeps retrying past the fast attempt cap, so a competing listener that exits later is picked up"
fi

attempts=$(grep -c 'failed to register listener on path' "$log" || true)
if (( attempts < 3 )); then
  sed -n '1,220p' "$log" >&2
  fail "automatic recovery makes fresh registration attempts (saw $attempts, expected at least 3)"
fi

pass "the polkit agent recovers automatically and keeps retrying past the attempt cap"
