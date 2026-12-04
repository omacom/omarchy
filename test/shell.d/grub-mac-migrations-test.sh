#!/bin/bash

set -euo pipefail
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# Legacy GRUB Apple Silicon Macs carry limine-mkinitcpio-hook via
# omarchy-mac-boot before activating Limine, where limine-mkinitcpio exits 100
# and omarchy-boot-backend reports none. Apple-reachable migrations must honor
# omarchy-boot-backend instead of aborting omarchy-migrate, non-Latin initramfs
# migrations must still rebuild via mkinitcpio -P on GRUB Macs, and pre-existing
# limine-snapper-sync units must be disabled on unactivated GRUB Macs.

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

mkdir -p "$tmp/bin" "$tmp/etc/limine-entry-tool.d" "$tmp/etc/mkinitcpio.conf.d" \
  "$tmp/etc/default" "$tmp/etc/snapper/configs" "$tmp/var/lib/omarchy/migrations" \
  "$tmp/usr/lib/initcpio/install" "$tmp/install/config"

CALL_LOG="$tmp/calls.log"
export CALL_LOG

cat >"$tmp/bin/omarchy-cmd-present" <<'STUB'
#!/bin/bash
command -v "$1" >/dev/null 2>&1
STUB

cat >"$tmp/bin/omarchy-boot-backend" <<'STUB'
#!/bin/bash
if [[ ${TEST_BACKEND_FAIL:-0} == 1 ]]; then
  exit 1
fi
if [[ ${1:-} == "--managed" ]]; then
  printf '%b\n' "${TEST_MANAGED_BACKENDS:-${TEST_BOOT_BACKEND:-none}}"
else
  printf '%s\n' "${TEST_BOOT_BACKEND:-none}"
fi
STUB

cat >"$tmp/bin/omarchy-hw-aarch64-apple" <<'STUB'
#!/bin/bash
[[ ${TEST_APPLE:-1} == 1 ]]
STUB

cat >"$tmp/bin/limine-mkinitcpio" <<'STUB'
#!/bin/bash
printf '%s\n' "limine-mkinitcpio${*:+ $*}" >>"$CALL_LOG"
if [[ -n ${TEST_LIMINE_OUTPUT:-} ]]; then
  printf '%s\n' "$TEST_LIMINE_OUTPUT"
fi
exit "${TEST_LIMINE_STATUS:-100}"
STUB

cat >"$tmp/bin/omarchy-boot-rebuild" <<'STUB'
#!/bin/bash
printf '%s\n' "omarchy-boot-rebuild${*:+ $*}" >>"$CALL_LOG"
exit "${TEST_REBUILD_STATUS:-0}"
STUB

cat >"$tmp/bin/mkinitcpio" <<'STUB'
#!/bin/bash
printf '%s\n' "mkinitcpio${*:+ $*}" >>"$CALL_LOG"
exit "${TEST_MKINITCPIO_STATUS:-0}"
STUB

cat >"$tmp/bin/systemctl" <<'STUB'
#!/bin/bash
case "$1" in
  is-enabled)
    unit="$2"
    [[ $unit == "--quiet" ]] && unit="$3"
    case "$unit" in
      snapper-cleanup.timer)
        [[ ${TEST_CLEANUP_ENABLED:-1} == 1 ]] && { echo enabled; exit 0; }
        echo disabled; exit 1
        ;;
      limine-snapper-sync.service)
        state=${TEST_SYNC_ENABLED_STATE:-disabled}
        echo "$state"
        [[ $state == enabled || $state == enabled-runtime || $state == static ]] && exit 0
        exit 1
        ;;
      limine-snapper-sync.path)
        state=${TEST_SYNC_PATH_ENABLED_STATE:-not-found}
        echo "$state"
        [[ $state == enabled || $state == enabled-runtime ]] && exit 0
        exit 4
        ;;
    esac
    exit 1
    ;;
  is-active)
    unit="$2"
    [[ $unit == "--quiet" ]] && unit="$3"
    case "$unit" in
      snapper-cleanup.timer) [[ ${TEST_CLEANUP_ACTIVE:-1} == 1 ]] ;;
      limine-snapper-sync.service) [[ ${TEST_SYNC_ACTIVE:-0} == 1 ]] ;;
      limine-snapper-sync.path) [[ ${TEST_SYNC_PATH_ACTIVE:-0} == 1 ]] ;;
      *) exit 3 ;;
    esac
    ;;
  *)
    printf '%s\n' "systemctl${*:+ $*}" >>"$CALL_LOG"
    ;;
