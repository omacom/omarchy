#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
restart_pid_one=""
restart_pid_two=""
restart_pid_three=""

cleanup() {
  [[ -n $restart_pid_one ]] && kill "$restart_pid_one" 2>/dev/null || true
  [[ -n $restart_pid_three ]] && kill "$restart_pid_three" 2>/dev/null || true
  [[ -n $restart_pid_two ]] && kill "$restart_pid_two" 2>/dev/null || true
  rm -rf "$test_tmp"
}
trap cleanup EXIT

restart_root="$test_tmp/restart-root"
restart_bin="$restart_root/bin"
restart_state="$test_tmp/restart-pids"
restart_log="$test_tmp/restart.log"
restart_env_log="$test_tmp/restart-env.log"
dispatch_log="$test_tmp/dispatch.log"
ipc_log="$test_tmp/ipc.log"
runtime_dir="$test_tmp/runtime"
mkdir -p "$restart_root/shell" "$restart_bin" "$runtime_dir/hypr/restart-test"
# Leave an unrelated, newer socket alongside the selected instance's socket.
python3 - "$runtime_dir" <<'PYTHON'
import os
import socket
import sys

runtime = sys.argv[1]
for display in ("wayland-1", "wayland-2"):
    with socket.socket(socket.AF_UNIX) as listener:
        listener.bind(f"{runtime}/{display}")
os.utime(f"{runtime}/wayland-1", (1, 1))
PYTHON
touch "$restart_root/shell/shell.qml"
ln -s "$ROOT/bin/omarchy-shell" "$restart_bin/omarchy-shell"
ln -s "$ROOT/bin/omarchy-launch-shell" "$restart_bin/omarchy-launch-shell"
ln -s "$ROOT/bin/omarchy-cmd-missing" "$restart_bin/omarchy-cmd-missing"
ln -s "$ROOT/bin/omarchy-hyprland-session-locked" "$restart_bin/omarchy-hyprland-session-locked"

cat >"$restart_bin/qs" <<'SH'
#!/bin/bash

printf '%s\n' "$*" >>"$OMARCHY_TEST_IPC_LOG"

case "$*" in
  *'shell ping')
    [[ $* == *"-p $OMARCHY_TEST_SESSION_PATH/shell"* ]] &&
      grep -Fx '303' "$OMARCHY_TEST_QS_STATE" >/dev/null &&
      printf 'ok\n'
    ;;
  *'lock lock')
    if [[ ${OMARCHY_TEST_LOCK_FAIL:-0} != 1 ]]; then
      touch "$OMARCHY_TEST_QS_STATE.locked"
    fi
    printf 'ok\n'
    ;;
  *'lock status')
    if [[ -f $OMARCHY_TEST_QS_STATE.locked ]]; then
      printf '{"secure": true, "requested": true}\n'
    else
      printf '{"secure": false, "requested": false}\n'
    fi
    ;;
esac
SH

cat >"$restart_bin/quickshell" <<'SH'
#!/bin/bash

# The startup cover, which the launcher starts beside a session's first shell,
# and the restart cover, which a restart holds over the desktop: this fake
# ignores both, but records restart-cover launches so a test can tell whether
# one was started.
if [[ $* == *"/restart-cover.qml"* ]]; then
  printf '%s display=%s runtime=%s platform=%s crash_handler=%s\n' \
    "$*" \
    "${WAYLAND_DISPLAY:-unset}" \
    "${XDG_RUNTIME_DIR:-unset}" \
    "${QT_QPA_PLATFORM:-unset}" \
    "${QS_DISABLE_CRASH_HANDLER:-unset}" >>"${OMARCHY_TEST_COVER_LOG:-/dev/null}"
  exit 0
fi
[[ $* == *"/startup-cover.qml" ]] && exit 0

printf '%s\n' "$*" >>"$OMARCHY_TEST_QS_LOG"

# Other configs' instances, one "<config dir> <pid>" per line.
strays=${OMARCHY_TEST_QS_STRAYS:-/nonexistent}

