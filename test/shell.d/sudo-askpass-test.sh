#!/bin/bash

source "$(dirname "$0")/base-test.sh"

require_command python3
require_command script

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

# Send keystrokes only after the prompt appears: the helper prints the prompt
# after switching the terminal to raw mode, so every key then reaches its own
# editing handlers instead of being edited by the terminal line discipline
# before the helper reads it.
run_askpass() {
  local keys=$1 pid i
  local fifo=$test_tmp/in out_file=$test_tmp/out
  rm -f "$fifo" "$out_file"
  mkfifo "$fifo"
  timeout 30 script -qefc "$ROOT/bin/omarchy-sudo-askpass 'PW: '" /dev/null <"$fifo" >"$out_file" 2>&1 &
  pid=$!
  exec 3>"$fifo"
  for (( i = 0; i < 200; i++ )); do
    [[ $(cat "$out_file") == *"PW: "* ]] && break
    sleep 0.05
  done
  printf '%s' "$keys" >&3
  exec 3>&-
  wait "$pid"
  cat "$out_file"
}

out=$(run_askpass $'ab\x7fc\n')
if [[ $out == *"PW: ••"$'\b \b'"•"* && $out == *$'\r\nac'* ]]; then
  pass "sudo askpass echoes bullets and returns the edited password"
else
  fail "sudo askpass echoes bullets and returns the edited password" "${out//$'\r'/}"
fi