esac
STUB

cat >"$tmp/bin/sudo" <<'STUB'
#!/bin/bash
if [[ $1 == "env" ]]; then
  shift
  exec env "$@"
fi
exec "$@"
STUB

cat >"$tmp/install/config/snapper.sh" <<'STUB'
#!/bin/bash
echo "snapper.sh" >>"$CALL_LOG"
STUB

chmod +x "$tmp/bin/"* "$tmp/install/config/snapper.sh"

run_migration() {
  local script=$1
  shift
  : >"$CALL_LOG"
  env "$@" PATH="$tmp/bin:$PATH" OMARCHY_PATH="$tmp" bash -euo pipefail "$ROOT/migrations/$script" >/dev/null
}

# 1. Limine-only migrations skip cleanly on GRUB Macs (backend=none) even when
# limine-mkinitcpio is installed and exits 100.
printf 'KERNEL_CMDLINE[default]+=" quiet"\n' >"$tmp/etc/limine-entry-tool.d/omarchy-defaults.conf"
printf 'BOOT_IMAGE=/vmlinuz-linux-aurora quiet\n' >"$tmp/cmdline"

run_migration 1784917531.sh \
  TEST_BOOT_BACKEND=none \
  OMARCHY_LIMINE_DEFAULTS_CONF="$tmp/etc/limine-entry-tool.d/omarchy-defaults.conf" \
  OMARCHY_LIMINE_CONFIG_DIR="$tmp/etc/limine-entry-tool.d" \
  OMARCHY_LIMINE_DEFAULT="$tmp/etc/default/limine"
[[ ! -s $CALL_LOG ]] || fail "1784917531 skips limine-mkinitcpio when backend is none" "$(<"$CALL_LOG")"
! grep -q 'initramfs_async' "$tmp/etc/limine-entry-tool.d/omarchy-defaults.conf" ||
  fail "1784917531 leaves omarchy-defaults.conf untouched when backend is none"
pass "1784917531 skips Limine config/rebuild on GRUB Macs"

run_migration 1786482992.sh \
  TEST_BOOT_BACKEND=none \
  OMARCHY_LIMINE_DEFAULTS_CONF="$tmp/etc/limine-entry-tool.d/omarchy-defaults.conf" \
  OMARCHY_RUNNING_CMDLINE="$tmp/cmdline" \
  OMARCHY_LIMINE_REBUILD_MARKER="$tmp/var/lib/omarchy/migrations/1786482992"
[[ ! -s $CALL_LOG ]] || fail "1786482992 skips limine-mkinitcpio when backend is none" "$(<"$CALL_LOG")"
pass "1786482992 skips Limine rebuild on GRUB Macs"

printf 'KERNEL_CMDLINE[default]+=" systemd.tty.term.console=dumb"\n' >"$tmp/etc/limine-entry-tool.d/omarchy-defaults.conf"
run_migration 1791581004.sh \
  TEST_BOOT_BACKEND=none \
  OMARCHY_LIMINE_DEFAULTS_CONF="$tmp/etc/limine-entry-tool.d/omarchy-defaults.conf" \
  OMARCHY_RUNNING_CMDLINE="$tmp/cmdline" \
  OMARCHY_LIMINE_REBUILD_MARKER="$tmp/var/lib/omarchy/migrations/1791581004"
[[ ! -s $CALL_LOG ]] || fail "1791581004 skips limine-mkinitcpio when backend is none" "$(<"$CALL_LOG")"
pass "1791581004 skips Limine rebuild on GRUB Macs"

# Mid-switch machines (limine + systemd-boot on --managed) still run Limine
# migrations without hitting SIGPIPE under pipefail, and a failed backend lookup
# falls back to omarchy-cmd-present limine-mkinitcpio instead of silently skipping.
printf 'cmdline: systemd.tty.term.console=dumb\n' >"$tmp/limine.conf"
run_migration 1791581004.sh \
  TEST_BOOT_BACKEND=systemd-boot \
  TEST_MANAGED_BACKENDS='limine\nsystemd-boot' \
  TEST_LIMINE_STATUS=0 \
  OMARCHY_LIMINE_DEFAULTS_CONF="$tmp/etc/limine-entry-tool.d/omarchy-defaults.conf" \
  OMARCHY_RUNNING_CMDLINE="$tmp/cmdline" \
  OMARCHY_LIMINE_CONF="$tmp/limine.conf" \
  OMARCHY_LIMINE_REBUILD_MARKER="$tmp/var/lib/omarchy/migrations/1791581004-switch"
