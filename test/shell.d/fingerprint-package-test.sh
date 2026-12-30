#!/bin/bash
#
# The fingerprint setup installs libfprint-git in place of stock libfprint. The
# two conflict, so the swap has to happen inside one --ask 4 transaction, and a
# rerun with everything installed must not touch pacman at all. The real
# omarchy-pkg-missing runs; pacman and the privileged calls are stubbed.

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

scratch=$(mktemp -d)
trap 'rm -rf "$scratch"' EXIT
mkdir -p "$scratch/bin"
export CALL_LOG="$scratch/calls"
export HOME="$scratch/home"
export PATH="$scratch/bin:$ROOT/bin:$PATH"
unset SUDO_UID
export ACCOUNT=$(/usr/bin/id -un)
export USER=spoofed
device=/net/reactivated/Fprint/Device
one="found 1 devices
Device at $device/0
Using device $device/0"
two="found 2 devices
Device at $device/0
Device at $device/1
Using device $device/0"
empty="User $ACCOUNT has no fingers enrolled for Some USB reader."
saved="Fingerprints for user $ACCOUNT on Some USB reader (press):
 - #0: right-index-finger"
export DEFAULT_LIST="$one
$empty"

cat > "$scratch/bin/sleep" <<'STUB'
#!/bin/bash
[[ $1 == 0.5 ]] || exec /usr/bin/sleep "$@"
STUB
cat > "$scratch/bin/omarchy-hw-fingerprint" <<'STUB'
#!/bin/bash
exit "${HARDWARE_STATUS:-0}"
STUB
cat > "$scratch/bin/sudo" <<'STUB'
#!/bin/bash
case "$1" in
  -n) exit "${SUDO_CACHED:-1}" ;;
  -v) echo "sudo authenticated" >> "$CALL_LOG"; exit "${SUDO_V_STATUS:-0}" ;;
  pacman) exec "$@" ;;
  /usr/bin/fprintd-enroll | /usr/bin/fprintd-verify)
    [[ ${*:2} == "-f right-index-finger $ACCOUNT" ]] || exit 99
    exec "${1##*/}" "${@:2}" ;;
  /usr/bin/omarchy-lifecycle-dispatch) echo "dispatch ${*:2}" >> "$CALL_LOG"; exit "${ENABLE_STATUS:-0}" ;;
  /usr/bin/fprintd-list)
    [[ $2 == "$ACCOUNT" ]] || exit 99
    echo list >> "$CALL_LOG"
    if (( $(grep -cx list "$CALL_LOG") <= ${STARTING:-0} )); then
      echo "Impossible to get devices: Could not activate remote peer 'net.reactivated.Fprint'"
      exit 1
    fi
    echo "${SAVED-${DEFAULT_LIST/Some USB reader/${READER_NAME:-Some USB reader}}}"
    exit "${LIST_STATUS:-0}" ;;
  /usr/bin/omarchy-apply-lock) shift; exec omarchy-apply-lock "$@" ;;
  sed) printf 'pam %s\n' "$*" >> "$CALL_LOG" ;;
  tee) printf 'pam %s\n' "$*" >> "$CALL_LOG"; cat >/dev/null ;;
  *) echo "Unexpected privileged call: $*" >> "$CALL_LOG"; exit 99 ;;
esac
STUB
# INSTALLED lists the installed package names, one per line.
cat > "$scratch/bin/pacman" <<'STUB'
#!/bin/bash
case "$1" in
  -Q)
    if [[ $2 == "--" ]]; then
      shift 2
    else
      shift
    fi
    grep -qx -- "$1" <<< "${INSTALLED:-}"
    ;;
  # Ownership query, not a transaction: answer it without logging a call.
  # Only the library the setup cares about has an owner here, so any other path
  # comes back unowned the way pacman answers for a file no package ships.
  -Qqo)
    [[ $2 == /usr/lib/libfprint-2.so.2 ]] || exit 1
    [[ -n ${LIBFPRINT_OWNER:-} ]] || exit 1
    echo "$LIBFPRINT_OWNER"
    ;;
  -S)
    printf 'pacman %s\n' "$*" >> "$CALL_LOG"
    exit "${INSTALL_STATUS:-0}"
    ;;
  *) printf 'pacman %s\n' "$*" >> "$CALL_LOG"; exit 99 ;;
esac
STUB
# Both fail unless ENROLL_STATUS or VERIFY_STATUS says otherwise, stopping
# before PAM. ENROLL_OUTPUT is what fprintd-enroll prints first.
cat > "$scratch/bin/fprintd-enroll" <<'STUB'
#!/bin/bash
echo enroll >> "$CALL_LOG"
[[ -z ${ENROLL_OUTPUT:-} ]] || printf '%s\n' "$ENROLL_OUTPUT"
exit "${ENROLL_STATUS:-1}"
STUB
cat > "$scratch/bin/fprintd-verify" <<'STUB'
#!/bin/bash
if [[ ${BUSY_ONCE:-} && ! -s $CALL_LOG ]]; then
  echo busy >> "$CALL_LOG"
  echo "failed to claim device: GDBus.Error:net.reactivated.Fprint.Error.AlreadyInUse: Device was already claimed" >&2
  exit 1
