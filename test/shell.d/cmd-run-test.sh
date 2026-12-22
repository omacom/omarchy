#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

mock_bin=$tmp/bin
runtime_dir=$tmp/run
mkdir -p "$mock_bin" "$runtime_dir"

# Fake omarchy-show-done that records the exit code instead of waiting on a key.
cat >"$mock_bin/omarchy-show-done" <<'SH'
#!/bin/bash
printf '%s\n' "${1:-0}" >>"$TEST_DONE_LOG"
SH

# Fake omarchy-launch-terminal that records its arguments and runs the -e
# attach command inside a real test PTY (with configurable window size and
# scripted stdin replies), capturing everything printed to the terminal.
cat >"$mock_bin/omarchy-launch-terminal" <<'PY'
#!/usr/bin/python3
import fcntl
import os
import pty
import select
import signal
import struct
import sys
import termios
import time

args = sys.argv[1:]
with open(os.environ["TEST_TERM_LOG"], "a", encoding="utf-8") as fh:
    fh.write(" ".join(args) + "\n")

idx = args.index("-e")
cmd = args[idx + 1 :]

master_fd, slave_fd = pty.openpty()
rows = int(os.environ.get("TEST_TERM_ROWS", "30"))
cols = int(os.environ.get("TEST_TERM_COLS", "100"))
fcntl.ioctl(master_fd, termios.TIOCSWINSZ, struct.pack("HHHH", rows, cols, 0, 0))

pid = os.fork()
if pid == 0:
    os.close(master_fd)
    os.setsid()
    fcntl.ioctl(slave_fd, termios.TIOCSCTTY, 0)
    os.dup2(slave_fd, 0)
    os.dup2(slave_fd, 1)
    os.dup2(slave_fd, 2)
    if slave_fd > 2:
        os.close(slave_fd)
    os.execvp(cmd[0], cmd)
    os._exit(127)

os.close(slave_fd)
trigger = os.environ.get("TEST_SEND_AFTER", "").encode()
reply = os.environ.get("TEST_SEND_INPUT", "").encode()
pause_file = os.environ.get("TEST_PAUSE_READ_FILE", "")
attached_file = os.environ.get("TEST_ATTACHED_FILE", "")
sent = not bool(reply)
attached_signaled = False
captured = bytearray()
deadline = time.monotonic() + 10.0

while time.monotonic() < deadline:
    if attached_signaled and pause_file and os.path.exists(pause_file):
        time.sleep(0.02)
        continue
    r, _, _ = select.select([master_fd], [], [], 0.2)
    if r:
        try:
            chunk = os.read(master_fd, 4096)
        except OSError:
            break
        if not chunk:
            break
        captured.extend(chunk)
        if not attached_signaled and attached_file:
            with open(attached_file, "w", encoding="utf-8") as fh:
                fh.write("attached\n")
            attached_signaled = True
        if not sent and (not trigger or trigger in captured):
            os.write(master_fd, reply)
            sent = True
    wpid, _ = os.waitpid(pid, os.WNOHANG)
    if wpid == pid:
        while True:
            r2, _, _ = select.select([master_fd], [], [], 0.05)
            if not r2:
                break
            try:
                chunk = os.read(master_fd, 4096)
            except OSError:
                break
            if not chunk:
                break
            captured.extend(chunk)
        break
else:
    try:
        os.kill(pid, signal.SIGKILL)
        os.waitpid(pid, 0)
    except OSError:
        pass

os.close(master_fd)
with open(os.environ["TEST_TERM_OUT"], "wb") as fh:
    fh.write(captured)
with open(os.environ["TEST_TERM_FINISHED"], "w", encoding="utf-8") as fh:
    fh.write("done\n")
PY

chmod +x "$mock_bin/omarchy-show-done" "$mock_bin/omarchy-launch-terminal"

reset_logs() {
  : >"$tmp/term.log"
  : >"$tmp/done.log"
  : >"$tmp/term.out"
  rm -f "$tmp/term.finished"
}

wait_terminal() {
  [[ -s $tmp/term.log ]] || return 0
  local i
  for (( i = 0; i < 100; i++ )); do
    [[ -f $tmp/term.finished ]] && return 0
    sleep 0.02
  done
  fail "mock terminal did not finish"
}