grep -Fxq 'limine-mkinitcpio' "$CALL_LOG" ||
  fail "1791581004 still runs when limine is one of multiple managed backends" "$(<"$CALL_LOG")"

run_migration 1791581004.sh \
  TEST_BACKEND_FAIL=1 \
  TEST_LIMINE_STATUS=0 \
  OMARCHY_LIMINE_DEFAULTS_CONF="$tmp/etc/limine-entry-tool.d/omarchy-defaults.conf" \
  OMARCHY_RUNNING_CMDLINE="$tmp/cmdline" \
  OMARCHY_LIMINE_CONF="$tmp/limine.conf" \
  OMARCHY_LIMINE_REBUILD_MARKER="$tmp/var/lib/omarchy/migrations/1791581004-fallback"
grep -Fxq 'limine-mkinitcpio' "$CALL_LOG" ||
  fail "1791581004 falls back to limine-mkinitcpio when omarchy-boot-backend fails" "$(<"$CALL_LOG")"
pass "Limine migrations keep running on multi-backend switches and backend lookup failures"

# 2. Non-Latin LUKS initramfs migrations rebuild via mkinitcpio -P on GRUB Macs,
# via omarchy-boot-rebuild on managed loaders (limine or systemd-boot), and skip
# non-Apple machines with no managed backend.
printf 'KEYMAP=ru\nXKBLAYOUT=ru\n' >"$tmp/vconsole.conf"
printf 'FILES+=(/etc/vconsole.conf)\n' >"$tmp/hooks.conf"
run_migration 1784476564.sh \
  TEST_BOOT_BACKEND=none \
  TEST_APPLE=1 \
  OMARCHY_VCONSOLE_CONF="$tmp/vconsole.conf" \
  OMARCHY_MKINITCPIO_HOOKS_CONF="$tmp/hooks.conf" \
  OMARCHY_BOOT_MKINITCPIO="$tmp/bin/mkinitcpio"
grep -Fxq 'mkinitcpio -P' "$CALL_LOG" ||
  fail "1784476564 rebuilds via mkinitcpio -P on a non-Latin GRUB Mac" "$(<"$CALL_LOG")"
! grep -q 'limine-mkinitcpio' "$CALL_LOG" ||
  fail "1784476564 never calls limine-mkinitcpio on a GRUB Mac" "$(<"$CALL_LOG")"
pass "1784476564 rebuilds via mkinitcpio -P on non-Latin GRUB Macs"

for backend in limine systemd-boot; do
  printf 'FILES+=(/etc/vconsole.conf)\n' >"$tmp/hooks.conf"
  run_migration 1784476564.sh \
    TEST_BOOT_BACKEND="$backend" \
    TEST_APPLE=0 \
    OMARCHY_VCONSOLE_CONF="$tmp/vconsole.conf" \
    OMARCHY_MKINITCPIO_HOOKS_CONF="$tmp/hooks.conf" \
    OMARCHY_BOOT_MKINITCPIO="$tmp/bin/mkinitcpio"
  grep -Fxq 'omarchy-boot-rebuild' "$CALL_LOG" ||
    fail "1784476564 uses omarchy-boot-rebuild on $backend" "$(<"$CALL_LOG")"
done

printf 'FILES+=(/etc/vconsole.conf)\n' >"$tmp/hooks.conf"
run_migration 1784476564.sh \
  TEST_BOOT_BACKEND=none \
  TEST_APPLE=0 \
  OMARCHY_VCONSOLE_CONF="$tmp/vconsole.conf" \
  OMARCHY_MKINITCPIO_HOOKS_CONF="$tmp/hooks.conf" \
  OMARCHY_BOOT_MKINITCPIO="$tmp/bin/mkinitcpio"
[[ ! -s $CALL_LOG ]] || fail "1784476564 does not rebuild on non-Apple host with backend none" "$(<"$CALL_LOG")"
pass "1784476564 handles limine, systemd-boot, and unmanaged non-Apple hosts"

