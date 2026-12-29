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
rm "$SUDO_TEST_ROOT/bin/omarchy-update-boot"
for command in omarchy-update-boot omarchy-lifecycle-dispatch omarchy-hw-platform omarchy-hw-aarch64-googlebook; do
  ln -sfn "$ROOT/bin/$command" "$SUDO_TEST_ROOT/bin/$command"
done
export OMARCHY_UPDATE_LOGGED=1

tmp=$boundary_tmp/boot
mkdir -p "$tmp"
for platform in aarch64-apple aarch64-googlebook aarch64 x86; do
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
  local platform=$1 lifecycle=$2
  reset_boundary
  rm -f "$tmp/boot-ran"
  /usr/bin/cp "$tmp/$platform/bin/uname" "$SUDO_TEST_ROOT/bin/uname"
  status=0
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

# x86 and plain aarch64: the boot check is a no-op, even with a
# failing boot-package entrypoint on disk, and nothing asks for root.
for platform in x86 aarch64; do
  run_update "$platform" "$tmp/failing"
  (( status == 0 )) || fail "$platform: an update reports success" "status $status: $(cat "$tmp/err")"
  [[ ! -e $tmp/boot-ran ]] || fail "$platform: no boot-package entrypoint runs" "$(cat "$tmp/boot-ran")"
  ! grep -q 'omarchy-lifecycle-dispatch' "$SUDO_TEST_LOG" || fail "$platform: the boot check asks for no root" "$(cat "$SUDO_TEST_LOG")"
  [[ ! -s $tmp/err ]] || fail "$platform: the boot check prints nothing" "$(cat "$tmp/err")"
  reboot_offered || fail "$platform: the reboot is offered" "$(cat "$SUDO_TEST_LOG")"
done
pass "x86 and plain aarch64 updates are unchanged: no boot check runs, nothing asks for root and the reboot is offered"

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

# The privileged dispatcher uses the actual input checker against a temporary
# settings tree. The board-package verifier below may pass on the old /boot
# image, but that must not conceal changed or unrebuilt settings.
input_root=$tmp/inputs
mkdir -p "$input_root/etc/mkinitcpio.conf.d" "$input_root/var/lib/omarchy"
echo 'HOOKS=(base)' >"$input_root/etc/mkinitcpio.conf.d/test.conf"
OMARCHY_INITCPIO_ROOT="$input_root" "$ROOT/bin/omarchy-boot-sync-initcpio" --print-hash >"$input_root/var/lib/omarchy/initcpio.sha256"

# A Googlebook's Android boot chain has the same verification boundary. Use
# fixture entrypoints only: this test never builds images or writes partitions.
for outcome in passing failing unverified; do
  mkdir -p "$tmp/$outcome/usr/lib/omarchy/googlebook-boot"
  /usr/bin/cp "$tmp/$outcome/usr/lib/omarchy/mac-boot/update-verify" \
    "$tmp/$outcome/usr/lib/omarchy/googlebook-boot/update-verify"
  mkdir -p "$tmp/$outcome/usr/bin"
  cat >"$tmp/$outcome/usr/bin/omarchy-boot-sync-initcpio" <<SH
#!/bin/bash
exec /usr/bin/env OMARCHY_INITCPIO_ROOT="$input_root" "$ROOT/bin/omarchy-boot-sync-initcpio" "\$@"
SH
  chmod 755 "$tmp/$outcome/usr/bin/omarchy-boot-sync-initcpio"
  chmod -R go-w "$tmp/$outcome"
done
mkdir -p "$tmp/older/usr/lib/omarchy/googlebook-boot" \
  "$tmp/older/var/lib/pacman/local/omarchy-googlebook-boot-1-3"

run_update aarch64-googlebook "$tmp/passing"
(( status == 0 )) && reboot_offered ||
  fail "googlebook: a verified update succeeds and offers the reboot" "status $status: $(cat "$tmp/err")"
[[ -f $tmp/boot-ran && $(cat "$tmp/boot-ran") == "update-verify" ]] || fail "googlebook: verification runs once" "stderr: $(cat "$tmp/err"); events: $(cat "$SUDO_TEST_LOG")"
aur=$(at 'step:omarchy-update-aur-pkgs') verify=$(at 'sudo omarchy-lifecycle-dispatch update-verify')
[[ -n $aur && -n $verify ]] && (( aur < verify )) || fail "googlebook: verification follows the last package step"
pass "googlebook: boot verification follows packages and precedes the reboot offer"

run_update aarch64-googlebook "$tmp/unverified"
(( status == 1 )) && ! reboot_offered ||
  fail "googlebook: failed verification fails the update without a reboot offer" "status $status: $(cat "$tmp/err")"
grep -q 'the boot files do not match' "$tmp/err" || fail "googlebook: failed verification is explained"
pass "googlebook: failed boot verification fails the update without offering a reboot"

run_update aarch64-googlebook "$tmp/older"
(( status == 1 )) && ! reboot_offered ||
  fail "googlebook: an installed boot package missing verification stops the update" "status $status: $(cat "$tmp/err")"