fi
echo verify >> "$CALL_LOG"
printf '%s\n' "${VERIFY_OUTPUT-Verify result: verify-match (done)}"
exit "${VERIFY_STATUS:-1}"
STUB
# fprintd on D-Bus: with SCAN_TYPE unset, the scan type is unknown. Never ask the host.
cat > "$scratch/bin/busctl" <<'STUB'
#!/bin/bash
case "$*" in
  *GetDefaultDevice*)
    [[ -z ${NO_DEVICE:-} ]] || exit 1
    if [[ ${SWAP_READER:-} && -e $HOME/probed ]]; then
      echo 'o "/net/reactivated/Fprint/Device/1"'
    else
      [[ -z ${SWAP_READER:-} ]] || touch "$HOME/probed"
      echo 'o "/net/reactivated/Fprint/Device/0"'
    fi ;;
  *"/net/reactivated/Fprint/Device/0 net.reactivated.Fprint.Device scan-type"*) echo "s \"${SCAN_TYPE:-}\"" ;;
  *) exit 1 ;;
esac
STUB
# The dispatcher as the user: ENABLE_HOOK is what enable-fingerprint resolves
# to (empty on a platform without one) and RESOLVE_STATUS its exit status.
cat > "$scratch/bin/omarchy-lifecycle-dispatch" <<'STUB'
#!/bin/bash
echo "resolve ${*:2}" >> "$CALL_LOG"
[[ ${RESOLVE_STATUS:-0} == 0 ]] || exit "$RESOLVE_STATUS"
printf '%s\n' "${ENABLE_HOOK-/usr/lib/omarchy/mac/enable-fingerprint}"
STUB
chmod +x "$scratch/bin/"*

cat > "$scratch/bin/omarchy-apply-lock" <<'STUB'
#!/bin/bash
[[ $* == "--keep-password" ]] || exit 2
echo apply-lock >> "$CALL_LOG"
if [[ ${LOCK_SETUP_UNKNOWN:-0} != "1" ]]; then
  echo 'auth required pam_fprintd.so' > "$TEST_LOCK_PAM"
fi
STUB
chmod +x "$scratch/bin/omarchy-apply-lock"
# Without --terminal the command reaches for the desktop: the running shell,
# then a floating terminal. Neither is ever the real one here.
cat > "$scratch/bin/omarchy-shell" <<'STUB'
#!/bin/bash
echo "shell $*" >> "$CALL_LOG"
echo "${SHELL_ANSWER:-unknown}"
STUB
cat > "$scratch/bin/omarchy-launch-floating-terminal-with-presentation" <<'STUB'
#!/bin/bash
echo "terminal $*" >> "$CALL_LOG"
STUB
chmod +x "$scratch/bin/omarchy-shell" "$scratch/bin/omarchy-launch-floating-terminal-with-presentation"
# The real PAM step skips sudo when it is already root, so a root run of this
# test would edit the host's /etc/pam.d. Never the real one.
cat > "$scratch/bin/omarchy-apply-fingerprint-pam" <<'STUB'
#!/bin/bash
echo "pam apply" >> "$CALL_LOG"
STUB
chmod +x "$scratch/bin/omarchy-apply-fingerprint-pam"

export TEST_LOCK_PAM="$scratch/omarchy-lock-fingerprint"
mkdir -p "$scratch/default/fingerprint"
sed "s|/etc/pam.d/omarchy-lock-fingerprint|$TEST_LOCK_PAM|g" "$ROOT/default/fingerprint/lock.py" > "$scratch/default/fingerprint/lock.py"
setup_script="$scratch/omarchy-security-fingerprint"
sed -e "s|/etc/pam.d/omarchy-lock-fingerprint|$TEST_LOCK_PAM|g" \
  -e "s|^  export PATH=.*|  export PATH=$scratch/bin:$ROOT/bin:/usr/bin|" \
  -e "s|^  export OMARCHY_PATH=.*|  export OMARCHY_PATH=$scratch|" \
  "$ROOT/bin/omarchy-security-fingerprint" > "$setup_script"
chmod +x "$setup_script"

run_setup() {
  : > "$CALL_LOG"
  if OMARCHY_PATH="$scratch" "$setup_script" --terminal > "$scratch/output" 2>&1; then
    fail "setup stops on the simulated enrollment or installation failure"
  fi
  if grep -Eq '^(pam |apply-lock$|Unexpected privileged call)' "$CALL_LOG"; then
    fail "setup does not change PAM or lock recovery after a failed enrollment, installation or verify"
  fi
}

assert_installs() {
  grep -qx 'pacman -S --needed --noconfirm --ask 4 -- libfprint-git fprintd usbutils' "$CALL_LOG" || fail "$1"
  (( $(grep -c '^pacman ' "$CALL_LOG") == 1 )) || fail "$1: one pacman transaction"
}

assert_keeps_driver() {
  grep -qx 'pacman -S --needed --noconfirm --ask 4 -- fprintd usbutils' "$CALL_LOG" ||
    fail "$1"
  grep -q 'libfprint-git' "$CALL_LOG" && fail "$1: libfprint-git is not installed"
  (( $(grep -c '^pacman ' "$CALL_LOG") == 1 )) || fail "$1: one pacman transaction"
}

run_setup
assert_installs "a fresh machine installs libfprint-git, fprintd and usbutils"
grep -qx enroll "$CALL_LOG" || fail "installation is followed by enrollment"
pass "a fresh machine installs libfprint-git and reaches enrollment"

second="$two
$empty
Using device $device/1"
SAVED="$second
$saved" run_setup
! grep -qx enroll "$CALL_LOG" && grep -q -- '--manage' "$scratch/output" ||
  fail "the terminal setup protects prints on a non-default reader"
