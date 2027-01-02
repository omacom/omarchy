#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"
source "$SHELL_TEST_DIR/fixtures/sudo-boundary-test.sh"
copy_boundary_file bin/omarchy-update
copy_boundary_file bin/omarchy-refresh-pacman
copy_boundary_file bin/omarchy-apply-pacman
# Replace the step symlink, preserving the real fixture dispatcher.
rm "$SUDO_TEST_ROOT/bin/omarchy-update-aur-pkgs"
copy_boundary_file bin/omarchy-update-aur-pkgs
# Model a locally built AUR package so the real omarchy-update-aur-pkgs reaches yay.
rm "$SUDO_TEST_ROOT/bin/pacman"
cat >"$SUDO_TEST_ROOT/bin/pacman" <<'STUB'
#!/bin/bash
if [[ ${1:-} == "-Q" ]]; then
  exit 1
fi
if [[ $* == "-Qmi" ]]; then
  printf 'Name            : example-aur\nPackager        : Unknown Packager\nInstall Reason  : Explicitly installed\nValidated By    : None\n'
  exit 0
fi
printf 'step:pacman %s\n' "$*" >>"$SUDO_TEST_LOG"
[[ ${SUDO_TEST_FAIL_STEP:-} != "pacman" ]] || exit 17
STUB
chmod +x "$SUDO_TEST_ROOT/bin/pacman"
export OMARCHY_UPDATE_LOGGED=1

# Default to no registered platform boot verifier so hosts with one installed
# (e.g. Apple Silicon) do not leak into the baseline healthy-run assertions.
cat >"$SUDO_TEST_ROOT/bin/omarchy-lifecycle-dispatch" <<'STUB'
#!/bin/bash
exit 0
STUB
chmod +x "$SUDO_TEST_ROOT/bin/omarchy-lifecycle-dispatch"

run_update() {
  "$SUDO_TEST_ROOT/bin/omarchy-update" "$@" >"$boundary_tmp/output" 2>&1
}

for args in '-y' ''; do
  reset_boundary
  run_update $args || fail "update failed" "$(<"$boundary_tmp/output")"
  python3 - "$SUDO_TEST_LOG" <<'PY'
import sys
s=open(sys.argv[1]).read().splitlines()
# The update authorizes exactly once before any step that could need sudo.
# Authorization runs a command (sudo -v prompts even with passwordless sudo).
prune=s.index('step:omarchy-update-pkg-prune ')
auth=s.index('sudo true')
assert auth < prune, s
assert [l for l in s[:prune] if l.startswith('sudo ')]==['sudo true'], s
assert 'sudo -v' not in s, s
positions=[next(i for i,line in enumerate(s) if line.startswith(prefix)) for prefix in ['step:omarchy-update-system-pkgs','step:omarchy-migrate','step:omarchy-update-restart --services-only','step:omarchy-hook post-update','step:omarchy-update-mise','step:yay','step:omarchy-update-stay-awake stop','step:omarchy-update-restart --reboot-only']]
assert positions==sorted(positions), s
yay=positions[5]
# Everything through AUR shares the one authorization (the stand-in exits 94
# if the hook, mise or yay found it gone), and nothing revokes it.
assert 'sudo -k' not in s, s
# Nothing after AUR authorizes again, and a healthy run never dismisses an auth alert.
assert not any(line.startswith('sudo ') for line in s[yay:]), s
assert not any(line.startswith('step:omarchy-notification-dismiss') for line in s), s
PY
  pass "update $args authorizes once for everything, AUR included"
done

reset_boundary
export SUDO_TEST_FAIL_STEP=yay
run_update -y || fail "an AUR failure must not fail the update" "$(<"$boundary_tmp/output")"
grep -q '^step:omarchy-update-boot' "$SUDO_TEST_LOG" || fail "a failed AUR update skipped boot verification" "$(<"$SUDO_TEST_LOG")"
grep -Fxq 'step:omarchy-update-stay-awake stop' "$SUDO_TEST_LOG" || fail "a failed AUR update left the sleep inhibitor" "$(<"$SUDO_TEST_LOG")"
grep -q '^step:omarchy-update-restart --reboot-only' "$SUDO_TEST_LOG" || fail "a failed AUR update offered no reboot" "$(<"$SUDO_TEST_LOG")"
pass "update still verifies boot and offers a reboot after yay fails"

for step in omarchy-update-system-pkgs omarchy-hook; do
  reset_boundary
  export SUDO_TEST_FAIL_STEP=$step
  if run_update -y; then fail "$step failure must fail the update"; fi
  grep -Fxq 'step:omarchy-update-stay-awake stop' "$SUDO_TEST_LOG" || fail "failed $step left the sleep inhibitor" "$(<"$SUDO_TEST_LOG")"
  if grep -q '^step:omarchy-update-restart --reboot-only' "$SUDO_TEST_LOG"; then fail "failed $step still offered a reboot"; fi
  pass "update stops after $step fails and releases the sleep inhibitor"
done

reset_boundary
export SUDO_TEST_SIGNAL_STEP=omarchy-hook
if run_update -y; then fail "interrupted update must fail"; fi
grep -Fxq 'step:omarchy-update-stay-awake stop' "$SUDO_TEST_LOG" || fail "an interrupted update left the sleep inhibitor" "$(<"$SUDO_TEST_LOG")"
pass "update stops on TERM and releases the sleep inhibitor"

