#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

tmpdir=$(mktemp -d)
trap 'rm -rf "$tmpdir"' EXIT

mock_bin="$tmpdir/bin"
call_log="$tmpdir/calls"
mkdir -p "$mock_bin"

for command in omarchy-shell hyprctl omarchy-stop-screensaver; do
  cat >"$mock_bin/$command" <<'SH'
#!/bin/bash
printf '%s %s\n' "$(basename "$0")" "$*" >>"$CALL_LOG"
SH
done

cat >"$mock_bin/ps" <<'SH'
#!/bin/bash
exit 1
SH
chmod +x "$mock_bin"/*

PATH="$mock_bin:$PATH" CALL_LOG="$call_log" "$ROOT/bin/omarchy-system-lock"
rg -A1 '^omarchy-stop-screensaver --wait$' "$call_log" | rg -q 'invisible = false' ||
  fail "system lock shows the cursor a killed screensaver left hidden" "$(<"$call_log")"
pass "system lock waits for screensaver cleanup before restoring the cursor"

if ! output=$(/usr/bin/python3 - "$ROOT/bin/omarchy-stop-screensaver" "$tmpdir" 2>&1 <<'PY'
import os, runpy, shutil, signal, subprocess, sys
from pathlib import Path

helper = runpy.run_path(sys.argv[1])
executable = str(shutil.copy("/usr/bin/sleep", Path(sys.argv[2]) / "test-screensaver"))
previous_handler = signal.signal(signal.SIGTERM, signal.SIG_IGN)
target = subprocess.Popen([executable, "30"])
signal.signal(signal.SIGTERM, previous_handler)
decoy = subprocess.Popen([executable, "30"], executable="/usr/bin/sleep")
try:
    fds = helper["terminate_screensavers"](executable)
    try:
        assert len(fds) == 1 and target.poll() is None
        helper["wait_for_exit"](fds)
        assert target.wait(timeout=2) == -signal.SIGKILL
        assert decoy.poll() is None
    finally:
        for fd in fds:
            os.close(fd)
finally:
    for process in (target, decoy):
        if process.poll() is None:
            process.kill()
        process.wait()
PY
); then
  fail "screensaver cleanup targets the executable and escalates after the grace period" "$output"
fi
pass "screensaver cleanup targets the executable and escalates after the grace period"

# 1Password is running: a FIFO lock entry or unsafe XDG_RUNTIME_DIR must not
# hang or skip screensaver cleanup.
printf '#!/bin/bash\nexit 0\n' >"$mock_bin/ps"
printf '#!/bin/bash\nexit 0\n' >"$mock_bin/omarchy-cmd-present"
printf '#!/bin/bash\nexit 0\n' >"$mock_bin/1password"
chmod +x "$mock_bin/ps" "$mock_bin/omarchy-cmd-present" "$mock_bin/1password"

fifo_runtime="$tmpdir/fifo-runtime"
mkdir -m 700 "$fifo_runtime"
mkfifo "$fifo_runtime/omarchy-1password-lock.lock"
: >"$call_log"
# Pipe stdout/stderr through cat inside timeout so any background subshell left
# blocked opening the FIFO holds the pipe open and fails the test (and timeout
# reaps the whole process group).
timeout --kill-after=1s 2s bash -c '
  XDG_RUNTIME_DIR="$1" PATH="$2" CALL_LOG="$3" "$4" 2>&1 | cat >/dev/null
' _ "$fifo_runtime" "$mock_bin:$PATH" "$call_log" "$ROOT/bin/omarchy-system-lock" ||
  fail "system lock leaves no child blocked on a FIFO 1Password lock"
rg -q '^omarchy-stop-screensaver --wait$' "$call_log" || fail "FIFO 1Password lock still stops the screensaver"
rg -q 'invisible = false' "$call_log" || fail "FIFO 1Password lock still restores the cursor"
pass "system lock refuses a FIFO 1Password lock without hanging or skipping cleanup"

shared_runtime="$tmpdir/shared-runtime"
mkdir -m 777 "$shared_runtime"
chmod 777 "$shared_runtime"
: >"$call_log"
XDG_RUNTIME_DIR="$shared_runtime" PATH="$mock_bin:$PATH" CALL_LOG="$call_log" \
  "$ROOT/bin/omarchy-system-lock"
[[ ! -e $shared_runtime/omarchy-1password-lock.lock ]] ||
  fail "unsafe runtime directory receives no 1Password lock file"
rg -q '^omarchy-stop-screensaver --wait$' "$call_log" || fail "unsafe runtime directory still stops the screensaver"
rg -q 'invisible = false' "$call_log" || fail "unsafe runtime directory still restores the cursor"
pass "system lock ignores an unsafe runtime directory and keeps screensaver cleanup"

# Without XDG_RUNTIME_DIR, the 1Password lock uses the private per-UID /tmp dir.
env -u XDG_RUNTIME_DIR PATH="$mock_bin:$PATH" CALL_LOG="$call_log" "$ROOT/bin/omarchy-system-lock"
fallback_lock="/tmp/omarchy-$EUID/omarchy-1password-lock.lock"
for _ in {1..20}; do
  [[ -f $fallback_lock ]] && break
  sleep 0.05
done
[[ -f $fallback_lock && ! -L $fallback_lock ]] || fail "1Password lock is created in /tmp/omarchy-\$EUID"
[[ $(stat -c %a "/tmp/omarchy-$EUID") == "700" ]] || fail "fallback lock directory is mode 700"
pass "1Password lock uses the private per-UID directory when XDG_RUNTIME_DIR is unset"