for listing in "" "$second" "$second
ListEnrolledFingers failed: PermissionDenied" "$one
User someone-else has no fingers enrolled for USB." "$DEFAULT_LIST
unexpected"; do
  SAVED="$listing" run_setup
  ! grep -qx enroll "$CALL_LOG" || fail "an inconclusive terminal listing cannot start first enrollment" "$listing"
done
NO_DEVICE=1 run_setup
! grep -qx enroll "$CALL_LOG" || fail "no default device can be confirmed"
STARTING=10 run_setup
! grep -qx enroll "$CALL_LOG" && (( $(grep -cx list "$CALL_LOG") <= 10 )) ||
  fail "service activation retries must stop before enrolling on an unavailable daemon"
STARTING=1 LIST_STATUS=1 SAVED="$second
User $ACCOUNT has no fingers enrolled for USB." run_setup
grep -qx enroll "$CALL_LOG" || fail "explicitly empty readers after activation can enroll even on exit 1"
pass "terminal setup waits for activation and requires a complete empty list across readers"

INSTALLED=$'libfprint\nfprintd\nusbutils' run_setup
assert_installs "installed stock libfprint is replaced in the same transaction"
pass "installed stock libfprint is replaced without a removal step"

INSTALLED=$'libfprint-git\nfprintd\nusbutils' run_setup
if grep -q '^pacman' "$CALL_LOG"; then
  fail "a rerun with everything installed does not touch pacman"
fi
grep -qx enroll "$CALL_LOG" || fail "a rerun with everything installed reaches enrollment"
pass "a rerun with everything installed goes straight to enrollment"

INSTALL_STATUS=1 run_setup
if grep -qx enroll "$CALL_LOG"; then
  fail "a failed package transaction prevents enrollment"
fi
pass "a failed installation stops before enrollment"

HARDWARE_STATUS=1 run_setup
[[ ! -s $CALL_LOG ]] || fail "missing hardware stops before package operations"
pass "missing hardware performs no package operations"

# Successful setup must reuse the same lock/recovery installer as updates.
: > "$CALL_LOG"
OMARCHY_PATH="$scratch" ENROLL_STATUS=0 VERIFY_STATUS=0 \
  "$setup_script" --terminal > "$scratch/output" 2>&1 || fail "successful enrollment configures authentication"
[[ $(grep -E '^(enroll|verify|apply-lock)$' "$CALL_LOG") == $'enroll\nverify\napply-lock' ]] ||
  fail "setup configures lock recovery once, after enrollment and verification"
pass "setup reuses apply-lock after enrollment and verification"

# A reader its platform keeps off until the owner agrees is turned on before
# enrolling; one the owner doesn't turn on stops setup with nothing enrolled.
[[ $(grep -E '^(resolve .*|dispatch .*|enroll)$' "$CALL_LOG") == $'resolve enable-fingerprint\ndispatch enable-fingerprint\nenroll' ]] ||
  fail "the platform turns its reader on before enrollment, resolved as the user first" "$(cat "$CALL_LOG")"
: > "$CALL_LOG"
if INSTALLED=$'libfprint-git\nfprintd\nusbutils' ENABLE_STATUS=1 ENROLL_STATUS=0 VERIFY_STATUS=0 \
  OMARCHY_PATH="$scratch" "$setup_script" --terminal > "$scratch/output" 2>&1; then
  fail "a reader the owner doesn't turn on stops setup"
fi
! grep -Eq '^(enroll|verify|apply-lock|pam .*)$' "$CALL_LOG" && grep -q 'was not turned on, so nothing was enrolled' "$scratch/output" ||
  fail "a reader that wasn't turned on is never enrolled, and setup says why" "$(cat "$CALL_LOG"; cat "$scratch/output")"
# The owner may read past sudo's timeout, so sudo is checked again after the hook.
: > "$CALL_LOG"
INSTALLED=$'libfprint-git\nfprintd\nusbutils' ENROLL_STATUS=0 VERIFY_STATUS=0 \
  OMARCHY_PATH="$scratch" "$setup_script" --terminal > "$scratch/output" 2>&1 || fail "setup with a platform hook succeeds"
[[ $(grep -E '^(dispatch .*|sudo authenticated|enroll)$' "$CALL_LOG") == $'sudo authenticated\ndispatch enable-fingerprint\nsudo authenticated\nenroll' ]] &&
  grep -qF "Confirm it's you again." "$scratch/output" ||
  fail "sudo is checked again after the platform hook, before enrolling" "$(cat "$CALL_LOG")"
pass "the platform turns its reader on before enrollment, and setup stops if it doesn't"

# A platform with no hook runs nothing as root for it, and one whose hook can't
# be resolved sets up the same way, saying so: a reader its platform keeps off
# stays off, and any other reader enrolls as on every platform.
: > "$CALL_LOG"
INSTALLED=$'libfprint-git\nfprintd\nusbutils' ENABLE_HOOK= ENROLL_STATUS=0 VERIFY_STATUS=0 \
  OMARCHY_PATH="$scratch" "$setup_script" --terminal > "$scratch/output" 2>&1 || fail "a platform without the hook sets up as before"
! grep -q '^dispatch ' "$CALL_LOG" && grep -qx enroll "$CALL_LOG" ||
  fail "a platform without the hook enrolls without a privileged dispatch" "$(cat "$CALL_LOG")"
: > "$CALL_LOG"
INSTALLED=$'libfprint-git\nfprintd\nusbutils' RESOLVE_STATUS=2 ENROLL_STATUS=0 VERIFY_STATUS=0 \
  OMARCHY_PATH="$scratch" "$setup_script" --terminal > "$scratch/output" 2>&1 || fail "a hook that can't be resolved doesn't stop setup" "$(cat "$scratch/output")"