# 1791621765: non-Latin drop-in suppresses add_file /etc/vconsole.conf.
printf 'add_file /etc/vconsole.conf\n' >"$tmp/usr/lib/initcpio/install/plymouth"
printf 'FILES=()\n' >"$tmp/etc/mkinitcpio.conf"
printf 'add_file() { :; }\n' >"$tmp/etc/mkinitcpio.conf.d/omarchy_vconsole.conf"

marker_grub="$tmp/var/lib/omarchy/migrations/1791621765-grub"
run_migration 1791621765.sh \
  TEST_BOOT_BACKEND=none \
  TEST_APPLE=1 \
  OMARCHY_MKINITCPIO_CONF="$tmp/etc/mkinitcpio.conf" \
  OMARCHY_MKINITCPIO_CONF_DIR="$tmp/etc/mkinitcpio.conf.d" \
  OMARCHY_VCONSOLE_CONF="$tmp/vconsole.conf" \
  OMARCHY_PLYMOUTH_INSTALL_HOOK="$tmp/usr/lib/initcpio/install/plymouth" \
  OMARCHY_VCONSOLE_REBUILD_MARKER="$marker_grub" \
  OMARCHY_BOOT_MKINITCPIO="$tmp/bin/mkinitcpio"
grep -Fxq 'mkinitcpio -P' "$CALL_LOG" ||
  fail "1791621765 rebuilds via mkinitcpio -P on a non-Latin GRUB Mac" "$(<"$CALL_LOG")"
[[ -e $marker_grub ]] || fail "1791621765 writes its rebuild marker after mkinitcpio -P succeeds"
pass "1791621765 rebuilds via mkinitcpio -P on non-Latin GRUB Macs"

marker_fail="$tmp/var/lib/omarchy/migrations/1791621765-fail"
if run_migration 1791621765.sh \
  TEST_BOOT_BACKEND=none \
  TEST_APPLE=1 \
  TEST_MKINITCPIO_STATUS=1 \
  OMARCHY_MKINITCPIO_CONF="$tmp/etc/mkinitcpio.conf" \
  OMARCHY_MKINITCPIO_CONF_DIR="$tmp/etc/mkinitcpio.conf.d" \
  OMARCHY_VCONSOLE_CONF="$tmp/vconsole.conf" \
  OMARCHY_PLYMOUTH_INSTALL_HOOK="$tmp/usr/lib/initcpio/install/plymouth" \
  OMARCHY_VCONSOLE_REBUILD_MARKER="$marker_fail" \
  OMARCHY_BOOT_MKINITCPIO="$tmp/bin/mkinitcpio" 2>/dev/null; then
  fail "1791621765 fails when mkinitcpio -P fails on a GRUB Mac"
fi
[[ ! -e $marker_fail ]] || fail "1791621765 leaves marker absent when mkinitcpio -P fails"
pass "1791621765 stays pending if mkinitcpio -P fails on a GRUB Mac"

for backend in limine systemd-boot; do
  marker_managed="$tmp/var/lib/omarchy/migrations/1791621765-$backend"
  run_migration 1791621765.sh \
    TEST_BOOT_BACKEND="$backend" \
    TEST_APPLE=0 \
    OMARCHY_MKINITCPIO_CONF="$tmp/etc/mkinitcpio.conf" \
    OMARCHY_MKINITCPIO_CONF_DIR="$tmp/etc/mkinitcpio.conf.d" \
    OMARCHY_VCONSOLE_CONF="$tmp/vconsole.conf" \
    OMARCHY_PLYMOUTH_INSTALL_HOOK="$tmp/usr/lib/initcpio/install/plymouth" \
    OMARCHY_VCONSOLE_REBUILD_MARKER="$marker_managed" \
    OMARCHY_BOOT_MKINITCPIO="$tmp/bin/mkinitcpio"
  grep -Fxq 'omarchy-boot-rebuild' "$CALL_LOG" ||
    fail "1791621765 rebuilds via omarchy-boot-rebuild on $backend" "$(<"$CALL_LOG")"
  [[ -e $marker_managed ]] || fail "1791621765 writes its marker after omarchy-boot-rebuild succeeds on $backend"
done