# Ctrl-Z must suspend the helper for real, not just stay out of the password.
# script(1) runs its command as a session leader, which orphans the helper's
# process group, and the kernel discards SIGTSTP for orphaned groups: under
# script the helper never stops, so a test there passes even when the helper
# swallows Ctrl-Z without suspending. This harness instead runs the helper in
# its own process group of a session whose controlling terminal is a pty, which
# keeps the group non-orphaned so SIGTSTP stops it, and then checks the stop,
# the restored terminal modes, that input queued behind Ctrl-Z and keys typed
# while stopped never reach the password, and the resume back into raw mode.
if suspend_detail=$(timeout 60 python3 - "$ROOT/bin/omarchy-sudo-askpass" 2>&1 <<'PY'
import fcntl, os, pty, select, signal, sys, termios, time

helper = sys.argv[1]
BULLET = b"\xe2\x80\xa2"
RAW_LFLAG = termios.ECHO | termios.ICANON | termios.ISIG

master, slave = pty.openpty()
old_lflag = termios.tcgetattr(slave)[3]
sync_r, sync_w = os.pipe()
out_r, out_w = os.pipe()

pid = os.fork()
if pid == 0:
  # Session leader whose controlling terminal is the pty. It keeps the master
  # open: with no master fd left anywhere the pty hangs up and every slave
  # ioctl fails with EIO.
  os.setsid()
  fcntl.ioctl(slave, termios.TIOCSCTTY, 0)
  signal.signal(signal.SIGTTOU, signal.SIG_IGN)
  signal.signal(signal.SIGTTIN, signal.SIG_IGN)

  hpid = os.fork()
  if hpid == 0:
    # The helper in its own process group of this session, so the group is not
    # orphaned and the kernel delivers SIGTSTP instead of discarding it.
    os.close(sync_w)
    os.close(out_r)
    os.close(master)
    os.close(slave)
    os.setpgid(0, 0)
    os.dup2(out_w, 1)
    # Wait until the parent made this group the foreground one, so the first
    # terminal read does not stop us with SIGTTIN.
    if not select.select([sync_r], [], [], 10)[0]:
      os._exit(127)
    os.close(sync_r)
    os.execv(helper, [helper, "PW: "])
    os._exit(127)

  os.close(sync_r)
  os.close(out_w)
  try:
    os.setpgid(hpid, hpid)
  except OSError:
    pass
  os.tcsetpgrp(slave, hpid)
  os.write(sync_w, b"g")
  os.close(sync_w)

  class Failed(Exception):
    pass

  def check(cond, msg):
    if not cond:
      raise Failed(msg)

  def pump(timeout, token=None):
    buf = b""
    end = time.monotonic() + timeout
    while token is None or token not in buf:
      left = end - time.monotonic()
      if left <= 0:
        break
      ready, _, _ = select.select([master], [], [], left)
      if not ready:
        break
      try:
        chunk = os.read(master, 4096)
      except OSError:
        break
      if not chunk:
        break
      buf += chunk
      if token is None:
        end = time.monotonic() + 0.15
    return buf

  def wait_event(flags, timeout):
    end = time.monotonic() + timeout
    while True:
      try:
        wpid, status = os.waitpid(hpid, os.WNOHANG | flags)
      except ChildProcessError:
        return None
      if wpid == hpid:
        return status
      if time.monotonic() >= end:
        return None
      time.sleep(0.02)

  rc = 0
  try:
    screen = pump(5, b"PW: ")
    check(b"PW: " in screen, "helper never printed the prompt on the pty")

    os.write(master, b"a")
    screen += pump(5, BULLET)
    check(BULLET in screen, "helper did not echo a bullet for the first key")

    # Ctrl-Z with input queued behind it, as fast typing or a paste produces.
    os.write(master, b"\x1aZZ\n")

    stopped = wait_event(os.WUNTRACED, 5)
    if stopped is not None and os.WIFEXITED(stopped):
      raise Failed("helper exited on Ctrl-Z instead of stopping")
    check(stopped is not None and os.WIFSTOPPED(stopped),
      "helper did not stop on Ctrl-Z (SIGTSTP was not delivered)")
    check(termios.tcgetattr(slave)[3] == old_lflag,
      "terminal modes were not restored while stopped")

    # Take the terminal back the way a shell does and look for input left
    # queued behind the Ctrl-Z.
    os.tcsetpgrp(slave, os.getpgrp())
    fcntl.fcntl(slave, fcntl.F_SETFL, os.O_NONBLOCK)
    try:
      leaked = os.read(slave, 4096)
    except BlockingIOError:
      leaked = b""
    check(leaked == b"",
      "input queued behind Ctrl-Z survived the suspend; a shell would read %r" % leaked)

    # Keys typed while stopped queue on the terminal (a shell would read
    # them); they must not become password input when the helper resumes. Wait
    # for their echo: it proves the line discipline took them under the
    # restored modes before the resume flushes the queue.
    os.write(master, b"Q\n")
    echo = pump(5, b"Q")
    screen += echo
    check(b"Q" in echo, "keys typed while stopped were not echoed")

    os.tcsetpgrp(slave, hpid)
    os.killpg(hpid, signal.SIGCONT)
    resumed = wait_event(os.WCONTINUED, 5)
    check(resumed is not None and os.WIFCONTINUED(resumed),
      "helper did not resume on SIGCONT")

    end = time.monotonic() + 5
    while termios.tcgetattr(slave)[3] & RAW_LFLAG:
      done, _ = os.waitpid(hpid, os.WNOHANG)
      if done == hpid:
        raise Failed("helper exited after the resume without reading the remaining keys")
      if time.monotonic() >= end:
        raise Failed("helper did not re-enter raw mode after the resume")
      time.sleep(0.02)

    os.write(master, b"b\n")

    password = b""
    end = time.monotonic() + 5
    while True:
      left = end - time.monotonic()
      if left <= 0:
        break
      ready, _, _ = select.select([out_r], [], [], left)
      if not ready:
        break
      chunk = os.read(out_r, 4096)
      if not chunk:
        break
      password += chunk
    check(password == b"ab\n", "password came back as %r instead of b'ab\\n'" % password)

    status = None
    end = time.monotonic() + 5
    while time.monotonic() < end:
      done, st = os.waitpid(hpid, os.WNOHANG)
      if done == hpid:
        status = st
        break
      time.sleep(0.02)
    check(status is not None, "helper did not exit after returning the password")
    check(os.WIFEXITED(status) and os.WEXITSTATUS(status) == 0,
      "helper exit status %r" % status)

    screen += pump(0.5)
    check(screen.count(BULLET) >= 2, "bullets missing from the pty output")
    check(b"\x1a" not in screen, "a literal Ctrl-Z byte reached the terminal")
  except Failed as e:
    os.write(2, ("suspend harness: %s\n" % e).encode())
    rc = 1
  finally:
    try:
      os.killpg(hpid, signal.SIGKILL)
    except OSError:
      pass
    try:
      os.waitpid(hpid, 0)
    except OSError:
      pass
  os._exit(rc)

# Hold no pty or pipe ends, so the child sees real EOFs.
for fd in (master, slave, sync_r, sync_w, out_r, out_w):
  os.close(fd)
_, status = os.waitpid(pid, 0)
sys.exit(0 if os.WIFEXITED(status) and os.WEXITSTATUS(status) == 0 else 1)
PY
); then
  pass "sudo askpass suspends on Ctrl-Z, keeps queued input out of the password, and resumes"
else
  fail "sudo askpass suspends on Ctrl-Z, keeps queued input out of the password, and resumes" "${suspend_detail:-suspend harness failed to run}"
fi

pass "omarchy-sudo-askpass"
