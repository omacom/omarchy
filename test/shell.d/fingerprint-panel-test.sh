#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# The panel draws from lines a root helper prints, so nothing reaches it that
# it doesn't know how to draw.
run_node_test <<'JS'
const model = requireFromRoot('shell/plugins/panels/fingerprint/EnrollmentModel.js')

assertEqual(JSON.stringify(model.parseEvent('stage 4')), '{"kind":"stage","value":4}', 'a touch is a count')
assertEqual(model.parseEvent('stage 4000'), null, 'a count beyond any reader is dropped')
assertEqual(model.parseEvent('stage -1'), null, 'a negative count is dropped')
assertEqual(model.parseEvent('stages 12abc'), null, 'a count with trailing text is dropped')
assertEqual(model.parseEvent('step <img src=x>'), null, 'an unknown step is dropped')
assertEqual(model.parseEvent('finger nose'), null, 'an unknown finger is dropped')
assertEqual(model.parseEvent('Using device /net/reactivated/Fprint/Device/0'), null, 'tool chatter is dropped')
assertEqual(model.parseEvent('stage 4 5'), null, 'an event with more than its one value is dropped')
assertEqual(model.parseEvent('done already'), null, 'a bare event with a value is dropped')
assertEqual(model.parseEvent('fail'), null, 'a failure with no reason is dropped')
assertEqual(model.parseEvent('fail <b>'), null, 'a failure reason that is not a code is dropped')
assertEqual(model.parseEvent('retry sideways').value, 'again', 'an unknown retry reason reads as a plain retry')
assertEqual(model.parseEvent('scan sideways').value, '', 'an unknown scan type names neither touch nor swipe')

// Only failures with a sentence of their own stay on the panel.
assertEqual(model.failureKind('no-match'), 'line', 'a failed verify is explained on the panel')
assertEqual(model.failureKind('packages'), 'log', 'a failed install opens the log')
assertEqual(model.failureKind('stopped'), 'log', 'an unexpected stop opens the log')
assertEqual(model.failureKind('something-new'), 'log', 'a failure the panel has no sentence for opens the log')
assertEqual(model.failureKind('platform'), 'terminal', 'a reader its platform keeps off goes to the terminal setup')

assertEqual(model.progress('enroll', 6, 12), 0.5, 'the print fills with the touches')
assert(model.progress('enroll', 12, 12) < 1, 'the print is only full once enrollment completes')
assert(model.progress('enroll', 3, 0) > model.progress('enroll', 2, 0) && model.progress('enroll', 50, 0) < 1,
  'a reader that gives no count still fills, without ever reading as done')
assertEqual(model.progress('verify', 0, 0), 1, 'the print is full while verifying')

assertEqual(model.suggestFinger([]), 'right-index-finger', 'the first finger is the right index')
assertEqual(model.suggestFinger(['right-index-finger']), 'left-index-finger', 'an enrolled finger is passed over')
assertEqual(model.suggestFinger(model.FINGERS), '', 'ten enrolled fingers leave none to register')
assertEqual(JSON.stringify(model.parseEvent('capacity 3')), '{"kind":"capacity","value":3}', 'device capacity parses')
assertEqual(model.parseEvent('capacity 0'), null, 'zero capacity is dropped')
assertEqual(JSON.stringify(model.parseEvent('target right-thumb')), '{"kind":"target","value":"right-thumb"}', 'resolved target finger parses')
assertEqual(model.parseEvent('target nose'), null, 'unknown target finger is dropped')
assertEqual(model.suggestFinger(['right-index-finger', 'left-index-finger'], 3), 'right-thumb', 'within 3-slot capacity picks next finger')
assertEqual(model.suggestFinger(['right-index-finger', 'left-index-finger', 'right-thumb'], 3), '', 'at 3-slot capacity returns empty')
JS

pass "fingerprint panel event model"

# Helper tests: capacity reporting, authoritative root finger selection, and
# fprintd.service journal ENOSPC mapping to fail full.
scratch=$(mktemp -d)
trap 'rm -rf "$scratch"' EXIT
stub_bin="$scratch/bin"
mkdir -p "$stub_bin"

helper_copy="$scratch/omarchy-setup-security-fingerprint-enroll"
sed \
  -e 's#(( EUID == 0 )) || fail not-root#true#' \
  -e 's#export PATH=/usr/local/sbin:/usr/local/bin:/usr/bin:/usr/sbin:/bin:/sbin#true#' \
  -e "s#export OMARCHY_PATH=/usr/share/omarchy#export OMARCHY_PATH=$ROOT#" \
  -e "s#/etc/pam.d/omarchy-lock-fingerprint#$scratch/omarchy-lock-fingerprint#g" \
  "$ROOT/bin/omarchy-setup-security-fingerprint-enroll" >"$helper_copy"
chmod +x "$helper_copy"