run_cmd() {
  local rc=0
  XDG_RUNTIME_DIR=$runtime_dir \
    OMARCHY_PATH=$ROOT \
    PATH="$mock_bin:$ROOT/bin:$PATH" \
    TEST_TERM_LOG=$tmp/term.log \
    TEST_DONE_LOG=$tmp/done.log \
    TEST_TERM_OUT=$tmp/term.out \
    TEST_TERM_FINISHED=$tmp/term.finished \
    "$ROOT/bin/omarchy-cmd-run" "$@" || rc=$?
  wait_terminal
  return "$rc"
}

# 1. Silent command exiting 0 never opens a terminal, even if it spawns a detached background process.
reset_logs
run_cmd bash -c '(sleep 5 </dev/null >/dev/null 2>&1 &) ; exit 0'
[[ ! -s $tmp/term.log ]] || fail "silent command must not open a terminal" "$(<"$tmp/term.log")"
[[ ! -s $tmp/done.log ]] || fail "silent command must not run omarchy-show-done" "$(<"$tmp/done.log")"
pass "silent command exiting 0 opens no terminal and does not wait on detached children"

# 2. Fast command with stdout and stderr opens the floating terminal, replays output, and runs omarchy-show-done 0.
reset_logs
run_cmd bash -c 'echo hello-stdout; echo hello-stderr >&2'
grep -q -- "--app-id=org.omarchy.terminal" "$tmp/term.log" || fail "terminal opened with floating app-id" "$(<"$tmp/term.log")"
grep -Fq "hello-stdout" "$tmp/term.out" || fail "stdout replayed into terminal" "$(<"$tmp/term.out")"
grep -Fq "hello-stderr" "$tmp/term.out" || fail "stderr replayed into terminal" "$(<"$tmp/term.out")"
[[ $(<"$tmp/done.log") == "0" ]] || fail "omarchy-show-done receives exit code 0" "$(<"$tmp/done.log")"
pass "output command opens terminal, replays stdout/stderr, and calls omarchy-show-done"

# 3. Interactive prompt (including disabled echo like sudo) attaches live and forwards input without echoing secret.
reset_logs
TEST_SEND_AFTER="Pass:" TEST_SEND_INPUT=$'s3cr3t\r' \
  run_cmd --title=interactive bash -c 'stty -echo; printf "Pass:"; IFS= read -r pw; stty echo; printf "\ngot=%s\n" "${#pw}"'
grep -Fq "got=6" "$tmp/term.out" || fail "interactive child received typed input" "$(<"$tmp/term.out")"
! grep -Fq "s3cr3t" "$tmp/term.out" || fail "raw attach preserves child stty -echo (secret must not echo)" "$(<"$tmp/term.out")"
[[ $(<"$tmp/done.log") == "0" ]] || fail "interactive command finishes with omarchy-show-done 0" "$(<"$tmp/done.log")"
pass "interactive prompt opens terminal live and respects stty -echo"

# 4. Silent failure (exit non-zero with no output) still opens a terminal so the failure is visible.
reset_logs
status=0
run_cmd bash -c 'exit 7' || status=$?
(( status == 7 )) || fail "exit code is propagated" "got $status"
[[ -s $tmp/term.log ]] || fail "silent non-zero exit opens a terminal"
[[ $(<"$tmp/done.log") == "7" ]] || fail "omarchy-show-done receives failure exit code" "$(<"$tmp/done.log")"
pass "silent non-zero exit opens terminal and reports failure code"

# 5. Full-screen alt-screen TUI exiting 0 skips omarchy-show-done; exit 130 (Ctrl-C) also skips it.
reset_logs
run_cmd bash -c 'printf "\033[?1049htui-frame\033[?1049l"'
[[ -s $tmp/term.log ]] || fail "alt-screen TUI opens terminal"
[[ ! -s $tmp/done.log ]] || fail "clean alt-screen exit skips omarchy-show-done" "$(<"$tmp/done.log")"

reset_logs
status=0
run_cmd bash -c 'echo interrupted; exit 130' || status=$?
(( status == 130 )) || fail "exit 130 is propagated" "got $status"
[[ ! -s $tmp/done.log ]] || fail "exit 130 skips omarchy-show-done" "$(<"$tmp/done.log")"
pass "clean alt-screen TUIs and Ctrl-C (130) skip omarchy-show-done"