! grep -q '^dispatch ' "$CALL_LOG" && grep -qx enroll "$CALL_LOG" && grep -q "couldn't be checked, so a reader the platform keeps off stays off" "$scratch/output" ||
  fail "a hook that can't be resolved runs nothing as root, enrolls as before and says so" "$(cat "$CALL_LOG"; cat "$scratch/output")"
pass "a platform without the hook runs nothing as root for it, and one that can't be told sets up as before"

rm -f "$TEST_LOCK_PAM"
if HOME="$scratch/unconfirmed" OMARCHY_PATH="$scratch" ENROLL_STATUS=0 VERIFY_STATUS=0 LOCK_SETUP_UNKNOWN=1 \
  "$setup_script" --terminal > "$scratch/output" 2>&1; then
  fail "an inconclusive lock installer cannot report successful lock setup"
fi
grep -q 'lock-screen configuration could not be confirmed' "$scratch/output" || fail "inconclusive setup explains how to retry"
if grep -q 'Perfect!\|You can use your fingerprint' "$scratch/output"; then
  fail "inconclusive setup does not promise fingerprint unlock"
fi
pass "an inconclusive lock installer cannot report successful lock setup"

lock_opt_out="$scratch/home/.local/state/omarchy/toggles/lock-fingerprint-off"
mkdir -p "${lock_opt_out%/*}"
touch "$lock_opt_out"
HOME="$scratch/home" OMARCHY_PATH="$scratch" ENROLL_STATUS=0 VERIFY_STATUS=0 \
  "$setup_script" --terminal > "$scratch/output" 2>&1 || fail "enrollment succeeds with fingerprint screen unlock off"
[[ -f $lock_opt_out ]] && grep -Fq "Fingerprint screen unlock is off." "$scratch/output" &&
  ! grep -Fq "lock screen (Super + Ctrl + L)" "$scratch/output" ||
  fail "setup preserves and reports the screen unlock preference" "$(cat "$scratch/output")"
pass "terminal setup reports when fingerprint screen unlock is off"

# A press sensor, such as a Mac's Touch ID, takes a touch per sample, so setup
# says to lift and touch again; a swipe sensor keeps the moving-finger
# instruction, and one fprintd can't name is told neither.
press_text=$'Touch the sensor, lift your finger and touch it again.\nKeep going until it says Enrolled. A step can take a few touches.'
swipe_text="Keep moving the finger around on sensor until it says Enrolled."
unnamed_text=$'Touch or swipe the sensor, and keep going until it says Enrolled.\nA step can take a few tries.'
check_instruction() {
  INSTALLED=$'libfprint-git\nfprintd\nusbutils' SCAN_TYPE=$1 run_setup
  local text output
  output=$(<"$scratch/output")
  for text in "$press_text" "$swipe_text" "$unnamed_text"; do
    if [[ $text == "$2" ]]; then
      [[ $output == *"$text"* ]] || fail "$3" "$output"
    else
      [[ $output != *"$text"* ]] || fail "$3" "$output"
    fi
  done
}
check_instruction press "$press_text" "a press sensor is told to lift and touch again"
check_instruction swipe "$swipe_text" "a swipe sensor keeps the moving-finger instruction"
check_instruction "" "$unnamed_text" "a sensor fprintd can't name is told to touch or swipe"
pass "each scan type gets its own instruction, and an unnamed one is told to touch or swipe"

# The verify prompt names the reader's scan type, and neither when fprintd
# can't say which, so a press reader is never told to swipe.
check_verify_prompt() {
  : > "$CALL_LOG"
  HOME="$scratch/check-${1:-unknown}" INSTALLED=$'libfprint-git\nfprintd\nusbutils' SCAN_TYPE=$1 ENROLL_STATUS=0 VERIFY_STATUS=1 \
    OMARCHY_PATH="$scratch" "$setup_script" --terminal > "$scratch/output" 2>&1 || true
  grep -qF "Now let's verify that it's working correctly. $2" "$scratch/output" ||
    fail "a ${1:-unnamed} sensor is asked to verify with: $2" "$(cat "$scratch/output")"
}
check_verify_prompt press "Touch the sensor."
check_verify_prompt swipe "Swipe your finger across the sensor."
check_verify_prompt "" "Touch or swipe the sensor."
pass "the verify prompt names the scan type only when fprintd gives one"

# fprintd-enroll's raw results become instructions. Touch ID's duplicate check
# stage prints nothing; later stages count as steps, never touches, since one
# stage can take several.
enroll_lines=$'Using device /net/reactivated/Fprint/Device/0\nEnrolling right-index-finger finger.'
for result in stage-passed stage-passed retry-scan stage-passed unknown-error; do
  enroll_lines+=$'\nEnroll result: enroll-'$result
done
INSTALLED=$'libfprint-git\nfprintd\nusbutils' SCAN_TYPE=press READER_NAME='Apple secure enclave fingerprint sensor' \
  ENROLL_OUTPUT=$enroll_lines run_setup
expected=$'  ✓ Step 1 done. Keep lifting your finger and touching the sensor.
  That one didn\'t read. Keep lifting your finger and touching the sensor.
  ✓ Step 2 done. Keep lifting your finger and touching the sensor.
  ✗ Touch ID couldn\'t save the print. Check whether all three slots are in use across accounts.'
[[ $(grep -E '^  ' "$scratch/output") == "$expected" ]] ||
  fail "enrollment results read as instructions, counting steps after the duplicate check" "$(cat "$scratch/output")"
