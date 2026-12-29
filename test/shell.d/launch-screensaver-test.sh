#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

tmpdir=$(mktemp -d)
trap 'rm -rf "$tmpdir"' EXIT

mock_bin="$tmpdir/bin"
export XDG_RUNTIME_DIR="$tmpdir/run"
export CALL_LOG="$tmpdir/calls"
export OMARCHY_SCREENSAVER_BIN="$mock_bin/mock-screensaver"
mkdir -p "$mock_bin" "$XDG_RUNTIME_DIR"

cat >"$mock_bin/hyprctl" <<'SH'
#!/bin/bash
printf 'hyprctl %s\n' "$*" >>"$CALL_LOG"
if [[ ${HYPRCTL_FAIL_EVAL:-0} == "1" && $1 == "eval" ]]; then
  exit 1
fi
SH

cat >"$mock_bin/omarchy-screensaver-current" <<'SH'
#!/bin/bash
echo terminal-effects
SH

cat >"$mock_bin/omarchy-branding-file" <<'SH'
#!/bin/bash
exit 0
SH

cat >"$mock_bin/omarchy-hw-software-rendering" <<'SH'
#!/bin/bash
exit 1
SH

cat >"$mock_bin/mock-screensaver" <<'SH'
#!/bin/bash
printf 'screensaver %s\n' "$*" >>"$CALL_LOG"
[[ $1 == "--headless" ]] && exit 0
exec 9<>"$XDG_RUNTIME_DIR/omarchy-screensaver.lock"
flock -n 9 || exit 0
printf '%s\n' "$$" >"$XDG_RUNTIME_DIR/omarchy-screensaver.lock"
case ${MOCK_MODE:-kill} in
  kill)
    kill -KILL $$
    ;;
  term-wait)
    sleep 20 9<&- &
    sleep_pid=$!
    trap 'kill "$sleep_pid" 2>/dev/null || true; printf "screensaver-term\n" >>"$CALL_LOG"; exit 0' TERM
    printf 'ready\n' >"$READY_FIFO"
    wait "$sleep_pid"
    exit 1
    ;;
esac
SH

chmod +x "$mock_bin"/*
export PATH="$mock_bin:$PATH"
launcher="$ROOT/bin/omarchy-launch-screensaver"

# Case 1: abrupt SIGKILL of the native screensaver restores cursor visibility.
: >"$CALL_LOG"
status=0
"$launcher" force --demo || status=$?
(( status == 137 )) || fail "screensaver launcher preserves SIGKILL status" "got $status"
grep -qxF 'screensaver force --demo' "$CALL_LOG" || fail "screensaver launcher forwards arguments" "$(<"$CALL_LOG")"
grep -Fq 'cursor = { invisible = false }' "$CALL_LOG" ||
  fail "screensaver launcher restores cursor visibility after SIGKILL" "$(<"$CALL_LOG")"
pass "screensaver launcher restores cursor visibility when killed abruptly"

# Case 2: falls back to hyprctl keyword when eval fails.
: >"$CALL_LOG"
status=0
HYPRCTL_FAIL_EVAL=1 "$launcher" || status=$?
(( status == 137 )) || fail "keyword fallback preserves SIGKILL status" "got $status"
grep -qxF 'hyprctl keyword cursor:invisible false' "$CALL_LOG" ||
  fail "screensaver launcher falls back to hyprctl keyword" "$(<"$CALL_LOG")"
pass "screensaver launcher falls back to hyprctl keyword when hyprctl eval fails"

# Case 3: duplicate invocation does not unhide the cursor while another instance runs.
: >"$CALL_LOG"
(
  flock -n 9
  "$launcher"
) 9<"$XDG_RUNTIME_DIR/omarchy-screensaver.lock"
! grep -q '^hyprctl ' "$CALL_LOG" ||
  fail "duplicate screensaver exit does not unhide cursor while live instance runs" "$(<"$CALL_LOG")"
pass "duplicate screensaver exit leaves active screensaver cursor hidden"

# Headless mode exits without taking ownership of the cursor.
: >"$CALL_LOG"
"$launcher" --headless
! grep -q '^hyprctl ' "$CALL_LOG" || fail "headless run leaves the cursor alone" "$(<"$CALL_LOG")"
pass "headless run leaves the cursor alone"

# Case 4: SIGTERM to launcher forwards signal to child and restores cursor after child exits.
: >"$CALL_LOG"
export READY_FIFO="$tmpdir/ready.fifo"
mkfifo "$READY_FIFO"
MOCK_MODE=term-wait timeout --kill-after=2s 15s bash -c '
  "$1" &
  launcher_pid=$!
  read -r ready_line <"$READY_FIFO" &&
    [[ $ready_line == "ready" ]] &&
    kill -TERM "$launcher_pid" &&
    wait "$launcher_pid"
' _ "$launcher" || fail "screensaver launcher exited cleanly after SIGTERM" "$(<"$CALL_LOG")"
mapfile -t events <"$CALL_LOG"
(( ${#events[@]} >= 3 )) || fail "launcher recorded child stop and cursor restore" "$(<"$CALL_LOG")"
[[ ${events[1]} == "screensaver-term" ]] || fail "launcher forwarded SIGTERM to child" "$(<"$CALL_LOG")"
[[ ${events[2]} == *"invisible = false"* ]] || fail "launcher restored cursor after forwarded SIGTERM" "$(<"$CALL_LOG")"
pass "launcher forwards SIGTERM to screensaver child and restores cursor"
