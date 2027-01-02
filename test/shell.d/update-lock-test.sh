#!/bin/bash

set -euo pipefail

source "$(dirname "$0")/base-test.sh"

source "$SHELL_TEST_DIR/fixtures/sudo-boundary-test.sh"
test_tmp="$boundary_tmp"
stub_bin="$SUDO_TEST_ROOT/bin"
test_home="$SUDO_TEST_HOME"
runtime_dir="/run/user/$(id -u)"
test_run_id="test-$BASHPID-$RANDOM"
update_lock_name="omarchy-update-$test_run_id.lock"
stay_awake_dir_name="omarchy-update-stay-awake-$test_run_id"
trap 'rm -rf -- "$runtime_dir/$stay_awake_dir_name"; rm -f -- "$runtime_dir/$update_lock_name" "/tmp/omarchy-$(id -u)/$update_lock_name"; rm -rf -- "$boundary_tmp"' EXIT
for command in omarchy-update omarchy-update-lock omarchy-update-stay-awake; do
  rm -f "$SUDO_TEST_ROOT/bin/$command"
  copy_boundary_file "bin/$command"
done
sed -i \
  -e "s#/tmp/omarchy-update\.log#$test_tmp/update.log#g" \
  -e "s/omarchy-update\.lock/$update_lock_name/g" \
  -e "s#state_dir=\"\$state_base/omarchy-update-stay-awake\"#state_dir=\"\$state_base/$stay_awake_dir_name\"#" \
  "$SUDO_TEST_ROOT/bin/omarchy-update" \
  "$SUDO_TEST_ROOT/bin/omarchy-update-lock" \
  "$SUDO_TEST_ROOT/bin/omarchy-update-stay-awake"
cat >"$SUDO_TEST_ROOT/mock/setpriv" <<'STUB'
#!/bin/bash
while [[ ${1:-} == --* ]]; do
  case "$1" in
    --reuid|--regid) shift 2 ;;
    --clear-groups) shift ;;
    *) exit 90 ;;
  esac
done
exec "$@"
STUB
chmod +x "$SUDO_TEST_ROOT/mock/setpriv"

run_with_lock_env() {
  SUDO_TEST_HOME="$test_home" \
  XDG_RUNTIME_DIR="$runtime_dir" \
  XDG_STATE_HOME="$test_tmp/state" \
  PATH="$stub_bin:$ROOT/bin:$PATH" \
    "$@"
}

write_stub() {
  local name="$1"
  local body="$2"

  rm -f "$stub_bin/$name"
  cat >"$stub_bin/$name" <<SH
#!/bin/bash
$body
SH
  chmod +x "$stub_bin/$name"
}

for command in \
  omarchy-toggle-idle \
  pkexec \
  systemd-inhibit \
  omarchy-update-pkg-prune \
  omarchy-update-dev \
  omarchy-update-legacy-mac-check \
  omarchy-update-repo-priority \
  omarchy-update-keyring \
  omarchy-update-system-pkgs \
  omarchy-update-apple-graphics \
  omarchy-migrate \
  omarchy-update-aur-pkgs \
  omarchy-restart-browser \
  omarchy-update-mise \
  omarchy-update-orphan-pkgs \
  omarchy-update-boot \
  omarchy-hook \
  omarchy-update-analyze-logs \
  omarchy-restart-shell \
  omarchy-shell \
  omarchy-update-restart; do
  write_stub "$command" 'exit 0'
done
write_stub omarchy-update-available 'exit 1'
write_stub omarchy-done 'exit 0'
write_stub pkexec 'exec "$@"'
ln -s ../bin/pkexec "$SUDO_TEST_ROOT/mock/pkexec"
write_stub systemd-inhibit 'while [[ $1 == --* ]]; do shift; done; exec "$@"'
ln -s ../bin/systemd-inhibit "$SUDO_TEST_ROOT/mock/systemd-inhibit"

# omarchy-update should hold the lock before snapshotting, so a second update
# cannot even enter its pre-update snapshot.
update_snapshot_marker="$test_tmp/update-snapshot-started"
write_stub omarchy-snapshot 'echo started >"$TEST_MARKER"; sleep 0.8; exit 0'

OMARCHY_UPDATE_LOGGED=1 TEST_MARKER="$update_snapshot_marker" run_with_lock_env "$SUDO_TEST_ROOT/bin/omarchy-update" -y >"$test_tmp/update-first.out" 2>&1 &
update_pid=$!

