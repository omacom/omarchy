#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

TMPDIR=$(mktemp -d)
trap 'rm -rf "$TMPDIR"' EXIT

mkdir -p "$TMPDIR/bin"
cat >"$TMPDIR/bin/sudo" <<'STUB'
#!/bin/bash
printf '%s\n' "$*" >>"${SUDO_LOG:-/dev/null}"
exit "${SUDO_EXIT_CODE:-0}"
STUB
chmod +x "$TMPDIR/bin/sudo"

KEEPALIVE="$ROOT/bin/omarchy-sudo-keepalive"

wait_pid_dead() {
  local pid="$1"
  local _
  for _ in {1..50}; do
    kill -0 "$pid" 2>/dev/null || return 0
    sleep 0.05
  done
  return 1
}

# 1. Preserves caller's pre-existing EXIT trap (including quotes) and stops keepalive on exit.
trace="$TMPDIR/preserve.trace"
pid_file="$TMPDIR/preserve.pid"
sudo_log="$TMPDIR/preserve.sudo"
PATH="$TMPDIR/bin:$PATH" SUDO_LOG="$sudo_log" KEEPALIVE="$KEEPALIVE" TRACE="$trace" PID_FILE="$pid_file" \
  bash -euo pipefail -c '
    trap "printf \"%s\n\" \"caller'\''s exit trap\" >>\"$TRACE\"" EXIT
    source "$KEEPALIVE"
    [[ -n ${SUDO_KEEPALIVE_PID:-} ]] || exit 10
    kill -0 "$SUDO_KEEPALIVE_PID" 2>/dev/null || exit 11
    printf "%s\n" "$SUDO_KEEPALIVE_PID" >"$PID_FILE"
  '

pid=$(<"$pid_file")
wait_pid_dead "$pid" || fail "keepalive background process exits when caller exits"
[[ $(<"$trace") == "caller's exit trap" ]] || fail "caller pre-existing EXIT trap runs on exit" "$(cat "$trace" 2>/dev/null || true)"
grep -qx -- '-v' "$sudo_log" || fail "sourcing keepalive validates sudo with sudo -v"
pass "sourcing preserves caller EXIT trap and stops keepalive on exit"

# 2. Sourcing twice stops the first keepalive PID, preserves the original EXIT trap once, and leaks no process.
trace="$TMPDIR/twice.trace"
pids_file="$TMPDIR/twice.pids"
PATH="$TMPDIR/bin:$PATH" KEEPALIVE="$KEEPALIVE" TRACE="$trace" PIDS_FILE="$pids_file" \
  bash -euo pipefail -c '
    trap "printf \"%s\n\" \"ran\" >>\"$TRACE\"" EXIT
    source "$KEEPALIVE"
    first_pid="$SUDO_KEEPALIVE_PID"
    kill -0 "$first_pid" 2>/dev/null || exit 10
    source "$KEEPALIVE"
    second_pid="$SUDO_KEEPALIVE_PID"
    [[ -n $second_pid && $second_pid != "$first_pid" ]] || exit 11
    kill -0 "$second_pid" 2>/dev/null || exit 12
    ! kill -0 "$first_pid" 2>/dev/null || exit 13
    printf "%s\n%s\n" "$first_pid" "$second_pid" >"$PIDS_FILE"
  '

mapfile -t pids <"$pids_file"
wait_pid_dead "${pids[0]}" || fail "first keepalive PID is stopped when sourced twice"
wait_pid_dead "${pids[1]}" || fail "second keepalive PID is stopped on exit"
(( $(wc -l <"$trace") == 1 )) || fail "caller EXIT trap runs exactly once when sourced twice" "$(cat "$trace" 2>/dev/null || true)"
pass "sourcing twice replaces the first keepalive without leaking or duplicating EXIT trap"

# 3. Idempotent cleanup when keepalive PID already exited and when cleanup is invoked directly.
trace="$TMPDIR/idempotent.trace"
PATH="$TMPDIR/bin:$PATH" KEEPALIVE="$KEEPALIVE" TRACE="$trace" \
  bash -euo pipefail -c '
    trap "printf \"%s\n\" \"ran\" >>\"$TRACE\"" EXIT
    source "$KEEPALIVE"
    kill "$SUDO_KEEPALIVE_PID" 2>/dev/null || true
    wait "$SUDO_KEEPALIVE_PID" 2>/dev/null || true
    _omarchy_sudo_keepalive_cleanup
    _omarchy_sudo_keepalive_cleanup
  '

