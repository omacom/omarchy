#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

fake_bin="$test_tmp/bin"
mkdir -p "$fake_bin" "$test_tmp/disk/by-partuuid"
calls="$test_tmp/calls.log"
: >"$calls"
touch "$test_tmp/esp-attached"
ln -s "$test_tmp/esp-attached" "$test_tmp/disk/by-partuuid/1111-aaaa"

cat >"$fake_bin/findmnt" <<'STUB'
#!/bin/bash
if [[ $* == *"-no SOURCE /"* ]]; then
  echo /dev/mapper/omarchy_root0
elif [[ $* == *"-no FSTYPE /"* ]]; then
  echo btrfs
elif [[ $* == *"--mountpoint"* ]]; then
  echo "findmnt $*" >>"$TEST_LOG"
  echo /dev/sdz1
fi
exit 0
STUB

cat >"$fake_bin/btrfs" <<'STUB'
#!/bin/bash
printf 'btrfs %s\n' "$*" >>"$TEST_LOG"
case "$*" in
  "filesystem show --raw /")
    printf '\tdevid    1 size 100.00GiB used 20.00GiB path /dev/mapper/omarchy_root0\n' ;;
  "inspect-internal dump-super /dev/mapper/omarchy_root0")
    echo "dev_item.devid         1" ;;
  "inspect-internal dump-tree -t chunk /dev/mapper/omarchy_root0")
    printf '%s\n' \
      '        stripe 0 devid 1 offset 13631488' \
      '        stripe 1 devid 2 offset 13631488' \
      '        stripe 0 devid 3 offset 22020096' ;;
  "filesystem df /")
    echo "Data, RAID1: total=10.00GiB, used=8.00GiB"
    echo "Metadata, RAID1: total=1.00GiB, used=512.00MiB" ;;
esac
exit 0
STUB

cat >"$fake_bin/lsblk" <<'STUB'
#!/bin/bash
case "$*" in
  *"-nsrpo NAME,FSTYPE /dev/mapper/omarchy_root0")
    printf '%s\n' "/dev/mapper/omarchy_root0 crypt" "/dev/nvme0n1p2 crypto_LUKS" "/dev/nvme0n1 btrfs" ;;
  *"-nsrpo NAME,TYPE /dev/mapper/omarchy_root0")
    printf '%s\n' "/dev/mapper/omarchy_root0 crypt" "/dev/nvme0n1p2 part" "/dev/nvme0n1 disk" ;;
  *"-dbpno NAME,TYPE,SIZE,RM,TRAN /dev/sdb") echo "/dev/sdb disk 107374182400 0 sata" ;;
  *"-dbpno NAME,TYPE,SIZE,RM,TRAN /dev/sdc") echo "/dev/sdc disk 107374182400 0 sata" ;;
  *"-dbpno NAME,TYPE,SIZE,RM,TRAN")
    printf '%s\n' "/dev/nvme0n1 disk 536870912000 0 nvme" "/dev/sdb disk 107374182400 0 sata" "/dev/sdc disk 107374182400 0 sata" ;;
  *"-bdnro SIZE"*) echo 107374182400 ;;
  *"-nro NAME"*) : ;;
  *"-dno PARTUUID /dev/sdb1") echo BBBB-2222 ;;
  *"-dno PARTUUID /dev/sdc1") echo CCCC-3333 ;;
  *) exit 0 ;;
esac
STUB

cat >"$fake_bin/blkid" <<'STUB'
#!/bin/bash
case "${!#}" in
  /dev/nvme0n1p2) echo aaaaaaaa-0000-0000-0000-000000000000 ;;
  /dev/sdb2) echo dddddddd-0000-0000-0000-000000000000 ;;
  /dev/sdc2) echo eeeeeeee-0000-0000-0000-000000000000 ;;
  *) echo ffffffff-0000-0000-0000-000000000000 ;;
esac
STUB

cat >"$fake_bin/wipefs" <<'STUB'
#!/bin/bash
exit 0
STUB

cat >"$fake_bin/cryptsetup" <<'STUB'
#!/bin/bash
printf 'cryptsetup %s\n' "$*" >>"$TEST_LOG"
cat >/dev/null 2>&1 || true
exit 0
STUB

for command in parted partprobe udevadm mkfs.fat omarchy-boot-rebuild; do
  cat >"$fake_bin/$command" <<STUB
#!/bin/bash
printf '$command %s\n' "\$*" >>"\$TEST_LOG"
exit 0
STUB
done