for _ in {1..50}; do
  [[ -f $update_snapshot_marker ]] && break
  sleep 0.05
done
[[ -f $update_snapshot_marker ]] || fail "first omarchy-update reached snapshot under lock"

echo "active transcript" >"$test_tmp/update.log"
set +e
OMARCHY_UPDATE_LOGGED="" TEST_MARKER="$test_tmp/update-second-snapshot-started" run_with_lock_env "$SUDO_TEST_ROOT/bin/omarchy-update" -y >"$test_tmp/update-second.out" 2>&1
update_second_status=$?
set -e

wait "$update_pid"

[[ $update_second_status -ne 0 ]] || fail "second omarchy-update exits non-zero while update lock is held"
grep -q "already running" "$test_tmp/update-second.out" || fail "second omarchy-update reports held update lock"
[[ ! -f $test_tmp/update-second-snapshot-started ]] || fail "second omarchy-update did not snapshot while lock was held"
[[ $(<"$test_tmp/update.log") == "active transcript" ]] || fail "contender truncated the active update log"
pass "omarchy-update prevents overlapping top-level updates"

# The PID is only a diagnostic; flock still decides whether the lock is held.
# In particular, a rejected contender must leave the recorded PID intact.
read -r owner_pid <"$runtime_dir/$update_lock_name"
[[ $owner_pid =~ ^[0-9]+$ ]] || fail "update lock records an acquiring PID"
grep -q "Update lock acquired by PID $owner_pid\." "$test_tmp/update-second.out" ||
  fail "contender reports the holder without overwriting its PID"
# A stale PID in the file must not prevent the next acquisition.
printf '999999999\n' >"$runtime_dir/$update_lock_name"
run_with_lock_env "$stub_bin/omarchy-update-lock" run /bin/bash -c \
  'read -r owner <"$XDG_RUNTIME_DIR/'"$update_lock_name"'"; [[ $owner == "$$" ]]' ||
  fail "free flock replaces a stale diagnostic PID"
pass "update lock PID is diagnostic and survives rejected contenders"

# The sleep inhibitor deliberately outlives the step that starts it, so it must
# not inherit the update lock. An update killed before restore_update_inhibitors
# would otherwise leave the inhibitor holding the flock forever, blocking every
# later update and silencing omarchy-migrate-notify, which reads the same lock.
inhibit_pid_file="$test_tmp/inhibit-pid"
inhibit_args_log="$test_tmp/inhibit-args.log"
keyring_marker="$test_tmp/keyring-started"
write_stub omarchy-snapshot 'exit 0'
write_stub systemd-inhibit '
[[ -z ${INHIBIT_ARGS_LOG:-} ]] || printf "%s\n" "$@" >"$INHIBIT_ARGS_LOG"
[[ -z ${INHIBIT_PID_FILE:-} ]] || echo "$$" >"$INHIBIT_PID_FILE"
while [[ $1 == --* ]]; do shift; done
exec "$@"'
write_stub omarchy-update-keyring 'echo started >"$TEST_MARKER"; sleep 1; exit 0'

OMARCHY_UPDATE_LOGGED=1 TEST_MARKER="$keyring_marker" INHIBIT_PID_FILE="$inhibit_pid_file" INHIBIT_ARGS_LOG="$inhibit_args_log" \
  run_with_lock_env "$SUDO_TEST_ROOT/bin/omarchy-update" -y >"$test_tmp/update-inhibit.out" 2>&1 &
inhibit_update_pid=$!

for _ in {1..100}; do
  [[ -s $inhibit_pid_file && -f $keyring_marker ]] && break
  sleep 0.05
done
[[ -s $inhibit_pid_file ]] || fail "update starts its sleep inhibitor"

inhibitor_pid=$(<"$inhibit_pid_file")
kill -0 "$inhibitor_pid" 2>/dev/null || fail "sleep inhibitor is still running when its descriptors are inspected"