! grep -q 'Enroll result:' "$scratch/output" || fail "no raw fprintd result reaches the owner" "$(cat "$scratch/output")"
grep -q 'Enrollment failed' "$scratch/output" || fail "a failed enrollment still fails setup" "$(cat "$scratch/output")"
pass "enrollment results read as instructions, and a failed enrollment still fails setup"

# A failed verify fails setup and leaves PAM and the lock screen alone; the
# success path's order is checked above.
: > "$CALL_LOG"
if INSTALLED=$'libfprint-git\nfprintd\nusbutils' SCAN_TYPE=press ENROLL_STATUS=0 VERIFY_STATUS=1 \
  OMARCHY_PATH="$scratch" "$setup_script" --terminal > "$scratch/output" 2>&1; then
  fail "a failed verify fails setup" "$(cat "$scratch/output")"
fi
grep -qx verify "$CALL_LOG" && ! grep -Eq '^(pam |apply-lock$|Unexpected privileged call)' "$CALL_LOG" ||
  fail "a failed verify leaves PAM and the lock screen alone" "$(cat "$CALL_LOG")"
pass "a failed verify fails setup, leaving PAM and the lock screen alone"

grep -q -- '--terminal' "$scratch/output" || fail "verification failure explains how to resume from a terminal"
run_setup <<<"n"
! grep -Eq '^(enroll|verify)$' "$CALL_LOG" || fail "a missing pending print must not cause a second enrollment"
SWAP_READER=1 run_setup <<<"y"
! grep -qx enroll "$CALL_LOG" || fail "replacing the reader during confirmation cannot redirect enrollment"
ENROLL_OUTPUT="Enroll result: enroll-completed" ENROLL_STATUS=1 run_setup <<<"y"
[[ $(<"$HOME/.local/state/omarchy/fingerprint-setup-pending") == "Some USB reader" ]] &&
  ! grep -qx verify "$CALL_LOG" || fail "a saved print survives a failed reader release without configuring PAM"
ENROLL_STATUS=0 VERIFY_STATUS=1 run_setup <<<"y"
grep -qx enroll "$CALL_LOG" && grep -qx verify "$CALL_LOG" ||
  fail "an explicitly empty reader can start over after the owner confirms deletion"
export SAVED="$one
$saved"
SAVED="$second
$saved" run_setup
! grep -Eq '^(enroll|verify)$' "$CALL_LOG" && grep -qi "default reader" "$scratch/output" ||
  fail "retry explains how to restore the original default reader without using another slot"
SAVED="${SAVED/Some USB reader/Other reader}" run_setup
! grep -Eq '^(enroll|verify)$' "$CALL_LOG" || fail "a replacement reader cannot resume an old setup"
SAVED="${SAVED/right-index-finger/right-thumb}" run_setup
! grep -Eq '^(enroll|verify)$' "$CALL_LOG" || fail "retry cannot use a different finger"
LIST_STATUS=1 run_setup
! grep -Eq '^(enroll|verify)$' "$CALL_LOG" || fail "exit 1 needs an explicit empty reader"
LIST_STATUS=1 SAVED="$two
$saved
Using device $device/1
User $ACCOUNT has no fingers enrolled for USB." VERIFY_STATUS=1 run_setup
grep -qx verify "$CALL_LOG" && ! grep -qx enroll "$CALL_LOG" || fail "an empty second reader must not block retry on the default reader"
VERIFY_STATUS=0 VERIFY_OUTPUT='Verify result: verify-no-match (done)' run_setup
grep -qx verify "$CALL_LOG" && ! grep -qx enroll "$CALL_LOG" || fail "retry needs a fresh match without re-enrollment"
: > "$CALL_LOG"
OMARCHY_PATH="$scratch" VERIFY_STATUS=0 "$setup_script" --terminal > "$scratch/output" 2>&1 ||
  fail "a saved terminal enrollment can finish over SSH" "$(cat "$scratch/output")"
[[ $(grep -E '^(enroll|verify|pam apply|apply-lock|shell .*)$' "$CALL_LOG") == $'verify\npam apply\napply-lock' && -f $lock_opt_out ]] ||
  fail "a fresh match finishes setup in place without resetting the unlock choice" "$(cat "$CALL_LOG")"
VERIFY_STATUS=0 run_setup
! grep -Eq '^(enroll|verify)$' "$CALL_LOG" || fail "completed setup cannot be resumed or reset"
unset SAVED
pass "only pending terminal setup can verify its saved right index and finish once"

# The verify step's results, in fprintd-verify's own format (each with " (done)"
# or " (not done)"), through the functions setup uses.
source <(sed -n '/^fprintd_chatter()/,/^}/p;/^enroll_progress()/,/^}/p;/^verify_progress()/,/^}/p' \
  "$ROOT/bin/omarchy-security-fingerprint")
[[ $(printf '%s\n' 'Using device /net/reactivated/Fprint/Device/0' 'Listing enrolled fingers:' ' - #0: right-index-finger' \
  'Verify started!' 'Verifying: right-index-finger' 'Verify result: verify-retry-scan (not done)' \
  'Verify result: verify-finger-not-centered (not done)' 'Verify result: verify-match (done)' |
  verify_progress "Touch again.") == $'  That one didn\'t read. Touch again.\n  Not centered: use the middle of the sensor. Touch again.\n  ✓ Matched.' ]] ||
  fail "verify results, retries included, read as instructions"
