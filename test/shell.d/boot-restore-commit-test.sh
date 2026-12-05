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

# Exercise the initramfs moves on scratch directories with stand-ins for
# Btrfs UUIDs and subvolume identity.
top=$test_tmp/restore-top
mkdir -p "$top/@/vm images" "$top/@/swap" "$top/@restore-1/vm images" "$top/@restore-1/swap"
printf 'old\n' >"$top/@/uuid"
printf 'staged\n' >"$top/@restore-1/uuid"
touch "$top/@/vm images/guest.img" "$top/@/swap/swapfile"
printf 'STAGED=@restore-1\nBACKUP=@backup-1\nSTAGED_UUID=staged\nROOT_UUID=old\nCHILDREN=swap:vm images\n' >"$top/journal"

hook_shell=(sh)
if [[ -x /usr/lib/initcpio/busybox ]]; then
  hook_shell=(/usr/lib/initcpio/busybox ash)
elif command -v busybox >/dev/null; then
  hook_shell=(busybox ash)
fi

restore_hook() {
  "${hook_shell[@]}" -c '
    . "$1"
    OMARCHY_RESTORE_JOURNAL=$2/journal
    omarchy_restore_uuid() { cat "$1/uuid" 2>/dev/null; }
    omarchy_restore_is_subvol() { [ -f "$1/guest.img" ] || [ -f "$1/swapfile" ]; }
    err() { printf "%s\n" "$*" >&2; }
    sync() { :; }
    "$3" "$2"
  ' _ "$ROOT/default/initcpio/hooks/omarchy-restore" "$top" "omarchy_restore_$1"
}

restore_hook apply && restore_hook apply || fail "applying a restore preserves spaces in child subvolume names"
[[ -f "$top/@/vm images/guest.img" && -f $top/@/swap/swapfile ]] || fail "both child subvolumes move into the restored root"
restore_hook rollback && restore_hook rollback || fail "an interrupted restore can move both children back"
[[ $(<"$top/@/uuid") == old && -f "$top/@/vm images/guest.img" && -f $top/@/swap/swapfile &&
  ! -e "$top/@restore-1/vm images/guest.img" ]] || fail "rollback returns both children to the original root"
pass "initramfs restore and rollback keep child subvolume paths intact"

# Swap header magic lives at PAGE_SIZE - 10 (4086 on 4 KiB, 16374 on 16 KiB,
# 65526 on 64 KiB), so restore-stage must check the host's page size rather
# than hardcoding 4086.
write_swap_magic() {
  local page_size=$1 magic=$2 swapfile=$test_tmp/top/@/swap/swapfile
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

rm -rf "$test_tmp/top/@/swap"
! swap_has_image 4096 || fail "a missing swapfile holds no hibernation image"
pass "a missing swapfile holds no hibernation image"

for page_size in 4096 16384 65536; do
  write_swap_magic "$page_size" "SWAPSPACE2"
  ! swap_has_image "$page_size" ||
    fail "a clean ${page_size}-byte swapfile holds no hibernation image" "$(cat "$test_tmp/swap.err")"
  [[ ! -s $test_tmp/swap.err ]] ||
    fail "reading a clean ${page_size}-byte swapfile emits no stderr" "$(cat "$test_tmp/swap.err")"
done
pass "clean swapfiles hold no hibernation image for 4 KiB, 16 KiB, and 64 KiB pages"

for page_size in 4096 16384 65536; do
  write_swap_magic "$page_size" 'S1SUSPEND\0'
  if (( page_size > 4096 )); then
    printf 'SWAPSPACE2' | dd of="$test_tmp/top/@/swap/swapfile" bs=1 seek=4086 conv=notrunc status=none
  fi
  swap_has_image "$page_size" ||
    fail "a hibernated ${page_size}-byte swapfile reports a hibernation image" "$(cat "$test_tmp/swap.err")"
  [[ ! -s $test_tmp/swap.err ]] ||
    fail "reading a hibernated ${page_size}-byte swapfile emits no stderr" "$(cat "$test_tmp/swap.err")"
done
pass "hibernated swapfiles report an image without stderr warnings for 4 KiB, 16 KiB, and 64 KiB pages"
