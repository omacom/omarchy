#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"
if (( EUID == 0 )); then
  skip "running as root, where boot wrappers ignore test fixtures; skipping"
  exit 0
fi
source "$SHELL_TEST_DIR/boot-core.sh"
source "$SHELL_TEST_DIR/fixtures/sudo-boundary-test.sh"

# omarchy update on systemd-boot: refuses to upgrade packages when the ESP or
# XBOOTLDR partition is mounted read-only after snapshot creation, and runs
# omarchy-boot-sync verify through omarchy-update-boot before offering a reboot.

copy_boundary_file bin/omarchy-update
sed -i "s#/tmp/omarchy-update\.log#$boundary_tmp/update.log#g" "$SUDO_TEST_ROOT/bin/omarchy-update"
rm "$SUDO_TEST_ROOT/bin/omarchy-update-boot"
for command in omarchy-update-boot omarchy-lifecycle-dispatch omarchy-boot-sync; do
  ln -sfn "$ROOT/bin/$command" "$SUDO_TEST_ROOT/bin/$command"
done
ln -sfn test-step "$SUDO_TEST_ROOT/bin/omarchy-done"
printf '#!/bin/bash\nexit 1\n' >"$SUDO_TEST_ROOT/bin/omarchy-hw-aarch64"
chmod +x "$SUDO_TEST_ROOT/bin/omarchy-hw-aarch64"
export OMARCHY_UPDATE_LOGGED=1

tmp=$boundary_tmp/ro-efi
ns=01234567
mkdir -p "$tmp/efi/loader" "$tmp/boot/EFI/Linux" "$tmp/store/current" "$tmp/store/images/live" "$tmp/top/@/usr/lib/modules/7.2/kernel/fs/btrfs"
echo "${ns}89abcdef0123456789abcdef" >"$tmp/machine-id"
: >"$tmp/store/state"
printf 'k\n' >"$tmp/store/images/live/vmlinuz"
printf 'i\n' >"$tmp/store/images/live/initramfs.img"
printf 'PKGBASE=linux-omarchy\nKVER=7.2\nCMDLINE=root=UUID=1 rootflags=subvol=@ rw\n' >"$tmp/store/images/live/manifest"
ln -sfn ../images/live "$tmp/store/current/linux-omarchy"
printf 'mod' >"$tmp/top/@/usr/lib/modules/7.2/kernel/fs/btrfs/btrfs.ko.zst"
echo "linux-omarchy" >"$tmp/top/@/usr/lib/modules/7.2/pkgbase"
printf 'kernel/fs/btrfs/btrfs.ko.zst:\n' >"$tmp/top/@/usr/lib/modules/7.2/modules.dep"
printf 'bin' >"$tmp/top/@/usr/lib/modules/7.2/modules.dep.bin"
touch "$tmp/top/@/usr/lib/modules/7.2/modules.builtin"
printf 'uki\n' >"$tmp/boot/EFI/Linux/omarchy-$ns-live.efi"
printf 'default omarchy-%s-live.efi\n' "$ns" >"$tmp/efi/loader/loader.conf"

export TEST_EFI="$tmp/efi"
export TEST_BOOT="$tmp/boot"

cat >"$SUDO_TEST_ROOT/bin/omarchy-boot-partitions" <<'STUB'
#!/bin/bash
printf '%s\t%s\n' "$TEST_EFI" "$TEST_BOOT"
STUB
chmod +x "$SUDO_TEST_ROOT/bin/omarchy-boot-partitions"

