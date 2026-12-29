#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# A swapped restore is committed by the first boot of the restored root, and
# only by it: booted into a snapshot instead, the journal waits, and @'s boot
# images aren't filtered by the snapshot's kernels.

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

awk '
  /^[a-z_]+\(\) \{/ { copying = 1 }
  copying { print }
  /^}/ { copying = 0 }
' "$ROOT/bin/omarchy-boot-sync" >"$test_tmp/functions"

new_store() {
  local store=$test_tmp/store
  rm -rf "$store"
  mkdir -p "$store/restore" "$store/current" "$store/images/restored" "$store/images/old"
  printf 'PKGBASE=linux-omarchy\nKVER=7.1\n' >"$store/images/restored/manifest"
  printf 'PKGBASE=linux-omarchy\nKVER=7.2\n' >"$store/images/old/manifest"
  ln -s ../images/old "$store/current/linux-omarchy"
  printf 'preferred=linux-omarchy\n' >"$store/state"
  printf 'TX=1\nSTATE=swapped\nSOURCE=8\nSTAGED_UUID=restored-uuid\nIMAGE=restored\nBACKUP=@backup-1\nPREVIOUS_IMAGE=old\n' >"$store/restore/journal"
}

# $1: the UUID of the root this boot runs.
commit() {
  LIVE_UUID=$1 bash -c '
    set -euo pipefail
    source "$1/functions"
    STORE=$1/store TOP=$1/top
    check_store() { :; }
    mount_top() { :; }
    cmd_sync() { :; }
    rm() { for a; do [[ $a == /etc/* ]] && return 0; done; command rm "$@"; }
    subvol_uuid() { if [[ $1 == / ]]; then echo "$LIVE_UUID"; else echo restored-uuid; fi; }
    root_kernels() { echo "linux-omarchy 7.1"; }
    cmd_restore_commit
  ' _ "$test_tmp" 2>/dev/null
}

new_store
out=$(commit snapshot-uuid) || fail "a snapshot boot leaves the restore alone"
[[ -z $out ]] || fail "a snapshot boot reports nothing" "$out"
grep -qx STATE=swapped "$test_tmp/store/restore/journal" || fail "the journal waits for the restored root"
[[ $(readlink "$test_tmp/store/current/linux-omarchy") == ../images/old ]] || fail "@'s boot images stay as they are"
pass "booted into a snapshot, the restore waits for the restored root"

out=$(commit restored-uuid) || fail "the restored root commits"
[[ $out == "restored: 8" ]] || fail "the commit reports the restore" "$out"
[[ -f $test_tmp/store/restore/done-1 ]] || fail "the journal is done"
[[ $(readlink "$test_tmp/store/current/linux-omarchy") == ../images/restored ]] || fail "the restored image is current"
pass "the restored root's own boot commits the restore"

# Committing a restore clears previous links and last_signed_* so Secure Boot
# does not publish the replaced root's kernel against the restored @.
new_store
mkdir -p "$test_tmp/store/previous"
ln -s ../images/old "$test_tmp/store/previous/linux-omarchy"
printf 'secure_boot=enabled\nlast_signed_linux-omarchy=old\n' >>"$test_tmp/store/state"
out=$(commit restored-uuid) || fail "the restored root commits with Secure Boot state"
[[ ! -d $test_tmp/store/previous ]] || fail "restore-commit removes previous links"
[[ -z $(sed -n 's/^last_signed_linux-omarchy=//p' "$test_tmp/store/state" | tail -1) ]] ||
  fail "restore-commit clears last_signed_linux-omarchy"
pass "restore-commit clears previous links and last_signed state"

# Staged from @, cancelled from a booted snapshot: the hibernation block the
# staging wrote into @ goes, not only the overlay's copy.
new_store
sed -i 's/^STATE=swapped$/STATE=pending/' "$test_tmp/store/restore/journal"
mkdir -p "$test_tmp/top/@/etc/systemd/sleep.conf.d"
touch "$test_tmp/top/@/etc/systemd/sleep.conf.d/90-omarchy-restore-pending.conf"
bash -c '
  set -euo pipefail
  source "$1/functions"
  STORE=$1/store TOP=$1/top
  check_store() { :; }
  mount_top() { :; }
  cmd_sync() { :; }
  bootctl() { :; }
  cmd_restore_cancel
' _ "$test_tmp" >/dev/null || fail "a pending restore is cancelled"
[[ -f $test_tmp/store/restore/cancelled-1 ]] || fail "the journal is set aside"
[[ ! -e $test_tmp/top/@/etc/systemd/sleep.conf.d/90-omarchy-restore-pending.conf ]] || fail "the hibernation block leaves @"
pass "cancelling a restore lifts the hibernation block in @"

# Swap header magic lives at PAGE_SIZE - 10 (4086 on 4 KiB, 16374 on 16 KiB,
# 65526 on 64 KiB), so restore-stage must check the host's page size rather
# than hardcoding 4086.
write_swap_magic() {
  local page_size=$1 magic=$2 swapfile=$test_tmp/top/${swap_layout:-@/swap}/swapfile
  mkdir -p "$(dirname "$swapfile")"
  dd if=/dev/zero of="$swapfile" bs="$page_size" count=1 status=none
  printf '%b' "$magic" | dd of="$swapfile" bs=1 seek=$((page_size - 10)) conv=notrunc status=none
}

swap_has_image() {
  local page_size=$1
  PAGE_SIZE=$page_size bash -c '
    set -euo pipefail
    source "$1/functions"
    TOP=$1/top
    getconf() {
      if [[ $1 == "PAGESIZE" ]]; then
        echo "$PAGE_SIZE"
      else
        command getconf "$@"
      fi
    }
    swap_holds_hibernation_image
  ' _ "$test_tmp" 2>"$test_tmp/swap.err"
}

rm -rf "$test_tmp/top/@/swap" "$test_tmp/top/@swap"
! swap_has_image 4096 || fail "a missing swapfile holds no hibernation image"
pass "a missing swapfile holds no hibernation image"

for swap_layout in @/swap @swap; do
  rm -rf "$test_tmp/top/@/swap" "$test_tmp/top/@swap"
  for page_size in 4096 16384 65536; do
    write_swap_magic "$page_size" "SWAPSPACE2"
    ! swap_has_image "$page_size" ||
      fail "a clean ${page_size}-byte swapfile holds no hibernation image" "$(cat "$test_tmp/swap.err")"
    [[ ! -s $test_tmp/swap.err ]] ||
      fail "reading a clean ${page_size}-byte swapfile emits no stderr" "$(cat "$test_tmp/swap.err")"
  done
  pass "clean $swap_layout swapfiles hold no image for 4 KiB, 16 KiB, and 64 KiB pages"

  for page_size in 4096 16384 65536; do
    write_swap_magic "$page_size" 'S1SUSPEND\0'
    if (( page_size > 4096 )); then
      printf 'SWAPSPACE2' | dd of="$test_tmp/top/$swap_layout/swapfile" bs=1 seek=4086 conv=notrunc status=none
    fi
    swap_has_image "$page_size" ||
      fail "a hibernated ${page_size}-byte swapfile reports a hibernation image" "$(cat "$test_tmp/swap.err")"
    [[ ! -s $test_tmp/swap.err ]] ||
      fail "reading a hibernated ${page_size}-byte swapfile emits no stderr" "$(cat "$test_tmp/swap.err")"
  done
  pass "hibernated $swap_layout swapfiles report an image for 4 KiB, 16 KiB, and 64 KiB pages"

done

# A clean current file must not hide an image in an older layout.
swap_layout=@swap write_swap_magic 4096 SWAPSPACE2
swap_layout=@/swap write_swap_magic 4096 'S1SUSPEND\0'
swap_has_image 4096 || fail "both layouts are checked for a saved image"
pass "a clean current swapfile cannot hide a legacy hibernation image"

mkdir -p "$test_tmp/top/@/etc" "$test_tmp/staged/etc/cmdline.d"
printf 'UUID=root / btrfs subvol=@ 0 0\nUUID=root /swap btrfs subvol=@swap 0 0\n/swap/swapfile none swap noauto,pri=0 0 0\n' >"$test_tmp/top/@/etc/fstab"
printf 'UUID=snapshot / btrfs subvol=@ 0 0\nUUID=root /swap btrfs subvol=/@/swap,subvolid=257 0 0\n/swap/swapfile none swap defaults 0 0\nother /data ext4 defaults 0 2\n' >"$test_tmp/staged/etc/fstab"
# Use real offline systemctl enablement, not a stub: without the service and
# its Requires links an older snapshot never switches its noauto swap on.
live_units=$test_tmp/top/@/etc/systemd/system
mkdir -p "$live_units/systemd-logind.service.d" "$test_tmp/staged/etc/systemd/system"
cp "$ROOT/default/systemd/system/omarchy-hibernate-swap.service" "$live_units/"
cp "$ROOT/default/systemd/system/systemd-logind.service.d/10-omarchy-hibernate-swap.conf" "$live_units/systemd-logind.service.d/"
printf '[Service]\nEnvironment=KEEP_ME=1\n' >"$test_tmp/staged/etc/systemd/system/local.service"
restore_mount() {
  bash -c '
    set -euo pipefail
    source "$1/functions"
    TOP=$1/top
    restore_swap_mount "$1/staged"
  ' _ "$test_tmp"
}
cp "$test_tmp/staged/etc/fstab" "$test_tmp/fstab.before"
mv "$live_units/omarchy-hibernate-swap.service" "$test_tmp/hibernate.service"
if restore_mount 2>"$test_tmp/policy.err"; then
  fail "a missing live hibernation service must not install an unusable noauto policy"
fi
cmp -s "$test_tmp/fstab.before" "$test_tmp/staged/etc/fstab" || fail "failed policy installation leaves fstab unchanged"
mv "$test_tmp/hibernate.service" "$live_units/omarchy-hibernate-swap.service"
restore_mount 2>"$test_tmp/policy.err" || fail "restore updates the snapshot swap mount" "$(cat "$test_tmp/policy.err")"
for unit in systemd-hibernate systemd-hybrid-sleep systemd-suspend-then-hibernate; do
  link=$test_tmp/staged/etc/systemd/system/$unit.service.requires/omarchy-hibernate-swap.service
  [[ $(readlink "$link") == /etc/systemd/system/omarchy-hibernate-swap.service ]] || fail "restored $unit requires the hibernation swap service"
done
cmp -s "$live_units/omarchy-hibernate-swap.service" "$test_tmp/staged/etc/systemd/system/omarchy-hibernate-swap.service" &&
  cmp -s "$live_units/systemd-logind.service.d/10-omarchy-hibernate-swap.conf" "$test_tmp/staged/etc/systemd/system/systemd-logind.service.d/10-omarchy-hibernate-swap.conf" &&
  [[ -f $test_tmp/staged/etc/systemd/system/local.service ]] || fail "restore carries the complete noauto policy without losing other units"
pass "older snapshots receive the noauto service, all three enablement links and logind settings"

grep -Fxq 'UUID=snapshot / btrfs subvol=@ 0 0' "$test_tmp/staged/etc/fstab" &&
  grep -Fxq 'other /data ext4 defaults 0 2' "$test_tmp/staged/etc/fstab" &&
  grep -Fxq '/swap/swapfile none swap noauto,pri=0 0 0' "$test_tmp/staged/etc/fstab" &&
  ! grep -q 'subvolid=\|subvol=/@/swap' "$test_tmp/staged/etc/fstab" || fail "restored fstab keeps snapshot settings but current swap entries"
pass "restoring an old snapshot carries over only the live swap mount and activation policy"

for swap_layout in @swap @/swap; do
  rm -rf "$test_tmp/top/@swap" "$test_tmp/top/@/swap"
  write_swap_magic 4096 SWAPSPACE2
  printf 'resume=UUID=root resume_offset=12\n' >"$test_tmp/staged/etc/cmdline.d/resume.conf"
  out=$(SWAP_LAYOUT=$swap_layout bash -c '
    set -euo pipefail
    source "$1/functions"
    TOP=$1/top
    image_get() { echo "quiet resume=UUID=root resume_offset=12345"; }
    btrfs() { [[ ${@: -1} == "$TOP/$SWAP_LAYOUT/swapfile" ]] || return 1; echo 1234; }
    derive_image() { [[ $2 == "quiet resume=UUID=root resume_offset=1234" ]] || return 1; echo refreshed; }
    restore_resume_image old "$1/staged"
  ' _ "$test_tmp") || fail "restore reads the $swap_layout offset"
  [[ $out == refreshed && $(<"$test_tmp/staged/etc/cmdline.d/resume.conf") == 'resume=UUID=root resume_offset=1234' ]] ||
    fail "restore refreshes boot image and future rebuild inputs ($swap_layout)"
done
pass "restores refresh exact resume offsets from current and legacy layouts"