marker_non_apple_none="$tmp/var/lib/omarchy/migrations/1791621765-none"
run_migration 1791621765.sh \
  TEST_BOOT_BACKEND=none \
  TEST_APPLE=0 \
  OMARCHY_MKINITCPIO_CONF="$tmp/etc/mkinitcpio.conf" \
  OMARCHY_MKINITCPIO_CONF_DIR="$tmp/etc/mkinitcpio.conf.d" \
  OMARCHY_VCONSOLE_CONF="$tmp/vconsole.conf" \
  OMARCHY_PLYMOUTH_INSTALL_HOOK="$tmp/usr/lib/initcpio/install/plymouth" \
  OMARCHY_VCONSOLE_REBUILD_MARKER="$marker_non_apple_none" \
  OMARCHY_BOOT_MKINITCPIO="$tmp/bin/mkinitcpio"
[[ ! -s $CALL_LOG && ! -e $marker_non_apple_none ]] ||
  fail "1791621765 skips non-Apple host with backend none" "$(<"$CALL_LOG")"

# Partial failure detection: run 1791621765 with the real omarchy-boot-rebuild
# while limine-mkinitcpio prints "mkinitcpio failed for kernel" and exits 0, plus
# a positive control where clean limine-mkinitcpio output writes the marker.
mkdir -p "$tmp/real-rebuild-bin"
ln -s "$ROOT/bin/omarchy-boot-rebuild" "$tmp/real-rebuild-bin/omarchy-boot-rebuild"
marker_partial="$tmp/var/lib/omarchy/migrations/1791621765-partial"
: >"$CALL_LOG"
if env \
  TEST_BOOT_BACKEND=limine \
  TEST_APPLE=0 \
  TEST_LIMINE_STATUS=0 \
  TEST_LIMINE_OUTPUT="mkinitcpio failed for kernel linux" \
  OMARCHY_MKINITCPIO_CONF="$tmp/etc/mkinitcpio.conf" \
  OMARCHY_MKINITCPIO_CONF_DIR="$tmp/etc/mkinitcpio.conf.d" \
  OMARCHY_VCONSOLE_CONF="$tmp/vconsole.conf" \
  OMARCHY_PLYMOUTH_INSTALL_HOOK="$tmp/usr/lib/initcpio/install/plymouth" \
  OMARCHY_VCONSOLE_REBUILD_MARKER="$marker_partial" \
  PATH="$tmp/real-rebuild-bin:$tmp/bin:$PATH" \
  OMARCHY_PATH="$tmp" \
  bash -euo pipefail "$ROOT/migrations/1791621765.sh" >/dev/null 2>&1; then
  fail "1791621765 fails when limine-mkinitcpio reports a failed kernel and exits 0"
fi
grep -Fxq 'limine-mkinitcpio' "$CALL_LOG" ||
  fail "1791621765 actually invoked limine-mkinitcpio via real omarchy-boot-rebuild" "$(<"$CALL_LOG")"
[[ ! -e $marker_partial ]] || fail "1791621765 leaves marker absent on partial limine-mkinitcpio failure"

marker_real_ok="$tmp/var/lib/omarchy/migrations/1791621765-real-ok"
: >"$CALL_LOG"
env \
  TEST_BOOT_BACKEND=limine \
  TEST_APPLE=0 \
  TEST_LIMINE_STATUS=0 \
  OMARCHY_MKINITCPIO_CONF="$tmp/etc/mkinitcpio.conf" \
  OMARCHY_MKINITCPIO_CONF_DIR="$tmp/etc/mkinitcpio.conf.d" \
  OMARCHY_VCONSOLE_CONF="$tmp/vconsole.conf" \
  OMARCHY_PLYMOUTH_INSTALL_HOOK="$tmp/usr/lib/initcpio/install/plymouth" \
  OMARCHY_VCONSOLE_REBUILD_MARKER="$marker_real_ok" \
  PATH="$tmp/real-rebuild-bin:$tmp/bin:$PATH" \
  OMARCHY_PATH="$tmp" \
  bash -euo pipefail "$ROOT/migrations/1791621765.sh" >/dev/null
grep -Fxq 'limine-mkinitcpio' "$CALL_LOG" ||
  fail "1791621765 positive control invokes limine-mkinitcpio via real omarchy-boot-rebuild" "$(<"$CALL_LOG")"
[[ -e $marker_real_ok ]] || fail "1791621765 writes marker when real omarchy-boot-rebuild succeeds"
pass "1791621765 handles managed backends, unmanaged non-Apple hosts, and partial Limine failures"