cat >"$stub_bin/busctl" <<'SH'
#!/bin/bash
case "$*" in
  *GetDefaultDevice*) echo 'o "/net/reactivated/Fprint/Device/0"' ;;
  *"scan-type"*) echo 's "press"' ;;
  *"name"*) echo "s \"${READER_NAME:-Apple secure enclave fingerprint sensor}\"" ;;
  *"num-enroll-stages"*) echo 'i 7' ;;
  *) exit 1 ;;
esac
SH
cat >"$stub_bin/omarchy-hw-fingerprint" <<'SH'
#!/bin/bash
exit 0
SH
cat >"$stub_bin/omarchy-pkg-missing" <<'SH'
#!/bin/bash
exit 1
SH
cat >"$stub_bin/pacman" <<'SH'
#!/bin/bash
echo "libfprint-git"
SH
cat >"$stub_bin/omarchy-apply-fingerprint-pam" <<'SH'
#!/bin/bash
exit 0
SH
cat >"$stub_bin/omarchy-apply-lock" <<SH
#!/bin/bash
touch "$scratch/omarchy-lock-fingerprint"
SH
cat >"$stub_bin/fprintd-list" <<'SH'
#!/bin/bash
[[ ${LIST_STATUS:-0} == 0 ]] || exit "$LIST_STATUS"
if [[ -n ${OTHER_READER_FINGERS:-} ]]; then
  printf '%s\n' 'Using device /net/reactivated/Fprint/Device/1' "Fingerprints for user $1 on USB reader (press):"
  for f in $OTHER_READER_FINGERS; do
    printf ' - #0: %s\n' "$f"
  done
fi
echo 'Using device /net/reactivated/Fprint/Device/0'
echo "Fingerprints for user $1:"
if [[ -n ${ENROLLED_FINGERS:-} ]]; then
  i=0
  for f in $ENROLLED_FINGERS; do
    echo " - #$i: $f"
    ((++i))
  done
fi
SH
cat >"$stub_bin/fprintd-enroll" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$CALL_LOG"
[[ -n ${ENROLL_OUTPUT:-} ]] && printf '%s\n' "$ENROLL_OUTPUT"
exit "${ENROLL_STATUS:-0}"
SH
cat >"$stub_bin/fprintd-verify" <<'SH'
#!/bin/bash
exit 0
SH
cat >"$stub_bin/journalctl" <<'SH'
#!/bin/bash
case "$*" in
  *fprintd.service*--show-cursor*) echo "-- No entries --" ;;
  *--show-cursor*) echo "-- cursor: s=testcursor" ;;
  *--after-cursor=s=testcursor*) [[ -n ${JOURNAL_TAIL:-} ]] && printf '%s\n' "$JOURNAL_TAIL" ;;
esac
SH
chmod +x "$stub_bin/"*

CALL_LOG="$scratch/calls"
: >"$CALL_LOG"

run_enroll() {
  local fifo="$scratch/stdin.fifo"
  rm -f "$fifo"
  mkfifo "$fifo"
  sleep 10 >"$fifo" &
  local feeder=$!
  local rc=0
  "$@" <"$fifo" || rc=$?
  kill "$feeder" 2>/dev/null || true
  wait "$feeder" 2>/dev/null || true
  rm -f "$fifo"
  return "$rc"
}

status_apple=$(PATH="$stub_bin:$ROOT/bin:$PATH" READER_NAME="Apple secure enclave fingerprint sensor" \
  "$helper_copy" status)
grep -Fxq "capacity 3" <<<"$status_apple" || fail "Apple Touch ID reports capacity 3" "$status_apple"

status_usb=$(PATH="$stub_bin:$ROOT/bin:$PATH" READER_NAME="Goodix MOC Fingerprint Sensor" \
  "$helper_copy" status)
grep -Fxq "capacity 10" <<<"$status_usb" || fail "standard USB reader reports capacity 10" "$status_usb"
pass "status reports hardware slot capacity"

# enroll next skips enrolled fingers authoritatively and targets right-thumb.
: >"$CALL_LOG"
next_out=$(run_enroll env PATH="$stub_bin:$ROOT/bin:$PATH" PKEXEC_UID="$(id -u)" CALL_LOG="$CALL_LOG" \
  ENROLLED_FINGERS="right-index-finger left-index-finger" \
  OTHER_READER_FINGERS="right-thumb" \
  ENROLL_OUTPUT=$'Enroll result: enroll-stage-passed\nEnroll result: enroll-stage-passed\nEnroll result: enroll-completed' \
  "$helper_copy" enroll next 2>"$scratch/stderr")
grep -Fxq "target right-thumb" <<<"$next_out" || fail "enroll next selects right-thumb after both index fingers" "$next_out"
grep -Fq -- "-f right-thumb " "$CALL_LOG" || fail "fprintd-enroll is called with right-thumb" "$(cat "$CALL_LOG")"
pass "enroll next resolves the next free finger authoritatively as root"

