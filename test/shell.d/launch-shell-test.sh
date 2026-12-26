#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
launch_pid=""

# A supervisor that fails to stop would hang the run instead of failing it.
cleanup() {
  if [[ -n $launch_pid ]]; then
    pkill -TERM -P "$launch_pid" 2>/dev/null || true
    kill -KILL "$launch_pid" 2>/dev/null || true
    wait "$launch_pid" 2>/dev/null || true
  fi
  rm -rf "$test_tmp"
}
trap cleanup EXIT

fake_bin="$test_tmp/bin"
shell_root="$test_tmp/root"
launch_home="$test_tmp/home"
launch_runtime="$test_tmp/runtime"
startup_wallpaper="$test_tmp/Selected wallpaper.webp"
mkdir -p "$fake_bin" "$shell_root/shell" "$launch_home/.local/state/omarchy/current" "$launch_runtime"
touch "$startup_wallpaper"
ln -s "$startup_wallpaper" "$launch_home/.local/state/omarchy/current/background"

# Run a scratch copy of the supervisor with its 1s relaunch backoff and
# 0.5s compositor probe shortened; the scenarios only need the waiting
# to happen, not its real duration. The backoff stays well above the
# 0.05s launch poll below so the signal case lands inside it.
launch_shell_bin="$test_tmp/omarchy-launch-shell"
provision_run="$test_tmp/provision-run"
sed -e 's/^  sleep 1$/  sleep 0.3/' -e 's/sleep 0.5$/sleep 0.05/' -e "s|/run/omarchy-provision-owner|$provision_run|" \
  "$ROOT/bin/omarchy-launch-shell" >"$launch_shell_bin"
chmod +x "$launch_shell_bin"

# Each launch consumes the next status from OMARCHY_TEST_QS_STATUSES; "run"
# stands in for a healthy shell that keeps going until stopped.
cat >"$fake_bin/quickshell" <<'SH'
#!/bin/bash

if [[ $* == *"/startup-cover.qml" ]]; then
  printf '%s\n' "$*" >>"${OMARCHY_TEST_COVER_LOG:-/dev/null}"
  exit 0
fi

printf '%s\n' "$*" >>"$OMARCHY_TEST_QS_LOG"
printf 'watcher=%s popup=%s crash-handler-off=%s theme=%s portal=%s background=%s image=%s\n' \
  "${QS_DISABLE_FILE_WATCHER:-unset}" "${QS_NO_RELOAD_POPUP:-unset}" \
  "${QS_DISABLE_CRASH_HANDLER:-unset}" "${QT_QPA_PLATFORMTHEME-unset}" \
  "${QT_NO_XDG_DESKTOP_PORTAL:-unset}" "${OMARCHY_STARTUP_BACKGROUND:-unset}" \
  "${OMARCHY_STARTUP_COVER_IMAGE-unset}" >>"$OMARCHY_TEST_QS_ENV_LOG"

launches=$(wc -l <"$OMARCHY_TEST_QS_LOG")
status=$(awk -v n="$launches" 'NR == n { print; found = 1 } END { if (!found) print "0" }' <<<"$OMARCHY_TEST_QS_STATUSES")

if [[ $status == "run" ]]; then
  trap 'touch "$OMARCHY_TEST_QS_TERMINATED"; exit 143' TERM
  while true; do sleep 0.05; done
fi

exit "${status:-0}"
SH

cat >"$fake_bin/systemd-cat" <<'SH'
#!/bin/bash

