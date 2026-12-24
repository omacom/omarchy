#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"
require_command jq
real_timeout=$(command -v timeout)

run_node_test <<'JS'
const fs = require('fs')
const vm = require('vm')
const receipts = requireFromRoot('shell/plugins/lock/LockRequestModel.js')
const source = fs.readFileSync(root + '/shell/plugins/lock/Service.qml', 'utf8')
const currentLockState = source.match(/function currentlyLocked\(\) \{([\s\S]*?)\n  \}/)
assert(currentLockState, 'the lock service exposes its live state decision')
function bindCurrentLockState(context) {
  context.root = context
  context.currentlyLocked = function() {
    return vm.runInNewContext('(function() {' + currentLockState[1] + '})()', context)
  }
}
const ledger = receipts.create('instance-a')
const first = receipts.request(ledger, 0)
assertEqual(first.state, 'pending', 'a tracked request starts pending')
assertEqual(receipts.request(ledger, 1).requestId, first.requestId, 'concurrent callers share the active lock request')
receipts.secured(ledger, 2)
receipts.released(ledger, 3)
assertEqual(receipts.result(ledger, first.requestId, 3).state, 'secured', 'a secure receipt survives authenticated unlock')
const second = receipts.request(ledger, 4)
assert(second.requestId !== first.requestId, 'a later lock gets a distinct request token')
assertEqual(receipts.result(ledger, second.requestId, 4).state, 'pending', 'an earlier secure receipt cannot satisfy a later request')
assertEqual(receipts.result(receipts.create('instance-b'), first.requestId).state, 'unknown', 'a shell restart rejects receipts from the old instance')
receipts.released(ledger, 5)
assertEqual(receipts.result(ledger, second.requestId, 5).state, 'failed', 'a request dropped before security records failure')
receipts.secured(ledger, 6)
assertEqual(receipts.result(ledger, second.requestId, 6).state, 'failed', 'a terminal failed receipt never becomes a successful other request')

const saturated = receipts.create('saturation')
const ids = []
for (let i = 0; i < 64; i++) {
  const request = receipts.request(saturated, 0)
  ids.push(request.requestId)
  receipts.secured(saturated, 0)
  receipts.released(saturated, 0)
}
assertEqual(receipts.request(saturated, 29999), null, 'receipt saturation refuses a new tracked request instead of evicting an in-budget receipt')
assertEqual(receipts.result(saturated, ids[0], 29999).state, 'secured', 'bounded retention preserves receipts beyond the command deadline')
assert(receipts.request(saturated, 30000), 'expired receipts free capacity without reusing their identifiers')
assertEqual(receipts.result(saturated, ids[0]).state, 'unknown', 'an expired receipt cannot prove a new lock')

const readExpiry = receipts.create('read-expiry')
const archived = receipts.request(readExpiry, 0)
receipts.secured(readExpiry, 1)
receipts.released(readExpiry, 2)
assertEqual(receipts.result(readExpiry, archived.requestId, 30001).state, 'secured', 'an archived secure receipt remains valid until its retention boundary')
assertEqual(receipts.result(readExpiry, archived.requestId, 30002).state, 'unknown', 'an archived secure receipt expires on read without another request')
assertEqual(readExpiry.order.length, 0, 'read expiry also releases the archived receipt capacity')
const failed = receipts.request(readExpiry, 30002)
receipts.released(readExpiry, 30003)
assertEqual(receipts.result(readExpiry, failed.requestId, 60003).state, 'unknown', 'an archived failed receipt expires on read')
const held = receipts.request(readExpiry, 60004)
assertEqual(receipts.result(readExpiry, held.requestId, 100000).state, 'pending', 'retention does not discard a currently pending request')
receipts.secured(readExpiry, 100001)
assertEqual(receipts.request(readExpiry, 200000).requestId, held.requestId, 'an already-locked caller keeps the current active token after thirty seconds')
assertEqual(receipts.result(readExpiry, held.requestId, 200000).state, 'secured', 'the current held lock still has a successful receipt after thirty seconds')
receipts.released(readExpiry, 200001)
assertEqual(receipts.result(readExpiry, held.requestId, 201001).state, 'secured', 'a fresh already-locked caller can read its old active receipt after a fast unlock')
assertEqual(receipts.result(readExpiry, held.requestId, 230000).state, 'secured', 'a released long-held lock gets the complete archived retention window')
assertEqual(receipts.result(readExpiry, held.requestId, 230001).state, 'unknown', 'a released long-held lock expires thirty seconds after release')
assertEqual(receipts.request(readExpiry, 230002).state, 'pending', 'read expiry permits a new request without an old secure outcome')

