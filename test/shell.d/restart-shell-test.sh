#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

source "$ROOT/test/shell.d/fixtures/restart-shell.sh"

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
