#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# force_idle changes the compositor's idle notifications, so a direct run must
# not touch the desktop; the suite already runs this file on a private compositor.
if [[ ${OMARCHY_TEST_HEADLESS_ACTIVE:-0} != "1" && ${OMARCHY_TEST_USE_LIVE_COMPOSITOR:-0} != "1" ]]; then
  exec "$ROOT/test/headless" bash "$0" "$@"
fi

require_quickshell "idle resume test"

setup_scratch_shell

# Short timeouts keep the deferred cycle readable; the scratch home starts with
# stay awake set, which is the state this test releases.
mkdir -p "$SCRATCH_HOME/.config/omarchy"
jq '.idle = {"screensaver": 5, "lock": 0}' "$ROOT/config/omarchy/shell.json" \
  >"$SCRATCH_HOME/.config/omarchy/shell.json"

start_scratch_shell
wait_scratch_shell

idle_status() {
  scratch_ipc idle status 2>/dev/null
}

for _ in {1..100}; do
  status=$(idle_status || true)
  [[ -n $status ]] && [[ $(jq -r '.stayAwakeStateLoaded and .stayAwake' <<<"$status") == "true" ]] && break
  sleep 0.1
done
[[ $(jq -r '.stayAwake' <<<"$status") == "true" ]] || {
  sed -n '1,120p' "$SCRATCH_LOG" >&2
  fail "scratch idle service applies stay awake"
}

# Allow idle, then tell Hyprland the seat has been idle far longer than the
# timeout, as it is after a long stay-awake stretch on a compositor that keeps
# one idle clock.
scratch_ipc idle enable >/dev/null
hyprctl dispatch 'hl.dsp.force_idle(999)' >/dev/null

for _ in {1..50}; do
  status=$(idle_status)
  [[ $(jq -r '.idle' <<<"$status") == "true" ]] && break
  sleep 0.1
done
[[ $(jq -r '.idle' <<<"$status") == "true" ]] || fail "compositor reports the forced idle"

# The stale idle must not start the cycle; the resume guard holds it for a full
# timeout instead.
[[ $(jq -r '.timers.idleResume' <<<"$status") == "true" ]] || fail "idle resume guard arms"
[[ $(jq -r '.inIdleCycle' <<<"$status") == "false" ]] || fail "stay-awake release does not start an idle cycle at once"

started=0
for _ in {1..80}; do
  if [[ $(idle_status | jq -r '.inIdleCycle') == "true" ]]; then
    started=1
    break
  fi
  sleep 0.1
done
(( started )) || fail "idle cycle starts after the resume timeout"

pass "stay-awake release waits a full idle timeout before starting a cycle"