case " $* " in
  *' list '*)
    # Like Quickshell, list only instances still running.
    [[ -f $strays ]] && while read -r dir pid _; do
      [[ $(awk '{ print $3 }' "/proc/$pid/stat" 2>/dev/null) =~ ^[RSDT]$ ]] && printf '%s %s\n' "$dir" "$pid"
    done <"$strays" | jq -R -s -c 'split("\n") | map(select(length > 0) | split(" ") | {config_path: (.[0] + "/shell.qml"), pid: (.[1] | tonumber)})'
    ;;
  *' kill --pid '*)
    awk -v pid="$3" '$2 == pid { found = 1 } END { exit !found }' "$strays" 2>/dev/null || exit 1
    # A frozen instance never answers.
    awk -v pid="$3" '$2 == pid && $3 == "frozen" { found = 1 } END { exit !found }' "$strays" && exit 124
    # The instance outlasts the client's timeout and exits a moment later.
    # Several exit together, so each rewrite of the list holds a lock.
    (
      sleep 0.5
      kill "$3" 2>/dev/null
      flock 9
      awk -v pid="$3" '$2 != pid' "$strays" >"$strays.next"
      mv "$strays.next" "$strays"
    ) 9>"$strays.lock" &
    exit 124
    ;;
  *' kill -p '*)
    [[ $3 == "$OMARCHY_TEST_SESSION_PATH/shell" ]] || exit 1

    pid=$(head -n 1 "$OMARCHY_TEST_QS_STATE")
    [[ $pid =~ ^[0-9]+$ ]] || exit 1
    kill "$pid" 2>/dev/null
    while kill -0 "$pid" 2>/dev/null; do sleep 0.01; done
    awk 'NR > 1' "$OMARCHY_TEST_QS_STATE" >"$OMARCHY_TEST_QS_STATE.next"
    mv "$OMARCHY_TEST_QS_STATE.next" "$OMARCHY_TEST_QS_STATE"
    ;;
  *' -n -p '*)
    printf '%s\n' "${OMARCHY_TEST_TRANSIENT_ENV-unset}" >"$OMARCHY_TEST_QS_ENV_LOG"
    printf '303\n' >"$OMARCHY_TEST_QS_STATE"
    [[ ! -f $strays ]] || cp "$strays" "$strays.at-launch"
    ;;
esac
SH

cat >"$restart_bin/hyprctl" <<'SH'
#!/bin/bash

if [[ ${1:-} == "instances" && ${2:-} == "-j" ]]; then
  if [[ -n ${OMARCHY_TEST_HYPRCTL_INSTANCES+x} ]]; then
    printf '%s' "$OMARCHY_TEST_HYPRCTL_INSTANCES"
  elif [[ -S $XDG_RUNTIME_DIR/wayland-1 ]]; then
    printf '[{"instance":"other-session","wl_socket":"wayland-2"},{"instance":"%s","wl_socket":"wayland-1"}]\n' \
      "${HYPRLAND_INSTANCE_SIGNATURE:-restart-test}"
  else
    printf '[]\n'
  fi
elif [[ ${1:-} == "-j" && ${2:-} == "monitors" ]]; then
  # Hyprland reports an active session lock as a reason the monitor cannot hand
  # a client the whole screen, not as a workspace.
  if [[ ${OMARCHY_TEST_SESSION_LOCKED:-0} == 1 ]]; then
    printf '[{"name":"eDP-1","solitaryBlockedBy":["WINDOWED","LOCK","CANDIDATE"]}]\n'
  else
    printf '[{"name":"eDP-1","solitaryBlockedBy":["WINDOWED","CANDIDATE"]}]\n'
  fi
elif [[ ${1:-} == "getoption" && ${2:-} == "misc:lockdead_screen_delay" && ${3:-} == "-j" ]]; then
  printf '{"int": %s}\n' "${OMARCHY_TEST_LOCKDEAD_DELAY:-1000}"
elif [[ ${1:-} == "eval" ]]; then
  if [[ -f ${OMARCHY_TEST_QS_STATE:-}.locked ]]; then
    printf 'eval locked %s\n' "${2:-}" >>"$OMARCHY_TEST_DISPATCH_LOG"
  else
    printf 'eval unlocked %s\n' "${2:-}" >>"$OMARCHY_TEST_DISPATCH_LOG"
  fi
  printf 'ok\n'
  if [[ ${OMARCHY_TEST_INTERRUPT_DELAY:-0} == "1" && $2 == *"lockdead_screen_delay = 0 "* ]]; then
    kill -TERM "$PPID"
  fi
elif [[ ${1:-} == "dispatch" && ${2:-} == hl.dsp.exec_cmd* ]]; then
  printf '%s\n' "${2:-}" >>"$OMARCHY_TEST_DISPATCH_LOG"
  OMARCHY_PATH="$OMARCHY_TEST_SESSION_PATH" \
    env -u OMARCHY_TEST_TRANSIENT_ENV omarchy-launch-shell
  printf 'ok\n'
elif [[ ${1:-} == "dispatch" ]]; then
  exit 1
fi
SH

# Keep the test hermetic where journald has no usable stream socket.
cat >"$restart_bin/systemd-cat" <<'SH'
#!/bin/bash

