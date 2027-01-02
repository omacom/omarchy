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
cat >"$SUDO_TEST_ROOT/bin/omarchy-boot-rebuild" <<'SH'
#!/bin/bash
exit "${TEST_RECOVERY_STATUS:-0}"
SH
cat >"$SUDO_TEST_ROOT/bin/findmnt" <<'SH'
#!/bin/bash
echo "${TEST_ROOT_FSTYPE:-btrfs}"
SH
chmod +x "$SUDO_TEST_ROOT/bin/omarchy-boot-rebuild" "$SUDO_TEST_ROOT/bin/findmnt"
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

# Without managed boot loaders: the boot check is a no-op, even with a
# failing boot-package entrypoint on disk, and nothing asks for root.
for platform in x86 aarch64; do
  backend=none
  run_update "$platform" "$tmp/failing" "$backend"
  ! grep -q 'sudo omarchy-boot-rebuild' "$SUDO_TEST_LOG" || fail "$platform: no Limine recovery" "$(cat "$SUDO_TEST_LOG")"
  (( status == 0 )) || fail "$platform: an update reports success" "status $status: $(cat "$tmp/err")"
  [[ ! -e $tmp/boot-ran ]] || fail "$platform: no boot-package entrypoint runs" "$(cat "$tmp/boot-ran")"
  ! grep -q 'omarchy-lifecycle-dispatch' "$SUDO_TEST_LOG" || fail "$platform: the boot check asks for no root" "$(cat "$SUDO_TEST_LOG")"
  ! grep -q 'omarchy-boot-sync' "$SUDO_TEST_LOG" || fail "$platform: Limine does not run omarchy-boot-sync verify" "$(cat "$SUDO_TEST_LOG")"
  [[ ! -s $tmp/err ]] || fail "$platform: the boot check prints nothing" "$(cat "$tmp/err")"
  reboot_offered || fail "$platform: the reboot is offered" "$(cat "$SUDO_TEST_LOG")"
done
pass "machines without managed loaders need no boot check and offer the reboot"

for platform in x86 aarch64; do
  TEST_RECOVERY_STATUS=1 run_update "$platform" "$tmp/failing"
  (( status == 1 )) && ! reboot_offered || fail "$platform: failed Limine recovery blocks the reboot" "$(cat "$tmp/err")"
  recovery=$(at 'sudo omarchy-boot-rebuild --recover-limine') aur=$(at 'step:omarchy-update-aur-pkgs')
  [[ -n $recovery && -n $aur ]] && (( aur < recovery )) ||
    fail "$platform: Limine recovery follows the package steps" "$(cat "$SUDO_TEST_LOG")"
done
pass "Limine recovery on x86 and ARM runs after packages and must succeed before the reboot offer"

for platform in x86 aarch64; do
  TEST_ROOT_FSTYPE=overlay run_update "$platform" "$tmp/failing"
  (( status == 1 )) && ! grep -q 'step:omarchy-update-\(keyring\|system-pkgs\)' "$SUDO_TEST_LOG" && ! reboot_offered ||
    fail "$platform: a Limine snapshot update stops before package steps or reboot" "$(cat "$SUDO_TEST_LOG")"
  ! grep -q '^sudo ' "$SUDO_TEST_LOG" || fail "$platform: the snapshot guard runs before authorization" "$(cat "$SUDO_TEST_LOG")"
  grep -qF -- "$(omarchy-i18n update.limineSnapshot)" "$tmp/err" || fail "the snapshot guard explains how to proceed" "$(cat "$tmp/err")"
  pass "$platform: Limine snapshot updates stop before touching packages and the shared ESP"
done

# After promotion the primary loader changes, but the Limine hooks still
# maintain the fallback on the same EFI partition.
TEST_ROOT_FSTYPE=overlay SUDO_TEST_BOOT_ACTIVE=systemd-boot run_update x86 "$tmp/none" $'limine\nsystemd-boot'
(( status == 1 )) && ! reboot_offered && ! grep -qE '^sudo |^step:omarchy-update-(keyring|system-pkgs)' "$SUDO_TEST_LOG" ||
  fail "a promoted Limine fallback must stop snapshot updates before authorization" "$(cat "$SUDO_TEST_LOG")"
grep -qF -- "$(omarchy-i18n update.limineSnapshot)" "$tmp/err" ||
  fail "a snapshot with a Limine fallback explains the stop" "$(cat "$tmp/err")"
pass "the snapshot guard covers the managed Limine fallback after promotion"

# x86 and plain aarch64 on systemd-boot: omarchy-update-boot verifies the boot
# images as root after AUR under the update's single authorization, and blocks
# the reboot prompt when verification fails.
cat >"$SUDO_TEST_ROOT/bin/omarchy-boot-sync" <<'STUB'
#!/bin/bash
printf 'boot-sync:%s\n' "$*" >>"$SUDO_TEST_LOG"
if [[ ${SUDO_TEST_BOOT_SYNC_FAIL:-0} == "unpublished" ]]; then
  [[ $1 == "sync" ]] || grep -qx 'boot-sync:sync' "$SUDO_TEST_LOG"
  exit $?
fi
if [[ ${SUDO_TEST_BOOT_SYNC_FAIL:-0} == "1" && $1 == "verify" ]]; then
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

