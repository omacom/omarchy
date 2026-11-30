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
export PATH="$scratch/bin:$ROOT/bin:$PATH"

cat > "$scratch/bin/omarchy-hw-fingerprint" <<'STUB'
#!/bin/bash
exit "${HARDWARE_STATUS:-0}"
STUB
cat > "$scratch/bin/sudo" <<'STUB'
#!/bin/bash
case "$1" in
  -n) exit "${SUDO_CACHED:-1}" ;;
  -v) echo "sudo authenticated" >> "$CALL_LOG"; exit "${SUDO_V_STATUS:-0}" ;;
  pacman | fprintd-enroll) exec "$@" ;;
  omarchy-lifecycle-dispatch) echo "dispatch ${*:2}" >> "$CALL_LOG"; exit "${ENABLE_STATUS:-0}" ;;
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
echo verify >> "$CALL_LOG"
exit "${VERIFY_STATUS:-1}"
STUB
# fprintd on D-Bus: SCAN_TYPE is the default reader's scan type and READER_NAME
# its name; with SCAN_TYPE unset, fprintd doesn't answer. Never the host's own fprintd.
cat > "$scratch/bin/busctl" <<'STUB'
#!/bin/bash
[[ -n ${SCAN_TYPE:-} ]] || exit 1
case "$*" in
  *GetDefaultDevice*) echo 'o "/net/reactivated/Fprint/Device/0"' ;;
  *"/net/reactivated/Fprint/Device/0 net.reactivated.Fprint.Device scan-type"*) echo "s \"$SCAN_TYPE\"" ;;
  *"/net/reactivated/Fprint/Device/0 net.reactivated.Fprint.Device name"*) echo "s \"${READER_NAME:-Some USB reader}\"" ;;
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
echo apply-lock >> "$CALL_LOG"
if [[ ${LOCK_SETUP_UNKNOWN:-0} != "1" ]]; then
  touch "$TEST_LOCK_PAM"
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
setup_script="$scratch/omarchy-setup-security-fingerprint"
sed "s|/etc/pam.d/omarchy-lock-fingerprint|$TEST_LOCK_PAM|g" "$ROOT/bin/omarchy-setup-security-fingerprint" > "$setup_script"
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
if OMARCHY_PATH="$scratch" ENROLL_STATUS=0 VERIFY_STATUS=0 LOCK_SETUP_UNKNOWN=1 \
  "$setup_script" --terminal > "$scratch/output" 2>&1; then
  fail "an inconclusive lock installer cannot report successful lock setup"
fi
grep -q 'lock-screen configuration could not be confirmed' "$scratch/output" || fail "inconclusive setup explains how to retry"
if grep -q 'Perfect!\|You can use your fingerprint' "$scratch/output"; then
  fail "inconclusive setup does not promise fingerprint unlock"
fi
pass "an inconclusive lock installer cannot report successful lock setup"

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
  INSTALLED=$'libfprint-git\nfprintd\nusbutils' SCAN_TYPE=$1 ENROLL_STATUS=0 VERIFY_STATUS=1 \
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
  ✗ Enrollment stopped. If you stopped before it said Enrolled, run this again and keep going.'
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

# The verify step's results, in fprintd-verify's own format (each with " (done)"
# or " (not done)"), through the functions setup uses.
source <(sed -n '/^fprintd_chatter()/,/^}/p;/^enroll_progress()/,/^}/p;/^verify_progress()/,/^}/p' \
  "$ROOT/bin/omarchy-setup-security-fingerprint")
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
[[ $(<"$CALL_LOG") == $'shell shell summon omarchy.fingerprint\nterminal omarchy-setup-security-fingerprint --terminal' ]] ||
  fail "setup without the panel or a terminal opens the terminal setup and nothing else" "$(cat "$CALL_LOG")"
pass "setup opens a floating terminal when it has neither the panel nor a terminal"