[[ $(printf '%s\n' 'Verify result: verify-no-match (done)' | verify_progress "Touch again.") == $'  ✗ No match.' ]] ||
  fail "a failed verify says so"
pass "verify results read as instructions"

# Only Touch ID's first stage is its duplicate check. On any other reader, one
# that doesn't identify or one whose duplicate check took a touch, the first
# stage to pass is step 1.
INSTALLED=$'libfprint-git\nfprintd\nusbutils' SCAN_TYPE=press ENROLL_OUTPUT=$enroll_lines run_setup
[[ $(grep -c 'Step [0-9] done' "$scratch/output") == 3 ]] ||
  fail "another reader's first stage is step 1" "$(cat "$scratch/output")"
INSTALLED=$'libfprint-git\nfprintd\nusbutils' ENROLL_OUTPUT=$enroll_lines run_setup
[[ $(grep -c 'Step [0-9] done' "$scratch/output") == 3 ]] ||
  fail "a reader fprintd can't name has its first stage counted" "$(cat "$scratch/output")"
[[ $(printf '%s\n' 'Enroll result: enroll-stage-passed' 'Enroll result: enroll-stage-passed' | enroll_progress "Again." 1) == \
  $'  ✓ Step 1 done. Again.' ]] || fail "with a duplicate check, the first stage is not a step"
pass "only a reader with a duplicate check leaves its first stage out of the steps"

# sudo's own prompt comes first and is named as such; with sudo already
# authenticated there is no prompt to explain.
INSTALLED=$'libfprint-git\nfprintd\nusbutils' SCAN_TYPE=press run_setup
grep -qF "First, confirm it's you." "$scratch/output" && grep -qx 'sudo authenticated' "$CALL_LOG" ||
  fail "setup names sudo's prompt and authenticates before enrolling" "$(cat "$scratch/output")"
(( $(grep -n "First, confirm it's you." "$scratch/output" | cut -d: -f1) < $(grep -n "Let's set up" "$scratch/output" | cut -d: -f1) )) ||
  fail "sudo's prompt comes before the enrollment instructions" "$(cat "$scratch/output")"
INSTALLED=$'libfprint-git\nfprintd\nusbutils' SCAN_TYPE=press SUDO_CACHED=0 run_setup
! grep -qF "First, confirm it's you." "$scratch/output" && ! grep -qx 'sudo authenticated' "$CALL_LOG" ||
  fail "an authenticated sudo is not asked again" "$(cat "$scratch/output")"
pass "sudo is authenticated, and named, before the enrollment instructions"

# What fprintd prints when it can't go on (a claimed device, no fingers) is
# shown; its routine lines are not.
[[ $(printf '%s\n' 'Using device /net/reactivated/Fprint/Device/0' \
  'failed to claim device: GDBus.Error:net.reactivated.Fprint.Error.AlreadyInUse: Device was already claimed' |
  enroll_progress "Touch again.") == '  failed to claim device: GDBus.Error:net.reactivated.Fprint.Error.AlreadyInUse: Device was already claimed' ]] ||
  fail "why enrollment could not start is shown"
[[ $(printf '%s\n' 'Using device /net/reactivated/Fprint/Device/0' 'No fingers enrolled for this device.' |
  verify_progress "Touch again.") == '  No fingers enrolled for this device.' ]] || fail "why verify could not start is shown"
pass "fprintd's reasons for stopping reach the owner, its routine lines do not"

# A sudo that won't authenticate stops setup with a reason, before enrolling.
INSTALLED=$'libfprint-git\nfprintd\nusbutils' SCAN_TYPE=press SUDO_V_STATUS=1 run_setup
grep -qF "Setup needs administrator rights to enroll a fingerprint." "$scratch/output" && ! grep -qx enroll "$CALL_LOG" ||
  fail "a failed sudo stops setup with a reason" "$(cat "$scratch/output")"
pass "a failed sudo stops setup with a reason, before enrolling"

# Every retry fprintd 1.94.5 can send keeps enrollment going; only a failure
# says it stopped, and a result fprintd adds later is shown, not called a stop.
[[ $(printf '%s\n' 'Enrolling right-index-finger finger.' 'Enroll result: enroll-stage-passed' 'Enroll result: enroll-too-fast' \
  'Enroll result: enroll-swipe-too-short' 'Enroll result: enroll-stage-passed' 'Enroll result: enroll-some-new-result' \
  'Enroll result: enroll-completed' | enroll_progress "Swipe it again." 1) == $'  Too fast. Swipe it again.\n  Too short. Swipe it again.\n  ✓ Step 1 done. Swipe it again.\n  enroll-some-new-result\n  ✓ Enrolled.' ]] ||
  fail "enrollment retries keep going, and an unknown result is shown"
[[ $(printf '%s\n' 'Verify result: verify-too-fast (not done)' 'Verify result: verify-some-new-retry (not done)' \
  'Verify result: verify-unknown-error (done)' | verify_progress "Swipe it again.") == $'  Too fast. Swipe it again.\n  That one didn\'t read. Swipe it again.\n  ✗ The check stopped (verify-unknown-error).' ]] ||
  fail "any verify result that isn't done is a retry"
pass "every retry keeps the step going, and only a finished failure says it stopped"

# Readers libfprint cannot drive at all run on a TOD stack -- a libfprint fork
# plus a vendor blob -- and that fork provides libfprint-2.so.2 itself. --ask 4
# would accept its removal silently, leaving the machine with no driver, so the
# owner of the library decides whether libfprint-git may replace it.
LIBFPRINT_OWNER=libfprint-tod INSTALLED=$'libfprint-tod' run_setup
assert_keeps_driver "a TOD-provided libfprint is kept instead of being replaced"
pass "a TOD-provided libfprint is kept and libfprint-git is skipped"