reset_boundary
"$SUDO_TEST_ROOT/bin/omarchy-refresh-pacman" stable >"$boundary_tmp/output" 2>&1 || fail "refresh failed" "$(<"$boundary_tmp/output")"
python3 - "$SUDO_TEST_LOG" <<'PY'
import sys
s=open(sys.argv[1]).read().splitlines()
hook=next(i for i,l in enumerate(s) if l=='step:omarchy-hook pre-refresh-pacman')
copies=[i for i,l in enumerate(s) if l.startswith('sudo cp ')]
transaction=next(i for i,l in enumerate(s) if l.startswith('step:pacman '))
assert len(copies)==4 and max(copies) < hook < transaction, s
PY
pass "refresh runs the hook between the config re-sync and the transaction"

for step in pacman omarchy-hook; do
  reset_boundary
  export SUDO_TEST_FAIL_STEP=$step
  if "$SUDO_TEST_ROOT/bin/omarchy-refresh-pacman" stable >"$boundary_tmp/output" 2>&1; then fail "refresh must propagate $step failure"; fi
  if [[ $step == "omarchy-hook" ]] && grep -q '^step:pacman ' "$SUDO_TEST_LOG"; then fail "a failed hook still reached the transaction"; fi
  pass "refresh propagates $step failure"
done

# Lost sudo authorization (for example after an NTP clock step invalidates
# sudo's timestamp mid-update): the keepalive must notify instead of exiting
# silently, and the next privileged boundary must re-authenticate cleanly or
# stop before running further steps.
notify_log="$boundary_tmp/notifications"
export SUDO_TEST_AUTH_TITLE
catalog="$ROOT/default/i18n/en/cli.json"
SUDO_TEST_AUTH_TITLE=$(jq -er '."update.authExpiredTitle"' "$catalog")
auth_warning=$(jq -er '."update.authExpired"' "$catalog")
auth_dismiss="step:omarchy-notification-dismiss $SUDO_TEST_AUTH_TITLE"
cat >"$SUDO_TEST_ROOT/bin/omarchy-notification-send" <<STUB
#!/bin/bash
printf '%s\n' "\$*" >>"$notify_log"
STUB
chmod +x "$SUDO_TEST_ROOT/bin/omarchy-notification-send"

rm "$SUDO_TEST_ROOT/bin/omarchy-update-system-pkgs"
cat >"$SUDO_TEST_ROOT/bin/omarchy-update-system-pkgs" <<STUB
#!/bin/bash
set -euo pipefail
printf 'step:omarchy-update-system-pkgs %s\n' "\$*" >>"\$SUDO_TEST_LOG"
sudo /usr/bin/true
if [[ \${SUDO_TEST_DROP_CACHE:-0} == "1" ]]; then
  /usr/bin/rm -f "\$SUDO_TEST_CACHE"
  if [[ \${SUDO_TEST_FAIL_REAUTH:-0} == "1" ]]; then
    : >"$boundary_tmp/fail-next-auth"
  fi
  if [[ \${SUDO_TEST_WAIT_NOTIFY:-0} == "1" ]]; then
    waited=0
    while ! grep -Fq -- "\$SUDO_TEST_AUTH_TITLE" "$notify_log" 2>/dev/null; do
      (( waited < 200 )) || {
        : >"$boundary_tmp/wait-notify-timeout"
        echo "timed out waiting for background keepalive notification" >&2
        exit 1
      }
      /usr/bin/sleep 0.05
      waited=\$((waited + 1))
    done
  fi
fi
STUB
chmod +x "$SUDO_TEST_ROOT/bin/omarchy-update-system-pkgs"

rm "$SUDO_TEST_ROOT/bin/sudo"
cat >"$SUDO_TEST_ROOT/bin/sudo" <<STUB
#!/bin/bash
if [[ -e "$boundary_tmp/fail-next-auth" && \$* == "true" && ! -e \$SUDO_TEST_CACHE ]]; then
  printf 'sudo %s\n' "\$*" >>"\$SUDO_TEST_LOG"
  exit 1
fi
exec "$SUDO_TEST_ROOT/mock/sudo" "\$@"
STUB
chmod +x "$SUDO_TEST_ROOT/bin/sudo"

cat >"$SUDO_TEST_ROOT/bin/sleep" <<'STUB'
#!/bin/bash
exec /usr/bin/sleep 0.05
STUB
chmod +x "$SUDO_TEST_ROOT/bin/sleep"

# 1. Keepalive sees sudo -n true fail: notifies and foreground re-authenticates
# cleanly before migrations instead of silently continuing without sudo.
reset_boundary
: >"$notify_log"
rm -f "$boundary_tmp/fail-next-auth" "$boundary_tmp/wait-notify-timeout"
SUDO_TEST_DROP_CACHE=1 SUDO_TEST_WAIT_NOTIFY=1 run_update -y || fail "update with recoverable keepalive loss failed" "$(<"$boundary_tmp/output")"
grep -Fq -- "$auth_warning" "$boundary_tmp/output" || fail "keepalive loss did not warn on stderr" "$(<"$boundary_tmp/output")"
grep -Fq -- "--sticky --transient $SUDO_TEST_AUTH_TITLE" "$notify_log" ||
  fail "keepalive loss did not send a transient password notification" "$(<"$notify_log")"
python3 - "$SUDO_TEST_LOG" "$auth_dismiss" <<'PY'
import sys
s = open(sys.argv[1]).read().splitlines()
pkgs = s.index('step:omarchy-update-system-pkgs ')
apple = s.index('step:omarchy-update-apple-graphics ')
between = s[pkgs + 1:apple]
assert 'sudo -n true' in between, between
assert 'sudo true' in between, between
assert sys.argv[2] in between, between
assert between.index('sudo true') < between.index(sys.argv[2]), between
PY
pass "keepalive loss notifies, re-authenticates before apple-graphics, and dismisses the sticky notification"

