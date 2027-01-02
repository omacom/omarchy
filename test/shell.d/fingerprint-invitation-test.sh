#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

scratch=$(mktemp -d)
worker_pids=()
cleanup() {
  local pid
  exec 3>&- 4>&- 2>/dev/null || true
  for pid in "${worker_pids[@]}"; do
    kill "$pid" 2>/dev/null || true
    wait "$pid" 2>/dev/null || true
  done
  if [[ -f $scratch/worker.pid ]]; then
    kill "$(<"$scratch/worker.pid")" 2>/dev/null || true
  fi
  rm -rf "$scratch"
}
trap cleanup EXIT

stub_bin="$scratch/bin"
home_dir="$scratch/home"
root_copy="$scratch/omarchy"
mkdir -p "$stub_bin" "$home_dir" "$root_copy/install/user/first-run" "$root_copy/bin"

TEST_LOCK_PAM="$scratch/omarchy-lock-fingerprint"
NOTIFY_LOG="$scratch/notify.log"
NOTIFY_FAIL="$scratch/notify-fail"
NOTIFY_DELAY="$scratch/notify-delay"
DONE_FIFO="$scratch/done.fifo"
HW_OK="$scratch/hw-ok"
ONLINE_X_FAIL="$scratch/online-x-fail"
ONLINE_WAIT_GATE="$scratch/online-wait.fifo"
: >"$NOTIFY_LOG"
touch "$HW_OK"

sed "s|/etc/pam.d/omarchy-lock-fingerprint|$TEST_LOCK_PAM|g" \
  "$ROOT/install/user/first-run/setup-fingerprint.hook" >"$root_copy/install/user/first-run/setup-fingerprint.hook"
sed "s|/etc/pam.d/omarchy-lock-fingerprint|$TEST_LOCK_PAM|g" \
  "$ROOT/bin/omarchy-invite-fingerprint" >"$root_copy/bin/omarchy-invite-fingerprint"
chmod +x "$root_copy/install/user/first-run/setup-fingerprint.hook" "$root_copy/bin/omarchy-invite-fingerprint"

cat >"$stub_bin/omarchy-hw-fingerprint" <<'SH'
#!/bin/bash
[[ -e $HW_OK ]]
SH
cat >"$stub_bin/omarchy-i18n" <<'SH'
#!/bin/bash
echo "$1"
SH
cat >"$stub_bin/omarchy-notification-send" <<'SH'
#!/bin/bash
[[ ! -e $NOTIFY_FAIL ]] || exit 1
[[ -e $NOTIFY_DELAY ]] && sleep 0.2
printf '%s\n' "$*" >>"$NOTIFY_LOG"
SH
cat >"$stub_bin/omarchy-notification-wait" <<'SH'
#!/bin/bash
exit 0
SH
cat >"$stub_bin/omarchy-done" <<SH
#!/bin/bash
"$ROOT/bin/omarchy-done" "\$@"
rc=\$?
if [[ \$rc == 0 && \$1 == "mark" && \$2 == "fingerprint-setup-invitation" && -p \${DONE_FIFO:-} ]]; then
  printf 'done\n' >"\$DONE_FIFO"
fi
exit "\$rc"
SH
cat >"$stub_bin/nm-online" <<'SH'
#!/bin/bash
case "$*" in
  *-x*)
    [[ ! -e $ONLINE_X_FAIL ]]
    ;;
  *-t\ 86400*)
    printf '%s\n' "$PPID" >"$SCRATCH_DIR/worker.pid"
    if [[ -p ${ONLINE_WAIT_GATE:-} ]]; then
      read -r _ <"$ONLINE_WAIT_GATE" || true
    fi
    exit 0
    ;;
  *)
    exit 0
    ;;
esac
SH
chmod +x "$stub_bin/"*

run_hook() {
  HOME="$home_dir" PATH="$stub_bin:$ROOT/bin:$PATH" OMARCHY_PATH="$root_copy" \
    HW_OK="$HW_OK" NOTIFY_LOG="$NOTIFY_LOG" NOTIFY_FAIL="$NOTIFY_FAIL" \
    NOTIFY_DELAY="$NOTIFY_DELAY" DONE_FIFO="" \
    bash "$root_copy/install/user/first-run/setup-fingerprint.hook"
}

run_invite() {
  HOME="$home_dir" PATH="$stub_bin:$ROOT/bin:$PATH" OMARCHY_PATH="$root_copy" \
    SCRATCH_DIR="$scratch" HW_OK="$HW_OK" ONLINE_X_FAIL="$ONLINE_X_FAIL" \
    ONLINE_WAIT_GATE="$ONLINE_WAIT_GATE" NOTIFY_LOG="$NOTIFY_LOG" \
    NOTIFY_FAIL="$NOTIFY_FAIL" NOTIFY_DELAY="$NOTIFY_DELAY" DONE_FIFO="${DONE_FIFO:-}" \
    "$root_copy/bin/omarchy-invite-fingerprint" "$@"
}