(( $(wc -l <"$trace") == 1 )) || fail "idempotent cleanup runs caller EXIT trap once even if PID exited early" "$(cat "$trace" 2>/dev/null || true)"
pass "cleanup is idempotent when PID already exited or called repeatedly"

# 4. OMARCHY_DEBUG=1 emits diagnostics to stderr; default stays silent.
quiet_err="$TMPDIR/quiet.err"
debug_err="$TMPDIR/debug.err"
PATH="$TMPDIR/bin:$PATH" KEEPALIVE="$KEEPALIVE" \
  bash -euo pipefail -c 'source "$KEEPALIVE"' 2>"$quiet_err"
[[ ! -s $quiet_err ]] || fail "default mode emits no diagnostic output" "$(cat "$quiet_err")"

PATH="$TMPDIR/bin:$PATH" OMARCHY_DEBUG=1 KEEPALIVE="$KEEPALIVE" \
  bash -euo pipefail -c '
    trap ":" EXIT
    source "$KEEPALIVE"
  ' 2>"$debug_err"
grep -q 'omarchy-sudo-keepalive: chaining existing EXIT trap' "$debug_err" || fail "OMARCHY_DEBUG=1 logs trap chaining" "$(cat "$debug_err")"
grep -q 'omarchy-sudo-keepalive: started keepalive process' "$debug_err" || fail "OMARCHY_DEBUG=1 logs keepalive start" "$(cat "$debug_err")"
grep -q 'omarchy-sudo-keepalive: stopping keepalive process' "$debug_err" || fail "OMARCHY_DEBUG=1 logs keepalive stop" "$(cat "$debug_err")"
pass "OMARCHY_DEBUG=1 logs keepalive lifecycle diagnostics to stderr"

# 5. Hidden from default omarchy commands listing and passes omarchy commands --check.
OMARCHY_SYSTEM_BIN_DIR="" "$ROOT/bin/omarchy" commands --check >/dev/null
if OMARCHY_SYSTEM_BIN_DIR="" "$ROOT/bin/omarchy" commands --json | jq -e '.commands[] | select(.binary == "omarchy-sudo-keepalive")' >/dev/null; then
  fail "omarchy-sudo-keepalive is hidden from default command listing"
fi
OMARCHY_SYSTEM_BIN_DIR="" "$ROOT/bin/omarchy" commands --all --json | jq -e '.commands[] | select(.binary == "omarchy-sudo-keepalive" and .hidden == true)' >/dev/null ||
  fail "omarchy-sudo-keepalive is marked hidden in commands --all"
pass "omarchy-sudo-keepalive metadata is hidden and passes commands --check"

# 6. Preserves $? (including trap 'exit "$?"' EXIT), caller positional parameters, and caller variables.
rc=0
PATH="$TMPDIR/bin:$PATH" KEEPALIVE="$KEEPALIVE" \
  bash -euo pipefail -c '
    trap '\''exit "$?"'\'' EXIT
    source "$KEEPALIVE"
    exit 42
  ' || rc=$?
(( rc == 42 )) || fail "caller trap 'exit \"\$?\"' EXIT preserves non-zero exit status 42" "got $rc"

ctx_trace="$TMPDIR/context.trace"
ctx_pid_file="$TMPDIR/context.pid"
rc=0
PATH="$TMPDIR/bin:$PATH" KEEPALIVE="$KEEPALIVE" TRACE="$ctx_trace" PID_FILE="$ctx_pid_file" \
  bash -euo pipefail -c '
    exit_status="caller-status"
    pid="caller-pid"
    prev_trap="caller-prev"
    trap '\''rc=$?; printf "rc=%s args=%s argc=%s vars=%s:%s:%s\n" "$rc" "$*" "$#" "$exit_status" "$pid" "$prev_trap" >"$TRACE"; exit "$rc"'\'' EXIT
    source "$KEEPALIVE"
    printf "%s\n" "$SUDO_KEEPALIVE_PID" >"$PID_FILE"
    (exit 42)
  ' _ alpha beta || rc=$?
(( rc == 42 )) || fail "caller EXIT trap preserves exit status under set -e" "got $rc"
ctx_pid=$(<"$ctx_pid_file")
wait_pid_dead "$ctx_pid" || fail "keepalive process stops on non-zero exit with chained trap"
[[ $(<"$ctx_trace") == "rc=42 args=alpha beta argc=2 vars=caller-status:caller-pid:caller-prev" ]] ||
  fail "caller EXIT trap sees original \$?, positional params, and variables" "$(cat "$ctx_trace" 2>/dev/null || true)"
pass "chained EXIT trap preserves \$?, positional parameters, and caller variables"