# 2. If re-authentication fails after keepalive loss, the update stops cleanly
# at the step boundary instead of entering migrations without sudo.
reset_boundary
: >"$notify_log"
rm -f "$boundary_tmp/fail-next-auth" "$boundary_tmp/wait-notify-timeout"
if SUDO_TEST_DROP_CACHE=1 SUDO_TEST_WAIT_NOTIFY=1 SUDO_TEST_FAIL_REAUTH=1 run_update -y; then
  fail "update must fail when re-authentication fails after keepalive loss"
fi
[[ ! -e $boundary_tmp/wait-notify-timeout ]] ||
  fail "timed out waiting for background keepalive notification" "$(<"$boundary_tmp/output")"
grep -Fq -- "$SUDO_TEST_AUTH_TITLE" "$notify_log" || fail "failed re-auth did not send a desktop notification" "$(<"$notify_log")"
if grep -qE '^step:(omarchy-update-apple-graphics|omarchy-migrate)' "$SUDO_TEST_LOG"; then
  fail "failed re-auth still entered post-package steps" "$(<"$SUDO_TEST_LOG")"
fi
grep -Fxq -- "$auth_dismiss" "$SUDO_TEST_LOG" || fail "failed re-auth left the sticky notification" "$(<"$SUDO_TEST_LOG")"
grep -Fxq 'step:omarchy-update-stay-awake stop' "$SUDO_TEST_LOG" || fail "failed re-auth left the sleep inhibitor" "$(<"$SUDO_TEST_LOG")"
if grep -q '^step:omarchy-update-restart --reboot-only' "$SUDO_TEST_LOG"; then
  fail "failed re-auth still offered a reboot" "$(<"$SUDO_TEST_LOG")"
fi
pass "failed re-authentication after keepalive loss stops cleanly before migrations"

# 3. Even if sudo expires between keepalive ticks (before the 60s sleep ends),
# the next privileged step boundary detects it, notifies, and re-authenticates.
rm -f "$SUDO_TEST_ROOT/bin/sleep" "$boundary_tmp/fail-next-auth"
reset_boundary
: >"$notify_log"
SUDO_TEST_DROP_CACHE=1 run_update -y || fail "update with between-tick sudo loss failed" "$(<"$boundary_tmp/output")"
grep -Fq -- "$auth_warning" "$boundary_tmp/output" || fail "between-tick loss did not warn on stderr" "$(<"$boundary_tmp/output")"
grep -Fq -- "$SUDO_TEST_AUTH_TITLE" "$notify_log" || fail "between-tick loss did not send a desktop notification" "$(<"$notify_log")"
python3 - "$SUDO_TEST_LOG" "$auth_dismiss" <<'PY'
import sys
s = open(sys.argv[1]).read().splitlines()
pkgs = s.index('step:omarchy-update-system-pkgs ')
apple = s.index('step:omarchy-update-apple-graphics ')
between = s[pkgs + 1:apple]
assert 'sudo -n true' in between, between
assert 'sudo true' in between, between
assert sys.argv[2] in between, between
PY
pass "sudo expiration between keepalive ticks is caught, re-authenticated before apple-graphics, and dismissed"

# 4. When a platform registers a boot verifier (for example Apple Silicon),
# between-tick expiration during AUR still notifies and re-authenticates before
# omarchy-update-boot runs sudo.
rm "$SUDO_TEST_ROOT/bin/omarchy-update-aur-pkgs"
cat >"$SUDO_TEST_ROOT/bin/omarchy-update-aur-pkgs" <<STUB
#!/bin/bash
set -euo pipefail
[[ \${1:-} != "--pending" ]] || exit 0
printf 'step:omarchy-update-aur-pkgs %s\n' "\$*" >>"\$SUDO_TEST_LOG"
if [[ \${SUDO_TEST_DROP_CACHE_AUR:-0} == "1" ]]; then
  /usr/bin/rm -f "\$SUDO_TEST_CACHE"
fi
STUB
chmod +x "$SUDO_TEST_ROOT/bin/omarchy-update-aur-pkgs"

cat >"$SUDO_TEST_ROOT/bin/omarchy-lifecycle-dispatch" <<'STUB'
#!/bin/bash
if [[ ${1:-} == "--resolve" && ${2:-} == "update-verify" ]]; then
  echo "/usr/lib/omarchy/boot-verify"
fi
STUB
chmod +x "$SUDO_TEST_ROOT/bin/omarchy-lifecycle-dispatch"

reset_boundary
: >"$notify_log"
SUDO_TEST_DROP_CACHE_AUR=1 run_update -y || fail "update with between-tick sudo loss before boot verify failed" "$(<"$boundary_tmp/output")"
grep -Fq -- "$auth_warning" "$boundary_tmp/output" || fail "boot boundary loss did not warn on stderr" "$(<"$boundary_tmp/output")"
grep -Fq -- "$SUDO_TEST_AUTH_TITLE" "$notify_log" || fail "boot boundary loss did not send a desktop notification" "$(<"$notify_log")"
python3 - "$SUDO_TEST_LOG" <<'PY'
import sys
s = open(sys.argv[1]).read().splitlines()
aur = s.index('step:omarchy-update-aur-pkgs ')
boot = s.index('step:omarchy-update-boot ')
between = s[aur + 1:boot]
assert 'sudo -n true' in between, between
assert 'sudo true' in between, between
PY
pass "boot verifier path catches between-tick sudo loss before omarchy-update-boot"

