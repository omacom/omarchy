#!/bin/bash

source "$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

SHOW_LOGO="$ROOT/bin/omarchy-show-logo"

max_line_width() {
  python3 -c '
import re, sys
ansi = re.compile(r"\x1b\[[0-9;]*m")
lines = [ansi.sub("", l) for l in sys.stdin.read().splitlines()]
print(max((len(l) for l in lines), default=0))
'
}

for dims in "80:24" "50:12" "30:8" "18:6" "18:4" "18:3" "18:2" "10:4" "4:2"; do
  cols=${dims%%:*}
  rows=${dims##*:}
  output=$(COLUMNS=$cols LINES=$rows bash "$SHOW_LOGO" --no-clear)
  width=$(printf '%s\n' "$output" | max_line_width)
  height=$(printf '%s\n' "$output" | awk 'END { print NR }')
  (( width <= cols )) || fail "logo width $width exceeded terminal cols $cols at ${cols}x${rows}"
  (( height <= rows )) || fail "logo height $height exceeded terminal rows $rows at ${cols}x${rows}"
  [[ -n $output ]] || fail "logo output was empty at ${cols}x${rows}"
done

wide_output=$(COLUMNS=80 LINES=24 bash "$SHOW_LOGO" --no-clear)
[[ $wide_output == *"⣿"* ]] || fail "expected Braille Unicode characters in wide logo"

medium_output=$(COLUMNS=50 LINES=12 bash "$SHOW_LOGO" --no-clear)
[[ $medium_output == *"⣿"* && $medium_output != "$wide_output" ]] ||
  fail "expected medium Braille tier at 50x12"

compact_output=$(COLUMNS=30 LINES=8 bash "$SHOW_LOGO" --no-clear)
[[ $compact_output == *"⣿"* && $compact_output != "$medium_output" ]] ||
  fail "expected compact Braille tier at 30x8"

fallback_output=$(COLUMNS=10 LINES=4 bash "$SHOW_LOGO" --no-clear)
[[ $fallback_output == *"Omarchy"* ]] ||
  fail "expected compact Omarchy text fallback at 10x4"

# Verify SIGWINCH in --watch mode triggers a complete redraw. Run the watcher
# on a real pty (its stdout on a pipe or file is block-buffered by bash, which
# would hide renders from the test), shrink the window once the first complete
# render is visible — the kernel raises SIGWINCH for that resize — and require
# another complete render, at the new size, within a bounded wait. Renders are
# counted by their color-reset terminator, one per render, so the first render
# alone cannot satisfy the assertion.
watch_dir=$(mktemp -d)
trap 'rm -rf "$watch_dir"' EXIT

cat >"$watch_dir/watch-pty.py" <<'PY'
import fcntl
import os
import pty
import select
import signal
import struct
import sys
import termios
import time

cmd = sys.argv[1:]
out_file = os.environ["TEST_WATCH_OUT"]
status_file = os.environ["TEST_WATCH_STATUS"]

master_fd, slave_fd = pty.openpty()
fcntl.ioctl(master_fd, termios.TIOCSWINSZ, struct.pack("HHHH", 24, 80, 0, 0))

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
captured = bytearray()
status = "timeout-waiting-first-render"
deadline = time.monotonic() + 10.0
signaled = False

while time.monotonic() < deadline:
    if select.select([master_fd], [], [], 0.05)[0]:
        try:
            chunk = os.read(master_fd, 4096)
        except OSError:
            break
        if not chunk:
            break
        captured.extend(chunk)
    if not signaled and captured.count(b"\x1b[0m") >= 1:
        # First render complete: shrink the window, which raises SIGWINCH.
        fcntl.ioctl(master_fd, termios.TIOCSWINSZ, struct.pack("HHHH", 10, 80, 0, 0))
        signaled = True
        status = "timeout-waiting-redraw"
        deadline = time.monotonic() + 10.0
    elif signaled and captured.count(b"\x1b[0m") >= 2:
        # The redraw must have measured the new 10-row window, so the second
        # render cannot still be the nine-row wide tier.
        second_render = captured.split(b"\x1b[0m")[1]
        if "⢀⣤⣤⣤⣤⡀".encode() in second_render:
            status = "redraw-kept-old-size"
        else:
            status = "redraw-ok"
        break

try:
    os.kill(pid, signal.SIGTERM)
    os.waitpid(pid, 0)
except OSError:
    pass

os.close(master_fd)
with open(out_file, "wb") as fh:
    fh.write(captured)
with open(status_file, "w", encoding="utf-8") as fh:
    fh.write(status + "\n")
PY

TEST_WATCH_OUT="$watch_dir/watch-out" TEST_WATCH_STATUS="$watch_dir/watch-status" \
  python3 "$watch_dir/watch-pty.py" bash "$SHOW_LOGO" --no-clear --watch

watch_status=$(cat "$watch_dir/watch-status")
[[ $watch_status == "redraw-ok" ]] ||
  fail "expected SIGWINCH in --watch mode to redraw the logo at the new size (status: $watch_status)"

# Verify that leaving --watch restores the terminal's exact prior settings
# rather than resetting them to `stty sane` defaults. Run the watcher on a pty
# customized like a user's terminal (XON/XOFF flow control off, non-default
# erase character), exit it once with a keypress and once with SIGTERM, and
# require the custom settings to survive with echo back on.
cat >"$watch_dir/watch-tty-state.py" <<'PY'
import fcntl
import os
import pty
import select
import signal
import struct
import sys
import termios
import time

cmd = sys.argv[1:]
status_file = os.environ["TEST_WATCH_STATUS"]
CUSTOM_ERASE = b"\x1c"


def run_session(mode):
    master_fd, slave_fd = pty.openpty()
    fcntl.ioctl(master_fd, termios.TIOCSWINSZ, struct.pack("HHHH", 24, 80, 0, 0))

    attrs = termios.tcgetattr(slave_fd)
    attrs[0] &= ~termios.IXON
    attrs[6][termios.VERASE] = CUSTOM_ERASE
    termios.tcsetattr(slave_fd, termios.TCSANOW, attrs)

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

    captured = bytearray()
    deadline = time.monotonic() + 10.0
    while time.monotonic() < deadline and captured.count(b"\x1b[0m") < 1:
        if select.select([master_fd], [], [], 0.05)[0]:
            try:
                chunk = os.read(master_fd, 4096)
            except OSError:
                break
            if not chunk:
                break
            captured.extend(chunk)

    if captured.count(b"\x1b[0m") < 1:
        os.kill(pid, signal.SIGKILL)
        os.waitpid(pid, 0)
        os.close(master_fd)
        os.close(slave_fd)
        return mode + "-no-first-render"

    if mode == "keypress":
        os.write(master_fd, b"x")
    else:
        os.kill(pid, signal.SIGTERM)

    exited = False
    deadline = time.monotonic() + 10.0
    while time.monotonic() < deadline:
        done, _ = os.waitpid(pid, os.WNOHANG)
        if done == pid:
            exited = True
            break
        time.sleep(0.05)

    if not exited:
        os.kill(pid, signal.SIGKILL)
        os.waitpid(pid, 0)
        os.close(master_fd)
        os.close(slave_fd)
        return mode + "-watcher-did-not-exit"

    after = termios.tcgetattr(slave_fd)
    os.close(master_fd)
    os.close(slave_fd)

    if not after[3] & termios.ECHO:
        return mode + "-echo-left-off"
    if after[0] & termios.IXON:
        return mode + "-ixon-reset-to-default"
    if after[6][termios.VERASE] != CUSTOM_ERASE:
        return mode + "-erase-char-reset"
    return mode + "-ok"


statuses = [run_session("keypress"), run_session("sigterm")]
with open(status_file, "w", encoding="utf-8") as fh:
    fh.write("\n".join(statuses) + "\n")
PY

TEST_WATCH_STATUS="$watch_dir/tty-state-status" \
  python3 "$watch_dir/watch-tty-state.py" bash "$SHOW_LOGO" --no-clear --watch

tty_state_statuses=$(cat "$watch_dir/tty-state-status")
[[ $tty_state_statuses == $'keypress-ok\nsigterm-ok' ]] ||
  fail "expected --watch exit to restore the terminal's exact prior settings (statuses: ${tty_state_statuses//$'\n'/ })"

pass "omarchy-show-logo renders responsive Braille tiers, handles SIGWINCH, and restores terminal settings on exit"