lock_target=$(readlink -f "$runtime_dir/$update_lock_name")
inhibitor_holds_lock=0
for fd in /proc/"$inhibitor_pid"/fd/*; do
  [[ -e $fd ]] || continue
  [[ $(readlink -f "$fd" 2>/dev/null) == "$lock_target" ]] && inhibitor_holds_lock=1
done

wait "$inhibit_update_pid"

# LidSwitchIgnoreInhibited defaults to yes, so logind ignores high-level sleep
# locks when the lid closes. Check the low-level lock from the real launcher.
grep -Fxq -- '--what=sleep:idle:handle-lid-switch' "$inhibit_args_log" ||
  fail "update inhibitor blocks the lid switch" "$(<"$inhibit_args_log")"
pass "update inhibitor blocks the lid switch during updates"

(( inhibitor_holds_lock == 0 )) || fail "update keeps the update lock out of the sleep inhibitor it leaves running"
pass "omarchy-update keeps the update lock out of its sleep inhibitor"

kill -0 "$inhibitor_pid" 2>/dev/null &&
  fail "update waits for its sleep inhibitor to stop before continuing"
pass "omarchy-update waits for its sleep inhibitor to stop"

if (( EUID != 0 )); then
  sudo_log="$SUDO_TEST_LOG"
  : >"$sudo_log"
  pkexec_marker="$test_tmp/pkexec-used"
  terminal_inhibit_pid_file="$test_tmp/terminal-inhibit-pid"
  write_stub pkexec '[[ -z ${PKEXEC_MARKER:-} ]] || touch "$PKEXEC_MARKER"; exec "$@"'
  write_stub systemd-inhibit 'sleep 0.2; while [[ $1 == --* ]]; do shift; done; exec "$@"'

  # sudo -b returns before its child is ready. Require start to wait for the
  # delayed child and succeed, then stop it before script tears down the PTY.
  terminal_driver="$test_tmp/terminal-stay-awake"
  cat >"$terminal_driver" <<'SH'
#!/bin/bash
set -euo pipefail
omarchy-update-stay-awake start
[[ -s $XDG_RUNTIME_DIR/REPLACE_STAY_AWAKE_DIR/inhibit-pid ]]
omarchy-update-stay-awake stop
[[ ! -e $XDG_RUNTIME_DIR/REPLACE_STAY_AWAKE_DIR/inhibit-pid ]]
SH
  sed -i "s/REPLACE_STAY_AWAKE_DIR/$stay_awake_dir_name/g" "$terminal_driver"
  chmod +x "$terminal_driver"

  SUDO_LOG="$sudo_log" PKEXEC_MARKER="$pkexec_marker" INHIBIT_PID_FILE="$terminal_inhibit_pid_file" \
    run_with_lock_env script -qefc "$terminal_driver" /dev/null >/dev/null

  grep -q -- '^sudo -b -- ' "$sudo_log" || fail "terminal inhibition runs its background command through sudo -b" "$(<"$sudo_log")"
  [[ ! -e $pkexec_marker ]] || fail "terminal sleep inhibition does not use pkexec"
  run_with_lock_env "$SUDO_TEST_ROOT/bin/omarchy-update-stay-awake" stop
  pass "terminal updates use sudo instead of Polkit for sleep inhibition"

  # A loaded CI VM can take seconds to spawn the helper's processes, so these
  # waits end on the event, with a long bound only for a run that hangs.
  wait_for_process_exit() {
    local process_pid="$1"

    for _ in {1..500}; do
      kill -0 "$process_pid" 2>/dev/null || return 0
      [[ $(awk '{ print $3 }' "/proc/$process_pid/stat" 2>/dev/null || true) == "Z" ]] && return 0
      sleep 0.02
    done
    return 1
  }

  # Report reaching the launch window, or the helper dying before it does.
  wait_for_delayed_launch() {
    local helper_pid_file="$1"
    local driver_pid="$2"

    for _ in {1..500}; do
      [[ -s $delayed_marker && -s $helper_pid_file ]] && return 0
      kill -0 "$driver_pid" 2>/dev/null || break
      sleep 0.02
    done
    [[ -s $delayed_marker && -s $helper_pid_file ]]
  }

  # The held child waits while the hold file exists, and the test removes it
  # only once the signalled helper has exited, so its rollback always runs
  # before the child could publish. Removing test_tmp releases it too.
  delayed_marker="$test_tmp/delayed-inhibitor"
  delayed_hold="$test_tmp/delayed-hold"
  delayed_helper_pid_file="$test_tmp/delayed-helper-pid"
  write_stub systemd-inhibit 'echo "$$" >"$DELAYED_MARKER"; for _ in {1..1500}; do [[ -e $DELAYED_HOLD ]] || break; sleep 0.02; done; while [[ $1 == --* ]]; do shift; done; exec "$@"'

  # Keep the start helper's stdin attached to the private PTY so it takes the
  # sudo -b branch, then signal only that helper before the held child publishes.
  delayed_terminal_driver="$test_tmp/delayed-terminal-stay-awake"
  cat >"$delayed_terminal_driver" <<'SH'
#!/bin/bash
set +e
omarchy-update-stay-awake start </dev/tty &
helper_pid=$!
echo "$helper_pid" >"$DELAYED_HELPER_PID_FILE"
wait "$helper_pid"
exit $?
SH
  chmod +x "$delayed_terminal_driver"
  release_and_fail() {
    rm -f "$delayed_hold"
    fail "$@"
  }
  : >"$delayed_hold"
  DELAYED_MARKER="$delayed_marker" DELAYED_HOLD="$delayed_hold" DELAYED_HELPER_PID_FILE="$delayed_helper_pid_file" \
    run_with_lock_env script -qefc "$delayed_terminal_driver" /dev/null >"$test_tmp/delayed-terminal.out" 2>&1 &
  delayed_terminal_driver_pid=$!
  wait_for_delayed_launch "$delayed_helper_pid_file" "$delayed_terminal_driver_pid" ||
    release_and_fail "terminal cancellation reaches the delayed launch window" "$(<"$test_tmp/delayed-terminal.out")"
  delayed_terminal_helper_pid=$(<"$delayed_helper_pid_file")
  kill -TERM "$delayed_terminal_helper_pid" ||
    release_and_fail "terminal cancellation signals the helper while it waits" "$(<"$test_tmp/delayed-terminal.out")"
  # The held child keeps the PTY open, so release it before script drains.
  wait_for_process_exit "$delayed_terminal_helper_pid" ||
    release_and_fail "terminal cancellation stops the helper" "$(<"$test_tmp/delayed-terminal.out")"
  rm -f "$delayed_hold"
  wait "$delayed_terminal_driver_pid" || true
  # Its own readiness timeout rolls back too, which would pass unsignalled.
  ! grep -q "did not become ready" "$test_tmp/delayed-terminal.out" ||
    fail "terminal cancellation lands before the helper's readiness timeout" "$(<"$test_tmp/delayed-terminal.out")"
  delayed_inhibitor_pid=$(<"$delayed_marker")
  wait_for_process_exit "$delayed_inhibitor_pid" || fail "terminal cancellation leaves no delayed inhibitor"
  [[ ! -e $runtime_dir/$stay_awake_dir_name ]] || fail "terminal cancellation leaves no launch state"
  pass "terminal cancellation rolls back delayed publication"

  # With redirected stdin the same helper takes the graphical pkexec branch.
  : >"$delayed_marker"
  : >"$delayed_hold"
  delayed_graphical_helper_pid_file="$test_tmp/delayed-graphical-helper-pid"
  delayed_graphical_driver="$test_tmp/delayed-graphical-stay-awake"
  cat >"$delayed_graphical_driver" <<'SH'
#!/bin/bash
echo "$$" >"$DELAYED_HELPER_PID_FILE"
exec omarchy-update-stay-awake start </dev/null
SH
  chmod +x "$delayed_graphical_driver"
  DELAYED_MARKER="$delayed_marker" DELAYED_HOLD="$delayed_hold" DELAYED_HELPER_PID_FILE="$delayed_graphical_helper_pid_file" \
    run_with_lock_env "$delayed_graphical_driver" >"$test_tmp/delayed-graphical.out" 2>&1 &
  delayed_graphical_driver_pid=$!
  wait_for_delayed_launch "$delayed_graphical_helper_pid_file" "$delayed_graphical_driver_pid" ||
    release_and_fail "graphical cancellation reaches the delayed launch window" "$(<"$test_tmp/delayed-graphical.out")"
  delayed_graphical_helper_pid=$(<"$delayed_graphical_helper_pid_file")
  kill -TERM "$delayed_graphical_helper_pid" ||
    release_and_fail "graphical cancellation signals the helper while it waits" "$(<"$test_tmp/delayed-graphical.out")"
  # The driver execs the helper, so its exit means the rollback has finished.
  wait "$delayed_graphical_driver_pid" || true
  rm -f "$delayed_hold"
  ! grep -q "did not become ready" "$test_tmp/delayed-graphical.out" ||
    fail "graphical cancellation lands before the helper's readiness timeout" "$(<"$test_tmp/delayed-graphical.out")"
  delayed_inhibitor_pid=$(<"$delayed_marker")
  wait_for_process_exit "$delayed_inhibitor_pid" || fail "graphical cancellation leaves no delayed inhibitor"
  [[ ! -e $runtime_dir/$stay_awake_dir_name ]] || fail "graphical cancellation leaves no launch state"
  pass "graphical cancellation rolls back delayed publication"
  write_stub systemd-inhibit 'while [[ $1 == --* ]]; do shift; done; exec "$@"'
fi

# Update-owned Stay Awake state must be cleared before the restart helper can
# reboot the machine, rather than relying on an EXIT trap during shutdown.
write_stub omarchy-snapshot 'exit 0'
write_stub omarchy-update-keyring 'exit 0'
write_stub omarchy-toggle-idle '
state_file="$SUDO_TEST_HOME/.local/state/omarchy/indicators/stay-awake"
case "$1" in
  stay-awake)
    mkdir -p "$(dirname "$state_file")"
    touch "$state_file"
    ;;
  allow-idle)
    rm -f "$state_file"
    ;;
esac'
write_stub omarchy-update-restart '
state_file="$SUDO_TEST_HOME/.local/state/omarchy/indicators/stay-awake"
if [[ ${1:-} == "--services-only" || ${EXPECT_STAY_AWAKE:-0} == "1" ]]; then
  [[ -f $state_file ]]
else
  [[ ! -f $state_file ]]
fi'

rm -f "$test_home/.local/state/omarchy/indicators/stay-awake"
OMARCHY_UPDATE_LOGGED=1 run_with_lock_env "$SUDO_TEST_ROOT/bin/omarchy-update" -y
[[ ! -f $test_home/.local/state/omarchy/indicators/stay-awake ]] || fail "update clears its Stay Awake state before restart handling"

mkdir -p "$test_home/.local/state/omarchy/indicators"
touch "$test_home/.local/state/omarchy/indicators/stay-awake"
OMARCHY_UPDATE_LOGGED=1 EXPECT_STAY_AWAKE=1 run_with_lock_env "$SUDO_TEST_ROOT/bin/omarchy-update" -y
[[ -f $test_home/.local/state/omarchy/indicators/stay-awake ]] || fail "update preserves pre-existing Stay Awake state"
pass "omarchy-update restores only its own Stay Awake state before restart handling"

# Model package replacement while the existing updater is still running:
# start writes the old two-field state; the transaction installs the real new
# helper, whose stop must clean that state before reboot handling.
/usr/bin/cp "$stub_bin/omarchy-update-stay-awake" "$test_tmp/inhibitor-after-upgrade"
write_stub omarchy-update-stay-awake '
set -e
[[ $1 == "start" ]]
umask 022
state="$XDG_RUNTIME_DIR/$LEGACY_STATE_NAME"
mkdir -p "$state" "$SUDO_TEST_HOME/.local/state/omarchy/indicators"
( exec {OMARCHY_UPDATE_LOCK_FD}>&-; exec sleep infinity ) &
pid=$!
printf "%s %s\n" "$pid" "$(awk '\''{ print $22 }'\'' /proc/$pid/stat)" >"$state/inhibit-pid"
printf "%s:1:1\n" "$$" >"$state/idle-owner"
/usr/bin/cp "$state/idle-owner" "$SUDO_TEST_HOME/.local/state/omarchy/indicators/stay-awake"'
write_stub omarchy-update-system-pkgs '
/usr/bin/cp "$INHIBITOR_AFTER_UPGRADE" "$OMARCHY_PATH/bin/omarchy-update-stay-awake"'
write_stub omarchy-update-restart '
if [[ $1 == "--reboot-only" ]]; then
  [[ ! -e $SUDO_TEST_HOME/.local/state/omarchy/indicators/stay-awake ]] || exit 91
  [[ ! -e $XDG_RUNTIME_DIR/$LEGACY_STATE_NAME ]] || exit 92
  touch "$UPGRADE_RESTARTED"
fi'
rm -f "$test_home/.local/state/omarchy/indicators/stay-awake"
OMARCHY_UPDATE_LOGGED=1 LEGACY_STATE_NAME="$stay_awake_dir_name" \
  INHIBITOR_AFTER_UPGRADE="$test_tmp/inhibitor-after-upgrade" \
  UPGRADE_RESTARTED="$test_tmp/upgrade-restarted" \
  run_with_lock_env "$SUDO_TEST_ROOT/bin/omarchy-update" -y
[[ -e $test_tmp/upgrade-restarted ]] || fail "first upgrade did not reach reboot handling"
pass "first upgrade cleans old inhibitor state with the newly installed helper"

# Stale cleanup state from a killed update must not override a Stay Awake choice
# the user made afterward.
stay_awake_helper_state="$runtime_dir/$stay_awake_dir_name"
stay_awake_state="$test_home/.local/state/omarchy/indicators/stay-awake"
mkdir -m 700 -p "$stay_awake_helper_state"
mkdir -p "$(dirname "$stay_awake_state")"
printf '%s\n' "123:456:789" >"$stay_awake_helper_state/idle-owner"
chmod 600 "$stay_awake_helper_state/idle-owner"
printf '%s\n' "user-choice" >"$stay_awake_state"

run_with_lock_env "$SUDO_TEST_ROOT/bin/omarchy-update-stay-awake" stop
[[ $(<"$stay_awake_state") == "user-choice" ]] ||
  fail "stale update ownership does not remove a newer Stay Awake choice"
pass "stale update ownership preserves a newer Stay Awake choice"

# A stale PID is safe even if it has been reused by another process.
sleep 30 >/dev/null &
unrelated_pid=$!
unrelated_start_time=$(awk '{ print $22 }' "/proc/$unrelated_pid/stat")
mkdir -m 700 -p "$stay_awake_helper_state"
printf '1 %s %s %s %032x\n' "$unrelated_pid" "$((unrelated_start_time + 1))" "$(id -u)" 1 >"$stay_awake_helper_state/inhibit-pid"
chmod 600 "$stay_awake_helper_state/inhibit-pid"

run_with_lock_env "$SUDO_TEST_ROOT/bin/omarchy-update-stay-awake" stop
kill -0 "$unrelated_pid" 2>/dev/null ||
  fail "stale inhibitor state does not terminate a reused PID"
kill "$unrelated_pid"
wait "$unrelated_pid" 2>/dev/null || true
pass "stale inhibitor state does not terminate a reused PID"

# Without XDG_RUNTIME_DIR, the update lock lives in a private 0700 per-UID
# directory instead of directly in world-writable /tmp, and refuses symlinks.
env -u XDG_RUNTIME_DIR "$stub_bin/omarchy-update-lock" run /bin/bash -c \
  '[[ -f "/tmp/omarchy-$EUID/'"$update_lock_name"'" ]] && [[ $(stat -Lc %a "/tmp/omarchy-$EUID") == "700" ]]' ||
  fail "update lock falls back to a private 0700 per-UID directory when XDG_RUNTIME_DIR is unset"
pass "update lock falls back to a private 0700 per-UID directory when XDG_RUNTIME_DIR is unset"

symlink_runtime="$test_tmp/symlink-runtime"
mkdir -m 700 "$symlink_runtime"
ln -s "$test_tmp/symlink-target" "$symlink_runtime/$update_lock_name"
if XDG_RUNTIME_DIR="$symlink_runtime" "$stub_bin/omarchy-update-lock" run true >/dev/null 2>&1; then
  fail "update lock refuses a symlinked lock path"
fi
[[ ! -e $test_tmp/symlink-target ]] || fail "update lock does not create symlink targets"
pass "update lock refuses a symlinked lock path"

# A planted FIFO must be refused promptly rather than hanging or acting as a lock.
rm -f "$symlink_runtime/$update_lock_name"
mkfifo "$symlink_runtime/$update_lock_name"
fifo_status=0
timeout 5 env XDG_RUNTIME_DIR="$symlink_runtime" "$stub_bin/omarchy-update-lock" run true >/dev/null 2>&1 || fifo_status=$?
(( fifo_status == 1 )) || fail "update lock refuses a FIFO without hanging" "status $fifo_status"
pass "update lock refuses a FIFO promptly"

# XDG_RUNTIME_DIR itself must be a private, non-symlink directory.
shared_runtime="$test_tmp/shared-runtime"
mkdir -m 777 "$shared_runtime"
chmod 777 "$shared_runtime"
if XDG_RUNTIME_DIR="$shared_runtime" "$stub_bin/omarchy-update-lock" run true >/dev/null 2>&1; then
  fail "update lock rejects a world-writable runtime directory"
fi
[[ ! -e $shared_runtime/$update_lock_name ]] || fail "rejected runtime directory receives no lock file"
chmod 700 "$shared_runtime"
linked_runtime="$test_tmp/linked-runtime"
ln -s "$shared_runtime" "$linked_runtime"
if XDG_RUNTIME_DIR="$linked_runtime" "$stub_bin/omarchy-update-lock" run true >/dev/null 2>&1; then
  fail "update lock rejects a symlinked runtime directory"
fi
pass "update lock requires a private non-symlink runtime directory"

# A notification action has no terminal. During an update, a terminal opened
# for the switch would cover the updater's reboot prompt, so the offer goes back
# up instead, and the terminal opens only once no update holds the lock.
write_stub omarchy-launch-floating-terminal-with-presentation 'touch "$CHROME_SWITCH_LAUNCHED"'
write_stub omarchy-notification-wait 'exit 0'
write_stub omarchy-notification-send 'printf "%s\n" "$*" >>"$CHROME_SWITCH_NOTIFIED"'
write_stub omarchy-i18n 'printf "%s\n" "$1"'
PATH="$stub_bin:$PATH" ROOT="$ROOT" python3 - "$test_tmp" <<'PY'
import fcntl
import os
from pathlib import Path
import subprocess
import sys

scratch = Path(sys.argv[1])
runtime = scratch / 'chrome-runtime'
runtime.mkdir(mode=0o700)
launched = scratch / 'chrome-terminal'
notified = scratch / 'chrome-notified'
env = dict(os.environ, XDG_RUNTIME_DIR=str(runtime), CHROME_SWITCH_LAUNCHED=str(launched), CHROME_SWITCH_NOTIFIED=str(notified))

def switch():
    return subprocess.run(
        [os.environ['ROOT'] + '/bin/omarchy-default-browser-switch-to-chrome'],
        stdin=subprocess.DEVNULL, capture_output=True, env=env, timeout=5,
    )

with (runtime / 'omarchy-update.lock').open('w') as lock:
    fcntl.flock(lock, fcntl.LOCK_EX)
    held = switch()
    assert held.returncode == 0, held.stderr.decode()
    assert not launched.exists(), 'Chrome switch opened a terminal over the running update'
    sent = notified.read_text().splitlines() if notified.exists() else []
    assert len(sent) == 2, f'expected the running-update notice and the offer, got {sent}'
    assert 'update.alreadyRunning' in sent[0] and '--transient' in sent[0], 'the running-update notice must not come back after the reboot'
    assert '--sticky' in sent[1] and 'default.chromeOffer' in sent[1], 'the offer did not go back up as a sticky card'
    assert 'omarchy-default-browser-switch-to-chrome' in sent[1], 'the restored offer cannot start the switch'
    fcntl.flock(lock, fcntl.LOCK_UN)

notified.unlink()
free = switch()
assert free.returncode == 0, free.stderr.decode()
assert launched.exists(), 'Chrome switch did not open its terminal with no update running'
assert not notified.exists(), 'Chrome switch re-offered with no update running'
PY
pass "Chrome notification action re-offers during an update instead of covering it"

# The offer queued for the login after the update shows the switch card only
# while Chromium is still the default, and fails, so it stays queued, while the
# notification server is not up yet.
offer_default="$test_tmp/offer-default"
write_stub omarchy-cmd-default-browser "cat \"$offer_default\""
write_stub omarchy-notification-wait "[[ ! -e \"$test_tmp/offer-no-server\" ]]"
offer_sent="$test_tmp/offer-sent"
offer() { CHROME_SWITCH_NOTIFIED="$offer_sent" PATH="$stub_bin:$ROOT/bin:$PATH" "$ROOT/bin/omarchy-default-browser-offer-chrome"; }
echo google-chrome.desktop >"$offer_default"
offer || fail "the queued offer finishes when Chromium is no longer the default"
[[ ! -e $offer_sent ]] || fail "the queued offer leaves a browser chosen since alone"
echo chromium.desktop >"$offer_default"
touch "$test_tmp/offer-no-server"
offer && fail "the queued offer stays queued while the notification server is not up"
rm "$test_tmp/offer-no-server"
offer || fail "the queued offer finishes once shown"
grep -q -- '--sticky' "$offer_sent" && grep -q 'omarchy-default-browser-switch-to-chrome' "$offer_sent" ||
  fail "the queued offer is the sticky card that starts the switch"
pass "the queued Chrome offer shows the switch card only while Chromium is still the default"
