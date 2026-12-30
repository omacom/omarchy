#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

tmpdir=$(mktemp -d)
trap 'rm -rf "$tmpdir"' EXIT

mock_bin="$tmpdir/bin"
call_log="$tmpdir/calls"
mkdir -p "$mock_bin"

for command in hyprctl pkill omarchy-notification-send; do
  cat >"$mock_bin/$command" <<'SH'
#!/bin/bash
printf '%s %s\n' "$(basename "$0")" "$*" >>"$CALL_LOG"
SH
done

cat >"$mock_bin/omarchy-shell" <<'SH'
#!/bin/bash
printf 'omarchy-shell %s\n' "$*" >>"$CALL_LOG"
case $* in
"lock lock")
  if [[ -n $FIRST_REFUSAL ]] && (( $(rg -c '^omarchy-shell lock lock$' "$CALL_LOG") == 1 )); then
    if [[ $FIRST_REFUSAL == "missing-pam" ]]; then
      echo missing-pam
      exit 0
    fi
    echo "$FIRST_REFUSAL" >&2
    exit 1
  fi
  echo "${LOCK_REPLY-ok}"
  ;;
"lock status")
  [[ -z $STALL_STATUS ]] || sleep 8
  if [[ ${LOCK_REPLY-ok} == "" ]]; then
    echo '{"secure":false,"secured":true}'
    exit
  fi
  echo "${LOCK_STATUS-{\"locked\":true,\"secure\":true\}}" ;;
esac
SH

# A screensaver that does not exit within its second.
cat >"$mock_bin/timeout" <<'SH'
#!/bin/bash
[[ $2 == "pidwait" ]] || exec /usr/bin/timeout "$@"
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

[[ ${shutdown[0]} == "pkill -f [/]usr/lib/omarchy-screensaver/omarchy-screensaver|^(/bin/bash|quickshell -p) [^ ]*/omarchy-screensaver-run" ]] ||
  fail "system lock stops the native screensaver" "calls: ${shutdown[*]}"
[[ ${shutdown[1]} == "timeout 1s pidwait -f [/]usr/lib/omarchy-screensaver/omarchy-screensaver|^(/bin/bash|quickshell -p) [^ ]*/omarchy-screensaver-run" ]] ||
  fail "system lock waits for the native screensaver to clean up" "calls: ${shutdown[*]}"
[[ ${shutdown[2]} == "pkill -KILL -f [/]usr/lib/omarchy-screensaver/omarchy-screensaver|^(/bin/bash|quickshell -p) [^ ]*/omarchy-screensaver-run" ]] ||
  fail "system lock force-stops a stuck native screensaver" "calls: ${shutdown[*]}"
rg -A1 '^pkill -KILL ' "$call_log" | rg -q 'invisible = false' ||
  fail "system lock shows the cursor a killed screensaver left hidden" "$(<"$call_log")"
pass "system lock gives the screensaver a second to restore the cursor before killing it, then restores it itself"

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

# A lock that never becomes secure is reported, and the screensaver stays up.
run_lock() {
  : >"$call_log"
  env "$@" XDG_RUNTIME_DIR="$fifo_runtime" PATH="$mock_bin:$PATH" CALL_LOG="$call_log" "$ROOT/bin/omarchy-system-lock"
}

for reply in STALL_STATUS=1 LOCK_REPLY=missing-pam LOCK_REPLY= LOCK_STATUS= 'LOCK_STATUS={"locked":true,"secure":false}' \
  'LOCK_STATUS={"locked":false,"secure":false,"secured":false}'; do
  if run_lock "$reply"; then
    fail "system lock fails when the session is not secure ($reply)"
  fi
  rg -q '^omarchy-notification-send -u critical' "$call_log" || fail "a failed lock is reported ($reply)" "$(<"$call_log")"
  if [[ $reply == "LOCK_REPLY=" ]] && (( $(rg -c '^omarchy-shell lock lock$' "$call_log") != 1 )); then
    fail "a lost reply never locks the session twice"
  fi
  if rg -q '^pkill ' "$call_log"; then
    fail "a failed lock keeps the screensaver up ($reply)"
  fi
done
pass "system lock reports a session that did not lock and keeps the screensaver up"

run_lock 'LOCK_STATUS={"locked":false,"secure":false,"secured":true}' || fail "unlocking right away is not a failed lock"
pass "unlocking right away is not a failed lock"

for refusal in missing-pam "omarchy-shell is not running"; do
  run_lock FIRST_REFUSAL="$refusal" || fail "system lock retries during shell startup ($refusal)"
  (( $(rg -c '^omarchy-shell lock lock$' "$call_log") == 2 )) ||
    fail "system lock reissues the request after a startup refusal ($refusal)"
done
pass "system lock retries during shell startup"