while (( $# > 0 )); do
  [[ $1 == "--" ]] && { shift; break; }
  shift
done
exec "$@"
SH

cat >"$restart_bin/systemctl" <<'SH'
#!/bin/bash

if [[ ${1:-} == "--user" && ${2:-} == "show-environment" ]]; then
  printf 'OMARCHY_PATH=%s\n' "$OMARCHY_TEST_SESSION_PATH"
  [[ -n ${OMARCHY_TEST_SESSION_RUNTIME_DIR:-} ]] && printf 'XDG_RUNTIME_DIR=%s\n' "$OMARCHY_TEST_SESSION_RUNTIME_DIR"
elif [[ ${1:-} == "--user" && ${2:-} == "try-restart" ]]; then
  exit 0
else
  exit 1
fi
SH

cat >"$restart_bin/busctl" <<'SH'
#!/bin/bash
if [[ -z ${OMARCHY_TEST_NOTIFICATION_CHECKS:-} ]]; then
  echo 'b false'
else
  checks=0
  [[ ! -f $OMARCHY_TEST_NOTIFICATION_CHECKS ]] || read -r checks <"$OMARCHY_TEST_NOTIFICATION_CHECKS"
  (( checks += 1 ))
  printf '%s\n' "$checks" >"$OMARCHY_TEST_NOTIFICATION_CHECKS"
  # The service was running before the restart and, when asked to, never
  # comes back afterwards.
  if [[ ${OMARCHY_TEST_NOTIFICATIONS_DIE:-0} == 1 ]]; then
    (( checks == 1 )) && echo 'b true' || echo 'b false'
    exit 0
  fi
  if (( checks == 1 || checks >= 4 )); then
    echo 'b true'
  else
    echo 'b false'
  fi
fi
SH

chmod +x "$restart_bin/qs" "$restart_bin/quickshell" "$restart_bin/hyprctl" "$restart_bin/systemd-cat" "$restart_bin/systemctl" "$restart_bin/busctl"

sleep 30 &
restart_pid_one=$!
sleep 30 &
restart_pid_two=$!
printf '%s\n%s\n' "$restart_pid_one" "$restart_pid_two" >"$restart_state"

caller_root="$test_tmp/caller-root"
mkdir -p "$caller_root/shell"
touch "$caller_root/shell/shell.qml"

PATH="$restart_bin:$PATH" \
OMARCHY_PATH="$caller_root" \
XDG_RUNTIME_DIR="$runtime_dir" \
OMARCHY_TEST_QS_STATE="$restart_state" \
OMARCHY_TEST_QS_LOG="$restart_log" \
OMARCHY_TEST_QS_ENV_LOG="$restart_env_log" \
OMARCHY_TEST_DISPATCH_LOG="$dispatch_log" \
OMARCHY_TEST_IPC_LOG="$ipc_log" \
OMARCHY_TEST_SESSION_PATH="$restart_root" \
OMARCHY_TEST_TRANSIENT_ENV=leaked \
OMARCHY_TEST_NOTIFICATION_CHECKS="$test_tmp/notification-checks" \
  timeout 5 "$ROOT/bin/omarchy-restart-shell"

if kill -0 "$restart_pid_one" 2>/dev/null; then
  fail "restart stops the first matching shell instance"
fi
if kill -0 "$restart_pid_two" 2>/dev/null; then
  fail "restart stops duplicate matching shell instances"
fi
wait "$restart_pid_one" 2>/dev/null || true
wait "$restart_pid_two" 2>/dev/null || true
restart_pid_one=""
restart_pid_two=""
[[ $(<"$restart_state") == 303 ]] || fail "restart leaves exactly one fresh shell instance"
[[ $(grep -c '^-n -p ' "$restart_log") == 1 ]] || fail "restart launches one fresh shell process"
grep -F "kill -p $restart_root/shell --any-display" "$restart_log" >/dev/null || fail "restart stops the shell from the session checkout"
[[ $(<"$restart_env_log") == "unset" ]] || fail "restart uses the Hyprland session environment for the fresh shell"
grep -F 'hl.dsp.exec_cmd("omarchy-launch-shell")' "$dispatch_log" >/dev/null || fail "restart launches the fresh shell through Hyprland"
! grep -F 'lockdead_screen_delay' "$dispatch_log" >/dev/null || fail "unlocked restart does not change lockdead_screen_delay" "$(cat "$dispatch_log")"
grep -F "ipc -n -p $restart_root/shell call -- shell ping" "$ipc_log" >/dev/null || fail "restart checks readiness in the session checkout"
pass "restart replaces duplicate shell instances from the session checkout"
[[ $(<"$test_tmp/notification-checks") == 4 ]] || fail "restart waits for the existing notification service after core IPC is ready"
pass "restart waits for notification readiness before one-time update hooks"

: >"$restart_log"
printf '303\n' >"$restart_state"
touch "$restart_state.locked"

locked_error=$(PATH="$restart_bin:$PATH" \
  OMARCHY_PATH="$restart_root" \
  XDG_RUNTIME_DIR="$runtime_dir" \
  OMARCHY_TEST_SESSION_LOCKED=1 \
  OMARCHY_TEST_QS_STATE="$restart_state" \
  OMARCHY_TEST_QS_LOG="$restart_log" \
  OMARCHY_TEST_DISPATCH_LOG="$dispatch_log" \
  OMARCHY_TEST_IPC_LOG="$ipc_log" \
  OMARCHY_TEST_SESSION_PATH="$restart_root" \
  "$ROOT/bin/omarchy-restart-shell" 2>&1) && fail "restart refuses while the shell lock is active"

[[ $locked_error == "Refusing to restart Omarchy shell while the session is locked." ]] || fail "locked restart explains why it was refused" "$locked_error"
[[ $(<"$restart_state") == 303 ]] || fail "locked restart preserves the running shell"
[[ ! -s $restart_log ]] || fail "locked restart does not stop or launch Quickshell"
pass "restart preserves the shell while its lock is active"

: >"$restart_log"
: >"$dispatch_log"
touch "$runtime_dir/omarchy-tiny"
PATH="$restart_bin:$PATH" \
OMARCHY_PATH="$restart_root" \
XDG_RUNTIME_DIR="$runtime_dir" \
OMARCHY_TEST_QS_STATE="$restart_state" \
OMARCHY_TEST_QS_LOG="$restart_log" \
OMARCHY_TEST_DISPATCH_LOG="$dispatch_log" \
OMARCHY_TEST_IPC_LOG="$ipc_log" \
OMARCHY_TEST_SESSION_PATH="$restart_root" \
  "$ROOT/bin/omarchy-restart-shell" || fail "restart succeeds in Tiny"
rm -f "$runtime_dir/omarchy-tiny"
[[ ! -s $restart_log && ! -s $dispatch_log ]] || fail "restart in Tiny neither stops nor launches a shell"
pass "restart leaves Tiny without a shell"

assert_lockdead_dispatch() {
  local message=$1
  shift
  local expected actual

  expected=$(printf '%s\n' "$@")
  actual=$(awk '/lockdead_screen_delay/ || $0 == "hl.dsp.exec_cmd(\"omarchy-launch-shell\")"' "$dispatch_log")
  [[ $actual == "$expected" ]] || fail "$message" "$(cat "$dispatch_log")"
}

restart_stranded() {
  local deadline=$1
  shift
  : >"$dispatch_log"
  : >"$restart_log"
  : >"$ipc_log"
  rm -f "$restart_state.locked"

  PATH="$restart_bin:$PATH" \
  OMARCHY_PATH="$restart_root" \
  XDG_RUNTIME_DIR="$runtime_dir" \
  OMARCHY_TEST_SESSION_LOCKED=1 \
  OMARCHY_TEST_QS_STATE="$restart_state" \
  OMARCHY_TEST_QS_LOG="$restart_log" \
  OMARCHY_TEST_QS_ENV_LOG="$restart_env_log" \
  OMARCHY_TEST_DISPATCH_LOG="$dispatch_log" \
  OMARCHY_TEST_IPC_LOG="$ipc_log" \
  OMARCHY_TEST_SESSION_PATH="$restart_root" \
    env "$@" timeout "$deadline" "$ROOT/bin/omarchy-restart-shell"
}

# A LOCK session without an active locker — dead shell or a launcher
# relaunch holding no lock — is the failsafe: restart must proceed,
# re-acquire the session lock, and wait for it to report secure.
sleep 30 &
restart_pid_one=$!
printf '%s\n' "$restart_pid_one" >"$restart_state"
restart_stranded 5 OMARCHY_TEST_LOCKDEAD_DELAY=1000 || fail "locked restart recovers when the lock client is dead"

if kill -0 "$restart_pid_one" 2>/dev/null; then
  fail "dead-lock recovery stops the stale shell instance"
fi
wait "$restart_pid_one" 2>/dev/null || true
restart_pid_one=""
[[ $(<"$restart_state") == 303 ]] || fail "dead-lock recovery leaves one fresh shell instance"
grep -F "ipc -n -p $restart_root/shell call -- lock lock" "$ipc_log" >/dev/null || fail "dead-lock recovery re-acquires the session lock"
grep -F "ipc -n -p $restart_root/shell call -- lock status" "$ipc_log" >/dev/null || fail "dead-lock recovery waits for the lock to become secure"
assert_lockdead_dispatch \
  "dead-lock recovery zeros lockdead_screen_delay before launch and restores it after relock" \
  'eval unlocked hl.config({ misc = { lockdead_screen_delay = 0 } })' \
  'hl.dsp.exec_cmd("omarchy-launch-shell")' \
  'eval locked hl.config({ misc = { lockdead_screen_delay = 1000 } })'
pass "restart recovers a locked session whose lock client died"

# Lock recovery must not wait on the notification plugin: a stranded user gets
# the lock back even when notifications never return, and the restart then
# reports the missing service rather than claiming success.
sleep 30 &
restart_pid_one=$!
printf '%s\n' "$restart_pid_one" >"$restart_state"
rm -f "$test_tmp/notification-checks"
if restart_stranded 10 OMARCHY_TEST_NOTIFICATION_CHECKS="$test_tmp/notification-checks" OMARCHY_TEST_NOTIFICATIONS_DIE=1 >"$test_tmp/dead-notifications.out" 2>&1; then
  fail "a restart whose notification service never returns must not report success"
fi
wait "$restart_pid_one" 2>/dev/null || true
restart_pid_one=""
grep -F "ipc -n -p $restart_root/shell call -- lock lock" "$ipc_log" >/dev/null || fail "lock recovery waited on the notification service" "$(cat "$ipc_log")"
[[ -f $restart_state.locked ]] || fail "lock recovery did not re-secure the session without notifications"
assert_lockdead_dispatch \
  "dead-lock recovery restores lockdead_screen_delay once even when notifications fail" \
  'eval unlocked hl.config({ misc = { lockdead_screen_delay = 0 } })' \
  'hl.dsp.exec_cmd("omarchy-launch-shell")' \
  'eval locked hl.config({ misc = { lockdead_screen_delay = 1000 } })'
grep -q "notification service did not become ready" "$test_tmp/dead-notifications.out" || fail "a missing notification service is not reported" "$(cat "$test_tmp/dead-notifications.out")"
pass "restart recovers the lock even when the notification service never returns"

# When misc:lockdead_screen_delay is already 0, dead-lock recovery should not
# alter or restore it.
sleep 30 &
restart_pid_one=$!
printf '%s\n' "$restart_pid_one" >"$restart_state"
restart_stranded 5 OMARCHY_TEST_LOCKDEAD_DELAY=0 || fail "dead-lock recovery succeeds when lockdead_screen_delay is already 0"

wait "$restart_pid_one" 2>/dev/null || true
restart_pid_one=""
assert_lockdead_dispatch \
  "dead-lock recovery skips changing lockdead_screen_delay when it is already 0" \
  'hl.dsp.exec_cmd("omarchy-launch-shell")'
pass "restart leaves lockdead_screen_delay untouched when it is already 0"

: >"$restart_state"
interrupt_status=0
restart_stranded 5 OMARCHY_TEST_LOCKDEAD_DELAY=3000 OMARCHY_TEST_INTERRUPT_DELAY=1 || interrupt_status=$?
(( interrupt_status == 143 )) || fail "interrupted recovery exits on TERM (got $interrupt_status)"
assert_lockdead_dispatch \
  "interruption during the delay change restores the original value" \
  'eval unlocked hl.config({ misc = { lockdead_screen_delay = 0 } })' \
  'eval unlocked hl.config({ misc = { lockdead_screen_delay = 3000 } })'
pass "restart restores the delay when interrupted during the change"

# If dead-lock recovery fails before the lock is re-secured, the EXIT trap
# must still restore misc:lockdead_screen_delay.
sleep 30 &
restart_pid_one=$!
printf '%s\n' "$restart_pid_one" >"$restart_state"
failed_relock_status=0
failed_relock_output=$(restart_stranded 45 OMARCHY_TEST_LOCKDEAD_DELAY=1000 OMARCHY_TEST_LOCK_FAIL=1 2>&1) || failed_relock_status=$?

wait "$restart_pid_one" 2>/dev/null || true
restart_pid_one=""
(( failed_relock_status == 1 )) || fail "failed dead-lock recovery exits with status 1 (got $failed_relock_status)" "$failed_relock_output"
[[ $failed_relock_output == *"session lock was not re-secured"* ]] || fail "failed dead-lock recovery reports why it failed" "$failed_relock_output"
assert_lockdead_dispatch \
  "failed dead-lock recovery restores lockdead_screen_delay on exit" \
  'eval unlocked hl.config({ misc = { lockdead_screen_delay = 0 } })' \
  'hl.dsp.exec_cmd("omarchy-launch-shell")' \
  'eval unlocked hl.config({ misc = { lockdead_screen_delay = 1000 } })'
pass "restart restores lockdead_screen_delay when dead-lock recovery fails"

# A worktree's shell left running after a visual check holds the notification
# server and is out of omarchy-shell's reach, so a restart stops it too. A
# Quickshell config that is not an Omarchy tree is someone else's and stays.
worktree_root="$test_tmp/worktree"
other_root="$test_tmp/other"
mkdir -p "$worktree_root/shell" "$worktree_root/bin" "$other_root/shell"
ln -s "$ROOT/bin/omarchy-launch-shell" "$worktree_root/bin/omarchy-launch-shell"
sleep 30 &
restart_pid_one=$!
sleep 30 &
restart_pid_two=$!
# A worktree deleted under its running shell: only the shell's environment
# still names the tree.
deleted_root="$test_tmp/deleted-worktree"
OMARCHY_PATH="$deleted_root" sleep 30 &
restart_pid_three=$!
printf '%s %s\n%s %s\n%s %s\n' "$worktree_root/shell" "$restart_pid_one" "$other_root/shell" "$restart_pid_two" \
  "$deleted_root/shell" "$restart_pid_three" >"$test_tmp/strays"
printf '303\n' >"$restart_state"
rm -f "$restart_state.locked" "$test_tmp/notification-checks"
: >"$restart_log"

PATH="$restart_bin:$PATH" \
OMARCHY_PATH="$restart_root" \
XDG_RUNTIME_DIR="$runtime_dir" \
OMARCHY_TEST_QS_STATE="$restart_state" \
OMARCHY_TEST_QS_STRAYS="$test_tmp/strays" \
OMARCHY_TEST_QS_LOG="$restart_log" \
OMARCHY_TEST_QS_ENV_LOG="$restart_env_log" \
OMARCHY_TEST_DISPATCH_LOG="$dispatch_log" \
OMARCHY_TEST_IPC_LOG="$ipc_log" \
OMARCHY_TEST_SESSION_PATH="$restart_root" \
  timeout 5 "$ROOT/bin/omarchy-restart-shell" || fail "restart with a worktree shell running succeeds"

if kill -0 "$restart_pid_one" 2>/dev/null; then
  fail "restart stops a worktree's shell" "$(cat "$restart_log")"
fi
! grep -q "^$worktree_root/shell " "$test_tmp/strays.at-launch" || fail "restart waits for a slow worktree shell to exit before launching"
if kill -0 "$restart_pid_three" 2>/dev/null; then
  fail "restart stops the shell of a deleted worktree" "$(cat "$restart_log")"
fi
kill -0 "$restart_pid_two" 2>/dev/null || fail "restart leaves a Quickshell config outside Omarchy running"
wait "$restart_pid_one" "$restart_pid_three" 2>/dev/null || true
restart_pid_one=""
restart_pid_three=""
[[ $(<"$restart_state") == 303 ]] || fail "restart with a worktree shell leaves one fresh session shell"
pass "restart stops a worktree's shell and leaves other Quickshell configs alone"

# A frozen shell never answers the IPC kill, and the fresh shell cannot start
# beside it, so the restart kills it, with a signal it cannot ignore.
(trap '' TERM; exec sleep 60) >/dev/null 2>&1 &
restart_pid_one=$!
disown "$restart_pid_one"
printf '%s %s frozen\n' "$worktree_root/shell" "$restart_pid_one" >"$test_tmp/strays"
printf '303\n' >"$restart_state"
: >"$dispatch_log"

frozen_output=$(PATH="$restart_bin:$PATH" \
  OMARCHY_PATH="$restart_root" \
  XDG_RUNTIME_DIR="$runtime_dir" \
  OMARCHY_TEST_QS_STATE="$restart_state" \
  OMARCHY_TEST_QS_STRAYS="$test_tmp/strays" \
  OMARCHY_TEST_QS_LOG="$restart_log" \
  OMARCHY_TEST_QS_ENV_LOG="$restart_env_log" \
  OMARCHY_TEST_DISPATCH_LOG="$dispatch_log" \
  OMARCHY_TEST_IPC_LOG="$ipc_log" \
  OMARCHY_TEST_SESSION_PATH="$restart_root" \
  timeout 45 "$ROOT/bin/omarchy-restart-shell" 2>&1) || fail "restart with a frozen shell succeeds" "$frozen_output"

[[ $(awk '{ print $3 }' "/proc/$restart_pid_one/stat" 2>/dev/null) =~ ^[RSDT]$ ]] && fail "restart kills a shell that ignores the IPC kill"
wait "$restart_pid_one" 2>/dev/null || true
restart_pid_one=""
grep -F 'hl.dsp.exec_cmd("omarchy-launch-shell")' "$dispatch_log" >/dev/null || fail "restart launches a fresh shell after killing a frozen one"
pass "restart kills a frozen shell that ignores the IPC kill"

restart_with_test_display() {
  local runtime=$1 deadline=$2
  shift 2

  env -u WAYLAND_DISPLAY -u DISPLAY -u HYPRLAND_INSTANCE_SIGNATURE "$@" \
    PATH="$restart_bin:$PATH" \
    OMARCHY_PATH="$restart_root" \
    XDG_RUNTIME_DIR="$runtime" \
    OMARCHY_TEST_QS_STATE="$restart_state" \
    OMARCHY_TEST_QS_LOG="$restart_log" \
    OMARCHY_TEST_QS_ENV_LOG="$restart_env_log" \
    OMARCHY_TEST_COVER_LOG="$cover_log" \
    OMARCHY_TEST_DISPATCH_LOG="$dispatch_log" \
    OMARCHY_TEST_IPC_LOG="$ipc_log" \
    OMARCHY_TEST_SESSION_PATH="$restart_root" \
    timeout "$deadline" "$ROOT/bin/omarchy-restart-shell"
}

# SSH callers inherit neither a display nor a Hyprland signature.
sleep 30 &
restart_pid_one=$!
printf '%s\n' "$restart_pid_one" >"$restart_state"
rm -f "$restart_state.locked"
cover_log="$test_tmp/restart-cover.log"
: >"$cover_log"
: >"$restart_log"

restart_with_test_display "$runtime_dir" 5 || fail "restart from a displayless caller succeeds"

wait "$restart_pid_one" 2>/dev/null || true
restart_pid_one=""
[[ $(<"$restart_state") == 303 ]] || fail "restart without WAYLAND_DISPLAY still brings up a fresh shell"
[[ $(grep -c '/restart-cover.qml' "$cover_log") == 1 ]] || fail "restart over SSH still holds the cover" "$(cat "$cover_log")"
grep -F ' display=wayland-1' "$cover_log" >/dev/null || fail "the SSH cover renders on the session's recovered display" "$(cat "$cover_log")"
pass "restart over SSH recovers the display and keeps holding the cover"

# Without a display, the restart should reach the launch and report its readiness failure.
runtime_dir_headless="$test_tmp/runtime-headless"
mkdir -p "$runtime_dir_headless/hypr/restart-test"
: >"$cover_log"
: >"$dispatch_log"
sleep 30 &
restart_pid_one=$!
printf '%s\n' "$restart_pid_one" >"$restart_state"

headless_status=0
headless_output=$(restart_with_test_display "$runtime_dir_headless" 90 WAYLAND_DISPLAY=wayland-missing 2>&1) || headless_status=$?

wait "$restart_pid_one" 2>/dev/null || true
restart_pid_one=""
(( headless_status == 1 )) || fail "headless restart reports a readiness error (status $headless_status)" "$headless_output"
[[ $headless_output == *"Omarchy shell did not become ready after restart."* ]] || fail "headless restart reports why it failed" "$headless_output"
grep -F 'hl.dsp.exec_cmd("omarchy-launch-shell")' "$dispatch_log" >/dev/null || fail "headless restart dispatches the shell launch"
[[ ! -s $cover_log ]] || fail "restart with no display does not start the restart cover" "$(cat "$cover_log")"
pass "restart with no display skips the cover and still dispatches the shell launch"

sleep 30 &
restart_pid_one=$!
printf '%s\n' "$restart_pid_one" >"$restart_state"
: >"$cover_log"
: >"$restart_log"

restart_with_test_display "$runtime_dir" 5 "WAYLAND_DISPLAY=$runtime_dir/wayland-2" || fail "restart with a display succeeds"

wait "$restart_pid_one" 2>/dev/null || true
restart_pid_one=""
[[ $(grep -c '/restart-cover.qml' "$cover_log") == 1 ]] || fail "restart with a display still starts the restart cover"
grep -F " display=$runtime_dir/wayland-2" "$cover_log" >/dev/null || fail "an explicit WAYLAND_DISPLAY reaches the cover untouched" "$(cat "$cover_log")"
pass "restart in a session keeps holding the restart cover"

# Non-PAM SSH callers (such as Tailscale SSH) also leave XDG_RUNTIME_DIR unset.
# The restart must recover and export XDG_RUNTIME_DIR before launching the cover,
# or libwayland-client cannot resolve the relative WAYLAND_DISPLAY and Qt aborts.
sleep 30 &
restart_pid_one=$!
printf '%s\n' "$restart_pid_one" >"$restart_state"
: >"$cover_log"
: >"$restart_log"

env -u XDG_RUNTIME_DIR -u WAYLAND_DISPLAY -u DISPLAY -u HYPRLAND_INSTANCE_SIGNATURE -u QT_QPA_PLATFORM -u QS_DISABLE_CRASH_HANDLER \
  PATH="$restart_bin:$PATH" \
  OMARCHY_PATH="$restart_root" \
  OMARCHY_TEST_QS_STATE="$restart_state" \
  OMARCHY_TEST_QS_LOG="$restart_log" \
  OMARCHY_TEST_QS_ENV_LOG="$restart_env_log" \
  OMARCHY_TEST_COVER_LOG="$cover_log" \
  OMARCHY_TEST_DISPATCH_LOG="$dispatch_log" \
  OMARCHY_TEST_IPC_LOG="$ipc_log" \
  OMARCHY_TEST_SESSION_PATH="$restart_root" \
  OMARCHY_TEST_SESSION_RUNTIME_DIR="$runtime_dir" \
  timeout 5 "$ROOT/bin/omarchy-restart-shell" || fail "restart without XDG_RUNTIME_DIR succeeds"

wait "$restart_pid_one" 2>/dev/null || true
restart_pid_one=""
[[ $(<"$restart_state") == 303 ]] || fail "restart without XDG_RUNTIME_DIR still brings up a fresh shell"
[[ $(grep -c '/restart-cover.qml' "$cover_log") == 1 ]] || fail "restart without XDG_RUNTIME_DIR still holds the cover" "$(cat "$cover_log")"
grep -F " display=wayland-1 runtime=$runtime_dir platform=wayland crash_handler=1" "$cover_log" >/dev/null ||
  fail "the restart cover receives exported XDG_RUNTIME_DIR, Wayland platform, and disabled crash handler" "$(cat "$cover_log")"
pass "restart without XDG_RUNTIME_DIR exports the runtime dir for the cover"

# If XDG_RUNTIME_DIR cannot be resolved to an existing directory, skip the cover
# even if WAYLAND_DISPLAY points to an absolute socket.
sleep 30 &
restart_pid_one=$!
printf '%s\n' "$restart_pid_one" >"$restart_state"
: >"$cover_log"
: >"$restart_log"

env -u XDG_RUNTIME_DIR -u DISPLAY \
  HYPRLAND_INSTANCE_SIGNATURE=restart-test \
  WAYLAND_DISPLAY="$runtime_dir/wayland-2" \
  PATH="$restart_bin:$PATH" \
  OMARCHY_PATH="$restart_root" \
  OMARCHY_TEST_QS_STATE="$restart_state" \
  OMARCHY_TEST_QS_LOG="$restart_log" \
  OMARCHY_TEST_QS_ENV_LOG="$restart_env_log" \
  OMARCHY_TEST_COVER_LOG="$cover_log" \
  OMARCHY_TEST_DISPATCH_LOG="$dispatch_log" \
  OMARCHY_TEST_IPC_LOG="$ipc_log" \
  OMARCHY_TEST_SESSION_PATH="$restart_root" \
  OMARCHY_TEST_SESSION_RUNTIME_DIR="$test_tmp/missing-runtime" \
  timeout 5 "$ROOT/bin/omarchy-restart-shell" || fail "restart with missing runtime dir succeeds"

wait "$restart_pid_one" 2>/dev/null || true
restart_pid_one=""
[[ $(<"$restart_state") == 303 ]] || fail "restart with missing runtime dir still brings up a fresh shell"
[[ ! -s $cover_log ]] || fail "restart skips the cover when XDG_RUNTIME_DIR cannot be resolved" "$(cat "$cover_log")"
pass "restart skips the cover when XDG_RUNTIME_DIR does not exist"

# Without any running Hyprland instance (e.g. headless SSH before login),
# restart exits immediately without querying hyprctl, printing jq errors,
# dispatching a launch, or stalling on shell readiness.
runtime_dir_no_hypr="$test_tmp/runtime-no-hypr"
mkdir -p "$runtime_dir_no_hypr"
: >"$cover_log"
: >"$dispatch_log"
: >"$restart_log"

no_hypr_status=0
no_hypr_output=$(restart_with_test_display "$runtime_dir_no_hypr" 5 \
  OMARCHY_TEST_HYPRCTL_INSTANCES=$'\n]\n' 2>&1) || no_hypr_status=$?

(( no_hypr_status == 0 )) || fail "restart with no Hyprland instance exits 0 (status $no_hypr_status)" "$no_hypr_output"
[[ -z $no_hypr_output ]] || fail "restart with no Hyprland instance stays quiet" "$no_hypr_output"
[[ ! -s $dispatch_log ]] || fail "restart with no Hyprland instance does not dispatch a launch" "$(cat "$dispatch_log")"
[[ ! -s $restart_log ]] || fail "restart with no Hyprland instance does not stop or launch Quickshell" "$(cat "$restart_log")"
[[ ! -s $cover_log ]] || fail "restart with no Hyprland instance does not start the cover" "$(cat "$cover_log")"
pass "restart with no Hyprland instance exits cleanly without stalling"

# Malformed hyprctl instances JSON with a running Hyprland instance must not
# emit a jq parse error; the restart skips the cover and still brings up the shell.
sleep 30 &
restart_pid_one=$!
printf '%s\n' "$restart_pid_one" >"$restart_state"
: >"$cover_log"
: >"$restart_log"

malformed_status=0
malformed_output=$(restart_with_test_display "$runtime_dir" 5 \
  HYPRLAND_INSTANCE_SIGNATURE=restart-test \
  OMARCHY_TEST_HYPRCTL_INSTANCES=$'\n]\n' 2>&1) || malformed_status=$?

wait "$restart_pid_one" 2>/dev/null || true
restart_pid_one=""
(( malformed_status == 0 )) || fail "restart with malformed hyprctl instances JSON succeeds (status $malformed_status)" "$malformed_output"
[[ -z $malformed_output ]] || fail "restart with malformed hyprctl instances JSON emits no jq error" "$malformed_output"
[[ $(<"$restart_state") == 303 ]] || fail "restart with malformed hyprctl instances JSON still brings up a fresh shell"
[[ ! -s $cover_log ]] || fail "restart skips the cover when display recovery gets malformed JSON" "$(cat "$cover_log")"
pass "restart ignores malformed hyprctl instances JSON without printing jq errors"