# 5. When no platform boot verifier is registered (e.g. x86), losing the
# keepalive during AUR must not prompt unnecessarily before omarchy-update-boot,
# and end_update_authorization must still dismiss the sticky alert.
cat >"$SUDO_TEST_ROOT/bin/omarchy-lifecycle-dispatch" <<'STUB'
#!/bin/bash
exit 0
STUB
chmod +x "$SUDO_TEST_ROOT/bin/omarchy-lifecycle-dispatch"

cat >"$SUDO_TEST_ROOT/bin/sleep" <<'STUB'
#!/bin/bash
exec /usr/bin/sleep 0.05
STUB
chmod +x "$SUDO_TEST_ROOT/bin/sleep"

cat >"$SUDO_TEST_ROOT/bin/omarchy-update-aur-pkgs" <<STUB
#!/bin/bash
set -euo pipefail
[[ \${1:-} != "--pending" ]] || exit 0
printf 'step:omarchy-update-aur-pkgs %s\n' "\$*" >>"\$SUDO_TEST_LOG"
/usr/bin/rm -f "\$SUDO_TEST_CACHE"
waited=0
while ! grep -Fq -- "\$SUDO_TEST_AUTH_TITLE" "$notify_log" 2>/dev/null; do
  (( waited < 200 )) || {
    : >"$boundary_tmp/wait-notify-timeout"
    echo "timed out waiting for background keepalive notification" >&2
    exit 1
  }
  /usr/bin/sleep 0.05
  waited=\$((waited + 1))
done
STUB
chmod +x "$SUDO_TEST_ROOT/bin/omarchy-update-aur-pkgs"

reset_boundary
: >"$notify_log"
rm -f "$boundary_tmp/wait-notify-timeout"
run_update -y || fail "update without boot verifier failed after AUR keepalive loss" "$(<"$boundary_tmp/output")"
[[ ! -e $boundary_tmp/wait-notify-timeout ]] ||
  fail "timed out waiting for background keepalive notification during AUR" "$(<"$boundary_tmp/output")"
python3 - "$SUDO_TEST_LOG" "$auth_dismiss" <<'PY'
import sys
s = open(sys.argv[1]).read().splitlines()
aur = s.index('step:omarchy-update-aur-pkgs ')
boot = s.index('step:omarchy-update-boot ')
assert 'sudo true' not in s[aur + 1:boot], s[aur + 1:boot]
assert sys.argv[2] in s[boot + 1:], s[boot + 1:]
PY
pass "without a boot verifier, AUR keepalive loss does not prompt before boot and still dismisses the alert"

# Authorization can expire in mise before the optional AUR phase. With no
# foreign packages there is no work to authorize. If the user declines AUR
# authorization, the update still verifies boot and offers a reboot on x86.
rm "$SUDO_TEST_ROOT/bin/sleep" "$SUDO_TEST_ROOT/bin/omarchy-update-mise" "$SUDO_TEST_ROOT/bin/pacman"
copy_boundary_file bin/omarchy-update-aur-pkgs
cat >"$SUDO_TEST_ROOT/bin/omarchy-update-mise" <<STUB
#!/bin/bash
rm -f "\$SUDO_TEST_CACHE"
: >"$boundary_tmp/fail-next-auth"
STUB
cat >"$SUDO_TEST_ROOT/bin/pacman" <<'STUB'
#!/bin/bash
case "$*" in
  -Qem)
    case "${SUDO_TEST_FOREIGN_MODE:-none}" in
      none) exit 1 ;;
      repo) printf 'repo-kernel 1.0.0-1\n'; exit 0 ;;
      aur) printf 'example-aur 1.0.0-1\n'; exit 0 ;;
    esac
    ;;
  -Qmi)
    case "${SUDO_TEST_FOREIGN_MODE:-none}" in
      none) exit 1 ;;
      repo)
        printf 'Name            : repo-kernel\nPackager        : Omarchy <pkgs@omarchy.org>\nInstall Reason  : Explicitly installed\nValidated By    : Signature\n'
        exit 0
        ;;
      aur)
        printf 'Name            : example-aur\nPackager        : Unknown Packager\nInstall Reason  : Explicitly installed\nValidated By    : None\n'
        exit 0
        ;;
    esac
    ;;
esac
exit 1
STUB
chmod +x "$SUDO_TEST_ROOT/bin/omarchy-update-mise" "$SUDO_TEST_ROOT/bin/pacman"

for mode in none repo aur; do
  reset_boundary
  : >"$notify_log"
  rm -f "$boundary_tmp/fail-next-auth"
  SUDO_TEST_FOREIGN_MODE="$mode" run_update -y ||
    fail "optional AUR authorization ($mode) aborted the update" "$(<"$boundary_tmp/output")"
  grep -Fxq 'step:omarchy-update-boot ' "$SUDO_TEST_LOG" || fail "optional AUR authorization ($mode) skipped boot verification"
  grep -Fxq 'step:omarchy-update-restart --reboot-only' "$SUDO_TEST_LOG" || fail "optional AUR authorization ($mode) skipped the reboot offer"
  expected_prompts=1
  if [[ $mode == "aur" ]]; then
    expected_prompts=2
  fi
  [[ $(grep -Fxc 'sudo true' "$SUDO_TEST_LOG") == "$expected_prompts" ]] ||
    fail "AUR authorization ($mode) prompt count mismatch" "$(<"$SUDO_TEST_LOG")"
  if [[ $mode != "aur" ]] && grep -Fq "Some AUR packages could not be updated" "$boundary_tmp/output"; then
    fail "AUR authorization ($mode) emitted a failure warning with no eligible AUR work" "$(<"$boundary_tmp/output")"
  fi
  if [[ $mode == "repo" ]] && ! grep -Fq "Skipping non-AUR foreign packages: repo-kernel" "$boundary_tmp/output"; then
    fail "AUR authorization (repo) hid the skipped-packages notice" "$(<"$boundary_tmp/output")"
  fi