cat >"$SUDO_TEST_ROOT/bin/findmnt" <<'STUB'
#!/bin/bash
mp=""
while (( $# )); do
  if [[ $1 == "--mountpoint" ]]; then
    mp=${2:-}
    shift 2
    continue
  fi
  shift
done
if [[ $mp == "$TEST_EFI" ]]; then
  if [[ ${TEST_FLIP_EFI_RO_AFTER_UPGRADE:-0} == "1" ]] && grep -q '^step:omarchy-update-system-pkgs' "$SUDO_TEST_LOG"; then
    printf '%s\n' "ro,relatime,fmask=0077,dmask=0077,errors=remount-ro"
  else
    printf '%s\n' "${TEST_EFI_OPTS:-rw,relatime,fmask=0077,dmask=0077,errors=remount-ro}"
  fi
elif [[ $mp == "$TEST_BOOT" ]]; then
  printf '%s\n' "${TEST_BOOT_OPTS:-rw,relatime,fmask=0077,dmask=0077,errors=remount-ro}"
else
  exit 1
fi
STUB
chmod +x "$SUDO_TEST_ROOT/bin/findmnt"

msg_no_snapshot=$("$SUDO_TEST_ROOT/bin/omarchy-i18n" update.noSnapshot)
msg_boot_unverified=$("$SUDO_TEST_ROOT/bin/omarchy-i18n" update.bootUnverified "omarchy update")
msg_update_failed=$("$SUDO_TEST_ROOT/bin/omarchy-i18n" update.failed)

run_update() {
  reset_boundary
  status=0
  HOME="$SUDO_TEST_HOME" \
  OMARCHY_BOOT_TEST=1 \
  OMARCHY_BOOT_CHECK_WRITABLE=1 \
  OMARCHY_BOOT_STORE="$tmp/store" \
  OMARCHY_BOOT_TOP="$tmp/top" \
  OMARCHY_BOOT_LOCK="$tmp/lock" \
  OMARCHY_BOOT_MACHINE_ID="$tmp/machine-id" \
  "$@" "$SUDO_TEST_ROOT/bin/omarchy-update" -y >"$tmp/out" 2>"$tmp/err" || status=$?
}

at() {
  grep -n -m 1 -F -- "$1" "$SUDO_TEST_LOG" | cut -d: -f1
}

reboot_offered() {
  grep -q '^step:omarchy-update-restart --reboot-only' "$SUDO_TEST_LOG"
}

# 1. Read-only /efi with writable /boot after snapshot creation fails stops
# omarchy-update before package upgrades.
run_update env \
  SUDO_TEST_BOOT_BACKEND=systemd-boot \
  SUDO_TEST_FAIL_STEP=omarchy-snapshot \
  TEST_EFI_OPTS="ro,relatime,fmask=0077,dmask=0077,errors=remount-ro" \
  TEST_BOOT_OPTS="rw,relatime,fmask=0077,dmask=0077,errors=remount-ro"
(( status != 0 )) || fail "read-only /efi stops omarchy-update" "status $status"
grep -qF -- "$msg_no_snapshot" "$tmp/err" ||
  fail "failed snapshot warning still prints before boot partition check" "$(cat "$tmp/err")"
grep -qF -- "$tmp/efi" "$tmp/err" && grep -qi 'read-only' "$tmp/err" ||
  fail "read-only guard names the read-only ESP mountpoint" "$(cat "$tmp/err")"
! grep -q '^step:omarchy-update-keyring' "$SUDO_TEST_LOG" ||
  fail "read-only /efi stops before omarchy-update-keyring" "$(cat "$SUDO_TEST_LOG")"
! grep -q '^step:omarchy-update-system-pkgs' "$SUDO_TEST_LOG" ||
  fail "read-only /efi stops before omarchy-update-system-pkgs" "$(cat "$SUDO_TEST_LOG")"
! reboot_offered || fail "read-only /efi never offers a reboot" "$(cat "$SUDO_TEST_LOG")"
grep -q '^step:omarchy-update-stay-awake stop' "$SUDO_TEST_LOG" ||
  fail "cleanup stops Stay Awake after read-only abort" "$(cat "$SUDO_TEST_LOG")"
pass "read-only /efi with writable /boot after snapshot failure stops omarchy-update before package upgrades"

# 2. Stacked autofs+vfat with superblock remount-ro on /efi, or read-only /boot,
# also stops omarchy-update before package upgrades.
run_update env \
  SUDO_TEST_BOOT_BACKEND=systemd-boot \
  TEST_EFI_OPTS=$'rw,relatime,fd=55,pgrp=1,timeout=120,direct\nrw,relatime,ro,fmask=0077,dmask=0077,errors=remount-ro' \
  TEST_BOOT_OPTS="rw,relatime,fmask=0077,dmask=0077,errors=remount-ro"
(( status != 0 )) && ! grep -q '^step:omarchy-update-system-pkgs' "$SUDO_TEST_LOG" && grep -qF -- "$tmp/efi" "$tmp/err" ||
  fail "stacked autofs + superblock remount-ro /efi stops before package upgrades" "status=$status err=$(cat "$tmp/err")"

run_update env \
  SUDO_TEST_BOOT_BACKEND=systemd-boot \
  TEST_EFI_OPTS="rw,relatime,fmask=0077,dmask=0077,errors=remount-ro" \
  TEST_BOOT_OPTS="ro,relatime,fmask=0077,dmask=0077,errors=remount-ro"
(( status != 0 )) && ! grep -q '^step:omarchy-update-system-pkgs' "$SUDO_TEST_LOG" && grep -qF -- "$tmp/boot" "$tmp/err" ||
  fail "read-only /boot stops before package upgrades" "status=$status err=$(cat "$tmp/err")"
pass "superblock remount-ro on stacked /efi and read-only /boot both stop before package upgrades"

# 3. Non-systemd-boot backends (such as Limine) keep both guards as no-ops.
run_update env \
  SUDO_TEST_BOOT_BACKEND=limine \
  TEST_EFI_OPTS="ro,relatime,errors=remount-ro" \
  TEST_BOOT_OPTS="ro,relatime,errors=remount-ro"
(( status == 0 )) && reboot_offered || fail "limine update ignores systemd-boot guards" "status=$status err=$(cat "$tmp/err")"
! grep -q 'omarchy-boot-sync' "$SUDO_TEST_LOG" || fail "limine update does not invoke omarchy-boot-sync" "$(cat "$SUDO_TEST_LOG")"
pass "limine updates leave the systemd-boot pre-upgrade and verify guards as no-ops"

# 4. Passing systemd-boot update runs sudo omarchy-boot-sync verify via
# omarchy-update-boot after AUR, sharing authorization, and offers a reboot.
run_update env \
  SUDO_TEST_BOOT_BACKEND=systemd-boot \
  TEST_EFI_OPTS="rw,relatime,fmask=0077,dmask=0077,errors=remount-ro" \
  TEST_BOOT_OPTS="rw,relatime,fmask=0077,dmask=0077,errors=remount-ro"
(( status == 0 )) || fail "systemd-boot update succeeds when partitions are rw and loader.conf matches" "status=$status err=$(cat "$tmp/err")"
aur=$(at 'step:omarchy-update-aur-pkgs')
verify=$(at 'sudo omarchy-boot-sync verify')
[[ -n $aur && -n $verify ]] && (( aur < verify )) ||
  fail "systemd-boot verify runs as root after AUR" "$(cat "$SUDO_TEST_LOG")"
! grep -q '^sudo -k$' "$SUDO_TEST_LOG" ||
  fail "systemd-boot verify shares the update authorization" "$(cat "$SUDO_TEST_LOG")"
reboot_offered || fail "verified systemd-boot update offers reboot" "$(cat "$SUDO_TEST_LOG")"
pass "systemd-boot update verifies via sudo omarchy-boot-sync verify after AUR and offers reboot"

# 5. Stale loader.conf after package upgrades fails omarchy-update-boot, exits 1,
# prints update.bootUnverified, and does not offer --reboot-only.
printf 'default omarchy-%s-old.efi\n' "$ns" >"$tmp/efi/loader/loader.conf"
run_update env \
  SUDO_TEST_BOOT_BACKEND=systemd-boot \
  TEST_EFI_OPTS="rw,relatime,fmask=0077,dmask=0077,errors=remount-ro" \
  TEST_BOOT_OPTS="rw,relatime,fmask=0077,dmask=0077,errors=remount-ro"
(( status == 1 )) || fail "stale loader.conf fails omarchy-update with status 1" "status=$status err=$(cat "$tmp/err")"
! reboot_offered || fail "stale loader.conf offers no reboot" "$(cat "$SUDO_TEST_LOG")"
grep -q '^step:omarchy-update-stay-awake stop' "$SUDO_TEST_LOG" ||
  fail "Stay Awake is released after failed systemd-boot verify" "$(cat "$SUDO_TEST_LOG")"
grep -qF -- "loader.conf does not cleanly default to omarchy-$ns-live.efi" "$tmp/err" &&
  grep -qF -- "$msg_boot_unverified" "$tmp/err" ||
  fail "stale loader.conf prints diagnostic and update.bootUnverified" "$(cat "$tmp/err")"
! grep -qF -- "$msg_update_failed" "$tmp/out" "$tmp/err" ||
  fail "failed boot verification is not reported as an unhandled crash"
pass "stale loader.conf fails systemd-boot verification with update.bootUnverified and no reboot offer"

# 6. /efi turning read-only during package upgrade is also caught by
# omarchy-boot-sync verify even when loader.conf was already current.
printf 'default omarchy-%s-live.efi\n' "$ns" >"$tmp/efi/loader/loader.conf"
run_update env \
  SUDO_TEST_BOOT_BACKEND=systemd-boot \
  TEST_FLIP_EFI_RO_AFTER_UPGRADE=1 \
  TEST_EFI_OPTS="rw,relatime,fmask=0077,dmask=0077,errors=remount-ro" \
  TEST_BOOT_OPTS="rw,relatime,fmask=0077,dmask=0077,errors=remount-ro"
(( status == 1 )) || fail "/efi remounted ro mid-upgrade fails verification with status 1" "status=$status err=$(cat "$tmp/err")"
grep -q '^step:omarchy-update-system-pkgs' "$SUDO_TEST_LOG" ||
  fail "upgrade ran before /efi flipped read-only" "$(cat "$SUDO_TEST_LOG")"
! reboot_offered || fail "/efi remounted ro mid-upgrade offers no reboot" "$(cat "$SUDO_TEST_LOG")"
grep -qF -- "$tmp/efi is mounted read-only" "$tmp/err" &&
  grep -qF -- "$msg_boot_unverified" "$tmp/err" ||
  fail "/efi remounted ro mid-upgrade prints read-only diagnostic and update.bootUnverified" "$(cat "$tmp/err")"
pass "/efi turning read-only during package upgrades is caught by post-upgrade verify"