# A failed delivery does not burn the done marker, so a retry succeeds once the
# notification server is reachable, and a subsequent run stays silent.
touch "$NOTIFY_FAIL"
run_hook || true
[[ ! -s $NOTIFY_LOG ]] || fail "a failed notification delivery logs nothing"
[[ ! -e $home_dir/.local/state/omarchy/done/fingerprint-setup-invitation ]] ||
  fail "a failed notification delivery must not mark the invitation done"
rm -f "$NOTIFY_FAIL"

run_hook
[[ $(grep -c . "$NOTIFY_LOG") == 1 ]] || fail "retry sends the fingerprint invitation once delivery succeeds"
[[ -f $home_dir/.local/state/omarchy/done/fingerprint-setup-invitation ]] ||
  fail "successful delivery marks the invitation done"

run_hook
[[ $(grep -c . "$NOTIFY_LOG") == 1 ]] || fail "the invitation is never sent a second time once marked done"
pass "setup-fingerprint.hook marks done only after delivery succeeds"

# Overlapping hook invocations serialize on the shared lock and send only once.
rm -f "$home_dir/.local/state/omarchy/done/fingerprint-setup-invitation"
: >"$NOTIFY_LOG"
touch "$NOTIFY_DELAY"
run_hook &
p1=$!
run_hook &
p2=$!
worker_pids+=("$p1" "$p2")
wait "$p1" "$p2"
rm -f "$NOTIFY_DELAY"
[[ $(grep -c . "$NOTIFY_LOG") == 1 ]] ||
  fail "overlapping hook invocations must send only one invitation" "$(cat "$NOTIFY_LOG")"
pass "overlapping setup-fingerprint.hook runs send only one invitation"

# Already configured machines and machines without a reader receive no toast.
rm -f "$home_dir/.local/state/omarchy/done/fingerprint-setup-invitation"
: >"$NOTIFY_LOG"
touch "$TEST_LOCK_PAM"
run_hook
[[ ! -s $NOTIFY_LOG ]] || fail "a configured machine is not invited"
rm -f "$TEST_LOCK_PAM" "$HW_OK"
run_hook
[[ ! -s $NOTIFY_LOG ]] || fail "a machine without a reader is not invited"
touch "$HW_OK"
pass "setup-fingerprint.hook skips configured or readerless machines"

# Offline login re-queues omarchy-invite-fingerprint for the next boot while
# waiting for a connection in this session, then delivers once online and clears
# the queue entry.
rm -f "$home_dir/.local/state/omarchy/done/fingerprint-setup-invitation"
: >"$NOTIFY_LOG"
rm -f "$DONE_FIFO" "$ONLINE_WAIT_GATE"
mkfifo "$DONE_FIFO" "$ONLINE_WAIT_GATE"
# Open both FIFOs read-write up front so neither open() can block forever if
# the worker fails before writing or before reaching the network gate.
exec 3<>"$DONE_FIFO"
exec 4<>"$ONLINE_WAIT_GATE"
touch "$ONLINE_X_FAIL"
queue_file="$home_dir/.local/state/omarchy/next-boot/omarchy-invite-fingerprint"

run_invite
for _ in $(seq 1 200); do
  [[ -f $queue_file ]] && break
  sleep 0.05
done
[[ -f $queue_file ]] || fail "offline login must keep omarchy-invite-fingerprint queued for next boot"

printf 'online\n' >&4
IFS= read -r -t 15 signal <&3 ||
  fail "omarchy-invite-fingerprint did not deliver after network came online"
exec 3>&- 4>&-
[[ $signal == "done" ]] || fail "expected completion signal from omarchy-done"
for _ in $(seq 1 200); do
  [[ ! -e $queue_file ]] && break
  sleep 0.05
done
[[ $(grep -c . "$NOTIFY_LOG") == 1 ]] || fail "omarchy-invite-fingerprint delivers once when online"
[[ ! -e $queue_file ]] || fail "next-boot queue entry is cleared once delivery succeeds"
rm -f "$ONLINE_X_FAIL"
pass "omarchy-invite-fingerprint survives offline login and invites once online"

# --post-update invites immediately when the reader is ready, and queues for
# next boot when the reader is not exposed until after a reboot.
rm -f "$home_dir/.local/state/omarchy/done/fingerprint-setup-invitation" "$queue_file"
: >"$NOTIFY_LOG"
rm -f "$HW_OK"
DONE_FIFO="" run_invite --post-update
[[ ! -s $NOTIFY_LOG ]] || fail "--post-update stays quiet before the reader is exposed"
[[ -f $queue_file ]] || fail "--post-update queues omarchy-invite-fingerprint when still uninvited"

touch "$HW_OK"
rm -f "$queue_file"
DONE_FIFO="" run_invite --post-update
[[ $(grep -c . "$NOTIFY_LOG") == 1 ]] || fail "--post-update invites immediately once the reader is exposed"
[[ ! -e $queue_file ]] || fail "--post-update does not queue next-boot once delivery succeeded"
pass "omarchy-invite-fingerprint --post-update invites now or queues for next boot"
