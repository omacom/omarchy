#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

tmpdir=$(mktemp -d)
trap 'rm -rf "$tmpdir"' EXIT

mock_bin="$tmpdir/bin"
call_log="$tmpdir/calls"
mkdir -p "$mock_bin"

cat >"$mock_bin/hyprctl" <<'SH'
#!/bin/bash
printf 'hyprctl %s\n' "$*" >>"$CALL_LOG"
if [[ ${HYPRCTL_FAIL_EVAL:-0} == "1" && $1 == "eval" ]]; then
  exit 1
fi
SH

cat >"$mock_bin/pgrep" <<'SH'
#!/bin/bash
printf 'pgrep %s\n' "$*" >>"$CALL_LOG"
exit "${PGREP_STATUS:-1}"
SH

cat >"$mock_bin/mock-screensaver" <<'SH'
#!/bin/bash
printf 'screensaver %s\n' "$*" >>"$CALL_LOG"
case ${MOCK_MODE:-kill} in
  kill)
    kill -KILL $$
    ;;
  duplicate)
    exit 0
    ;;
  term-wait)
    trap 'printf "screensaver-term\n" >>"$CALL_LOG"; exit 0' TERM
    printf 'ready\n' >"$READY_FIFO"
    while :; do
      sleep 10 &
      wait $! || true
    done
    ;;
esac
SH

chmod +x "$mock_bin"/*

# Case 1: abrupt SIGKILL of the native screensaver restores cursor visibility.
: >"$call_log"
status=0
PATH="$mock_bin:$PATH" CALL_LOG="$call_log" PGREP_STATUS=1 MOCK_MODE=kill \
  OMARCHY_SCREENSAVER_BIN="$mock_bin/mock-screensaver" \
  "$ROOT/bin/omarchy-launch-screensaver" force --demo || status=$?
(( status == 137 )) || fail "screensaver launcher preserves SIGKILL status" "got $status"
grep -qxF 'screensaver force --demo' "$call_log" || fail "screensaver launcher forwards arguments" "$(<"$call_log")"
grep -Fq 'cursor = { invisible = false }' "$call_log" ||
  fail "screensaver launcher restores cursor visibility after SIGKILL" "$(<"$call_log")"
pass "screensaver launcher restores cursor visibility when killed abruptly"

# Case 2: falls back to hyprctl keyword when eval fails.
: >"$call_log"
status=0
PATH="$mock_bin:$PATH" CALL_LOG="$call_log" PGREP_STATUS=1 HYPRCTL_FAIL_EVAL=1 MOCK_MODE=kill \
  OMARCHY_SCREENSAVER_BIN="$mock_bin/mock-screensaver" \
  "$ROOT/bin/omarchy-launch-screensaver" || status=$?
(( status == 137 )) || fail "keyword fallback preserves SIGKILL status" "got $status"
grep -qxF 'hyprctl keyword cursor:invisible false' "$call_log" ||
  fail "screensaver launcher falls back to hyprctl keyword" "$(<"$call_log")"
pass "screensaver launcher falls back to hyprctl keyword when hyprctl eval fails"

# Case 3: duplicate invocation does not unhide the cursor while another instance runs.
: >"$call_log"
PATH="$mock_bin:$PATH" CALL_LOG="$call_log" PGREP_STATUS=0 MOCK_MODE=duplicate \
  OMARCHY_SCREENSAVER_BIN="$mock_bin/mock-screensaver" \
  "$ROOT/bin/omarchy-launch-screensaver"
! grep -q '^hyprctl ' "$call_log" ||
  fail "duplicate screensaver exit does not unhide cursor while live instance runs" "$(<"$call_log")"
pass "duplicate screensaver exit leaves active screensaver cursor hidden"

# Case 4: SIGTERM to launcher forwards signal to child and restores cursor after child exits.
: >"$call_log"
ready_fifo="$tmpdir/ready.fifo"
mkfifo "$ready_fifo"
PATH="$mock_bin:$PATH" CALL_LOG="$call_log" PGREP_STATUS=1 MOCK_MODE=term-wait READY_FIFO="$ready_fifo" \
  OMARCHY_SCREENSAVER_BIN="$mock_bin/mock-screensaver" \
  "$ROOT/bin/omarchy-launch-screensaver" &
launcher_pid=$!
read -r ready_line <"$ready_fifo"
[[ $ready_line == "ready" ]] || fail "mock screensaver signaled readiness"
kill -TERM "$launcher_pid"
wait "$launcher_pid" || true
mapfile -t events <"$call_log"
(( ${#events[@]} >= 4 )) || fail "launcher recorded child stop and cursor restore" "$(<"$call_log")"
[[ ${events[1]} == "screensaver-term" ]] || fail "launcher forwarded SIGTERM to child" "$(<"$call_log")"
[[ ${events[3]} == *"invisible = false"* ]] || fail "launcher restored cursor after forwarded SIGTERM" "$(<"$call_log")"
pass "launcher forwards SIGTERM to screensaver child and restores cursor"