done
pass "optional AUR authorization neither prompts without eligible work nor blocks boot checks when declined"

# Foreign-package provenance filtering in omarchy-update-aur-pkgs: exclude
# repository-validated and distro-packaged entries from yay -Sua while keeping
# locally built AUR packages working.
aur_tmp="$boundary_tmp/aur-pkgs"
aur_bin="$aur_tmp/bin"
mkdir -p "$aur_bin"

cat >"$aur_bin/pacman" <<'STUB'
#!/bin/bash
printf 'pacman COLUMNS=%s %s\n' "${COLUMNS:-unset}" "$*" >>"$AUR_TEST_LOG"
case "$*" in
  -Qem)
    (( ${TEST_QEM_RC:-0} == 0 )) || exit "$TEST_QEM_RC"
    [[ -z ${TEST_QEM_OUT:-} ]] || printf '%s\n' "$TEST_QEM_OUT"
    exit 0
    ;;
  -Qmi)
    [[ -z ${TEST_QMI_ERR:-} ]] || printf '%s\n' "$TEST_QMI_ERR" >&2
    if [[ -n ${TEST_QMI_OUT_FILE:-} ]]; then
      cat "$TEST_QMI_OUT_FILE"
    elif [[ -n ${TEST_QMI_OUT:-} ]]; then
      printf '%s\n' "$TEST_QMI_OUT"
    fi
    exit "${TEST_QMI_RC:-0}"
    ;;
  *)
    exit 1
    ;;
esac
STUB

cat >"$aur_bin/omarchy-pkg-aur-accessible" <<'STUB'
#!/bin/bash
printf 'omarchy-pkg-aur-accessible\n' >>"$AUR_TEST_LOG"
exit "${TEST_AUR_ACCESSIBLE_RC:-0}"
STUB

cat >"$aur_bin/yay" <<'STUB'
#!/bin/bash
printf 'yay %s\n' "$*" >>"$AUR_TEST_LOG"
exit "${TEST_YAY_RC:-0}"
STUB

chmod +x "$aur_bin/"*

run_aur_update() {
  : >"$aur_tmp/log"
  AUR_TEST_LOG="$aur_tmp/log" \
    OMARCHY_PATH="$SUDO_TEST_ROOT" \
    PATH="$aur_bin:$SUDO_TEST_ROOT/bin:$PATH" \
    "$@" "$SUDO_TEST_ROOT/bin/omarchy-update-aur-pkgs" >"$aur_tmp/out" 2>"$aur_tmp/err"
}

aur_stanza() {
  local name=$1 packager=$2 reason=$3 validated=$4
  printf 'Name            : %s\nVersion         : 1.0.0-1\nPackager        : %s\nInstall Reason  : %s\nValidated By    : %s\n\n' \
    "$name" "$packager" "$reason" "$validated"
}

qmi_signed=$(aur_stanza "repo-kernel" "Unknown Packager" "Explicitly installed" "Signature")
run_aur_update env TEST_QEM_OUT="repo-kernel 1.0.0-1" TEST_QMI_OUT="$qmi_signed" ||
  fail "repo-validated foreign package run exits 0" "$(<"$aur_tmp/err")"
if grep -Fq "yay " "$aur_tmp/log"; then
  fail "repo-validated foreign package must not invoke yay" "$(<"$aur_tmp/log")"
fi
if grep -Fq "omarchy-pkg-aur-accessible" "$aur_tmp/log"; then
  fail "repo-validated foreign package must not probe AUR" "$(<"$aur_tmp/log")"
fi
grep -Fq "repo-kernel" "$aur_tmp/out" ||
  fail "skipped repo-origin foreign package is reported" "$(<"$aur_tmp/out")"
pass "signed former-repository foreign package is skipped without invoking yay"

qmi_distro=$({
  aur_stanza "repo-hash" "Unknown Packager" "Explicitly installed" "SHA-256 Sum"
  aur_stanza "omarchy-local" "Omarchy <pkgs@omarchy.org>" "Explicitly installed" "None"
  aur_stanza "arch-local" "Christian Hesse <eworm@archlinux.org>" "Explicitly installed" "None"
  aur_stanza "alarm-local" "Arch Linux ARM Build System <builder+n1@archlinuxarm.org>" "Explicitly installed" "None"
})
run_aur_update env TEST_QEM_OUT="repo-hash 1.0.0-1" TEST_QMI_OUT="$qmi_distro" ||
  fail "checksum and distro-packaged foreign packages exit 0" "$(<"$aur_tmp/err")"
if grep -Fq "yay " "$aur_tmp/log"; then
  fail "checksum and distro-packaged foreign packages must not invoke yay" "$(<"$aur_tmp/log")"
fi
for pkg in repo-hash omarchy-local arch-local alarm-local; do
  grep -Fq "$pkg" "$aur_tmp/out" || fail "notice includes $pkg" "$(<"$aur_tmp/out")"
done
pass "checksum-validated and distro-packaged foreign packages are skipped"

qmi_mixed=$({
  aur_stanza "repo-kernel" "Omarchy <pkgs@omarchy.org>" "Explicitly installed" "Signature"
  aur_stanza "repo-dep" "Omarchy <pkgs@omarchy.org>" "Installed as a dependency for another package" "Signature"
  aur_stanza "local-app" "Unknown Packager" "Explicitly installed" "None"
})
run_aur_update env TEST_QEM_OUT="local-app 1.0.0-1" TEST_QMI_OUT="$qmi_mixed" ||
  fail "mixed foreign packages run exits 0" "$(<"$aur_tmp/err")"
