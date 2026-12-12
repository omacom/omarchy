#!/bin/bash
# omarchy:exclusive

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# force_idle changes the compositor's idle notifications, so a direct run must
# not touch the desktop; the suite already runs this file on a private compositor.
# The handoff flag stops a host with no compositor, where test/headless simply
# runs us again, from looping before require_quickshell can skip.
if [[ ${OMARCHY_TEST_HEADLESS_ACTIVE:-0} != "1" &&
  ${OMARCHY_TEST_USE_LIVE_COMPOSITOR:-0} != "1" &&
  ${OMARCHY_TEST_IDLE_RESUME_HANDOFF:-0} != "1" ]]; then
  export OMARCHY_TEST_IDLE_RESUME_HANDOFF=1
  exec "$ROOT/test/headless" bash "$0" "$@"
fi

require_quickshell "idle resume test"

setup_scratch_shell

# The timing assertions need the idle cycle without its desktop side effects.
for command in omarchy-launch-screensaver omarchy-system-wake; do
  printf '#!/bin/bash\nexit 0\n' >"$SCRATCH_BIN/$command"
  chmod +x "$SCRATCH_BIN/$command"
done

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

force_idle_notification() {
  local status

  # The first dispatch can arrive before the newly enabled monitor is registered.
  for _ in {1..50}; do
    [[ $(hyprctl dispatch 'hl.dsp.force_idle(999)') == "ok" ]] || return 1
    status=$(idle_status)
    if [[ $(jq -r '.idle' <<<"$status") == "true" ]]; then
      printf '%s\n' "$status"
      return 0
    fi
    sleep 0.1
  done
  return 1
}

set_screensaver_timeout() {
  local seconds="$1"

  jq --argjson seconds "$seconds" '.idle = {"screensaver": $seconds, "lock": 0}' \
    "$ROOT/config/omarchy/shell.json" >"$SCRATCH_HOME/.config/omarchy/shell.json"
  scratch_ipc shell reloadConfig >/dev/null
  for _ in {1..100}; do
    [[ $(idle_status | jq -r '.screensaver') == "$seconds" ]] && return 0
    sleep 0.1
  done
  return 1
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
resumed_at=$(date +%s%3N)
scratch_ipc idle enable >/dev/null
# Restore the compositor's idle timers after the scratch shell stops.
trap 'scratch_shell_cleanup; hyprctl dispatch "hl.dsp.force_idle(0)" >/dev/null || true' EXIT
status=$(force_idle_notification) || fail "compositor reports the forced idle"

# The stale idle must not start the cycle; the resume guard holds it for a full
# timeout instead.
[[ $(jq -r '.timers.idleResume' <<<"$status") == "true" ]] || fail "idle resume guard arms"
[[ $(jq -r '.inIdleCycle' <<<"$status") == "false" ]] || fail "stay-awake release does not start an idle cycle at once"

started=0
for _ in {1..120}; do
  if [[ $(idle_status | jq -r '.inIdleCycle') == "true" ]]; then
    started=1
    break
  fi
  sleep 0.1
done
(( started )) || fail "idle cycle starts after the resume timeout"
elapsed_ms=$(( $(date +%s%3N) - resumed_at ))
(( elapsed_ms >= 4000 )) ||
  fail "idle cycle waits the full resume timeout" "it started after ${elapsed_ms}ms, before the 5000ms timeout"

pass "stay-awake release waits a full idle timeout before starting a cycle"

# An armed guard must follow a live timeout change; otherwise it holds the cycle
# for the old delay long after the new setting has elapsed.
scratch_ipc idle disable >/dev/null
set_screensaver_timeout 60 || fail "scratch shell applies a 60-second idle timeout"

scratch_ipc idle enable >/dev/null
status=$(force_idle_notification) || fail "compositor reports the forced idle for the longer timeout"
[[ $(jq -r '.timers.idleResume' <<<"$status") == "true" ]] || fail "resume guard arms for the longer timeout"
[[ $(jq -r '.inIdleCycle' <<<"$status") == "false" ]] || fail "long resume timeout defers the cycle"

set_screensaver_timeout 3 || fail "scratch shell applies a shorter idle timeout"

started=0
for _ in {1..100}; do
  if [[ $(idle_status | jq -r '.inIdleCycle') == "true" ]]; then
    started=1
    break
  fi
  sleep 0.1
done
(( started )) || fail "shortened idle timeout retimes the resume guard"

pass "a live idle timeout change retimes the armed resume guard"