# The TOD packages are named differently per vendor, so the check has to follow
# the library's owner rather than any one package name.
LIBFPRINT_OWNER=libfprint-tod-git INSTALLED=$'libfprint-tod-git' run_setup
assert_keeps_driver "a differently named TOD package is kept too"
pass "the driver is kept by library ownership, not by package name"

LIBFPRINT_OWNER=libfprint-tod INSTALLED=$'libfprint-tod\nfprintd\nusbutils' run_setup
if grep -q '^pacman ' "$CALL_LOG"; then
  fail "a TOD machine with everything installed does not touch pacman"
fi
grep -qx enroll "$CALL_LOG" || fail "a TOD machine with everything installed reaches enrollment"
pass "a TOD machine with everything installed goes straight to enrollment"

LIBFPRINT_OWNER=libfprint run_setup
assert_installs "stock libfprint is still replaced by libfprint-git"
pass "stock libfprint is still replaced by libfprint-git"

LIBFPRINT_OWNER=libfprint-git INSTALLED=$'libfprint-git' run_setup
assert_installs "an existing libfprint-git still completes the package set"
pass "an existing libfprint-git still completes the package set"

# On the desktop the command hands over to the fingerprint panel and does
# nothing itself; --terminal, as every run above, never asks the shell.
: > "$CALL_LOG"
SHELL_ANSWER=ok OMARCHY_PATH="$scratch" "$setup_script" > "$scratch/output" 2>&1 ||
  fail "setup succeeds once the panel is summoned" "$(cat "$scratch/output")"
[[ $(<"$CALL_LOG") == "shell shell summon omarchy.fingerprint" ]] ||
  fail "setup on the desktop only summons the panel" "$(cat "$CALL_LOG")"
run_setup
grep -q '^shell ' "$CALL_LOG" && fail "setup --terminal leaves the shell alone" "$(cat "$CALL_LOG")"
pass "setup summons the fingerprint panel on the desktop and runs in place with --terminal"

# With the panel unavailable (the plugin disabled, say) and no terminal to ask
# on, as from the menu or the first-run notification, setup opens one.
: > "$CALL_LOG"
OMARCHY_PATH="$scratch" "$setup_script" > "$scratch/output" 2>&1 < /dev/null ||
  fail "setup without the panel or a terminal succeeds by opening one" "$(cat "$scratch/output")"
[[ $(<"$CALL_LOG") == $'shell shell summon omarchy.fingerprint\nterminal omarchy-security-fingerprint --terminal' ]] ||
  fail "setup without the panel or a terminal opens the terminal setup and nothing else" "$(cat "$CALL_LOG")"
pass "setup opens a floating terminal when it has neither the panel nor a terminal"

# Existing lock PAM can outlive an unplugged reader. Keep initial platform
# setup reachable until fprintd can offer a reader to the management panel.
helper="$scratch/omarchy-setup-security-fingerprint-enroll"
sed "s|/etc/pam.d/omarchy-lock-fingerprint|$TEST_LOCK_PAM|g" "$ROOT/bin/omarchy-setup-security-fingerprint-enroll" > "$helper"
touch "$TEST_LOCK_PAM"
NO_DEVICE=1 bash "$helper" status > "$scratch/status"
grep -qx ready "$scratch/status" && ! grep -qx configured "$scratch/status" ||
  fail "a disconnected reader leaves initial fingerprint setup available"
SCAN_TYPE=press bash "$helper" status > "$scratch/status"
grep -qx configured "$scratch/status" || fail "a configured reader with no prints opens management"
pass "fingerprint management requires a connected reader when no fingers are saved"

