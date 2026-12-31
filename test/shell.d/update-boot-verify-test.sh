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
sed -i "s|/usr/lib/limine/limine-common-functions|$tmp/limine-functions|g" "$SUDO_TEST_ROOT/bin/omarchy-update"
cat >"$tmp/limine-functions" <<'SH'
load_config() { ESP_PATH=/efi; }
check_boot_partition() { [[ $1 == "${TEST_MOUNTED_ESP:-/efi}" ]]; }
SH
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

# x86 and plain aarch64 on Limine: the mount check needs root, but the final
# boot check skips even a failing platform entrypoint on disk.
for platform in x86 aarch64; do
  run_update "$platform" "$tmp/failing"
  (( status == 0 )) || fail "$platform: an update reports success" "status $status: $(cat "$tmp/err")"
  [[ ! -e $tmp/boot-ran ]] || fail "$platform: no boot-package entrypoint runs" "$(cat "$tmp/boot-ran")"
  grep -q '^sudo /usr/bin/bash .*limine-functions' "$SUDO_TEST_LOG" || fail "$platform: mount check runs as root" "$(cat "$SUDO_TEST_LOG")"
  ! grep -q 'omarchy-lifecycle-dispatch' "$SUDO_TEST_LOG" || fail "$platform: no platform verification runs" "$(cat "$SUDO_TEST_LOG")"
  ! grep -q 'omarchy-boot-sync' "$SUDO_TEST_LOG" || fail "$platform: Limine does not run omarchy-boot-sync verify" "$(cat "$SUDO_TEST_LOG")"
  [[ ! -s $tmp/err ]] || fail "$platform: the boot check prints nothing" "$(cat "$tmp/err")"
  reboot_offered || fail "$platform: the reboot is offered" "$(cat "$SUDO_TEST_LOG")"
done
pass "x86 and plain aarch64 Limine updates check the mount before offering a reboot"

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
grep -q 'the boot files do not match' "$tmp/err" && grep -q 'The update is not finished' "$tmp/err" ||
  fail "apple: a failed verification says why, and that the update is not finished" "$(cat "$tmp/err")"
! grep -q 'Something went wrong during the update' "$tmp/out" "$tmp/err" || fail "apple: a failed verification is not reported as a crash"
pass "apple: a failed verification fails the update, explained, with no reboot offered"

# A Mac without the boot package at all predates it: the update warns that its
# boot files were not verified and finishes without running a platform entrypoint.
run_update aarch64-apple "$tmp/none"
(( status == 0 )) && reboot_offered || fail "apple without the boot package: the update finishes and offers the reboot" "status $status: $(cat "$tmp/err")"
grep -q 'update-verify on aarch64-apple needs omarchy-mac-boot' "$tmp/err" && grep -q 'The boot files were not verified' "$tmp/err" ||
  fail "apple without the boot package: the update says the boot files were not verified" "$(cat "$tmp/err")"
! grep -q 'omarchy-lifecycle-dispatch' "$SUDO_TEST_LOG" || fail "apple without the boot package: no platform verification runs"
pass "apple: without the boot package the update warns that the boot files were not verified"

# A boot package from before update-verify is one package update away.
run_update aarch64-apple "$tmp/older"
(( status == 1 )) && ! reboot_offered || fail "apple: a boot package without update-verify fails the update" "status $status: $(cat "$tmp/err")"
grep -q 'which omarchy-mac-boot 20260921-10 does not provide; update omarchy-mac-boot' "$tmp/err" ||
  fail "apple: a boot package without update-verify is named with its version" "$(cat "$tmp/err")"
pass "apple: a boot package without update-verify fails the update and asks for its update"

# After promotion only --managed still lists Limine as a fallback.
for command in omarchy-boot-backend omarchy-cmd-present omarchy-hw-aarch64-apple; do
  ln -sfn "$ROOT/bin/$command" "$SUDO_TEST_ROOT/bin/$command"
done
ln -s /usr/bin/true "$SUDO_TEST_ROOT/bin/limine-entry-tool"
export OMARCHY_BOOT_STORE="$tmp/store" OMARCHY_BOOT_SYSTEMD_MARKER="$tmp/marker"
export OMARCHY_BOOT_PACMAN_HOOKS="$tmp/hooks"
mkdir -p "$OMARCHY_BOOT_STORE" "$OMARCHY_BOOT_PACMAN_HOOKS"
echo 'phase=promoted' >"$OMARCHY_BOOT_STORE/state"
TEST_MOUNTED_ESP=/boot run_update x86 "$tmp/none"
auth=$(at 'sudo true') && probe=$(at 'sudo /usr/bin/bash ') && (( status == 1 && auth < probe )) &&
  ! grep -qE '^step:omarchy-(snapshot|update-(pkg-prune|keyring|system-pkgs))' "$SUDO_TEST_LOG" && ! reboot_offered ||
  fail "an unmounted Limine partition must stop the update before snapshot and package changes" "$(cat "$SUDO_TEST_LOG")"
grep -qF -- "$(omarchy-i18n update.limineBootMount)" "$tmp/err" || fail "the update explains the missing boot mount" "$(cat "$tmp/err")"
TEST_MOUNTED_ESP=/efi run_update x86 "$tmp/none" systemd-boot 1
(( status == 1 )) && ! reboot_offered && grep -qx 'sudo omarchy-boot-sync verify' "$SUDO_TEST_LOG" ||
  fail "a mounted Limine fallback still requires systemd-boot verification" "$(cat "$SUDO_TEST_LOG")"
rm "$OMARCHY_BOOT_STORE/state"
TEST_MOUNTED_ESP=/efi run_update x86 "$tmp/none"
(( status == 0 )) && reboot_offered || fail "a mounted Limine partition allows the update" "$(cat "$tmp/err")"
pass "updates require the boot partition configured by Limine"