grep -Fxq "yay -Sua --noconfirm --cleanafter --ignore gcc14,gcc14-libs,repo-kernel,repo-dep" "$aur_tmp/log" ||
  fail "yay ignores repo-origin explicit and dependency foreign packages" "$(<"$aur_tmp/log")"
grep -Fq "repo-kernel" "$aur_tmp/out" ||
  fail "mixed run reports skipped repo-kernel" "$(<"$aur_tmp/out")"
grep -Fq "repo-dep" "$aur_tmp/out" ||
  fail "mixed run reports skipped repo-dep" "$(<"$aur_tmp/out")"
pass "mixed foreign packages update locally built AUR packages while ignoring repo-origin ones"

qmi_local=$(aur_stanza "local-app" "Unknown Packager" "Explicitly installed" "None")
run_aur_update env TEST_QEM_OUT="local-app 1.0.0-1" TEST_QMI_OUT="$qmi_local" ||
  fail "pure local AUR package run exits 0" "$(<"$aur_tmp/err")"
grep -Fxq "yay -Sua --noconfirm --cleanafter --ignore gcc14,gcc14-libs" "$aur_tmp/log" ||
  fail "pure local AUR package keeps default ignore list" "$(<"$aur_tmp/log")"
if grep -Fq "Skipping" "$aur_tmp/out"; then
  fail "pure local AUR package must not print skip notice" "$(<"$aur_tmp/out")"
fi
pass "locally built AUR packages keep default yay upgrade behavior"

run_aur_update env TEST_QEM_RC=1 TEST_QMI_RC=1 ||
  fail "empty foreign package list exits 0" "$(<"$aur_tmp/err")"
if grep -Fq "yay " "$aur_tmp/log" || grep -Fq "omarchy-pkg-aur-accessible" "$aur_tmp/log"; then
  fail "empty foreign package list must not call yay or probe AUR" "$(<"$aur_tmp/log")"
fi
pass "empty foreign package list exits cleanly"

if run_aur_update env TEST_QMI_RC=1 TEST_QMI_ERR="error: failed to initialize alpm library"; then
  fail "pacman query failure must exit non-zero"
fi
grep -Fq "failed to initialize alpm library" "$aur_tmp/err" ||
  fail "pacman query error is preserved on stderr" "$(<"$aur_tmp/err")"
if grep -Fq "yay " "$aur_tmp/log"; then
  fail "pacman query failure must not call yay" "$(<"$aur_tmp/log")"
fi
pass "pacman query error fails without invoking yay"

qmi_missing_val=$(printf 'Name            : partial-pkg\nPackager        : Unknown Packager\nInstall Reason  : Explicitly installed\n\n')
run_aur_update env TEST_QEM_OUT="partial-pkg 1.0.0-1" TEST_QMI_OUT="$qmi_missing_val" ||
  fail "stanza missing Validated By exits 0" "$(<"$aur_tmp/err")"
if grep -Fq "yay " "$aur_tmp/log"; then
  fail "stanza missing Validated By must not invoke yay" "$(<"$aur_tmp/log")"
fi
pass "incomplete package metadata fails closed"

qmi_dep_only=$({
  aur_stanza "repo-kernel" "Omarchy <pkgs@omarchy.org>" "Explicitly installed" "Signature"
  aur_stanza "local-dep" "Unknown Packager" "Installed as a dependency for another package" "None"
})
run_aur_update env TEST_QEM_OUT="repo-kernel 1.0.0-1" TEST_QMI_OUT="$qmi_dep_only" ||
  fail "local dependency with repo explicit exits 0" "$(<"$aur_tmp/err")"
if grep -Fq "yay " "$aur_tmp/log"; then
  fail "dependency-only local foreign package must not trigger yay" "$(<"$aur_tmp/log")"
fi
pass "dependency-only local foreign package does not trigger yay"

run_aur_update env COLUMNS=35 TEST_QMI_RC=1 TEST_QMI_ERR="warning: config file /etc/pacman.conf, line 12: directive 'foo' not recognized." ||
  fail "warning-only empty foreign list exits 0" "$(<"$aur_tmp/err")"
grep -Fq "warning: config file /etc/pacman.conf" "$aur_tmp/err" ||
  fail "pacman warning is preserved on stderr" "$(<"$aur_tmp/err")"
grep -Fq "pacman COLUMNS=0 -Qmi" "$aur_tmp/log" ||
  fail "pacman -Qmi disables terminal line wrapping with COLUMNS=0" "$(<"$aur_tmp/log")"
if grep -Fq "yay " "$aur_tmp/log"; then
  fail "warning-only empty foreign list must not call yay" "$(<"$aur_tmp/log")"
fi
pass "benign pacman warnings on empty foreign list exit 0 and query uses COLUMNS=0"

if AUR_TEST_LOG="$aur_tmp/log" OMARCHY_PATH="$SUDO_TEST_ROOT" PATH="$aur_bin:$SUDO_TEST_ROOT/bin:$PATH"  TEST_QMI_OUT="$qmi_signed" "$SUDO_TEST_ROOT/bin/omarchy-update-aur-pkgs" --pending >"$aur_tmp/out" 2>"$aur_tmp/err"; then
  fail "--pending must exit non-zero when only repo-origin foreign packages exist"
fi
if [[ -s $aur_tmp/out ]]; then
  fail "--pending with only repo-origin packages must not print output" "$(<"$aur_tmp/out")"
fi
grep -Fq "Skipping non-AUR foreign packages: repo-kernel" "$aur_tmp/err" ||
  fail "--pending with only repo-origin packages reports skipped packages on stderr" "$(<"$aur_tmp/err")"