# 6. Terminal window size propagates to the child PTY.
reset_logs
TEST_TERM_ROWS=42 TEST_TERM_COLS=111 TEST_SEND_AFTER="ready" TEST_SEND_INPUT=$'\r' \
  run_cmd --title=resize bash -c 'printf "ready"; IFS= read -r _; stty size'
grep -Fq "42 111" "$tmp/term.out" || fail "child PTY inherits real terminal dimensions" "$(<"$tmp/term.out")"
pass "real terminal dimensions propagate to the child PTY"

# 7. Heavy output (>2 MiB) pauses PTY reads when the terminal falls behind, holding the writer back until the reader catches up.
reset_logs
pause_file=$tmp/pause-read
attached_file=$tmp/attached
progress_file=$tmp/progress
: >"$pause_file"
rm -f "$attached_file" "$progress_file"
TEST_PAUSE_READ_FILE=$pause_file TEST_ATTACHED_FILE=$attached_file \
  run_cmd --title=burst python3 -c '
import os, sys, time

def write_all(buf):
    mv = memoryview(buf)
    while mv:
        n = os.write(1, mv)
        mv = mv[n:]

write_all(b"START\n")
attached_path, progress_path = sys.argv[1], sys.argv[2]
while not os.path.exists(attached_path):
    time.sleep(0.01)

chunk = b"A" * 16384
total = 0
for _ in range(128):
    write_all(chunk)
    total += len(chunk)
    with open(progress_path, "w") as fh:
        fh.write(str(total))
write_all(b"\nEND_BURST\n")
' "$attached_file" "$progress_file" &
burst_pid=$!

for (( i = 0; i < 200; i++ )); do
  [[ -f $attached_file ]] && break
  sleep 0.02
done
[[ -f $attached_file ]] || fail "mock terminal attached for burst test"

# Give an unbounded supervisor plenty of time to drain all 2 MiB; with
# backpressure the child must still be running and held back below 2 MiB.
sleep 0.4
kill -0 "$burst_pid" 2>/dev/null || fail "writer finished despite stalled reader (missing backpressure)"
written=$(cat "$progress_file" 2>/dev/null || echo 0)
(( written < 2097152 )) || fail "writer was not held back while reader was paused" "wrote $written bytes"

rm -f "$pause_file"
wait "$burst_pid" || fail "burst command exited cleanly after reader resumed"
grep -Fq "END_BURST" "$tmp/term.out" || fail "heavy burst completes without dropping tail" "$(tail -c 200 "$tmp/term.out")"
[[ $(<"$tmp/done.log") == "0" ]] || fail "heavy burst finishes cleanly" "$(<"$tmp/done.log")"
pass "heavy output holds the writer back when the terminal falls behind and delivers all output once resumed"

# 8. Invisible OSC 3008 session-context sequences (such as pam_systemd on
# passwordless sudo) do not open a terminal on their own, even split across writes,
# while real output, non-zero exit, or unterminated escapes still do.
reset_logs
run_cmd python3 -c '
import os, time
parts = [
    b"\x1b]3008;start=abc123;comm=sudo;type=session",
    b"\x1b\\",
    b"\x1b]3008;end=abc123\x1b\\",
    b"\x1b]3008;start=def456;type=session\x07",
    b"\x1b]3008;end=def456\x07",
]
for part in parts:
    os.write(1, part)
    time.sleep(0.01)

# The body limit excludes both bytes of the string terminator, even when split.
body = b"start=" + b"x" * (4096 - len(b"start="))
os.write(1, b"\x1b]3008;" + body + b"\x1b")
time.sleep(0.2)
os.write(1, b"\\")
'
[[ ! -s $tmp/term.log ]] || fail "OSC 3008 metadata alone must not open a terminal" "$(<"$tmp/term.log")"
[[ ! -s $tmp/done.log ]] || fail "OSC 3008 metadata alone must not run omarchy-show-done" "$(<"$tmp/done.log")"