grep -q 'which omarchy-googlebook-boot 1-3 does not provide' "$tmp/err" ||
  fail "googlebook: the incompatible boot package is identified" "$(cat "$tmp/err")"
pass "googlebook: an installed boot package missing verification stops the update"

run_update aarch64-googlebook "$tmp/none"
(( status == 1 )) && ! reboot_offered ||
  fail "googlebook: a missing boot package fails the update without offering a reboot" "status $status: $(cat "$tmp/err")"
grep -q 'update-verify on aarch64-googlebook needs omarchy-googlebook-boot' "$tmp/err" ||
  fail "googlebook: absent boot package is identified"
pass "googlebook: absent boot package fails closed rather than inheriting the legacy Mac warning"

# Keep the real dispatcher's Mica discovery for the update's authorization
# probe and update-boot's resolution, then lose or corrupt the canonical
# detector before update-boot handles its missing-package result.
# None of these failures may turn into the legacy Mac warning/reboot path.
for discovery in missing 1 126 127 empty unknown x86; do
  rm "$SUDO_TEST_ROOT/bin/omarchy-hw-platform"
  cat >"$SUDO_TEST_ROOT/bin/omarchy-hw-platform" <<STUB
#!/bin/bash
count=0
[[ ! -e $tmp/discovered ]] || read -r count <"$tmp/discovered"
if (( count < 2 )); then
  echo \$((count + 1)) >"$tmp/discovered"
  if (( count == 1 )) && [[ $discovery == missing ]]; then rm -- "\$0"; fi
  exec "$ROOT/bin/omarchy-hw-platform"
fi
case $discovery in
  empty) exit 0 ;;
  unknown) echo unknown ;;
  x86) echo x86 ;;
  *) exit $discovery ;;
esac
STUB
  chmod +x "$SUDO_TEST_ROOT/bin/omarchy-hw-platform"
  rm -f "$tmp/discovered"
  run_update aarch64-googlebook "$tmp/none"
  (( status == 1 )) && ! reboot_offered ||
    fail "googlebook: $discovery canonical discovery fails the update without a reboot" "status $status: $(cat "$tmp/err")"
  grep -q 'update-verify on aarch64-googlebook needs omarchy-googlebook-boot' "$tmp/err" ||
    fail "googlebook: $discovery discovery preserves the missing-package error" "$(cat "$tmp/err")"
  ! grep -q 'The boot files were not verified' "$tmp/err" ||
    fail "googlebook: $discovery discovery must not use the legacy Mac warning"
  # The missing case removed the wrapper during dispatcher's resolution.
  ln -sfn "$ROOT/bin/omarchy-hw-platform" "$SUDO_TEST_ROOT/bin/omarchy-hw-platform"
done
pass "missing, failed, empty or unexpected canonical discovery cannot downgrade a missing Mica boot package to a warning"

# The optional boolean helper no longer decides this exception. A missing or
# broken helper cannot hide a canonical Mica identity.
rm "$SUDO_TEST_ROOT/bin/omarchy-hw-aarch64-googlebook"
for helper in missing failing; do
  if [[ $helper == failing ]]; then
    printf '#!/bin/bash\nexit 126\n' >"$SUDO_TEST_ROOT/bin/omarchy-hw-aarch64-googlebook"
    chmod +x "$SUDO_TEST_ROOT/bin/omarchy-hw-aarch64-googlebook"
  fi
  run_update aarch64-googlebook "$tmp/none"
  (( status == 1 )) && ! reboot_offered ||
    fail "googlebook: a $helper boolean helper must not allow an unverified update" "status $status: $(cat "$tmp/err")"
done
pass "Mica missing-package verification does not depend on the boolean helper"

# The board verifier continues to pass against its old files after a failed
# settings-only rebuild. Input verification must fail the overall update first.
echo 'HOOKS=(base changed)' >"$input_root/etc/mkinitcpio.conf.d/test.conf"
run_update aarch64-googlebook "$tmp/passing"
(( status == 1 )) && ! reboot_offered || fail "Mica: stale initramfs inputs fail the update without a reboot"
[[ ! -e $tmp/boot-ran ]] || fail "Mica: stale inputs stop before the passing partition verifier"
grep -q 'no successful current rebuild' "$tmp/err" || fail "Mica: the unfinished input rebuild is explained"
echo 'HOOKS=(base)' >"$input_root/etc/mkinitcpio.conf.d/test.conf"
touch "$input_root/var/lib/omarchy/initcpio.sha256.pending"
run_update aarch64-googlebook "$tmp/passing"
(( status == 1 )) && ! reboot_offered || fail "Mica: an unfinished rebuild fails even after inputs are reverted"
[[ ! -e $tmp/boot-ran ]] || fail "Mica: an unfinished rebuild cannot reach the partition verifier"
rm "$input_root/var/lib/omarchy/initcpio.sha256.pending"
run_update aarch64-googlebook "$tmp/passing"
(( status == 0 )) && reboot_offered || fail "Mica: current successfully rebuilt inputs allow the existing verification path"
pass "Mica: stale inputs and unfinished rebuilds prevent the reboot offer even when the old image still verifies"