const context = {
  LockRequests: receipts,
  requestLedger: receipts.create('qml-instance'),
  lockRequested: true,
  locked: true,
  secure: true,
  pendingSessionLock: true,
  logEvent() {},
  resetAuthenticationState() {},
  runWake() {},
  syncSessionLocked() {},
  sessionLock: { locked: true, secure: true },
  sessionLockStabilizeTimer: { stop() {} },
  pendingSessionLockTimer: { stop() {} },
  idleBlankTimer: { stop() {} }
}
bindCurrentLockState(context)
const qmlRequest = receipts.request(context.requestLedger, 0)
context.startFingerprint = function() {
  assertEqual(receipts.result(context.requestLedger, qmlRequest.requestId).state, 'secured', 'the QML secure handler records the outcome before fingerprint authentication starts')
}
const secureHandler = source.match(/onSecureStateChanged: \{([\s\S]*?)\n    \}/)
assert(secureHandler, 'the lock service exposes its secure-state handler')
vm.runInNewContext(secureHandler[1], context)
const finishUnlock = source.match(/function finishUnlock\(\) \{([\s\S]*?)\n  \}/)
assert(finishUnlock, 'the lock service exposes authenticated unlock cleanup')
vm.runInNewContext('(function() {' + finishUnlock[1] + '})()', context)
assertEqual(receipts.result(context.requestLedger, qmlRequest.requestId).state, 'secured', 'the shipped finishUnlock implementation preserves the request receipt')

const trackedRequest = source.match(/function request\(\): string \{([\s\S]*?)\n    \}/)
const lockHandler = source.match(/onLockStateChanged: \{([\s\S]*?)\n    \}/)
assert(trackedRequest && lockHandler, 'the service exposes tracked requests and lock-release lifecycle')
for (const lastFlag of ['secure', 'locked']) {
  const duringUnlock = {
    LockRequests: receipts,
    requestLedger: receipts.create('unlock-' + lastFlag),
    passwordPamConfigured: true,
    lockRequested: false,
    pendingSessionLock: false,
    sessionLock: { locked: lastFlag === 'locked', secure: lastFlag === 'secure' },
    secure: lastFlag === 'secure',
    logEvent() {},
    resetAuthenticationState() {},
    runWake() {},
    sessionLockStabilizeTimer: { stop() {} },
    pendingSessionLockTimer: { stop() {} },
    noteSleepRequested() {},
    beginLock() { this.lockRequested = true; return true }
  }
  bindCurrentLockState(duringUnlock)
  Object.defineProperty(duringUnlock, 'locked', {
    get() { return this.lockRequested || this.sessionLock.locked || this.sessionLock.secure }
  })
  const inFlight = JSON.parse(vm.runInNewContext('(function() {' + trackedRequest[1] + '})()', duringUnlock))
  if (lastFlag === 'secure') {
    duringUnlock.sessionLock.secure = false
    duringUnlock.secure = false
    vm.runInNewContext(secureHandler[1], duringUnlock)
  } else {
    duringUnlock.sessionLock.locked = false
    // This handler's "locked" refers to the WlSessionLock, not root.locked.
    const withLockSignal = Object.create(duringUnlock)
    withLockSignal.root = duringUnlock
    Object.defineProperty(withLockSignal, 'locked', { value: false })
    vm.runInNewContext(lockHandler[1], withLockSignal)
  }
  const afterUnlock = JSON.parse(vm.runInNewContext('(function() {' + trackedRequest[1] + '})()', duringUnlock))
  assert(afterUnlock.requestId !== inFlight.requestId, 'a tracked call during ' + lastFlag + ' release is not reused after unlock')
  assertEqual(afterUnlock.state, 'pending', 'a new call after ' + lastFlag + ' release cannot inherit an old secure outcome')
}