reset_logs
run_cmd bash -c 'printf "\033]3008;start=abc;comm=sudo\033\\after-osc\n\033]3008;end=abc\033\\"'
[[ -s $tmp/term.log ]] || fail "visible output after OSC 3008 opens a terminal"
grep -Fq "after-osc" "$tmp/term.out" || fail "output after OSC 3008 is replayed" "$(<"$tmp/term.out")"

reset_logs
status=0
run_cmd bash -c 'printf "\033]3008;start=abc;comm=sudo\033\\\033]3008;end=abc\033\\"; exit 3' || status=$?
(( status == 3 )) || fail "exit code after OSC 3008 is propagated" "got $status"
[[ -s $tmp/term.log ]] || fail "non-zero exit after OSC 3008 opens a terminal"
[[ $(<"$tmp/done.log") == "3" ]] || fail "omarchy-show-done receives failure exit code after OSC 3008" "$(<"$tmp/done.log")"

reset_logs
run_cmd bash -c 'printf "\033]3008;start=unterminated"'
[[ -s $tmp/term.log ]] || fail "unterminated OSC 3008 opens a terminal"
pass "OSC 3008 session metadata stays silent while real output, failures, and truncated escapes still open a terminal"

# 9. Ctrl+C at a live line prompt (like sudo, which ignores SIGINT and has
# ISIG off) cancels the command: no password is accepted afterwards and the
# run reports 130 without omarchy-show-done. Sending a real 0x03 byte through
# the mock terminal exercises the supervisor ETX handling; forwarding that
# byte to this child would leave it reading, so the run could not finish 130.
reset_logs
status=0
TEST_SEND_AFTER="Pass:" TEST_SEND_INPUT=$'\x03' \
  run_cmd --title=cancel python3 -c '
import os, signal, sys, termios
signal.signal(signal.SIGINT, signal.SIG_IGN)
attrs = termios.tcgetattr(0)
attrs[3] &= ~(termios.ECHO | termios.ISIG)
termios.tcsetattr(0, termios.TCSADRAIN, attrs)
os.write(1, b"Pass:")
line = sys.stdin.buffer.readline()
os.write(1, b"\ngot=" + str(len(line)).encode() + b"\n")
' || status=$?
(( status == 130 )) || fail "Ctrl+C at a live prompt cancels with exit 130" "got $status"
grep -Fq "Pass:" "$tmp/term.out" || fail "prompt was shown before Ctrl+C" "$(<"$tmp/term.out")"
! grep -Fq "got=" "$tmp/term.out" || fail "cancelled prompt must not accept input afterwards" "$(<"$tmp/term.out")"
[[ ! -s $tmp/done.log ]] || fail "cancelled run (130) skips omarchy-show-done" "$(<"$tmp/done.log")"
pass "Ctrl+C at a live prompt cancels the command with exit 130"

# 10. Ctrl+C inside a full-screen alt-screen TUI is forwarded as a key, not
# turned into cancellation: a raw-mode program that reads the byte survives
# and exits cleanly, unlike a line prompt.
reset_logs
status=0
TEST_SEND_AFTER="ready" TEST_SEND_INPUT=$'\x03' \
  run_cmd --title=tui python3 -c '
import os, tty
tty.setraw(0)
os.write(1, b"\x1b[?1049hready")
key = os.read(0, 1)
os.write(1, b"survived-ctrlc" if key == b"\x03" else b"got-other")
os.write(1, b"\x1b[?1049l")
' || status=$?
(( status == 0 )) || fail "alt-screen TUI Ctrl+C must not cancel the program" "got $status"
grep -Fq "survived-ctrlc" "$tmp/term.out" || fail "alt-screen TUI receives Ctrl+C as a key" "$(<"$tmp/term.out")"
[[ ! -s $tmp/done.log ]] || fail "clean alt-screen exit skips omarchy-show-done" "$(<"$tmp/done.log")"
pass "Ctrl+C in an alt-screen TUI is forwarded as a key instead of cancelling it"

# 11. No stale socket directories left behind in XDG_RUNTIME_DIR.
leftover=$(find "$runtime_dir" -mindepth 1 -maxdepth 1)
[[ -z $leftover ]] || fail "runtime socket directory cleaned up" "$leftover"
pass "temporary socket directories are cleaned up"