cat >"$fake_bin/omarchy-boot-mirror" <<'STUB'
#!/bin/bash
printf 'omarchy-boot-mirror %s\n' "$*" >>"$TEST_LOG"
STUB

cat >"$fake_bin/sudo" <<'STUB'
#!/bin/bash
exec "$@"
STUB
chmod +x "$fake_bin"/*

run() {
  TEST_LOG="$calls" PATH="$fake_bin:$PATH" LUKS_PASSPHRASE=secret \
    OMARCHY_DISK_REBUILD_TEST=1 \
    OMARCHY_DISK_LOCK="$test_tmp/lock" \
    OMARCHY_CRYPTTAB_INITRAMFS="$test_tmp/crypttab.initramfs" \
    OMARCHY_KERNEL_CMDLINE_FILE="$test_tmp/cmdline" \
    OMARCHY_BOOT_MIRRORS_CONF="$test_tmp/boot-mirrors.conf" \
    OMARCHY_FSTAB="$test_tmp/fstab" \
    OMARCHY_BOOT_MIRROR="$fake_bin/omarchy-boot-mirror" \
    bash "$ROOT/bin/omarchy-disk-rebuild" "$@"
}

printf 'root=/dev/mapper/omarchy_root2 rd.luks.name=aaaaaaaa-0000-0000-0000-000000000000=omarchy_root0 rd.luks.name=bbbbbbbb-0000-0000-0000-000000000000=omarchy_root1 rd.luks.name=cccccccc-0000-0000-0000-000000000000=omarchy_root2 rootflags=subvol=@\n' >"$test_tmp/cmdline"
printf '%s\n' \
  'omarchy_root0 UUID=aaaaaaaa-0000-0000-0000-000000000000 none luks' \
  'omarchy_root1 UUID=bbbbbbbb-0000-0000-0000-000000000000 none luks' \
  'omarchy_root2 UUID=cccccccc-0000-0000-0000-000000000000 none luks' >"$test_tmp/crypttab.initramfs"
printf 'PARTUUID=1111-aaaa\nPARTUUID=9999-gone\n' >"$test_tmp/boot-mirrors.conf"
printf 'UUID=dddd  /data  vfat  nofail  0 0\nUUID=aaaa  /boot  vfat  umask=0077  0 2\n' >"$test_tmp/fstab"

run status >"$test_tmp/out" 2>&1 || fail "status succeeds"
grep -q 'missing device ids: 2 3' "$test_tmp/out" || fail "status names every missing device id" "$(<"$test_tmp/out")"
pass "status names every missing device id"

# One or more missing disks are each replaced, and the encrypted volumes they
# replace leave crypttab and the command line.
run rebuild --yes /dev/sdb /dev/sdc >"$test_tmp/out" 2>&1 || fail "rebuild replaces every missing disk" "$(<"$test_tmp/out")"
grep -q '^btrfs replace start -B 2 /dev/mapper/omarchy_root1 /' "$calls" ||
  fail "the first missing device is replaced" "$(cat "$calls")"
grep -q '^btrfs replace start -B 3 /dev/mapper/omarchy_root2 /' "$calls" ||
  fail "the second missing device is replaced" "$(cat "$calls")"
! grep -q '^btrfs balance' "$calls" ||
  fail "a completed replace needs no rebalance" "$(cat "$calls")"
! grep -q 'bbbbbbbb' "$test_tmp/crypttab.initramfs" || fail "the missing volume leaves crypttab" "$(cat "$test_tmp/crypttab.initramfs")"
! grep -q 'cccccccc' "$test_tmp/crypttab.initramfs" || fail "every missing volume leaves crypttab" "$(cat "$test_tmp/crypttab.initramfs")"
grep -q 'omarchy_root1 UUID=dddddddd' "$test_tmp/crypttab.initramfs" || fail "the replacement is recorded" "$(cat "$test_tmp/crypttab.initramfs")"
! grep -q 'bbbbbbbb\|cccccccc' "$test_tmp/cmdline" || fail "the missing volumes leave the command line" "$(cat "$test_tmp/cmdline")"
grep -q 'rd.luks.name=dddddddd-0000-0000-0000-000000000000=omarchy_root1' "$test_tmp/cmdline" ||
  fail "the replacement unlocks from the command line" "$(cat "$test_tmp/cmdline")"
grep -q '^omarchy-boot-mirror remove 9999-gone' "$calls" || fail "a mirror that is gone is dropped" "$(cat "$calls")"
grep -q '^omarchy-boot-mirror add bbbb-2222' "$calls" || fail "the new ESP joins the mirrors" "$(cat "$calls")"
grep -q '^omarchy-boot-rebuild' "$calls" || fail "the boot images are rebuilt" "$(cat "$calls")"
! grep -q -- '--mountpoint /data' "$calls" || fail "a vfat data drive is never taken for the ESP" "$(cat "$calls")"
grep -q -- '--mountpoint /boot' "$calls" || fail "the boot mountpoint is the ESP candidate" "$(cat "$calls")"
grep -q 'root=/dev/mapper/omarchy_root0' "$test_tmp/cmdline" ||
  fail "root= is repointed at a surviving mapper" "$(cat "$test_tmp/cmdline")"
pass "rebuild replaces every missing disk"

# No missing device: a RAID0 filesystem can be converted to RAID1 in place.
cat >"$fake_bin/btrfs" <<'STUB'
#!/bin/bash
printf 'btrfs %s\n' "$*" >>"$TEST_LOG"
case "$*" in
  "filesystem show --raw /")
    printf '%s\n' \
      $'\tdevid    1 size 100.00GiB used 20.00GiB path /dev/mapper/omarchy_root0' \
      $'\tdevid    2 size 100.00GiB used 20.00GiB path /dev/mapper/omarchy_root1' ;;
  "inspect-internal dump-super /dev/mapper/omarchy_root0") echo "dev_item.devid         1" ;;
  "inspect-internal dump-super /dev/mapper/omarchy_root1") echo "dev_item.devid         2" ;;
  "inspect-internal dump-tree -t chunk /dev/mapper/omarchy_root0")
    printf '%s\n' '        stripe 0 devid 1 offset 13631488' '        stripe 1 devid 2 offset 13631488' ;;
  "filesystem df /")
    echo "Data, RAID0: total=10.00GiB, used=8.00GiB"
    echo "Metadata, RAID0: total=1.00GiB, used=512.00MiB" ;;
esac
exit 0
STUB
chmod +x "$fake_bin/btrfs"
printf 'omarchy_root3 UUID=9999 none luks\n' >>"$test_tmp/crypttab.initramfs"
sed -i 's/$/ rd.luks.name=9999=omarchy_root3/' "$test_tmp/cmdline"
: >"$calls"
run rebuild --yes --profile raid1 >"$test_tmp/out" 2>&1 || fail "a redundant profile is restored in place" "$(<"$test_tmp/out")"
grep -q '^btrfs balance start -dconvert=raid1 -mconvert=raid1 /' "$calls" ||
  fail "a redundant profile is restored in place" "$(cat "$calls")"
! grep -q '9999' "$test_tmp/crypttab.initramfs" ||
  fail "a stale root volume leaves crypttab without a missing device" "$(cat "$test_tmp/crypttab.initramfs")"
! grep -q '9999' "$test_tmp/cmdline" ||
  fail "a stale root volume leaves the command line" "$(cat "$test_tmp/cmdline")"
pass "a redundant profile is restored in place"

# A RAID0 filesystem with a missing disk has no data to rebuild.
cat >"$fake_bin/btrfs" <<'STUB'
#!/bin/bash
printf 'btrfs %s\n' "$*" >>"$TEST_LOG"
case "$*" in
  "filesystem show --raw /")
    printf '\tdevid    1 size 100.00GiB used 20.00GiB path /dev/mapper/omarchy_root0\n' ;;
  "inspect-internal dump-super /dev/mapper/omarchy_root0") echo "dev_item.devid         1" ;;
  "inspect-internal dump-tree -t chunk /dev/mapper/omarchy_root0")
    printf '%s\n' '        stripe 0 devid 1 offset 13631488' '        stripe 1 devid 2 offset 13631488' ;;
  "filesystem df /")
    echo "Data, RAID0: total=10.00GiB, used=8.00GiB"
    echo "Metadata, RAID0: total=1.00GiB, used=512.00MiB" ;;
esac
exit 0
STUB
chmod +x "$fake_bin/btrfs"
if run rebuild --yes /dev/sdb >"$test_tmp/out" 2>&1; then
  fail "a RAID0 filesystem with a missing disk is refused"
fi
grep -q 'no copy of the data to rebuild' "$test_tmp/out" || fail "a RAID0 filesystem with a missing disk is refused" "$(<"$test_tmp/out")"
pass "a RAID0 filesystem with a missing disk is refused"