// A missed change notification can leave the display binding stale in either
// direction. Exercise the shipped request and live-state functions together.
for (const actuallyLocked of [false, true]) {
  const stale = {
    LockRequests: receipts,
    requestLedger: receipts.create('stale-' + actuallyLocked),
    passwordPamConfigured: true,
    locked: !actuallyLocked,
    lockRequested: actuallyLocked,
    sessionLock: { locked: actuallyLocked, secure: actuallyLocked },
    beginCalls: 0,
    sleepNotes: 0,
    noteSleepRequested() { this.sleepNotes++ },
    beginLock() { this.beginCalls++; this.lockRequested = true; return true }
  }
  bindCurrentLockState(stale)
  const earlier = receipts.request(stale.requestLedger, Date.now())
  receipts.secured(stale.requestLedger, Date.now())
  const reply = JSON.parse(vm.runInNewContext('(function() {' + trackedRequest[1] + '})()', stale))
  if (actuallyLocked) {
    assertEqual(reply.requestId, earlier.requestId, 'a stale unlocked binding cannot replace the held lock receipt')
    assertEqual(reply.state, 'secured', 'a held secure lock keeps its immutable successful outcome')
    assertEqual(stale.beginCalls, 0, 'a stale unlocked binding cannot begin another lock')
    assertEqual(stale.sleepNotes, 1, 'a tracked already-locked request preserves the legacy sleep note exactly once')
  } else {
    assert(reply.requestId !== earlier.requestId, 'a stale locked binding cannot reuse an old successful outcome')
    assertEqual(reply.state, 'pending', 'a request after actual unlock starts with a fresh pending outcome')
    assertEqual(stale.beginCalls, 1, 'a stale locked binding cannot suppress a new lock')
    assertEqual(stale.sleepNotes, 0, 'a fresh lock does not report an already-locked sleep request')
    assertEqual(receipts.result(stale.requestLedger, earlier.requestId).state, 'secured', 'releasing a stale active token preserves its archived outcome')
  }
}

const jumped = receipts.create('clock-jump')
const beforeJump = receipts.request(jumped, 0)
receipts.secured(jumped, 1)
receipts.released(jumped, 2)
const afterJump = receipts.request(jumped, 100000)
assertEqual(receipts.result(jumped, beforeJump.requestId).state, 'unknown', 'forward wall-clock jumps expire a receipt conservatively')
assertEqual(afterJump.state, 'pending', 'a clock jump never turns an old success into a new request success')

const legacy = source.match(/function lock\(\): string \{([\s\S]*?)\n    \}/)
assert(legacy, 'legacy lock IPC remains available')
const legacyRoot = { passwordPamConfigured: true, lockRequested: false, sessionLock: { locked: false, secure: false }, noteSleepRequested() {}, beginLock() { this.lockRequested = true; return true } }
bindCurrentLockState(legacyRoot)
assertEqual(vm.runInNewContext('(function() {' + legacy[1] + '})()', { root: legacyRoot }), 'ok', 'legacy lock IPC retains its ok reply')
legacyRoot.passwordPamConfigured = false
assertEqual(vm.runInNewContext('(function() {' + legacy[1] + '})()', { root: legacyRoot }), 'missing-pam', 'legacy lock IPC retains its refusal reply')
JS

tmpdir=$(mktemp -d)
trap 'rm -rf "$tmpdir"' EXIT
mock_bin="$tmpdir/bin"
call_log="$tmpdir/calls"
mkdir -p "$mock_bin"

for command in hyprctl pkill; do
  cat >"$mock_bin/$command" <<'MOCK'
