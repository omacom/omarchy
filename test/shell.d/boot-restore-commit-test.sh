#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"
source "$SHELL_TEST_DIR/boot-core.sh"

# Restore commit, cancel, and page-size-aware swap hibernation detection live in
# omarchy-boot-core.
run_boot_go_test '^TestRestoreCommitAndCancel$' \
  "restore commit, Secure Boot state cleanup, and cancel hibernation block removal"
run_boot_go_test '^TestSwapHoldsHibernationImage$' \
  "hibernated swapfiles report an image cleanly for 4 KiB, 16 KiB, and 64 KiB pages"

# Exercise the initramfs moves on scratch directories with stand-ins for
# Btrfs UUIDs and subvolume identity.
test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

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