# --finger names the finger. A free one goes straight to the panel. One already
# enrolled is not started until the owner agrees, because fprintd deletes it
# as soon as enrollment starts. These stubs answer the list; the host's own
# fprintd is never asked.
stub_fprintd_list() {
  cat >"$scratch/bin/fprintd-list" <<STUB
#!/bin/bash
$1
STUB
  chmod +x "$scratch/bin/fprintd-list"
}
stub_fprintd_list 'echo "User $1 has no fingers enrolled"'
: >"$CALL_LOG"
SHELL_ANSWER=ok OMARCHY_PATH="$scratch" "$setup_script" --finger left-thumb >"$scratch/output" 2>&1 < /dev/null ||
  fail "a free finger summons the panel" "$(cat "$scratch/output")"
[[ $(<"$CALL_LOG") == 'shell shell summon omarchy.fingerprint {"finger":"left-thumb"}' ]] ||
  fail "a free finger summons the panel for that finger" "$(cat "$CALL_LOG")"
: >"$CALL_LOG"
OMARCHY_PATH="$scratch" "$setup_script" --finger left-thumb >"$scratch/output" 2>&1 < /dev/null ||
  fail "a free finger with no panel opens the terminal setup" "$(cat "$scratch/output")"
[[ $(<"$CALL_LOG") == $'shell shell summon omarchy.fingerprint {"finger":"left-thumb"}\nterminal omarchy-setup-security-fingerprint --finger left-thumb --terminal' ]] ||
  fail "a free finger with no panel opens the terminal setup for that finger" "$(cat "$CALL_LOG")"
pass "a free finger is summoned on its own, and opens a terminal setup when the panel is away"

stub_fprintd_list 'printf "%s\n" " - #0: right-index-finger"'
: >"$CALL_LOG"
OMARCHY_PATH="$scratch" SHELL_ANSWER=ok "$setup_script" --finger right-index-finger >"$scratch/output" 2>&1 < /dev/null ||
  fail "an enrolled finger with no terminal opens one to ask" "$(cat "$scratch/output")"
[[ $(<"$CALL_LOG") == "terminal omarchy-setup-security-fingerprint --finger right-index-finger" ]] ||
  fail "an enrolled finger is not summoned until the owner is asked" "$(cat "$CALL_LOG")"
: >"$CALL_LOG"
OMARCHY_PATH="$scratch" "$setup_script" --finger right-index-finger --terminal >"$scratch/output" 2>&1 < /dev/null ||
  fail "an enrolled finger on the terminal path asks before enrolling" "$(cat "$scratch/output")"
[[ $(<"$CALL_LOG") == "terminal omarchy-setup-security-fingerprint --finger right-index-finger --terminal" ]] ||
  fail "an enrolled finger is not enrolled until the owner is asked" "$(cat "$CALL_LOG")"
! grep -q enroll "$CALL_LOG" || fail "asking does not enroll" "$(cat "$CALL_LOG")"
pass "an enrolled finger is not started until the owner is asked"

# A list that can't be read is treated as enrolled: setup must not delete a
# print it failed to see.
stub_fprintd_list 'exit 1'
: >"$CALL_LOG"
OMARCHY_PATH="$scratch" SHELL_ANSWER=ok "$setup_script" --finger left-thumb >"$scratch/output" 2>&1 < /dev/null ||
  fail "an unreadable fingerprint list asks before setup" "$(cat "$scratch/output")"
[[ $(<"$CALL_LOG") == "terminal omarchy-setup-security-fingerprint --finger left-thumb" ]] ||
  fail "an unreadable fingerprint list does not summon the panel" "$(cat "$CALL_LOG")"
pass "an unreadable fingerprint list asks before setup"

# No fprintd yet means nothing is enrolled. Hide the system one: the stub dir
# and Omarchy's own bins are the whole PATH.
rm -f "$scratch/bin/fprintd-list"
: >"$CALL_LOG"
PATH="$scratch/bin:$ROOT/bin" OMARCHY_PATH="$scratch" SHELL_ANSWER=ok \
  "$setup_script" --finger left-thumb >"$scratch/output" 2>&1 < /dev/null ||
  fail "setup before fprintd is installed summons the panel" "$(cat "$scratch/output")"