#!/bin/bash
printf '%s %s\n' "${0##*/}" "$*" >>"$CALL_LOG"
if [[ $1 == "switchxkblayout" && -n ${LAYOUT_STALL:-} ]]; then exec sleep 12; fi
MOCK
done

cat >"$mock_bin/omarchy-notification-send" <<'MOCK'
#!/bin/bash
printf '%s %s\n' "${0##*/}" "$*" >>"$CALL_LOG"
if [[ -n ${NOTIFY_STALL:-} ]]; then exec sleep 30; fi
MOCK

# A screensaver that does not exit within its second. Other timeouts are real.
cat >"$mock_bin/timeout" <<MOCK
#!/bin/bash
printf '%s %s\n' "\${0##*/}" "\$*" >>"\$CALL_LOG"
if [[ \$2 == "pidwait" ]]; then exit 124; fi
exec "$real_timeout" "\$@"
MOCK

cat >"$mock_bin/omarchy-shell" <<'MOCK'
#!/bin/bash
printf '%s %s\n' "${0##*/}" "$*" >>"$CALL_LOG"
case "${2:-}" in
request)
  if [[ -n ${LEGACY_LOCK:-} ]]; then echo "Function not found." >&2; exit 1; fi
  case "${LOCK_REPLY:-}" in
  missing-pam) printf '{"reason":"missing-pam"}\n' ;;
  unavailable) exit 1 ;;
  malformed) printf 'not json\n' ;;
  *) printf '{"requestId":"current-instance:1","state":"pending"}\n' ;;
  esac
  ;;
result)
  polls=$(( $(cat "$POLL_COUNT" 2>/dev/null || echo 0) + 1 ))
  printf '%s' "$polls" >"$POLL_COUNT"
  if [[ ${LOCK_REPLY:-} == "stalled" ]]; then exec sleep 30; fi
  if [[ ${LOCK_REPLY:-} == "busy-first-read" ]] && (( polls == 1 )); then exit 1; fi
  id=current-instance:1
  state=pending
  if [[ ${RESULT_ID:-} != "" ]]; then id=$RESULT_ID; fi
  if [[ ${SECURE_AFTER:-1} != "never" ]] && (( polls >= ${SECURE_AFTER:-1} )); then state=secured; fi
  if [[ ${LOCK_REPLY:-} == "dropped" ]]; then state=failed; fi
  if [[ ${LOCK_REPLY:-} == "restart" ]]; then state=unknown; fi
  printf '{"requestId":"%s","state":"%s","requested":%s,"secure":%s}\n' \
    "$id" "$state" "${REQUESTED:-true}" "${CURRENT_SECURE:-true}"
  ;;
lock)
  [[ -n ${LEGACY_LOCK:-} ]] || exit 1
  printf '%s\n' "$LEGACY_LOCK"
  ;;
status)
  [[ -n ${LEGACY_LOCK:-} ]] || exit 1
  printf '{"locked":true,"secure":%s}\n' "${LEGACY_SECURE:-true}"
  ;;