AUR_TEST_LOG="$aur_tmp/log" OMARCHY_PATH="$SUDO_TEST_ROOT" PATH="$aur_bin:$SUDO_TEST_ROOT/bin:$PATH"  TEST_QMI_OUT="$qmi_mixed" "$SUDO_TEST_ROOT/bin/omarchy-update-aur-pkgs" --pending >"$aur_tmp/out" 2>"$aur_tmp/err" ||
  fail "--pending must exit 0 when an eligible locally built package exists" "$(<"$aur_tmp/err")"
[[ $(<"$aur_tmp/out") == "local-app" ]] ||
  fail "--pending prints only eligible locally built explicit packages" "$(<"$aur_tmp/out")"
pass "--pending reports only eligible locally built AUR packages without side effects"

# Sharing OMARCHY_AUR_FOREIGN_CACHE between --pending and the actual update
# avoids running pacman -Qmi twice back-to-back while preserving ignore lists.
: >"$aur_tmp/log"
aur_cache="$aur_tmp/foreign.cache"
: >"$aur_cache"
AUR_TEST_LOG="$aur_tmp/log" OMARCHY_PATH="$SUDO_TEST_ROOT" PATH="$aur_bin:$SUDO_TEST_ROOT/bin:$PATH" \
  OMARCHY_AUR_FOREIGN_CACHE="$aur_cache" TEST_QMI_OUT="$qmi_mixed" \
  "$SUDO_TEST_ROOT/bin/omarchy-update-aur-pkgs" --pending >"$aur_tmp/out" 2>"$aur_tmp/err" ||
  fail "--pending with foreign cache exits 0" "$(<"$aur_tmp/err")"
AUR_TEST_LOG="$aur_tmp/log" OMARCHY_PATH="$SUDO_TEST_ROOT" PATH="$aur_bin:$SUDO_TEST_ROOT/bin:$PATH" \
  OMARCHY_AUR_FOREIGN_CACHE="$aur_cache" TEST_QMI_OUT="$qmi_mixed" \
  "$SUDO_TEST_ROOT/bin/omarchy-update-aur-pkgs" >"$aur_tmp/out" 2>"$aur_tmp/err" ||
  fail "cached AUR update exits 0" "$(<"$aur_tmp/err")"
(( $(grep -Fxc 'pacman COLUMNS=0 -Qmi' "$aur_tmp/log") == 1 )) ||
  fail "cached --pending + update must run pacman -Qmi only once" "$(<"$aur_tmp/log")"
grep -Fxq "yay -Sua --noconfirm --cleanafter --ignore gcc14,gcc14-libs,repo-kernel,repo-dep" "$aur_tmp/log" ||
  fail "cached AUR update preserves skipped repo-origin ignore list" "$(<"$aur_tmp/log")"
pass "shared foreign cache deduplicates pacman -Qmi between --pending and update"

# An unwritable OMARCHY_AUR_FOREIGN_CACHE path must fall back cleanly instead
# of aborting omarchy-update-aur-pkgs under set -e.
: >"$aur_tmp/log"
unwritable_cache="$aur_tmp/missing-dir/foreign.cache"
AUR_TEST_LOG="$aur_tmp/log" OMARCHY_PATH="$SUDO_TEST_ROOT" PATH="$aur_bin:$SUDO_TEST_ROOT/bin:$PATH" \
  OMARCHY_AUR_FOREIGN_CACHE="$unwritable_cache" TEST_QMI_OUT="$qmi_mixed" \
  "$SUDO_TEST_ROOT/bin/omarchy-update-aur-pkgs" --pending >"$aur_tmp/out" 2>"$aur_tmp/err" ||
  fail "--pending with unwritable foreign cache exits 0" "$(<"$aur_tmp/err")"
[[ $(<"$aur_tmp/out") == "local-app" ]] ||
  fail "--pending with unwritable foreign cache still reports eligible packages" "$(<"$aur_tmp/out")"
AUR_TEST_LOG="$aur_tmp/log" OMARCHY_PATH="$SUDO_TEST_ROOT" PATH="$aur_bin:$SUDO_TEST_ROOT/bin:$PATH" \
  OMARCHY_AUR_FOREIGN_CACHE="$unwritable_cache" TEST_QMI_OUT="$qmi_mixed" \
  "$SUDO_TEST_ROOT/bin/omarchy-update-aur-pkgs" >"$aur_tmp/out" 2>"$aur_tmp/err" ||
  fail "AUR update with unwritable foreign cache exits 0" "$(<"$aur_tmp/err")"
grep -Fxq "yay -Sua --noconfirm --cleanafter --ignore gcc14,gcc14-libs,repo-kernel,repo-dep" "$aur_tmp/log" ||
  fail "AUR update with unwritable foreign cache still runs yay with ignore list" "$(<"$aur_tmp/log")"
pass "unwritable foreign cache falls back cleanly in omarchy-update-aur-pkgs"

# A truncated/incomplete OMARCHY_AUR_FOREIGN_CACHE file (missing the terminal
# #complete sentinel, e.g. after ENOSPC mid-write) must be ignored so
# omarchy-update-aur-pkgs re-runs pacman -Qmi in memory and never omits a
# repo-origin package from --ignore.
: >"$aur_tmp/log"
truncated_cache="$aur_tmp/truncated.cache"
printf 'E\tlocal-app\n' >"$truncated_cache"
AUR_TEST_LOG="$aur_tmp/log" OMARCHY_PATH="$SUDO_TEST_ROOT" PATH="$aur_bin:$SUDO_TEST_ROOT/bin:$PATH" \
  OMARCHY_AUR_FOREIGN_CACHE="$truncated_cache" TEST_QMI_OUT="$qmi_mixed" \
  "$SUDO_TEST_ROOT/bin/omarchy-update-aur-pkgs" >"$aur_tmp/out" 2>"$aur_tmp/err" ||
  fail "AUR update with truncated foreign cache exits 0" "$(<"$aur_tmp/err")"
