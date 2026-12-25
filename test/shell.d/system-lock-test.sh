#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

tmpdir=$(mktemp -d)
trap 'rm -rf "$tmpdir"' EXIT

mock_bin="$tmpdir/bin"
call_log="$tmpdir/calls"
mkdir -p "$mock_bin"

for command in omarchy-shell hyprctl pkill; do
  cat >"$mock_bin/$command" <<'SH'
#!/bin/bash
printf '%s %s\n' "$(basename "$0")" "$*" >>"$CALL_LOG"
SH
done

# A screensaver that does not exit within its second.
cat >"$mock_bin/timeout" <<'SH'
#!/bin/bash
printf '%s %s\n' "$(basename "$0")" "$*" >>"$CALL_LOG"
exit 124
SH

cat >"$mock_bin/pgrep" <<'SH'
#!/bin/bash
exit 1
SH
chmod +x "$mock_bin"/*

PATH="$mock_bin:$PATH" CALL_LOG="$call_log" "$ROOT/bin/omarchy-system-lock"
mapfile -t shutdown < <(rg '^(pkill|timeout) ' "$call_log")

[[ ${shutdown[0]} == "pkill -f [/]usr/lib/omarchy-screensaver/omarchy-screensaver" ]] ||
  fail "system lock stops the native screensaver" "calls: ${shutdown[*]}"
[[ ${shutdown[1]} == "timeout 1s pidwait -f [/]usr/lib/omarchy-screensaver/omarchy-screensaver" ]] ||
  fail "system lock waits for the native screensaver to clean up" "calls: ${shutdown[*]}"
[[ ${shutdown[2]} == "pkill -KILL -f [/]usr/lib/omarchy-screensaver/omarchy-screensaver" ]] ||
  fail "system lock force-stops a stuck native screensaver" "calls: ${shutdown[*]}"
rg -A1 '^pkill -KILL ' "$call_log" | rg -q 'invisible = false' ||
  fail "system lock shows the cursor a killed screensaver left hidden" "$(<"$call_log")"
pass "system lock gives the screensaver a second to restore the cursor before killing it, then restores it itself"

# A refused lock must not be polled for a session lock that will never land.
mapfile -t unaccepted_polls < <(rg '^omarchy-shell lock status' "$call_log")
[[ ${#unaccepted_polls[@]} == 0 ]] ||
  fail "system lock skips the secure wait when the shell did not accept the lock" "${unaccepted_polls[*]}"

# An accepted lock with the screensaver up must be secure before it dies: the
# session lock lands half a second after the request, and killing the
# screensaver first flashes the desktop in the gap.
secure_log="$tmpdir/calls-secure"
poll_file="$tmpdir/polls"

cat >"$mock_bin/omarchy-shell" <<'SH'
#!/bin/bash
printf '%s %s\n' "$(basename "$0")" "$*" >>"$CALL_LOG"
if [[ $* == "lock lock" ]]; then
  echo ok
elif [[ $* == "lock status" ]]; then
  polls=$(cat "$POLL_FILE" 2>/dev/null || echo 0)
  echo $((polls + 1)) >"$POLL_FILE"
  (( polls > 1 )) && echo '{"secure":true}' || echo '{"secure":false}'
fi
SH
chmod +x "$mock_bin/omarchy-shell"

# The screensaver is up: pgrep finds it, so the wait runs.
printf '#!/bin/bash\nexit 0\n' >"$mock_bin/pgrep"
chmod +x "$mock_bin/pgrep"

PATH="$mock_bin:$PATH" CALL_LOG="$secure_log" POLL_FILE="$poll_file" "$ROOT/bin/omarchy-system-lock"

mapfile -t secure_polls < <(rg '^omarchy-shell lock status$' "$secure_log")
first_pkill_line=$(rg -n '^pkill' "$secure_log" | head -1 | cut -d: -f1) || true
last_poll_line=$(rg -n '^omarchy-shell lock status$' "$secure_log" | tail -1 | cut -d: -f1) || true

[[ ${#secure_polls[@]} == 3 ]] ||
  fail "system lock polls status until the lock is secure" "polls: ${#secure_polls[@]}"
(( last_poll_line < first_pkill_line )) ||
  fail "system lock tears the screensaver down only after the lock is secure" "last poll: $last_poll_line, first pkill: $first_pkill_line"
pass "system lock waits for a secure lock before tearing the screensaver down"

# The screensaver is down: the flash it would cover does not exist, so an
# accepted lock must not pay the wait either.
skip_log="$tmpdir/calls-skip"
printf '#!/bin/bash\nexit 1\n' >"$mock_bin/pgrep"
chmod +x "$mock_bin/pgrep"

PATH="$mock_bin:$PATH" CALL_LOG="$skip_log" "$ROOT/bin/omarchy-system-lock"
mapfile -t skip_polls < <(rg '^omarchy-shell lock status$' "$skip_log")
[[ ${#skip_polls[@]} == 0 ]] ||
  fail "system lock skips the secure wait when no screensaver is up" "${skip_polls[*]}"
rg -q '^pkill -f ' "$skip_log" ||
  fail "system lock still tears the screensaver down with no screensaver up" "$(<"$skip_log")"
pass "system lock skips the secure wait when no screensaver is up"

# A shell that accepts the lock and then stalls must not stretch the wait to
# ten status timeouts: the lid-close caller runs this script synchronously,
# so the deadline, not a poll count, bounds it. The screensaver is up, so the
# wait runs and the stalled status call is what the deadline must bound.
slow_log="$tmpdir/calls-slow"
slow_start_ms=$((10#${EPOCHREALTIME//[!0-9]/} / 1000))
printf '#!/bin/bash\nexit 0\n' >"$mock_bin/pgrep"
chmod +x "$mock_bin/pgrep"
cat >"$mock_bin/omarchy-shell" <<'SH'
#!/bin/bash
printf '%s %s\n' "$(basename "$0")" "$*" >>"$CALL_LOG"
if [[ $* == "lock lock" ]]; then
  echo ok
elif [[ $* == "lock status" ]]; then
  sleep "$OMARCHY_SHELL_IPC_TIMEOUT"
  echo '{"secure":false}'
fi
SH
chmod +x "$mock_bin/omarchy-shell"

PATH="$mock_bin:$PATH" CALL_LOG="$slow_log" "$ROOT/bin/omarchy-system-lock"
slow_elapsed_ms=$((10#${EPOCHREALTIME//[!0-9]/} / 1000 - slow_start_ms))
mapfile -t slow_polls < <(rg '^omarchy-shell lock status$' "$slow_log")
# Scope to the screensaver teardown: the 1Password lock runs in a backgrounded
# subshell whose `timeout … 1password --lock` line can race the assertion and
# otherwise matches the broad `^(pkill|timeout)` regex.
mapfile -t slow_shutdown < <(rg '^(pkill|timeout) .*omarchy-screensaver' "$slow_log")

[[ ${#slow_polls[@]} -le 2 ]] ||
  fail "system lock stops polling a stalled shell" "polls: ${#slow_polls[@]}"
[[ ${#slow_shutdown[@]} == 3 ]] ||
  fail "system lock still tears the screensaver down after a stalled shell" "calls: ${slow_shutdown[*]}"
(( slow_elapsed_ms < 3000 )) ||
  fail "system lock bounds a stalled shell" "elapsed: ${slow_elapsed_ms}ms"
pass "system lock bounds a stalled shell by the deadline"

# 1Password is running: a FIFO lock entry or unsafe XDG_RUNTIME_DIR must not
# hang or skip screensaver cleanup.
printf '#!/bin/bash\nexit 0\n' >"$mock_bin/pgrep"
printf '#!/bin/bash\nexit 0\n' >"$mock_bin/omarchy-cmd-present"
printf '#!/bin/bash\nexit 0\n' >"$mock_bin/1password"
chmod +x "$mock_bin/pgrep" "$mock_bin/omarchy-cmd-present" "$mock_bin/1password"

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
rg -q '^pkill -f ' "$call_log" || fail "FIFO 1Password lock still stops the screensaver"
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
rg -q '^pkill -f ' "$call_log" || fail "unsafe runtime directory still stops the screensaver"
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
