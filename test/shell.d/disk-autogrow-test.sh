#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

fake_bin="$test_tmp/bin"
mkdir -p "$fake_bin"
calls="$test_tmp/calls.log"
: >"$calls"

# The test machine: an XFS root on an LVM logical volume inside LUKS.
cat >"$fake_bin/findmnt" <<'STUB'
#!/bin/bash
[[ $2 == SOURCE ]] && echo /dev/mapper/omarchy-root
[[ $2 == FSTYPE ]] && echo "${ROOT_FSTYPE:-xfs}"
exit 0
STUB

cat >"$fake_bin/lsblk" <<'STUB'
#!/bin/bash
case "$*" in
  *"-nsrpo NAME,TYPE /dev/mapper/omarchy-root")
    printf '%s\n' "/dev/mapper/cryptlvm crypt" "/dev/nvme0n1p2 part crypto_LUKS" "/dev/nvme0n1 disk" ;;
  *"-nsrpo NAME,FSTYPE /dev/mapper/omarchy-root")
    printf '%s\n' "/dev/mapper/cryptlvm crypt" "/dev/nvme0n1p2 crypto_LUKS" "/dev/nvme0n1" ;;
  *"-dbpno NAME,TYPE,SIZE,RM,TRAN /dev/sdb") echo "/dev/sdb disk 107374182400 0 sata" ;;
  *"-dbpno NAME,TYPE,SIZE,RM,TRAN /dev/sdc") echo "/dev/sdc disk 8589934592 1 usb" ;;
  *"-dbpno NAME,TYPE,SIZE,RM,TRAN /dev/sdd") echo "/dev/sdd disk 107374182400 0 sata" ;;
  *"-dbpno NAME,TYPE,SIZE,RM,TRAN /dev/nvme0n1") echo "/dev/nvme0n1 disk 536870912000 0 nvme" ;;
  *"-dbpno NAME,TYPE,SIZE,RM,TRAN")
    printf '%s\n' "/dev/nvme0n1 disk 536870912000 0 nvme" "/dev/sdb disk 107374182400 0 sata" \
      "/dev/sdc disk 8589934592 1 usb" "/dev/sdd disk 107374182400 0 sata" ;;
  *"-bdnro SIZE /dev/sdd") echo 107374182400 ;;
  *"-bdnro SIZE"*) echo 107374182400 ;;
  *"-nro NAME /dev/sdd") printf '%s\n' /dev/sdd /dev/sdd1 ;;
  *"-nro NAME") : ;;
  *) exit 0 ;;
esac
STUB

cat >"$fake_bin/lvs" <<'STUB'
#!/bin/bash
echo "  omarchy root 100g"
STUB

cat >"$fake_bin/pvs" <<'STUB'
#!/bin/bash
echo "  /dev/mapper/cryptlvm"
STUB

cat >"$fake_bin/wipefs" <<'STUB'
#!/bin/bash
# /dev/sdd carries an old filesystem; every other disk is blank.
[[ ${!#} == /dev/sdd ]] && echo "/dev/sdd: 0x438 ext4"
exit 0
STUB

cat >"$fake_bin/cryptsetup" <<'STUB'
#!/bin/bash
printf 'cryptsetup %s\n' "$*" >>"$TEST_LOG"
exit 0
STUB

cat >"$fake_bin/blkid" <<'STUB'
#!/bin/bash
echo 11111111-2222-3333-4444-555555555555
STUB

for command in pvcreate vgextend lvextend xfs_growfs omarchy-boot-rebuild df; do
  cat >"$fake_bin/$command" <<STUB
#!/bin/bash
printf '$command %s\n' "\$*" >>"\$TEST_LOG"
exit 0
STUB
done

cat >"$fake_bin/omarchy-notification-send" <<'STUB'
#!/bin/bash
printf 'notify %s\n' "$*" >>"$TEST_LOG"
STUB

cat >"$fake_bin/sudo" <<'STUB'
#!/bin/bash
exec "$@"
STUB
chmod +x "$fake_bin"/*

# The disks are file stand-ins, not real block devices.
run() {
  TEST_LOG="$calls" PATH="$fake_bin:$PATH" LUKS_PASSPHRASE=secret OMARCHY_DISK_AUTOGROW_TEST=1 \
    OMARCHY_DISK_AUTOGROW_CONFIG="$test_tmp/disk-autogrow.conf" \
    OMARCHY_CRYPTTAB_INITRAMFS="$test_tmp/crypttab.initramfs" \
    OMARCHY_LVM_GROW_KEY_DROPIN="$test_tmp/99-key.conf" \
    OMARCHY_DISK_AUTOGROW_LOCK="$test_tmp/lock" \
    bash "$ROOT/bin/omarchy-disk-autogrow" "$@"
}

# The root must be XFS: other filesystems cannot grow online.
if ROOT_FSTYPE=ext4 run grow --yes /dev/sdb >"$test_tmp/out" 2>&1; then
  fail "a non-XFS root is refused"
fi
grep -q "only XFS" "$test_tmp/out" || fail "a non-XFS root is refused" "$(<"$test_tmp/out")"
pass "a non-XFS root is refused"

# In-use disks are never taken: the root's own disk, one with a partition,
# one with an old signature, and removable media without the flag.
for disk in /dev/nvme0n1 /dev/sdd /dev/sdc; do
  if run grow --yes "$disk" >"$test_tmp/out" 2>&1; then
    fail "$disk is refused"
  fi
  pass "$disk is refused"
done

# A blank internal disk is encrypted, added to the volume group, and the
# logical volume and filesystem grow in that order.
: >"$calls"
run grow --yes /dev/sdb >"$test_tmp/out" 2>&1 || fail "a blank disk grows the root" "$(<"$test_tmp/out")"
grep -q '^cryptsetup luksFormat' "$calls" || fail "the new disk is LUKS-formatted" "$(cat "$calls")"
pv=$(grep -n '^pvcreate' "$calls" | cut -d: -f1)
vg=$(grep -n '^vgextend' "$calls" | cut -d: -f1)
lv=$(grep -n '^lvextend' "$calls" | cut -d: -f1)
xfs=$(grep -n '^xfs_growfs' "$calls" | cut -d: -f1)
[[ -n $pv && -n $vg && -n $lv && -n $xfs ]] || fail "every grow step runs" "$(cat "$calls")"
(( pv < vg && vg < lv && lv < xfs )) || fail "the grow steps run in order" "$(cat "$calls")"
grep -q '^omarchy-pv-11111111 UUID=11111111-2222-3333-4444-555555555555 none luks' "$test_tmp/crypttab.initramfs" ||
  fail "the new volume is recorded for the next boot" "$(cat "$test_tmp/crypttab.initramfs" 2>/dev/null)"
grep -q '^omarchy-boot-rebuild' "$calls" || fail "the boot images are rebuilt" "$(cat "$calls")"
pass "a blank disk grows the root in order"

# udev's unattended run without a key file only reports the disk.
: >"$calls"
printf 'AUTO=yes\n' >"$test_tmp/disk-autogrow.conf"
run grow --auto >"$test_tmp/out" 2>&1 || fail "an unattended run without a key reports" "$(<"$test_tmp/out")"
grep -q '^notify' "$calls" || fail "an unattended run without a key reports" "$(cat "$calls")"
! grep -q '^pvcreate' "$calls" || fail "an unattended run without a key changes nothing" "$(cat "$calls")"
pass "an unattended run without a key only reports"