(( $(grep -Fxc 'pacman COLUMNS=0 -Qmi' "$aur_tmp/log") == 1 )) ||
  fail "truncated foreign cache must re-run pacman -Qmi" "$(<"$aur_tmp/log")"
grep -Fxq "yay -Sua --noconfirm --cleanafter --ignore gcc14,gcc14-libs,repo-kernel,repo-dep" "$aur_tmp/log" ||
  fail "truncated foreign cache must not omit repo-origin packages from --ignore" "$(<"$aur_tmp/log")"
pass "truncated foreign cache is ignored and pacman -Qmi re-runs in memory"

# Large (>100 KiB) pacman -Qmi output under a nonexistent TMPDIR must succeed
# without touching TMPDIR.
: >"$aur_tmp/log"
qmi_large_file="$aur_tmp/qmi-large.txt"
{
  aur_stanza "repo-kernel" "Omarchy <pkgs@omarchy.org>" "Explicitly installed" "Signature"
  for i in $(seq 1 900); do
    aur_stanza "local-app-$i" "Unknown Packager" "Installed as a dependency for another package" "None"
  done
  aur_stanza "local-app" "Unknown Packager" "Explicitly installed" "None"
} >"$qmi_large_file"
AUR_TEST_LOG="$aur_tmp/log" OMARCHY_PATH="$SUDO_TEST_ROOT" PATH="$aur_bin:$SUDO_TEST_ROOT/bin:$PATH" \
  TMPDIR="$aur_tmp/nonexistent-tmpdir" TEST_QMI_OUT_FILE="$qmi_large_file" \
  "$SUDO_TEST_ROOT/bin/omarchy-update-aur-pkgs" >"$aur_tmp/out" 2>"$aur_tmp/err" ||
  fail "large pacman -Qmi output under nonexistent TMPDIR exits 0" "$(<"$aur_tmp/err")"
grep -Fxq "yay -Sua --noconfirm --cleanafter --ignore gcc14,gcc14-libs,repo-kernel" "$aur_tmp/log" ||
  fail "large pacman -Qmi output under nonexistent TMPDIR preserves ignore list" "$(<"$aur_tmp/log")"
pass "large pacman -Qmi output works without TMPDIR"

# If TMPDIR becomes nonexistent/unwritable before the AUR phase, mktemp failure
# for the best-effort foreign cache must not abort omarchy-update before the
# real omarchy-update-aur-pkgs and omarchy-update-boot run.
ephemeral_tmpdir="$boundary_tmp/ephemeral-tmpdir"
mkdir -p "$ephemeral_tmpdir"
rm -f "$SUDO_TEST_ROOT/bin/omarchy-update-aur-pkgs"
copy_boundary_file bin/omarchy-update-aur-pkgs
cat >"$SUDO_TEST_ROOT/bin/omarchy-update-mise" <<STUB
#!/bin/bash
rm -rf "$ephemeral_tmpdir"
STUB
cat >"$SUDO_TEST_ROOT/bin/pacman" <<STUB
#!/bin/bash
if [[ \$* == "-Qmi" ]]; then
  printf 'step:pacman -Qmi\n' >>"\$SUDO_TEST_LOG"
  printf '%s\n' "\$TEST_QMI_MIXED"
  exit 0
fi
exit 1
STUB
chmod +x "$SUDO_TEST_ROOT/bin/omarchy-update-mise" "$SUDO_TEST_ROOT/bin/pacman"

reset_boundary
rm -f "$boundary_tmp/fail-next-auth"
TEST_QMI_MIXED="$qmi_mixed" TMPDIR="$ephemeral_tmpdir" run_update -y ||
  fail "omarchy-update aborted when TMPDIR became nonexistent before AUR cache mktemp" "$(<"$boundary_tmp/output")"
(( $(grep -Fxc 'step:pacman -Qmi' "$SUDO_TEST_LOG") == 2 )) ||
  fail "omarchy-update did not run real omarchy-update-aur-pkgs (--pending + update) when cache mktemp failed" "$(<"$SUDO_TEST_LOG")"
grep -Fxq 'step:yay -Sua --noconfirm --cleanafter --ignore gcc14,gcc14-libs,repo-kernel,repo-dep' "$SUDO_TEST_LOG" ||
  fail "real omarchy-update-aur-pkgs did not invoke yay with expected ignore list when TMPDIR vanished" "$(<"$SUDO_TEST_LOG")"
grep -Fxq 'step:omarchy-update-boot ' "$SUDO_TEST_LOG" ||
  fail "omarchy-update skipped omarchy-update-boot when cache mktemp failed" "$(<"$SUDO_TEST_LOG")"
aur_failed_msg=$(jq -er '."update.aurFailed"' "$catalog")
aur_failed_msg="${aur_failed_msg//%1/\'omarchy update aur pkgs\'}"
if grep -Fq "$aur_failed_msg" "$boundary_tmp/output"; then
  fail "omarchy-update reported AUR failure when real omarchy-update-aur-pkgs succeeded without TMPDIR" "$(<"$boundary_tmp/output")"
fi
pass "nonexistent TMPDIR before AUR phase still runs real omarchy-update-aur-pkgs and omarchy-update-boot"