while (( $# > 0 )); do
  [[ $1 == "--" ]] && { shift; break; }
  shift
done
exec "$@"
SH

cat >"$fake_bin/hyprctl" <<'SH'
#!/bin/bash

[[ ${OMARCHY_TEST_COMPOSITOR_GONE:-0} == 1 ]] && exit 4

# Refuse the first OMARCHY_TEST_HYPRCTL_MISSES queries, then answer.
if (( ${OMARCHY_TEST_HYPRCTL_MISSES:-0} > 0 )); then
  misses=$(cat "$OMARCHY_TEST_HYPRCTL_MISS_COUNT" 2>/dev/null || printf '0')
  if (( misses < OMARCHY_TEST_HYPRCTL_MISSES )); then
    printf '%s\n' "$(( misses + 1 ))" >"$OMARCHY_TEST_HYPRCTL_MISS_COUNT"
    exit 4
  fi
fi

printf '[]\n'
SH

cat >"$fake_bin/logger" <<'SH'
#!/bin/bash

shift 2
printf '%s\n' "$*" >>"$OMARCHY_TEST_LOGGER_LOG"
SH

chmod +x "$fake_bin/quickshell" "$fake_bin/systemd-cat" "$fake_bin/hyprctl" "$fake_bin/logger"

qs_log="$test_tmp/quickshell.log"
qs_env_log="$test_tmp/quickshell-env.log"
logger_log="$test_tmp/logger.log"
qs_terminated="$test_tmp/quickshell-terminated"
hyprctl_misses="$test_tmp/hyprctl-misses"
cover_log="$test_tmp/cover.log"
cover_env_log="$test_tmp/cover-env.log"

launch_shell() {
  : >"$qs_log"
  : >"$qs_env_log"
  : >"$logger_log"
  : >"$cover_log"
  : >"$cover_env_log"

  PATH="$fake_bin:$PATH" \
  HOME="$launch_home" \
  XDG_RUNTIME_DIR="$launch_runtime" \
  OMARCHY_PATH="$shell_root" \
  OMARCHY_SESSION_ID=test-session \
  OMARCHY_TEST_COVER_LOG="$cover_log" \
  OMARCHY_TEST_COVER_ENV_LOG="$cover_env_log" \
  OMARCHY_TEST_QS_LOG="$qs_log" \
  OMARCHY_TEST_QS_ENV_LOG="$qs_env_log" \
  OMARCHY_TEST_QS_STATUSES="$1" \
  OMARCHY_TEST_COMPOSITOR_GONE="${2:-0}" \
  OMARCHY_TEST_LOGGER_LOG="$logger_log" \
  OMARCHY_TEST_QS_TERMINATED="$qs_terminated" \
  OMARCHY_TEST_HYPRCTL_MISSES="${3:-0}" \
  OMARCHY_TEST_HYPRCTL_MISS_COUNT="$hyprctl_misses" \
    timeout 30 "$launch_shell_bin"
}

launches() {
  wc -l <"$qs_log" | tr -d ' '
}

launch_shell '0' || fail "a clean launch succeeds"
[[ $(launches) == 1 ]] || fail "a shell that exits cleanly is not relaunched" "$(<"$qs_log")"
grep -F -- "-n -p $shell_root/shell" "$qs_log" >/dev/null || fail "the shell launches from OMARCHY_PATH"
pass "a shell that exits cleanly is left alone"

# A misspelled variable would leave Quickshell hot-reloading the tree pacman
# rewrites underneath it, which is what crashes the restart that follows.
[[ $(<"$qs_env_log") == "watcher=1 popup=1 crash-handler-off=1 theme= portal=1 "* ]] ||
  fail "the shell launches with Quickshell's own reloading, crash handler, and portal theme off" "$(<"$qs_env_log")"
pass "the shell launches with Quickshell's config watcher, reload popup, crash handler, and portal stall off"
[[ $(<"$qs_env_log") == *"background=$startup_wallpaper "* ]] || fail "the shell receives the resolved wallpaper path before startup" "$(<"$qs_env_log")"
pass "the selected wallpaper can decode as soon as Quickshell starts"

# The startup cover runs in-process inside omarchy-shell rather than spawning
# a second Quickshell instance.
[[ ! -s $cover_log ]] || fail "the launcher does not spawn a separate startup-cover process" "$(<"$cover_log")"
pass "no separate startup-cover Quickshell process is spawned"

# A login with nothing from setup gets no setup picture.
session_marker="$launch_home/.local/state/omarchy/background-intro.session-id"
[[ $(<"$qs_env_log") == *" image=" ]] ||
  fail "an ordinary login passes no setup picture" "$(<"$qs_env_log")"
pass "an ordinary login draws the boot logo"

# The first login after first-boot setup covers it with the picture setup left,
# once: the next login, and a shell started again, get the ordinary cover.
setup_cover="$launch_home/.local/state/omarchy/setup-cover.png"
taken="$launch_runtime/omarchy-setup-cover.png"
# Left from a boot whose first login never got this far, it is no longer what
# was on screen: taken, and not shown.
echo picture >"$setup_cover"
launch_shell '0' || fail "a first shell launches"
[[ $(<"$qs_env_log") == *" image=" && ! -e $setup_cover ]] ||
  fail "a picture from an earlier boot is taken and not shown" "$(<"$qs_env_log")"
mkdir -p "$provision_run"
echo picture >"$setup_cover"
launch_shell '0' || fail "the first shell after setup launches"
[[ $(<"$qs_env_log") == *" image=$taken" && $(<"$taken") == "picture" ]] ||
  fail "the first shell after setup receives the picture setup left" "$(<"$qs_env_log")"
[[ ! -e $setup_cover ]] || fail "the picture is taken by the first login"
launch_shell '0' || fail "the next first shell launches"
[[ $(<"$qs_env_log") == *" image=" ]] ||
  fail "the next login gets the ordinary cover" "$(<"$qs_env_log")"
echo picture >"$setup_cover"
echo test-session >"$session_marker"
launch_shell '0' || fail "a restarted shell launches"
[[ ! -e $setup_cover && $(<"$qs_env_log") == *" image=" ]] ||
  fail "a restarted shell takes the picture without showing it" "$(<"$qs_env_log")"
rm "$session_marker"
pass "only the first login after setup receives setup's picture"

# Qt leaves through _exit(), so no signal is raised at all.
launch_shell $'255\n0' || fail "a shell that died on a Wayland error is relaunched"
[[ $(launches) == 2 ]] || fail "the dead shell is relaunched exactly once" "$(<"$qs_log")"
grep -F 'exited with status 255' "$logger_log" >/dev/null || fail "the relaunch is recorded in the journal"
pass "a shell that dies without a signal is relaunched"

launch_shell $'255\n255\n255\n255\n255\n255\n255\n255' && fail "a shell that keeps dying is given up on"
[[ $(launches) == 6 ]] || fail "relaunches stop after the attempt budget" "$(<"$qs_log")"
grep -F 'Giving up' "$logger_log" >/dev/null || fail "giving up is recorded in the journal"
pass "a shell that keeps dying is not relaunched forever"

# The compositor takes the shell with it, and the session is already going.
launch_shell $'255\n0' 1 || fail "a shell outliving the compositor exits cleanly"
[[ $(launches) == 1 ]] || fail "the shell is not relaunched into a dead session" "$(<"$qs_log")"
pass "the shell is not relaunched once the compositor is gone"

# A compositor mid-modeset can miss a query without being gone.
rm -f "$hyprctl_misses"
launch_shell $'255\n0' 0 2 || fail "a shell survives a compositor that misses a query"
[[ $(launches) == 2 ]] || fail "a missed compositor query does not end supervision" "$(<"$qs_log")"
pass "a compositor too busy to answer is not mistaken for one that is gone"

# A signal mid-backoff only reaches the trap once the sleep is over.
: >"$qs_log"
: >"$qs_env_log"
: >"$logger_log"

PATH="$fake_bin:$PATH" \
HOME="$launch_home" \
XDG_RUNTIME_DIR="$launch_runtime" \
OMARCHY_PATH="$shell_root" \
OMARCHY_TEST_QS_LOG="$qs_log" \
OMARCHY_TEST_QS_ENV_LOG="$qs_env_log" \
OMARCHY_TEST_QS_STATUSES=$'255\n0' \
OMARCHY_TEST_COMPOSITOR_GONE=0 \
OMARCHY_TEST_LOGGER_LOG="$logger_log" \
OMARCHY_TEST_QS_TERMINATED="$qs_terminated" \
  "$launch_shell_bin" &
launch_pid=$!

for (( waited = 0; waited < 100; waited++ )); do
  [[ $(launches) == 1 ]] && break
  sleep 0.05
done
[[ $(launches) == 1 ]] || fail "the supervised shell launched before the signal" "$(<"$qs_log")"

kill -TERM "$launch_pid"
wait "$launch_pid" || fail "a signalled supervisor exits cleanly"
launch_pid=""
[[ $(launches) == 1 ]] || fail "the shell is not relaunched after the session asked to stop" "$(<"$qs_log")"
pass "a signal during backoff stops the supervisor before it relaunches"

# Stopping the launcher used to stop the shell, back when it exec'd Quickshell.
: >"$qs_log"
: >"$qs_env_log"
: >"$logger_log"
rm -f "$qs_terminated"

PATH="$fake_bin:$PATH" \
HOME="$launch_home" \
XDG_RUNTIME_DIR="$launch_runtime" \
OMARCHY_PATH="$shell_root" \
OMARCHY_TEST_QS_LOG="$qs_log" \
OMARCHY_TEST_QS_ENV_LOG="$qs_env_log" \
OMARCHY_TEST_QS_STATUSES='run' \
OMARCHY_TEST_COMPOSITOR_GONE=0 \
OMARCHY_TEST_LOGGER_LOG="$logger_log" \
OMARCHY_TEST_QS_TERMINATED="$qs_terminated" \
  "$launch_shell_bin" &
launch_pid=$!

for (( waited = 0; waited < 100; waited++ )); do
  [[ $(launches) == 1 ]] && break
  sleep 0.05
done
[[ $(launches) == 1 ]] || fail "the healthy shell launched before the signal" "$(<"$qs_log")"

kill -TERM "$launch_pid"
for (( waited = 0; waited < 100; waited++ )); do
  kill -0 "$launch_pid" 2>/dev/null || break
  sleep 0.05
done
kill -0 "$launch_pid" 2>/dev/null && fail "a signalled supervisor stops instead of waiting on a live shell"
wait "$launch_pid" 2>/dev/null || true
launch_pid=""

[[ -f $qs_terminated ]] || fail "the running shell is signalled when the supervisor is"
[[ $(launches) == 1 ]] || fail "the signalled shell is not relaunched" "$(<"$qs_log")"
pass "stopping the supervisor stops the shell it is watching"

# Exercise the real pipe timeout, with only the deadline shortened. A timer
# delayed while IPC still answers must not restart a working desktop; EOF is
# a deliberate shutdown. Only missing beats together with failed IPC recover.
watchdog_bin="$test_tmp/watchdog"
sed -e 's/wait_seconds=60/wait_seconds=0.2/' -e 's/wait_seconds=30/wait_seconds=0.2/' \
  "$ROOT/bin/omarchy-shell-watchdog" >"$watchdog_bin"
chmod +x "$watchdog_bin"
cat >"$fake_bin/omarchy-shell" <<'SH'
#!/bin/bash
[[ ${OMARCHY_TEST_IPC_HEALTHY:-0} == 1 ]] || exit 1
echo ping >&3
SH
cat >"$fake_bin/systemd-run" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$OMARCHY_TEST_RECOVERY_LOG"
echo recovery >&3
SH
chmod +x "$fake_bin/omarchy-shell" "$fake_bin/systemd-run"
export OMARCHY_TEST_RECOVERY_LOG="$test_tmp/recovery.log"
export OMARCHY_TEST_LOGGER_LOG="$logger_log"
: >"$OMARCHY_TEST_RECOVERY_LOG"

PATH="$fake_bin:$PATH" "$watchdog_bin" </dev/null
[[ ! -s $OMARCHY_TEST_RECOVERY_LOG ]] || fail "watchdog treats EOF as a hang"
pass "closing the shell heartbeat pipe does not request recovery"

{ for _ in {1..8}; do echo; sleep 0.05; done; } |
  PATH="$fake_bin:$PATH" "$watchdog_bin"
[[ ! -s $OMARCHY_TEST_RECOVERY_LOG ]] || fail "watchdog restarts a shell that sends heartbeats"
pass "heartbeats keep the watchdog asleep without IPC probes"

# Keep stdin open until the probe or recovery stub reports the observed
# action on a separate pipe. EOF before the first timeout means shutdown.
await_watchdog() {
  local healthy=$1 expected=$2 event input pid
  coproc WATCHDOG { PATH="$fake_bin:$PATH" OMARCHY_TEST_IPC_HEALTHY=$healthy "$watchdog_bin" 3>&1; }
  pid=$WATCHDOG_PID
  input=${WATCHDOG[1]}
  IFS= read -r -t 10 event <&"${WATCHDOG[0]}" || event=timeout
  exec {input}>&-
  wait "$pid"
  [[ $event == "$expected" ]] || fail "expected watchdog $expected, got $event"
}

await_watchdog 1 ping
[[ ! -s $OMARCHY_TEST_RECOVERY_LOG ]] || fail "watchdog restarts a shell whose IPC still responds"
pass "a delayed heartbeat alone does not restart the shell"

await_watchdog 0 recovery
[[ $(wc -l <"$OMARCHY_TEST_RECOVERY_LOG") == 1 ]] || fail "watchdog does not request exactly one recovery"
grep -Fx -- "--user --collect --unit=omarchy-shell-watchdog-recovery $ROOT/bin/omarchy-restart-shell" \
  "$OMARCHY_TEST_RECOVERY_LOG" >/dev/null || fail "watchdog does not recover outside the shell's process tree"
pass "missing heartbeats and failed IPC request one independent shell recovery"

# A responsive shell can still lose its surfaces after every output vanishes.
run_node_test <<'JS'
const fs = require('fs')
const vm = require('vm')
const recovery = {}
vm.createContext(recovery)
vm.runInContext(fs.readFileSync(path.join(root, 'shell/services/OutputRecovery.js'), 'utf8'), recovery)

const dp = { name: 'DP-3', width: 1920, height: 1080 }
const hdmi = { ...dp, name: 'HDMI-A-1' }
const fallback = { ...dp, name: 'FALLBACK' }
const unnamed = { ...dp, name: '' }
let state = recovery.update(recovery.initialState(), [unnamed])
assert(!state.pending && !state.connected, 'a nameless startup screen does not arm recovery')
state = recovery.update(state, [dp])
assert(!state.pending && state.connected, 'the first real output does not need recovery')
state = recovery.update(state, [fallback])
assert(state.pending && !state.connected, 'FALLBACK arms recovery without starting the reconnect timer')
state = recovery.update(state, [{ ...dp, width: 0, height: 0 }])
assert(state.pending && !state.connected, 'a named zero-sized output cannot start the reconnect timer')
state = recovery.update(state, [dp])
assert(state.pending && state.connected, 'a returned output retains the recovery request')
state = recovery.update(state, [unnamed])
assert(state.pending && !state.connected, 'another output loss postpones pending recovery')
state = recovery.update(recovery.initialState(), [dp, hdmi])
state = recovery.update(state, [hdmi])
assert(!state.pending && state.connected, 'removing one of several outputs does not arm recovery')
state = recovery.update(recovery.initialState(), [dp])
for (let i = 0; i < 100; i++) state = recovery.update(state, [dp])
assert(!state.pending, 'a healthy new shell does not enter a recovery loop')
JS

cat >"$test_tmp/bin/omarchy-hyprland-session-locked" <<'SH'
#!/bin/bash
exit "$OMARCHY_TEST_LOCK_STATUS"
SH
cat >"$test_tmp/bin/logger" <<'SH'
#!/bin/bash
exit 0
SH
cat >"$test_tmp/bin/systemd-run" <<'SH'
#!/bin/bash
printf '%s\n' "$@" >"$OMARCHY_TEST_RECOVERY_QUEUE"
exit "${OMARCHY_TEST_RECOVERY_STATUS:-0}"
SH
chmod +x "$test_tmp/bin/"*

queue="$test_tmp/queue"
recover_outputs() {
  PATH="$test_tmp/bin:$PATH" OMARCHY_TEST_LOCK_STATUS="$1" \
    OMARCHY_TEST_RECOVERY_QUEUE="$queue" OMARCHY_TEST_RECOVERY_STATUS="${2:-0}" \
    "$ROOT/bin/omarchy-shell-recover-outputs"
}

for status in 0 2 124 127; do
  rm -f "$queue"
  if recover_outputs "$status"; then
    fail "recovery defers when lock state is $status"
  fi
  [[ ! -e $queue ]] || fail "lock state $status never queues a restart"
  pass "recovery defers when locked or undetermined (status $status)"
done

recover_outputs 1 || fail "an explicitly unlocked compositor queues recovery"
[[ $(tail -n 1 "$queue") == "$ROOT/bin/omarchy-restart-shell" ]] || fail "recovery uses this checkout's restart helper"
for option in --user --wait --collect --unit=omarchy-shell-watchdog-recovery; do
  grep -Fx -- "$option" "$queue" >/dev/null || fail "recovery unit receives $option"
done
pass "unlocked recovery queues the independent user unit and waits for its result"
if recover_outputs 1 1; then
  fail "a failed restart remains retryable"
fi
pass "a failed restart remains retryable"

require_quickshell "output recovery timer runtime"
qml_fixture_scratch
trap 'qml_fixture_cleanup; cleanup' EXIT
cp "$test_tmp/bin/systemd-run" "$QML_FIXTURE_TMP/bin/systemd-run"
cp "$test_tmp/bin/logger" "$QML_FIXTURE_TMP/bin/logger"
cat >"$QML_FIXTURE_TMP/bin/omarchy-hyprland-session-locked" <<'SH'
#!/bin/bash
exit 1
SH
chmod +x "$QML_FIXTURE_TMP/bin/"*

rm -f "$queue"
OMARCHY_TEST_RECOVERY_QUEUE="$queue" \
  run_qml_fixture shell-output-recovery "real QML recovery timer waits for an output before queuing recovery" services
[[ $(tail -n 1 "$queue") == "$ROOT/bin/omarchy-restart-shell" ]] || fail "the QML timer reaches this checkout's restart helper"
pass "the real QML process boundary reaches only the recording recovery stub"