# The promoted phase boots systemd-boot but still maintains Limine as a fallback.
for active in limine systemd-boot; do
  SUDO_TEST_BOOT_ACTIVE=$active run_update x86 "$tmp/failing" $'limine\nsystemd-boot' 0
  (( status == 0 )) && reboot_offered || fail "$active active: passing verify offers reboot" "status $status: $(cat "$tmp/err")"
  recovery=$(at 'sudo omarchy-boot-rebuild --recover-limine' || true) verify=$(at 'sudo omarchy-boot-sync verify')
  [[ -n $recovery && -n $verify ]] && (( recovery < verify )) ||
    fail "$active active: Limine recovery precedes systemd-boot verification" "$(cat "$SUDO_TEST_LOG")"
  SUDO_TEST_BOOT_ACTIVE=$active run_update x86 "$tmp/failing" $'limine\nsystemd-boot' unpublished
  (( status == 0 )) && reboot_offered &&
    [[ $(grep '^boot-sync:' "$SUDO_TEST_LOG") == $'boot-sync:verify\nboot-sync:sync\nboot-sync:verify' ]] ||
    fail "$active active: republish an interrupted import and verify again" "$(cat "$SUDO_TEST_LOG")"
  TEST_RECOVERY_STATUS=1 SUDO_TEST_BOOT_ACTIVE=$active run_update x86 "$tmp/failing" $'limine\nsystemd-boot'
  (( status == 1 )) && ! reboot_offered || fail "$active active: failed Limine recovery blocks reboot" "$(cat "$tmp/err")"
  SUDO_TEST_BOOT_ACTIVE=$active run_update x86 "$tmp/failing" $'limine\nsystemd-boot' 1
  (( status == 1 )) && ! reboot_offered || fail "$active active: failing verify blocks reboot" "status $status: $(cat "$tmp/err")"
done
pass "trial and promoted switches verify both boot loaders before offering a reboot"

# The channel switch logs its full package upgrade before handing off to the updater.
echo "omarchy-boot-rebuild: pacman install hook failed" >"$boundary_tmp/update.log"
run_update x86 "$tmp/failing" systemd-boot 0
(( status == 1 )) && ! reboot_offered || fail "a failed rebuild before the channel handoff must block reboot" "$(cat "$tmp/err")"
pass "a failed rebuild during the channel switch blocks reboot"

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
pass "x86 systemd-boot reauthorizes before omarchy-boot-sync verify when sudo cache expires during AUR"

for platform in x86 aarch64; do
  run_update "$platform" "$tmp/failing" limine 0
  (( status == 0 )) || fail "$platform limine reauth: update failed" "status $status: $(cat "$tmp/err")"
  python3 - "$SUDO_TEST_LOG" <<'PY' || fail "$platform limine reauth: did not reauthorize before omarchy-boot-rebuild --recover-limine" "$(cat "$SUDO_TEST_LOG")"
import sys
lines = open(sys.argv[1]).read().splitlines()
aur = lines.index('step:omarchy-update-aur-pkgs ')
verify = lines.index('sudo omarchy-boot-rebuild --recover-limine')
between = lines[aur + 1:verify]
assert 'sudo -n true' in between, between
assert 'sudo true' in between, between
PY
  pass "$platform limine reauthorizes before omarchy-boot-rebuild --recover-limine when sudo cache expires during AUR"
done
ln -sfn test-step "$SUDO_TEST_ROOT/bin/omarchy-update-aur-pkgs"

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
! grep -q "sudo omarchy-boot-rebuild" "$SUDO_TEST_LOG" || fail "Apple boot recovery belongs to its platform package"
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
grep -q 'the boot files do not match' "$tmp/err" && grep -q 'The update is not finished' "$tmp/err" ||
  fail "apple: a failed verification says why, and that the update is not finished" "$(cat "$tmp/err")"
! grep -q 'Something went wrong during the update' "$tmp/out" "$tmp/err" || fail "apple: a failed verification is not reported as a crash"
pass "apple: a failed verification fails the update, explained, with no reboot offered"

# A Mac without the boot package at all predates it: the update warns that its
# boot files were not verified and finishes, asking for no root.
run_update aarch64-apple "$tmp/none"
(( status == 0 )) && reboot_offered || fail "apple without the boot package: the update finishes and offers the reboot" "status $status: $(cat "$tmp/err")"
grep -q 'update-verify on aarch64-apple needs omarchy-mac-boot' "$tmp/err" && grep -q 'The boot files were not verified' "$tmp/err" ||
  fail "apple without the boot package: the update says the boot files were not verified" "$(cat "$tmp/err")"
! grep -q 'omarchy-lifecycle-dispatch' "$SUDO_TEST_LOG" || fail "apple without the boot package: nothing asks for root"
pass "apple: without the boot package the update warns that the boot files were not verified"

# A boot package from before update-verify is one package update away.
run_update aarch64-apple "$tmp/older"
(( status == 1 )) && ! reboot_offered || fail "apple: a boot package without update-verify fails the update" "status $status: $(cat "$tmp/err")"
grep -q 'which omarchy-mac-boot 20260921-10 does not provide; update omarchy-mac-boot' "$tmp/err" ||
  fail "apple: a boot package without update-verify is named with its version" "$(cat "$tmp/err")"
pass "apple: a boot package without update-verify fails the update and asks for its update"