# 3. 1781984677 only requires limine-snapper-sync.service when backend is limine.
touch "$tmp/etc/snapper/configs/root"
run_migration 1781984677.sh \
  TEST_BOOT_BACKEND=none \
  TEST_CLEANUP_ENABLED=1 \
  TEST_CLEANUP_ACTIVE=1 \
  TEST_SYNC_ENABLED_STATE=disabled \
  TEST_SYNC_ACTIVE=0 \
  OMARCHY_SNAPPER_ROOT_CONFIG="$tmp/etc/snapper/configs/root"
[[ ! -s $CALL_LOG ]] || fail "1781984677 does not re-run snapper.sh on GRUB Macs when limine-snapper-sync is off" "$(<"$CALL_LOG")"

run_migration 1781984677.sh \
  TEST_BOOT_BACKEND=limine \
  TEST_CLEANUP_ENABLED=1 \
  TEST_CLEANUP_ACTIVE=1 \
  TEST_SYNC_ENABLED_STATE=disabled \
  TEST_SYNC_ACTIVE=0 \
  OMARCHY_SNAPPER_ROOT_CONFIG="$tmp/etc/snapper/configs/root"
grep -Fxq 'snapper.sh' "$CALL_LOG" || fail "1781984677 still repairs missing limine-snapper-sync on Limine" "$(<"$CALL_LOG")"
pass "1781984677 only checks limine-snapper-sync.service when Limine is active"

# 4. 1796346000 disables pre-existing limine-snapper-sync on unactivated GRUB Macs
# and leaves Limine (including mid-switch fallback), failed backend lookups, and
# non-Apple hosts untouched.
run_migration 1796346000.sh \
  TEST_BOOT_BACKEND=none \
  TEST_APPLE=1 \
  TEST_SYNC_ENABLED_STATE=enabled \
  TEST_SYNC_ACTIVE=0 \
  TEST_SYNC_PATH_ENABLED_STATE=enabled \
  TEST_SYNC_PATH_ACTIVE=1
grep -Fxq 'systemctl disable --now limine-snapper-sync.service' "$CALL_LOG" ||
  fail "1796346000 disables enabled-but-inactive limine-snapper-sync.service on GRUB Macs" "$(<"$CALL_LOG")"
grep -Fxq 'systemctl disable --now limine-snapper-sync.path' "$CALL_LOG" ||
  fail "1796346000 disables enabled/active limine-snapper-sync.path on GRUB Macs" "$(<"$CALL_LOG")"

run_migration 1796346000.sh \
  TEST_BOOT_BACKEND=limine \
  TEST_APPLE=1 \
  TEST_SYNC_ENABLED_STATE=enabled \
  TEST_SYNC_ACTIVE=1
[[ ! -s $CALL_LOG ]] || fail "1796346000 leaves limine-snapper-sync alone on Limine Macs" "$(<"$CALL_LOG")"

run_migration 1796346000.sh \
  TEST_BOOT_BACKEND=systemd-boot \
  TEST_MANAGED_BACKENDS='limine\nsystemd-boot' \
  TEST_APPLE=1 \
  TEST_SYNC_ENABLED_STATE=enabled \
  TEST_SYNC_ACTIVE=1
[[ ! -s $CALL_LOG ]] || fail "1796346000 keeps limine-snapper-sync while limine is still a managed fallback" "$(<"$CALL_LOG")"

run_migration 1796346000.sh \
  TEST_BACKEND_FAIL=1 \
  TEST_APPLE=1 \
  TEST_SYNC_ENABLED_STATE=enabled \
  TEST_SYNC_ACTIVE=1
[[ ! -s $CALL_LOG ]] || fail "1796346000 skips disabling when omarchy-boot-backend fails" "$(<"$CALL_LOG")"

run_migration 1796346000.sh \
  TEST_BOOT_BACKEND=none \
  TEST_APPLE=0 \
  TEST_SYNC_ENABLED_STATE=enabled \
  TEST_SYNC_ACTIVE=1
[[ ! -s $CALL_LOG ]] || fail "1796346000 only acts on Apple Silicon Macs" "$(<"$CALL_LOG")"

run_migration 1796346000.sh \
  TEST_BOOT_BACKEND=none \
  TEST_APPLE=1 \
  TEST_SYNC_ENABLED_STATE=disabled \
  TEST_SYNC_ACTIVE=0
[[ ! -s $CALL_LOG ]] || fail "1796346000 is a no-op when limine-snapper-sync is already disabled and inactive" "$(<"$CALL_LOG")"
pass "1796346000 disables limine-snapper-sync only on unactivated Apple Silicon Macs"
