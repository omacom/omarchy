#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"
source "$SHELL_TEST_DIR/fixtures/sudo-boundary-test.sh"

# omarchy update's boot check through the real omarchy-update-boot, dispatcher
# and platform detector, inside the sudo boundary fixture: every other update
# step is a stub that records itself, and sudo records its arguments. A fake
# boot package's update-verify records itself and exits with the status it is
# given.
require_platform_fixtures "omarchy update's boot check on platform fixtures"

copy_boundary_file bin/omarchy-update
sed -i "s#/tmp/omarchy-update\.log#$boundary_tmp/update.log#g" "$SUDO_TEST_ROOT/bin/omarchy-update"
rm "$SUDO_TEST_ROOT/bin/omarchy-update-boot"
for command in omarchy-update-boot omarchy-lifecycle-dispatch omarchy-hw-platform; do
  ln -sfn "$ROOT/bin/$command" "$SUDO_TEST_ROOT/bin/$command"
done
export OMARCHY_UPDATE_LOGGED=1

tmp=$boundary_tmp/boot
mkdir -p "$tmp"
for platform in aarch64-apple aarch64 x86; do
  fake_platform "$tmp/$platform" "$platform"
done

# A lifecycle root whose update-verify exits with $2.
boot_package() {
  local lifecycle=$1 verify=$2
  rm -rf "$lifecycle"
  mkdir -p "$lifecycle/usr/lib/omarchy/mac-boot"
  printf '#!/bin/bash\necho update-verify >>%q\necho "the boot files do not match" >&2\nexit %s\n' "$tmp/boot-ran" "$verify" \
    >"$lifecycle/usr/lib/omarchy/mac-boot/update-verify"
  chmod 755 "$lifecycle"/usr/lib/omarchy/mac-boot/*
  chmod -R go-w "$lifecycle"
}
boot_package "$tmp/passing" 0
boot_package "$tmp/failing" 9
boot_package "$tmp/unverified" 1
mkdir -p "$tmp/none" "$tmp/older/usr/lib/omarchy/mac-boot" "$tmp/older/var/lib/pacman/local/omarchy-mac-boot-20260921-10"

# omarchy update -y on platform $1 with the boot package in lifecycle root $2.
# The platform's uname goes beside the stubbed steps, first on the PATH.
run_update() {
  local platform=$1 lifecycle=$2 backend=${3:-limine} sync_fail=${4:-0} backend_fail=${5:-0}
  reset_boundary
  rm -f "$tmp/boot-ran"
  /usr/bin/cp "$tmp/$platform/bin/uname" "$SUDO_TEST_ROOT/bin/uname"
  status=0
  SUDO_TEST_BOOT_BACKEND="$backend" SUDO_TEST_BOOT_SYNC_FAIL="$sync_fail" SUDO_TEST_BOOT_BACKEND_FAIL="$backend_fail" \
    OMARCHY_PROC_ROOT="$tmp/$platform/proc" OMARCHY_LIFECYCLE_ROOT="$lifecycle" \
    "$SUDO_TEST_ROOT/bin/omarchy-update" -y >"$tmp/out" 2>"$tmp/err" || status=$?
}

# The line number of the first event in the sudo log that starts with $1.
at() {
  grep -n -m 1 -F -- "$1" "$SUDO_TEST_LOG" | cut -d: -f1
}

reboot_offered() {
  grep -q '^step:omarchy-update-restart --reboot-only' "$SUDO_TEST_LOG"
}

# x86 and plain aarch64 on Limine: the boot check is a no-op, even with a
# failing boot-package entrypoint on disk, and nothing asks for root.
for platform in x86 aarch64; do
  run_update "$platform" "$tmp/failing"
  (( status == 0 )) || fail "$platform: an update reports success" "status $status: $(cat "$tmp/err")"
  [[ ! -e $tmp/boot-ran ]] || fail "$platform: no boot-package entrypoint runs" "$(cat "$tmp/boot-ran")"
  ! grep -q 'omarchy-lifecycle-dispatch' "$SUDO_TEST_LOG" || fail "$platform: the boot check asks for no root" "$(cat "$SUDO_TEST_LOG")"
  ! grep -q 'omarchy-boot-sync' "$SUDO_TEST_LOG" || fail "$platform: Limine does not run omarchy-boot-sync verify" "$(cat "$SUDO_TEST_LOG")"
  [[ ! -s $tmp/err ]] || fail "$platform: the boot check prints nothing" "$(cat "$tmp/err")"
  reboot_offered || fail "$platform: the reboot is offered" "$(cat "$SUDO_TEST_LOG")"
done
pass "x86 and plain aarch64 Limine updates are unchanged: no boot check runs, nothing asks for root and the reboot is offered"

# x86 and plain aarch64 on systemd-boot: omarchy-update-boot verifies the boot
# images as root after AUR under the update's single authorization, and blocks
# the reboot prompt when verification fails.
cat >"$SUDO_TEST_ROOT/bin/omarchy-boot-sync" <<'STUB'
#!/bin/bash
printf 'boot-sync:%s\n' "$*" >>"$SUDO_TEST_LOG"
if [[ ${SUDO_TEST_BOOT_SYNC_FAIL:-0} == "1" ]]; then
  echo "The boot image for linux-omarchy is 7.3.10, but 7.4.0 is installed" >&2
  exit 1
fi
STUB
chmod +x "$SUDO_TEST_ROOT/bin/omarchy-boot-sync"

for platform in x86 aarch64; do
  run_update "$platform" "$tmp/failing" systemd-boot 0
  (( status == 0 )) || fail "$platform systemd-boot: passing verify reports success" "status $status: $(cat "$tmp/err")"
  grep -qx 'sudo omarchy-boot-sync verify' "$SUDO_TEST_LOG" ||
    fail "$platform systemd-boot: verify runs via sudo" "$(cat "$SUDO_TEST_LOG")"
  aur=$(at 'step:omarchy-update-aur-pkgs') verify=$(at 'sudo omarchy-boot-sync verify') hook=$(at 'step:omarchy-hook post-update')
  [[ -n $aur && -n $verify && -n $hook ]] && (( hook < aur && aur < verify )) ||
    fail "$platform systemd-boot: verify follows AUR" "$(cat "$SUDO_TEST_LOG")"
  ! grep -q '^sudo -k$' "$SUDO_TEST_LOG" ||
    fail "$platform systemd-boot: verify shares the update's authorization" "$(cat "$SUDO_TEST_LOG")"
  reboot_offered || fail "$platform systemd-boot: passing verify offers the reboot" "$(cat "$SUDO_TEST_LOG")"

  run_update "$platform" "$tmp/failing" systemd-boot 1
  (( status == 1 )) || fail "$platform systemd-boot: failing verify fails the update" "status $status: $(cat "$tmp/err")"
  ! reboot_offered || fail "$platform systemd-boot: failing verify offers no reboot" "$(cat "$SUDO_TEST_LOG")"
  grep -q '^step:omarchy-update-stay-awake stop' "$SUDO_TEST_LOG" ||
    fail "$platform systemd-boot: Stay Awake is released after failed verify" "$(cat "$SUDO_TEST_LOG")"
  grep -q 'The boot image for linux-omarchy is 7.3.10' "$tmp/err" &&
    grep -qF -- "$("$SUDO_TEST_ROOT/bin/omarchy-i18n" update.bootUnverified "omarchy update")" "$tmp/err" ||
    fail "$platform systemd-boot: failing verify explains why without offering a reboot" "$(cat "$tmp/err")"
done
pass "x86 and plain aarch64 systemd-boot updates verify boot images after AUR and block reboot on failure"

# A machine on a dual-loader systemd-boot trial (omarchy-boot-backend --managed
# prints limine + systemd-boot) still verifies systemd-boot before rebooting.
run_update x86 "$tmp/failing" $'limine\nsystemd-boot' 0
(( status == 0 )) && reboot_offered || fail "x86 dual-loader trial: passing verify offers reboot" "status $status: $(cat "$tmp/err")"
grep -qx 'sudo omarchy-boot-sync verify' "$SUDO_TEST_LOG" ||
  fail "x86 dual-loader trial: verify runs via sudo" "$(cat "$SUDO_TEST_LOG")"
run_update x86 "$tmp/failing" $'limine\nsystemd-boot' 1
(( status == 1 )) && ! reboot_offered || fail "x86 dual-loader trial: failing verify blocks reboot" "status $status: $(cat "$tmp/err")"
pass "dual-loader systemd-boot trial verifies boot images before offering a reboot"

# The channel switch logs its full package upgrade before handing off to the updater.
echo "omarchy-boot-rebuild: pacman install hook failed" >"$boundary_tmp/update.log"
run_update x86 "$tmp/failing" systemd-boot 0
(( status == 1 )) && ! reboot_offered || fail "a failed rebuild before the channel handoff must block reboot" "$(cat "$tmp/err")"
pass "a failed rebuild during the channel switch blocks reboot"

# After a channel switch fails a same-version rebuild, a retry with a fresh log
# and no kernel rebuild must keep initramfs-warning and still refuse reboot even
# when omarchy-boot-sync verify passes on the unchanged kernel version.
ln -sfn "$ROOT/bin/omarchy-update-analyze-logs" "$SUDO_TEST_ROOT/bin/omarchy-update-analyze-logs"
ln -sfn "$ROOT/bin/omarchy-update-restart" "$SUDO_TEST_ROOT/bin/omarchy-update-restart"
cat >"$SUDO_TEST_ROOT/bin/omarchy-hw-aarch64-apple" <<'STUB'
#!/bin/bash
exit 1
STUB
cat >"$SUDO_TEST_ROOT/bin/gum" <<'STUB'
#!/bin/bash
printf 'step:gum %s\n' "$*" >>"$SUDO_TEST_LOG"
exit 1
STUB
cat >"$SUDO_TEST_ROOT/bin/omarchy-system" <<'STUB'
#!/bin/bash
printf 'step:omarchy-system %s\n' "$*" >>"$SUDO_TEST_LOG"
exit 0
STUB
chmod +x "$SUDO_TEST_ROOT/bin/omarchy-hw-aarch64-apple" "$SUDO_TEST_ROOT/bin/gum" "$SUDO_TEST_ROOT/bin/omarchy-system"
rm -f "$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning" "$XDG_STATE_HOME/omarchy/initramfs-warning" \
  "$OMARCHY_SYSTEM_STATE_DIR/boot-unverified" "$XDG_STATE_HOME/omarchy/boot-unverified"
echo "omarchy-boot-rebuild: pacman install hook failed" >"$boundary_tmp/update.log"
OMARCHY_KERNEL_MODULES_PATH="$tmp/no-mods" run_update x86 "$tmp/failing" systemd-boot 0
(( status == 1 )) || fail "channel switch rebuild failure must fail first pass" "status $status"
[[ -f $OMARCHY_SYSTEM_STATE_DIR/initramfs-warning ]] ||
  fail "channel switch rebuild failure did not persist initramfs-warning"
: >"$boundary_tmp/update.log"
OMARCHY_KERNEL_MODULES_PATH="$tmp/no-mods" run_update x86 "$tmp/failing" systemd-boot 0
(( status == 0 )) || fail "retry update after channel switch failed unexpectedly" "status $status: $(cat "$tmp/err")"
[[ -f $OMARCHY_SYSTEM_STATE_DIR/initramfs-warning ]] ||
  fail "retry without a rebuild cleared initramfs-warning from the failed channel switch"
[[ ! -e $OMARCHY_SYSTEM_STATE_DIR/boot-unverified && ! -e $XDG_STATE_HOME/omarchy/boot-unverified ]] ||
  fail "retry with passing verify did not clear boot-unverified"
! grep -qE '^step:(gum|omarchy-system)' "$SUDO_TEST_LOG" && ! grep -q 'reboot' "$tmp/out" ||
  fail "retry offered a reboot despite unresolved channel-switch rebuild failure" "$(cat "$SUDO_TEST_LOG" "$tmp/out")"
grep -qF -- "$("$SUDO_TEST_ROOT/bin/omarchy-i18n" update.bootUnverified "omarchy update")" "$tmp/err" ||
  fail "retry did not warn that boot images are still unverified" "$(cat "$tmp/err")"

# If the hook dies before its EXIT trap, only pacman reports the failure.
rm -f "$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning"
printf '%s\n' '(4/9) Updating Omarchy boot images...' 'error: command failed to execute correctly' >"$boundary_tmp/update.log"
OMARCHY_KERNEL_MODULES_PATH="$tmp/no-mods" run_update x86 "$tmp/failing" systemd-boot 0
[[ -s $OMARCHY_SYSTEM_STATE_DIR/initramfs-warning ]] &&
  grep -qF -- "$("$SUDO_TEST_ROOT/bin/omarchy-i18n" update.bootUnverified "omarchy update")" "$tmp/err" ||
  fail "the channel switch lost a failed boot hook reported only by pacman" "$(cat "$tmp/out" "$tmp/err")"
rm -f "$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning" "$XDG_STATE_HOME/omarchy/initramfs-warning" \
  "$SUDO_TEST_ROOT/bin/omarchy-hw-aarch64-apple" "$SUDO_TEST_ROOT/bin/gum" "$SUDO_TEST_ROOT/bin/omarchy-system"
ln -sfn test-step "$SUDO_TEST_ROOT/bin/omarchy-update-analyze-logs"
ln -sfn test-step "$SUDO_TEST_ROOT/bin/omarchy-update-restart"
pass "a failed rebuild during a channel switch persists initramfs-warning across retries without a rebuild"

# A firmware update can leave the kernel version unchanged even when its rebuild failed.
rm -f "$SUDO_TEST_ROOT/bin/omarchy-update-aur-pkgs"
cat >"$SUDO_TEST_ROOT/bin/omarchy-update-aur-pkgs" <<'STUB'
#!/bin/bash
[[ ${1:-} == "--pending" ]] && exit 0
printf '%s\r\n' "$HOOK_FAILURE" >>"$SUDO_TEST_ROOT/../update.log"
STUB
chmod +x "$SUDO_TEST_ROOT/bin/omarchy-update-aur-pkgs"
for failure in "omarchy-boot-rebuild: pacman install hook failed" "omarchy-boot-sync-initcpio: pacman hook failed"; do
  : >"$boundary_tmp/update.log"
  HOOK_FAILURE=$failure run_update x86 "$tmp/failing" systemd-boot 0
  (( status == 1 )) && ! reboot_offered || fail "a failed rebuild must block reboot even when the existing images verify" "$failure"
done
: >"$boundary_tmp/update.log"
pass "a failed rebuild during AUR blocks reboot despite a matching kernel version"

# Expiring the sudo cache during AUR forces omarchy-update to re-authenticate
# before omarchy-update-boot on systemd-boot, not just on platform lifecycle hooks.
rm -f "$SUDO_TEST_ROOT/bin/omarchy-update-aur-pkgs"
cat >"$SUDO_TEST_ROOT/bin/omarchy-update-aur-pkgs" <<'STUB'
#!/bin/bash
printf 'step:omarchy-update-aur-pkgs %s\n' "$*" >>"$SUDO_TEST_LOG"
[[ ${1:-} == "--pending" ]] && exit 0
/usr/bin/rm -f "$SUDO_TEST_CACHE"
STUB
chmod +x "$SUDO_TEST_ROOT/bin/omarchy-update-aur-pkgs"
run_update x86 "$tmp/failing" systemd-boot 0
(( status == 0 )) || fail "x86 systemd-boot reauth: update failed" "status $status: $(cat "$tmp/err")"
python3 - "$SUDO_TEST_LOG" <<'PY' || fail "x86 systemd-boot reauth: did not reauthorize before omarchy-boot-sync verify" "$(cat "$SUDO_TEST_LOG")"
import sys
lines = open(sys.argv[1]).read().splitlines()
aur = lines.index('step:omarchy-update-aur-pkgs ')
verify = lines.index('sudo omarchy-boot-sync verify')
between = lines[aur + 1:verify]
assert 'sudo -n true' in between, between
assert 'sudo true' in between, between
PY
ln -sfn test-step "$SUDO_TEST_ROOT/bin/omarchy-update-aur-pkgs"
pass "x86 systemd-boot reauthorizes before omarchy-boot-sync verify when sudo cache expires during AUR"

# A failing or unexpected boot backend detection fails closed instead of
# silently skipping verification and offering a reboot.
run_update x86 "$tmp/failing" limine 0 1
(( status == 1 )) && ! reboot_offered ||
  fail "x86 backend detection failure: update must fail without offering a reboot" "status $status: $(cat "$tmp/err")"
run_update x86 "$tmp/failing" bogus 0 0
(( status == 1 )) && ! reboot_offered ||
  fail "x86 unexpected boot backend: update must fail without offering a reboot" "status $status: $(cat "$tmp/err")"
pass "failed or unexpected boot backend detection fails verification closed without offering a reboot"

# Apple: verify runs once the last package step, AUR, is done, under the
# update's one authorization, before the reboot offer.
run_update aarch64-apple "$tmp/passing"
(( status == 0 )) || fail "apple: an update whose boot check passes reports success" "status $status: $(cat "$tmp/err")"
[[ $(cat "$tmp/boot-ran") == "update-verify" ]] || fail "apple: verify runs once" "$(cat "$tmp/boot-ran")"
aur=$(at 'step:omarchy-update-aur-pkgs') verify=$(at 'sudo omarchy-lifecycle-dispatch update-verify') hook=$(at 'step:omarchy-hook post-update')
[[ -n $aur && -n $verify && -n $hook ]] && (( hook < aur && aur < verify )) ||
  fail "apple: verify follows AUR" "$(cat "$SUDO_TEST_LOG")"
! grep -q '^sudo -k$' "$SUDO_TEST_LOG" ||
  fail "apple: verification shares the update's authorization" "$(cat "$SUDO_TEST_LOG")"
reboot_offered || fail "apple: a verified update offers the reboot"
pass "apple: verify runs as root through the boot package, and a verified update offers the reboot"

# omarchy-update-boot takes no operation, so a caller still asking for a
# preflight is a usage error rather than a verification.
status=0
"$SUDO_TEST_ROOT/bin/omarchy-update-boot" preflight >/dev/null 2>&1 || status=$?
(( status == 2 )) || fail "omarchy-update-boot refuses an argument" "status $status"
pass "omarchy-update-boot refuses an argument"

# A failed verification lets the update finish its remaining steps, then fails
# it without offering the reboot.
run_update aarch64-apple "$tmp/unverified"
(( status == 1 )) || fail "apple: a failed verification fails the update" "status $status: $(cat "$tmp/err")"
! reboot_offered || fail "apple: a failed verification offers no reboot"
grep -q '^step:omarchy-update-stay-awake stop' "$SUDO_TEST_LOG" ||
  fail "apple: after a failed verification Stay Awake is released" "$(cat "$SUDO_TEST_LOG")"
grep -q 'the boot files do not match' "$tmp/err" &&
  grep -qF -- "$("$SUDO_TEST_ROOT/bin/omarchy-i18n" update.bootUnverified "omarchy update")" "$tmp/err" ||
  fail "apple: a failed verification says why, and that the update is not finished" "$(cat "$tmp/err")"
! grep -qF -- "$("$SUDO_TEST_ROOT/bin/omarchy-i18n" update.failed)" "$tmp/out" "$tmp/err" ||
  fail "apple: a failed verification is not reported as a crash"
rm -f "$OMARCHY_SYSTEM_STATE_DIR/boot-unverified" "$XDG_STATE_HOME/omarchy/boot-unverified"
pass "apple: a failed verification fails the update, explained, with no reboot offered"

# A Mac without the boot package at all predates it: the update warns that its
# boot files were not verified and finishes, asking for no root.
run_update aarch64-apple "$tmp/none"
(( status == 0 )) && reboot_offered || fail "apple without the boot package: the update finishes and offers the reboot" "status $status: $(cat "$tmp/err")"
grep -q 'update-verify on aarch64-apple needs omarchy-mac-boot' "$tmp/err" &&
  grep -qF -- "$("$SUDO_TEST_ROOT/bin/omarchy-i18n" update.bootNotVerified)" "$tmp/err" ||
  fail "apple without the boot package: the update says the boot files were not verified" "$(cat "$tmp/err")"
! grep -q 'omarchy-lifecycle-dispatch' "$SUDO_TEST_LOG" || fail "apple without the boot package: nothing asks for root"
pass "apple: without the boot package the update warns that the boot files were not verified"

if OMARCHY_PROC_ROOT="$tmp/aarch64-apple/proc" OMARCHY_LIFECYCLE_ROOT="$tmp/none" OMARCHY_UPDATE_BOOT_SKIPPED_FILE=/dev/full \
  "$SUDO_TEST_ROOT/bin/omarchy-update-boot" 2>"$tmp/err"; then
  fail "a skipped verifier reported success after losing the skip indication"
fi

# A boot package from before update-verify is one package update away.
run_update aarch64-apple "$tmp/older"
(( status == 1 )) && ! reboot_offered || fail "apple: a boot package without update-verify fails the update" "status $status: $(cat "$tmp/err")"
grep -q 'which omarchy-mac-boot 20260921-10 does not provide; update omarchy-mac-boot' "$tmp/err" ||
  fail "apple: a boot package without update-verify is named with its version" "$(cat "$tmp/err")"
pass "apple: a boot package without update-verify fails the update and asks for its update"

# Overlapping Apple Silicon updates: an earlier passing verifier must not erase
# a newer shared boot-unverified marker written while it ran, whether no marker
# existed before or a prior marker was atomically replaced.
rm -rf "$tmp/raced"
mkdir -p "$tmp/raced/usr/lib/omarchy/mac-boot"
cat >"$tmp/raced/usr/lib/omarchy/mac-boot/update-verify" <<EOF
#!/bin/bash
marker=${OMARCHY_SYSTEM_STATE_DIR@Q}/boot-unverified
tmp_marker=\$(mktemp ${OMARCHY_SYSTEM_STATE_DIR@Q}/.boot-unverified.race.XXXXXX)
chmod 0644 "\$tmp_marker"
mv -f "\$tmp_marker" "\$marker"
exit 0
EOF
chmod 755 "$tmp/raced/usr/lib/omarchy/mac-boot/update-verify"
chmod -R go-w "$tmp/raced"

rm -f "$OMARCHY_SYSTEM_STATE_DIR/boot-unverified" "$XDG_STATE_HOME/omarchy/boot-unverified"
run_update aarch64-apple "$tmp/raced"
(( status == 1 )) && ! reboot_offered ||
  fail "apple race (initially absent): update must refuse reboot when a newer boot-unverified marker exists" "status $status: $(cat "$tmp/err")"
[[ -f $OMARCHY_SYSTEM_STATE_DIR/boot-unverified ]] ||
  fail "apple race (initially absent): passing update erased concurrent boot-unverified marker"

run_update aarch64-apple "$tmp/raced"
(( status == 1 )) && ! reboot_offered ||
  fail "apple race (replaced marker): update must refuse reboot when a newer boot-unverified marker exists" "status $status: $(cat "$tmp/err")"
[[ -f $OMARCHY_SYSTEM_STATE_DIR/boot-unverified ]] ||
  fail "apple race (replaced marker): passing update erased newly replaced boot-unverified marker"

run_update aarch64-apple "$tmp/passing"
(( status == 0 )) && reboot_offered || fail "apple clean repair: update should succeed and offer reboot" "status $status: $(cat "$tmp/err")"
[[ ! -e $OMARCHY_SYSTEM_STATE_DIR/boot-unverified ]] ||
  fail "apple clean repair: passing update with matching stamp did not clear boot-unverified"
pass "apple: passing verifier preserves concurrent boot-unverified failures, refuses reboot, and clears stale ones"

# If omarchy-mac-boot disappears between the pre-auth check and omarchy-update-boot,
# the skipped check must NOT clear an existing boot-unverified marker or offer a reboot.
rm -rf "$tmp/vanishing"
mkdir -p "$tmp/vanishing/usr/lib/omarchy/mac-boot"
printf '#!/bin/bash\nexit 0\n' >"$tmp/vanishing/usr/lib/omarchy/mac-boot/update-verify"
chmod 755 "$tmp/vanishing/usr/lib/omarchy/mac-boot/update-verify"
chmod -R go-w "$tmp/vanishing"
mkdir -p "$OMARCHY_SYSTEM_STATE_DIR"
: >"$OMARCHY_SYSTEM_STATE_DIR/boot-unverified"
rm -f "$SUDO_TEST_ROOT/bin/omarchy-update-boot"
cat >"$SUDO_TEST_ROOT/bin/omarchy-update-boot" <<EOF
#!/bin/bash
rm -rf ${tmp@Q}/vanishing/usr/lib/omarchy/mac-boot
exec ${ROOT@Q}/bin/omarchy-update-boot "\$@"
EOF
chmod +x "$SUDO_TEST_ROOT/bin/omarchy-update-boot"
run_update aarch64-apple "$tmp/vanishing"
ln -sfn "$ROOT/bin/omarchy-update-boot" "$SUDO_TEST_ROOT/bin/omarchy-update-boot"
(( status == 0 )) && ! reboot_offered && [[ -f $OMARCHY_SYSTEM_STATE_DIR/boot-unverified ]] ||
  fail "apple: skipped check after package removal cleared boot-unverified, failed, or offered reboot" "status $status: $(cat "$tmp/err")"
rm -f "$OMARCHY_SYSTEM_STATE_DIR/boot-unverified"
pass "apple: a verifier removed mid-update finishes without clearing boot-unverified or offering a reboot"

# Exercise the sudo publication path against the fixture's shared directory.
sed -i "s|/var/lib/omarchy|$OMARCHY_SYSTEM_STATE_DIR|g" "$SUDO_TEST_ROOT/bin/omarchy-update"
for outcome in 1 0; do
  boot_package "$tmp/expired" "$outcome"
  sed -i '2i rm -f "$SUDO_TEST_CACHE"' "$tmp/expired/usr/lib/omarchy/mac-boot/update-verify"
  OMARCHY_SYSTEM_STATE_DIR="" run_update aarch64-apple "$tmp/expired"
  if (( outcome )); then
    (( status == 1 )) && [[ -f $OMARCHY_SYSTEM_STATE_DIR/boot-unverified ]] ||
      fail "expired authorization left a failed verifier invisible to other accounts"
  else
    (( status == 0 )) && [[ ! -e $OMARCHY_SYSTEM_STATE_DIR/boot-unverified ]] ||
      fail "expired authorization left a shared failure after repair"
  fi
done
pass "apple: a verifier that outlives authorization can publish both failure and repair"

# If expired sudo re-authorization before omarchy-update-boot is cancelled after
# package changes, a persistent boot-unverified warning must be recorded.
rm -f "$OMARCHY_SYSTEM_STATE_DIR/boot-unverified" "$XDG_STATE_HOME/omarchy/boot-unverified"
rm -f "$SUDO_TEST_ROOT/bin/omarchy-update-aur-pkgs"
cat >"$SUDO_TEST_ROOT/bin/omarchy-update-aur-pkgs" <<'STUB'
#!/bin/bash
[[ ${1:-} != "--pending" ]] || exit 1
exit 0
STUB
chmod +x "$SUDO_TEST_ROOT/bin/omarchy-update-aur-pkgs"
rm -f "$SUDO_TEST_ROOT/bin/omarchy-update-mise"
cat >"$SUDO_TEST_ROOT/bin/omarchy-update-mise" <<'STUB'
#!/bin/bash
/usr/bin/rm -f "$SUDO_TEST_CACHE"
: >"$SUDO_TEST_ROOT/fail-reauth"
STUB
chmod +x "$SUDO_TEST_ROOT/bin/omarchy-update-mise"
rm -f "$SUDO_TEST_ROOT/bin/sudo"
cat >"$SUDO_TEST_ROOT/bin/sudo" <<'STUB'
#!/bin/bash
if [[ -e $SUDO_TEST_ROOT/fail-reauth && $* == "true" && ! -e $SUDO_TEST_CACHE ]]; then
  exit 1
fi
exec "$SUDO_TEST_ROOT/mock/sudo" "$@"
STUB
chmod +x "$SUDO_TEST_ROOT/bin/sudo"
rm -f "$SUDO_TEST_ROOT/fail-reauth"
OMARCHY_SYSTEM_STATE_DIR="" run_update aarch64-apple "$tmp/passing"
(( status == 1 )) && ! reboot_offered && [[ -f $XDG_STATE_HOME/omarchy/boot-unverified ]] ||
  fail "apple: cancelled re-auth before boot verify left no persistent boot-unverified warning" "status $status: $(cat "$tmp/err")"
rm -f "$XDG_STATE_HOME/omarchy/boot-unverified" "$SUDO_TEST_ROOT/fail-reauth"
pass "apple: cancelled re-authorization before boot verify records a persistent boot-unverified warning"

# If mktemp fails (e.g. full /tmp or invalid TMPDIR) during boot verification,
# omarchy-update must still persist boot-unverified instead of exiting early.
rm -f "$OMARCHY_SYSTEM_STATE_DIR/boot-unverified" "$XDG_STATE_HOME/omarchy/boot-unverified"
rm -f "$SUDO_TEST_ROOT/bin/omarchy-update-mise"
ln -s test-step "$SUDO_TEST_ROOT/bin/omarchy-update-mise"
cat >"$SUDO_TEST_ROOT/bin/mktemp" <<'STUB'
#!/bin/bash
if (( $# == 0 )); then
  exit 1
fi
exec /usr/bin/mktemp "$@"
STUB
chmod +x "$SUDO_TEST_ROOT/bin/mktemp"
run_update aarch64-apple "$tmp/passing"
rm -f "$SUDO_TEST_ROOT/bin/mktemp"
(( status == 1 )) && ! reboot_offered && [[ -f $OMARCHY_SYSTEM_STATE_DIR/boot-unverified ]] ||
  fail "apple: mktemp failure during boot verify left no boot-unverified marker" "status $status: $(cat "$tmp/err")"
rm -f "$OMARCHY_SYSTEM_STATE_DIR/boot-unverified"
pass "apple: mktemp failure during boot verify persists boot-unverified instead of aborting silently"

# When boot verification passes but clearing a pre-existing shared boot-unverified
# marker fails (e.g. cancelled authorization or unwritable marker), keep reboot
# blocked without falsely exiting 1 or emitting fail=boot.
mkdir -p "$tmp/ro-system/.boot-unverified.lock"
: >"$tmp/ro-system/boot-unverified"
events_file="$tmp/clear-fail.events"
: >"$events_file"
OMARCHY_SYSTEM_STATE_DIR="$tmp/ro-system" OMARCHY_UPDATE_EVENTS_FILE="$events_file" run_update aarch64-apple "$tmp/passing"
rm -rf "$tmp/ro-system"
(( status == 0 )) && ! reboot_offered && ! grep -qx 'fail=boot' "$events_file" && grep -qx 'done' "$events_file" ||
  fail "apple: unwritable shared boot-unverified marker falsely reported verification failure" "status=$status events=$(cat "$events_file") err=$(cat "$tmp/err")"
pass "apple: passing boot verification with an unclearable shared marker blocks reboot without reporting fail=boot"

# If another admin replaces the shared boot-unverified marker while verification
# runs and clearing subsequently fails (e.g. cancelled sudo renewal), the update
# must still fail closed with fail=boot and exit 1 instead of exiting 0.
mkdir -p "$tmp/ro-replaced/.boot-unverified.lock" "$tmp/passing-replace/usr/lib/omarchy/mac-boot"
: >"$tmp/ro-replaced/boot-unverified"
cat >"$tmp/passing-replace/usr/lib/omarchy/mac-boot/update-verify" <<STUB
#!/bin/bash
tmp_marker=\$(mktemp "$tmp/ro-replaced/.boot-unverified.XXXXXX")
mv -f "\$tmp_marker" "$tmp/ro-replaced/boot-unverified"
echo update-verify >"$tmp/boot-ran"
STUB
chmod 755 "$tmp/passing-replace/usr/lib/omarchy/mac-boot/update-verify"
chmod -R go-w "$tmp/passing-replace"
events_file="$tmp/clear-replaced.events"
: >"$events_file"
OMARCHY_SYSTEM_STATE_DIR="$tmp/ro-replaced" OMARCHY_UPDATE_EVENTS_FILE="$events_file" run_update aarch64-apple "$tmp/passing-replace"
rm -rf "$tmp/ro-replaced" "$tmp/passing-replace"
(( status == 1 )) && ! reboot_offered && grep -qx 'fail=boot' "$events_file" && ! grep -qx 'done' "$events_file" ||
  fail "apple: unclearable replaced boot-unverified marker exited 0 instead of failing closed" "status=$status events=$(cat "$events_file") err=$(cat "$tmp/err")"
pass "apple: a newer concurrent shared boot-unverified marker still fails closed when clearing fails"