[[ $(<"$CALL_LOG") == 'shell shell summon omarchy.fingerprint {"finger":"left-thumb"}' ]] ||
  fail "setup before fprintd is installed summons the named finger" "$(cat "$CALL_LOG")"
pass "setup before fprintd is installed summons the named finger"

: >"$CALL_LOG"
if OMARCHY_PATH="$scratch" "$setup_script" --finger nose >"$scratch/output" 2>&1 < /dev/null; then
  fail "an unknown finger is refused"
fi
[[ ! -s $CALL_LOG ]] && grep -q 'Usage:' "$scratch/output" ||
  fail "an unknown finger summons nothing and says how to call setup" "$(cat "$CALL_LOG"; cat "$scratch/output")"
pass "an unknown finger is refused"

# On a terminal, declining leaves the print alone and agreeing summons the panel.
answer_finger() {
  : >"$CALL_LOG"
  OMARCHY_PATH="$scratch" SHELL_ANSWER=ok FINGER_ANSWER="$1" python3 - <<'PY'
import os, pty, select, subprocess, sys
script = os.environ["SETUP_SCRIPT"]
finger = os.environ["FINGER_NAME"]
answer = os.environ["FINGER_ANSWER"].encode() + b"\n"
master, slave = pty.openpty()
proc = subprocess.Popen([script, "--finger", finger], stdin=slave, stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
os.close(slave)
buf = b""
while proc.poll() is None and b"Continue?" not in buf:
    ready, _, _ = select.select([master, proc.stdout], [], [], 5)
    if not ready:
        break
    for fd in ready:
        if fd is master:
            try:
                buf += os.read(master, 1024)
            except OSError:
                pass
        else:
            chunk = proc.stdout.read1(1024)
            if chunk:
                buf += chunk
os.write(master, answer)
out, _ = proc.communicate(timeout=5)
sys.stdout.buffer.write(buf + out)
sys.exit(proc.returncode)
PY
}

stub_fprintd_list 'printf "%s\n" " - #0: right-index-finger"'
export SETUP_SCRIPT="$setup_script" FINGER_NAME=right-index-finger
answer_finger n >"$scratch/output" || fail "declining an enrolled finger exits quietly" "$(cat "$scratch/output")"
[[ ! -s $CALL_LOG ]] && grep -q 'already enrolled' "$scratch/output" && grep -q 'deletes it from the system' "$scratch/output" ||
  fail "declining an enrolled finger enrolls nothing and says it would be deleted" "$(cat "$CALL_LOG"; cat "$scratch/output")"
answer_finger y >"$scratch/output" || fail "agreeing to replace an enrolled finger summons the panel" "$(cat "$scratch/output")"
[[ $(<"$CALL_LOG") == 'shell shell summon omarchy.fingerprint {"finger":"right-index-finger"}' ]] ||
  fail "agreeing summons the panel for that finger and does not enroll in the terminal" "$(cat "$CALL_LOG")"
pass "replacing an enrolled finger asks, and only agreement reaches the panel"

# The terminal fallback enrolls the named finger, not the default right index.
cat >"$scratch/bin/fprintd-enroll" <<'STUB'
#!/bin/bash
printf 'enroll %s\n' "$*" >>"$CALL_LOG"
exit "${ENROLL_STATUS:-1}"
STUB
chmod +x "$scratch/bin/fprintd-enroll"
stub_fprintd_list 'echo "User $1 has no fingers enrolled"'
: >"$CALL_LOG"
INSTALLED=$'libfprint-git\nfprintd\nusbutils' ENROLL_STATUS=1 \
  OMARCHY_PATH="$scratch" "$setup_script" --finger left-thumb --terminal >"$scratch/output" 2>&1 < /dev/null || true
grep -qx "enroll -f left-thumb $USER" "$CALL_LOG" ||
  fail "the terminal setup enrolls the named finger" "$(cat "$CALL_LOG"; cat "$scratch/output")"
grep -q "Let's set up your left thumb." "$scratch/output" ||
  fail "the terminal setup names the finger" "$(cat "$scratch/output")"
pass "the terminal setup enrolls the named finger"