# Keep pkexec's trusted PATH in production. In this private copy every command
# that talks to the sensor, installs packages or writes PAM is a fixture.
if (( EUID == 0 )) || unshare -Ur true 2>/dev/null; then
  as_root=()
  (( EUID == 0 )) || as_root=(unshare -Ur)
  sed -i "s|^    export PATH=.*|    export PATH=$scratch/bin:$ROOT/bin:/usr/bin|;s|^    export OMARCHY_PATH=.*|    export OMARCHY_PATH=$scratch|" "$helper"
  # Authorize against private stacks only, ignoring a dev-linked path.
  mkdir -p "$scratch"/{pam,dev/default/fingerprint}
  sed "s|/etc/pam.d/|$scratch/pam/|g; s|/usr/lib/pam.d/|$scratch/vendor/|g" \
    "$ROOT/default/fingerprint/sudo_pam.py" > "$scratch/default/fingerprint/sudo_pam.py"
  printf 'raise SystemExit(99)\n' > "$scratch/dev/default/fingerprint/sudo_pam.py"
  printf 'auth include system-auth\n' > "$scratch/pam/sudo"
  cp "$scratch/pam/sudo" "$scratch/pam/polkit-1"
  authorize() {
    PKEXEC_UID=0 OMARCHY_PATH="$scratch/dev" "${as_root[@]}" bash "$helper" "$@"
  }
  authorize enable-sudo
  grep -q 'pam_fprintd.so' "$scratch/pam/sudo" && ! grep -q 'pam_fprintd.so' "$scratch/pam/polkit-1" ||
    fail "sudo authorization changes only the packaged helper's sudo stack"
  authorize disable-sudo
  authorize enable-system-prompts
  ! grep -q 'pam_fprintd.so' "$scratch/pam/sudo" && grep -q 'pam_fprintd.so' "$scratch/pam/polkit-1" ||
    fail "system prompts do not undo the sudo preference"
  : > "$CALL_LOG"
  authorize enable-lock
  [[ $(<"$CALL_LOG") == apply-lock ]] || fail "screen authorization runs only the fingerprint installer"
  pass "individual authorizations stay on the packaged entrypoint and change only their own service"
  # Both enrollment paths run this PAM step after the next account verifies its first print.
  sed "s|/etc/pam.d/|$scratch/pam/|g; s|/usr/share/omarchy/default/fingerprint/|$scratch/default/fingerprint/|g" \
    "$ROOT/bin/omarchy-apply-fingerprint-pam" > "$scratch/apply-pam"
  "${as_root[@]}" bash "$scratch/apply-pam"
  ! grep -q 'pam_fprintd.so' "$scratch/pam/sudo" || fail "first enrollment respects the system-wide sudo opt-out"
  authorize enable-sudo
  grep -q 'pam_fprintd.so' "$scratch/pam/sudo" || fail "the panel can explicitly re-enable fingerprint sudo"
  printf 'auth include system-auth\n' > "$scratch/pam/sudo"
  mkdir -p "$scratch/vendor"
  cp "$scratch/pam/sudo" "$scratch/vendor/polkit-1"
  rm "$scratch/pam/polkit-1"
  "${as_root[@]}" bash "$scratch/apply-pam"
  grep -q 'pam_fprintd.so' "$scratch/pam/polkit-1" && ! grep -q 'pam_fprintd.so' "$scratch/vendor/polkit-1" ||
    fail "first enrollment uses the vendor policy without changing it"
  grep -q 'pam_fprintd.so' "$scratch/pam/sudo" || fail "first enrollment enables sudo on a fresh install"
  pass "first enrollment enables fingerprint sudo unless it was explicitly disabled"
  printf 'auth required custom.so\nauth include system-auth\n' > "$scratch/custom"
  cp "$scratch/custom" "$scratch/pam/polkit-1"
  "${as_root[@]}" bash "$scratch/apply-pam"
  cmp "$scratch/custom" "$scratch/pam/polkit-1" || fail "first enrollment preserves custom system prompt rules"
  printf 'import sys\nsys.exit(4)\n' > "$scratch/default/fingerprint/manage.py"
  mkfifo "$scratch/cancel"
  exec {panel}<>"$scratch/cancel"
  : > "$CALL_LOG"
  PKEXEC_UID=0 SCAN_TYPE=press INSTALLED=$'libfprint-git\nfprintd\nusbutils' \
    "${as_root[@]}" bash "$helper" enroll right-index-finger <&"$panel" > "$scratch/initial" 2>&1
  grep -qx configured "$scratch/initial" && [[ ! -s $CALL_LOG ]] ||
    fail "a saved reader goes back to management without verification or PAM changes" "$(cat "$scratch/initial")"
  run_resume() {
    : > "$CALL_LOG"
    PKEXEC_UID=0 SCAN_TYPE=press INSTALLED=$'libfprint-git\nfprintd\nusbutils' \
      "${as_root[@]}" bash "$helper" enroll right-index-finger --resume <&"$panel" > "$scratch/resume" 2>&1
  }
  BUSY_ONCE=1 VERIFY_STATUS=0 run_resume && [[ $(<"$CALL_LOG") == $'busy\nverify\npam apply\napply-lock' ]] ||
    fail "a reader still claimed after authorization can verify once it becomes available" "$(cat "$scratch/resume")"
  if VERIFY_OUTPUT='Verify result: verify-no-match (done)' VERIFY_STATUS=1 run_resume; then
    fail "an unmatched saved finger cannot finish setup"
  fi
  grep -qx 'fail no-match' "$scratch/resume" && ! grep -Eq '^(enroll|pam apply|apply-lock)$' "$CALL_LOG" ||
    fail "retry leaves both the saved print and authentication settings alone after a mismatch"
  VERIFY_OUTPUT='Verify result: verify-match (done)' VERIFY_STATUS=0 run_resume ||
    fail "retry verifies the saved finger" "$(cat "$scratch/resume")"
  [[ $(<"$CALL_LOG") == $'verify\npam apply\napply-lock' ]] && grep -qx done "$scratch/resume" ||
    fail "a fresh match finishes first setup without enrolling twice" "$(cat "$CALL_LOG")"

  pass "a failed first setup verifies the saved print before completing authentication"
else
  skip "testing first-setup recovery needs root or an unprivileged user namespace"
fi

# Fingerprint hardware detection ignores case across locales.
fp_mock_dir="$scratch/fp-locale"
mkdir -p "$fp_mock_dir/dev1"
printf 'GOODIX FINGERPRINT USB DEVICE\n' >"$fp_mock_dir/dev1/product"

run_fp_check() {
  OMARCHY_USB_DEVICES_PATH="$fp_mock_dir" "$ROOT/bin/omarchy-hw-fingerprint"
}

LC_ALL=C run_fp_check || fail "fingerprint hardware detected in C locale"

if tr_locale=$(locale -a 2>/dev/null | grep -iE '^tr_TR\.utf-?8$' | head -1) && [[ -n $tr_locale ]]; then
  LC_ALL=$tr_locale run_fp_check || fail "fingerprint hardware detected in Turkish locale"
  pass "fingerprint hardware detected across locales"
else
  skip "Turkish locale not available for fingerprint detection test"
fi