*) exit 1 ;;
esac
MOCK
cat >"$mock_bin/pgrep" <<'MOCK'
#!/bin/bash
exit 1
MOCK
chmod +x "$mock_bin"/*

run_lock() {
  local rc=0
  : >"$call_log"
  : >"$tmpdir/polls"
  PATH="$mock_bin:$PATH" CALL_LOG="$call_log" POLL_COUNT="$tmpdir/polls" \
    SECURE_AFTER="${SECURE_AFTER:-1}" LOCK_REPLY="${LOCK_REPLY:-}" RESULT_ID="${RESULT_ID:-}" \
    REQUESTED="${REQUESTED:-true}" CURRENT_SECURE="${CURRENT_SECURE:-true}" \
    LEGACY_LOCK="${LEGACY_LOCK:-}" LEGACY_SECURE="${LEGACY_SECURE:-true}" \
    "$real_timeout" -k 5s 40s "$ROOT/bin/omarchy-system-lock" 2>"$tmpdir/stderr" || rc=$?
  return "$rc"
}

assert_one_request() {
  [[ $(grep -c '^omarchy-shell lock request$' "$call_log") == 1 ]] || fail "one invocation submits exactly one tracked request"
  if grep -q '^omarchy-shell lock lock$' "$call_log"; then fail "system lock never re-locks after a status snapshot"; fi
}
warning_title=$(jq -r '.["lock.notConfirmed"]' "$ROOT/default/i18n/en/cli.json")
assert_failure() {
  local rc=$1
  ((rc == 1)) || fail "unconfirmed lock exits nonzero" "exit $rc, $(<"$tmpdir/stderr")"
  grep '^omarchy-notification-send ' "$call_log" | grep -Fq "omarchy-notification-send -u critical -g 󰌾 $warning_title " || fail "failure requests a critical notification"
  if grep -q '^pkill ' "$call_log"; then fail "failed lock leaves the screensaver running"; fi
  grep -q '^hyprctl switchxkblayout all 0$' "$call_log" || fail "failed lock still resets the keyboard layout"
  assert_one_request
}

rc=0
run_lock || rc=$?
((rc == 0)) || fail "system lock succeeds once its request becomes secure" "exit $rc"
assert_one_request
pass "system lock succeeds with its matching secure receipt"

mapfile -t shutdown < <(rg '^(pkill|timeout) .*omarchy-screensaver' "$call_log")
[[ ${shutdown[0]} == "pkill -f [/]usr/lib/omarchy-screensaver/omarchy-screensaver" ]] ||
  fail "system lock stops the native screensaver" "calls: ${shutdown[*]}"
[[ ${shutdown[1]} == "timeout 1s pidwait -f [/]usr/lib/omarchy-screensaver/omarchy-screensaver" ]] ||
  fail "system lock waits for the native screensaver to clean up" "calls: ${shutdown[*]}"
[[ ${shutdown[2]} == "pkill -KILL -f [/]usr/lib/omarchy-screensaver/omarchy-screensaver" ]] ||
  fail "system lock force-stops a stuck native screensaver" "calls: ${shutdown[*]}"
rg -A1 '^pkill -KILL ' "$call_log" | rg -q 'invisible = false' ||
  fail "system lock shows the cursor a killed screensaver left hidden" "$(<"$call_log")"
pass "system lock gives the screensaver a second to restore the cursor before killing it, then restores it itself"

secure_line=$(grep -n '^omarchy-shell lock result ' "$call_log" | head -1 | cut -d: -f1)
cleanup_line=$(grep -n '^pkill -f ' "$call_log" | head -1 | cut -d: -f1)
((secure_line < cleanup_line)) || fail "screensaver cleanup follows the secure receipt"
pass "successful lock stops the screensaver only after security"

rc=0
SECURE_AFTER=3 run_lock || rc=$?
((rc == 0)) || fail "system lock waits for a request still arming"
assert_one_request
pass "a delayed secure request needs no second lock"

rc=0
LOCK_REPLY=busy-first-read run_lock || rc=$?
((rc == 0)) || fail "system lock retries a result read when the shell is temporarily unavailable"
assert_one_request
pass "a transient result transport failure does not lose the secure receipt"

rc=0
LAYOUT_STALL=1 run_lock || rc=$?
(( rc == 0 )) || fail "a stuck layout reset must not hide a secure lock receipt" "$(<"$tmpdir/stderr")"
pass "a stalled keyboard layout reset leaves time to confirm the lock"

# The receipt remains secured even when authentication already cleared flags.
rc=0
REQUESTED=false CURRENT_SECURE=false run_lock || rc=$?
((rc == 0)) || fail "an immediate authenticated unlock remains a successful lock"
assert_one_request
pass "fast authenticated unlock does not re-lock or require a second authentication"

for reason in missing-pam unavailable malformed dropped restart; do
  rc=0
  LOCK_REPLY="$reason" run_lock || rc=$?
  assert_failure "$rc"
  pass "$reason cannot report lock success or close the screensaver"
done

# A personal copy of the lock plugin from before receipts has no request method.
rc=0
LEGACY_LOCK=ok run_lock || rc=$?
((rc == 0)) || fail "a lock plugin without receipts still locks" "exit $rc, $(<"$tmpdir/stderr")"
[[ $(grep -c '^omarchy-shell lock lock$' "$call_log") == 1 ]] || fail "a lock plugin without receipts gets one plain lock call"
grep -q '^pkill -f ' "$call_log" || fail "a confirmed plain lock stops the screensaver"
pass "a lock plugin without receipts is locked the old way and confirmed by its state"

rc=0
LEGACY_LOCK=missing-pam run_lock || rc=$?
((rc == 1)) || fail "a lock plugin without receipts still reports a missing lock screen" "exit $rc"
if grep -q '^pkill ' "$call_log"; then fail "a refused plain lock leaves the screensaver running"; fi
pass "a lock plugin without receipts cannot report success when it refuses"

rc=0
RESULT_ID=old-instance:1 run_lock || rc=$?
assert_failure "$rc"
pass "a stale or different request receipt cannot satisfy this invocation"

started=$SECONDS
rc=0
SECURE_AFTER=never REQUESTED=true CURRENT_SECURE=false run_lock || rc=$?
elapsed=$((SECONDS - started))
assert_failure "$rc"
((elapsed >= 8 && elapsed <= 13)) || fail "an accepted never-secure request ends within the command's deadline" "$elapsed seconds"
grep -q 'did not confirm a secure session' "$tmpdir/stderr" || fail "never-secure failure reports its deadline"
pass "an accepted requested:true lock that never secures fails and notifies within ten seconds"

started=$SECONDS
rc=0
LOCK_REPLY=stalled run_lock || rc=$?
assert_failure "$rc"
(( SECONDS - started <= 13 )) || fail "a stalled result call cannot hold up lid close past the lock budget"
pass "a stalled lock service leaves the screensaver up and returns within the lock budget"

i18n_root="$tmpdir/omarchy/default/i18n"
mkdir -p "$i18n_root/de"
cp -r "$ROOT/default/i18n/en" "$ROOT/default/i18n/plural.jq" "$ROOT/default/i18n/locales.json" "$i18n_root/"
printf '{"lock.notConfirmed": "Bildschirm nicht gesperrt"}\n' >"$i18n_root/de/cli.json"
printf 'de\n' >"$tmpdir/language"
rc=0
OMARCHY_PATH="$tmpdir/omarchy" OMARCHY_LANGUAGE_FILE="$tmpdir/language" LOCK_REPLY=missing-pam run_lock || rc=$?
((rc == 1)) || fail "a missing lock screen fails the lock" "exit $rc"
translated_title=$(jq -r '.["lock.notConfirmed"]' "$i18n_root/de/cli.json")
missing_pam=$(jq -r '.["lock.missingPam"]' "$i18n_root/en/cli.json")
grep -Fxq "omarchy-notification-send -u critical -g 󰌾 $translated_title $missing_pam" "$call_log" ||
  fail "a missing lock screen uses the translated title and fallback body" "$(<"$call_log")"
grep -q 'omarchy-apply-lock' "$tmpdir/stderr" || fail "a missing lock screen logs how to fix it" "$(<"$tmpdir/stderr")"
pass "a missing lock screen uses the translated title and fallback body"

started=$SECONDS
rc=0
NOTIFY_STALL=1 LOCK_REPLY=dropped run_lock || rc=$?
((rc == 1)) || fail "a dropped lock fails while notifications stall" "exit $rc"
((SECONDS - started <= 5)) || fail "a stalled notification does not hold the lock command" "$((SECONDS - started)) seconds"
grep '^hyprctl notify ' "$call_log" | grep -Fq "hyprctl notify 3 5000 rgb(ff5555) $warning_title: " ||
  fail "a stalled notification falls back to a Hyprland notification" "$(<"$call_log")"
pass "a stalled notification falls back to Hyprland within seconds"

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