# At 3/3 capacity on Touch ID, enroll next stops with fail full before calling fprintd-enroll.
: >"$CALL_LOG"
full_rc=0
full_out=$(run_enroll env PATH="$stub_bin:$ROOT/bin:$PATH" PKEXEC_UID="$(id -u)" CALL_LOG="$CALL_LOG" \
  ENROLLED_FINGERS="right-index-finger left-index-finger right-thumb" \
  "$helper_copy" enroll next 2>"$scratch/stderr") || full_rc=$?
(( full_rc != 0 )) || fail "enroll next fails when reader is at capacity"
grep -Fxq "fail full" <<<"$full_out" || fail "at capacity emits fail full" "$full_out"
[[ ! -s $CALL_LOG ]] || fail "at capacity must not call fprintd-enroll" "$(cat "$CALL_LOG")"
pass "enroll next stops with fail full at hardware capacity"

# Orphaned SEP slot: fprintd-enroll returns enroll-unknown-error while fprintd
# journal logs SEP slots full -> helper emits fail full and writes journal to log.
: >"$CALL_LOG"
generic_out=$(run_enroll env PATH="$stub_bin:$ROOT/bin:$PATH" PKEXEC_UID="$(id -u)" CALL_LOG="$CALL_LOG" \
  ENROLL_STATUS=1 ENROLL_OUTPUT="Enroll result: enroll-unknown-error" \
  JOURNAL_TAIL="Unrelated service operation: No space left on device" \
  "$helper_copy" enroll next 2>"$scratch/generic.stderr") || generic_rc=$?
(( ${generic_rc:-0} != 0 )) || fail "unknown enrollment error exits non-zero"
grep -Fxq "fail enroll" <<<"$generic_out" || fail "unrelated journal errors do not mark Touch ID full" "$generic_out"
pass "unrelated storage errors keep the generic enrollment failure"

enospc_rc=0
enospc_out=$(run_enroll env PATH="$stub_bin:$ROOT/bin:$PATH" PKEXEC_UID="$(id -u)" CALL_LOG="$CALL_LOG" \
  ENROLLED_FINGERS="right-index-finger left-index-finger" \
  ENROLL_STATUS=1 \
  ENROLL_OUTPUT="Enroll result: enroll-unknown-error" \
  JOURNAL_TAIL="fprintd[123]: SEP fingerprint slots or host store are full" \
  "$helper_copy" enroll next 2>"$scratch/enospc.stderr") || enospc_rc=$?
(( enospc_rc != 0 )) || fail "ENOSPC enrollment exits non-zero"
grep -Fxq "fail full" <<<"$enospc_out" || fail "SEP ENOSPC journal line maps to fail full" "$enospc_out"
! grep -Fxq "fail enroll" <<<"$enospc_out" || fail "SEP ENOSPC must not emit a duplicate fail enroll" "$enospc_out"
grep -Fq "SEP fingerprint slots or host store are full" "$scratch/enospc.stderr" ||
  fail "fprintd journal diagnostic is written to stderr log" "$(cat "$scratch/enospc.stderr")"
pass "SEP ENOSPC journal diagnostic maps to fail full and logs driver detail"

# Specific fprintd errors like enroll-duplicate do not emit a trailing fail enroll.
dup_rc=0
dup_out=$(run_enroll env PATH="$stub_bin:$ROOT/bin:$PATH" PKEXEC_UID="$(id -u)" CALL_LOG="$CALL_LOG" \
  ENROLLED_FINGERS="right-index-finger" \
  ENROLL_STATUS=1 \
  ENROLL_OUTPUT="Enroll result: enroll-duplicate" \
  "$helper_copy" enroll next 2>"$scratch/dup.stderr") || dup_rc=$?
(( dup_rc != 0 )) || fail "duplicate enrollment exits non-zero"
grep -Fxq "fail duplicate" <<<"$dup_out" || fail "enroll-duplicate emits fail duplicate" "$dup_out"
! grep -Fxq "fail enroll" <<<"$dup_out" || fail "enroll-duplicate must not emit a trailing fail enroll" "$dup_out"
pass "specific fprintd failure results emit a single fail event"

# If fprintd-list fails as root, enroll next refuses to guess right-index-finger.
: >"$CALL_LOG"
list_fail_rc=0
list_fail_out=$(run_enroll env PATH="$stub_bin:$ROOT/bin:$PATH" PKEXEC_UID="$(id -u)" CALL_LOG="$CALL_LOG" \
  LIST_STATUS=1 \
  "$helper_copy" enroll next 2>"$scratch/listfail.stderr") || list_fail_rc=$?
(( list_fail_rc != 0 )) || fail "enroll next fails when fprintd-list fails"
grep -Fxq "fail enroll" <<<"$list_fail_out" || fail "fprintd-list failure emits fail enroll" "$list_fail_out"
[[ ! -s $CALL_LOG ]] || fail "fprintd-list failure must not call fprintd-enroll" "$(cat "$CALL_LOG")"
pass "enroll next never overwrites an existing finger if fprintd-list fails"
