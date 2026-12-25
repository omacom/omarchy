#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

fake_bin="$test_tmp/bin"
mkdir -p "$fake_bin"
calls="$test_tmp/calls.log"
: >"$calls"

# The test machine: a Btrfs root on an encrypted partition of nvme0n1, one
# blank SATA disk (sdb), one USB stick (sdc) and one disk with an old signature
# (sdd).
cat >"$fake_bin/findmnt" <<'STUB'
#!/bin/bash
if [[ $* == *"-no SOURCE /"* || ( $1 == -no && $2 == SOURCE && ${!#} == / ) ]]; then
  echo /dev/mapper/omarchy_root0
elif [[ $* == *"-no FSTYPE /"* ]]; then
  echo "${ROOT_FSTYPE:-btrfs}"
fi
exit 0
STUB

cat >"$fake_bin/lsblk" <<'STUB'
#!/bin/bash
case "$*" in
  *"-nsrpo NAME,FSTYPE /dev/mapper/omarchy_root0")
    printf '%s\n' "/dev/mapper/omarchy_root0 crypt" "/dev/nvme0n1p2 crypto_LUKS" "/dev/nvme0n1 btrfs" ;;
  *"-nsrpo NAME,TYPE /dev/mapper/omarchy_root0")
    printf '%s\n' "/dev/mapper/omarchy_root0 crypt" "/dev/nvme0n1p2 part" "/dev/nvme0n1 disk" ;;
  *"-nso NAME,TYPE,FSTYPE,SIZE /dev/mapper/omarchy_root0")
    printf '%s\n' "/dev/mapper/omarchy_root0 crypt" "/dev/nvme0n1p2 part crypto_LUKS" "/dev/nvme0n1 disk" ;;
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
  *"-nro NAME /dev/sdb") echo /dev/sdb ;;
  *"-nro NAME") : ;;
  *"-dno PARTUUID /dev/sdb1") echo ABCD-1234 ;;
  *) exit 0 ;;
esac
STUB

cat >"$fake_bin/btrfs" <<'STUB'
#!/bin/bash
printf 'btrfs %s\n' "$*" >>"$TEST_LOG"
case "$*" in
  "filesystem show --raw /")
    printf '\tdevid    1 size 100.00GiB used 20.00GiB path /dev/mapper/omarchy_root0\n' ;;
  "filesystem df /")
    echo "Data, RAID0: total=10.00GiB, used=8.00GiB"
    echo "Metadata, RAID0: total=1.00GiB, used=512.00MiB" ;;
esac
exit 0
STUB

cat >"$fake_bin/wipefs" <<'STUB'
#!/bin/bash
[[ ${!#} == /dev/sdd ]] && echo "/dev/sdd: 0x438 ext4"
exit 0
STUB

cat >"$fake_bin/cryptsetup" <<'STUB'
#!/bin/bash
printf 'cryptsetup %s\n' "$*" >>"$TEST_LOG"
case " $* " in
  *" open --test-passphrase "*) cat >/dev/null; exit 0 ;;
esac
cat >/dev/null 2>&1 || true
exit 0
STUB

cat >"$fake_bin/blkid" <<'STUB'
#!/bin/bash
echo 11111111-2222-3333-4444-555555555555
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
    OMARCHY_DISK_GROW_TEST=1 \
    OMARCHY_DISK_LOCK="$test_tmp/lock" \
    OMARCHY_CRYPTTAB_INITRAMFS="$test_tmp/crypttab.initramfs" \
    OMARCHY_KERNEL_CMDLINE_FILE="$test_tmp/cmdline" \
    OMARCHY_BOOT_MIRRORS_CONF="$test_tmp/boot-mirrors.conf" \
    OMARCHY_BOOT_MIRROR="$fake_bin/omarchy-boot-mirror" \
    bash "$ROOT/bin/omarchy-disk-grow" "$@"
}

printf 'root=/dev/mapper/omarchy_root0 rootflags=subvol=@\n' >"$test_tmp/cmdline"
printf 'omarchy_root0 UUID=aaaaaaaa none luks\n' >"$test_tmp/crypttab.initramfs"

# The root must be Btrfs: other filesystems cannot span disks.
if ROOT_FSTYPE=ext4 run grow --yes /dev/sdb >"$test_tmp/out" 2>&1; then
  fail "a non-Btrfs root is refused"
fi
grep -q "only Btrfs" "$test_tmp/out" || fail "a non-Btrfs root is refused" "$(<"$test_tmp/out")"
pass "a non-Btrfs root is refused"

# In-use disks are never taken: the root's own disk, one with a partition and
# an old signature, and removable media without the flag.
for disk in /dev/nvme0n1 /dev/sdd /dev/sdc; do
  if run grow --yes "$disk" >"$test_tmp/out" 2>&1; then
    fail "$disk is refused"
  fi
  pass "$disk is refused"
done

# A blank internal disk gets an ESP and an encrypted root partition, joins the
# Btrfs filesystem, is recorded for boot, and the chunks are rebalanced.
: >"$calls"
run grow --yes /dev/sdb >"$test_tmp/out" 2>&1 || fail "a blank disk grows the root" "$(<"$test_tmp/out")"
grep -q '^parted .*mkpart ESP' "$calls" || fail "the new disk gets an ESP" "$(cat "$calls")"
grep -q '^mkfs.fat' "$calls" || fail "the ESP is formatted" "$(cat "$calls")"
grep -q '^cryptsetup luksFormat' "$calls" || fail "the new disk is LUKS-formatted" "$(cat "$calls")"
grep -q '^btrfs device add -f /dev/mapper/omarchy_root1 /' "$calls" ||
  fail "the encrypted disk joins the filesystem" "$(cat "$calls")"
grep -q '^btrfs balance start -dconvert=raid0 -mconvert=raid0 /' "$calls" ||
  fail "the chunks are rebalanced" "$(cat "$calls")"
grep -q '^omarchy_root1 UUID=11111111-2222-3333-4444-555555555555 none luks' "$test_tmp/crypttab.initramfs" ||
  fail "the new volume is recorded for the next boot" "$(cat "$test_tmp/crypttab.initramfs")"
grep -q 'rd.luks.name=11111111-2222-3333-4444-555555555555=omarchy_root1' "$test_tmp/cmdline" ||
  fail "the command line unlocks the new volume" "$(cat "$test_tmp/cmdline")"
grep -q '^omarchy-boot-mirror add abcd-1234' "$calls" || fail "the new ESP joins the boot mirrors" "$(cat "$calls")"
grep -q '^omarchy-boot-rebuild' "$calls" || fail "the boot images are rebuilt" "$(cat "$calls")"
pass "a blank disk grows the root"

# --no-balance only adds the space.
: >"$calls"
run grow --yes --no-balance /dev/sdb >"$test_tmp/out" 2>&1 || fail "a grow without a balance still adds the disk"
! grep -q '^btrfs balance' "$calls" || fail "a grow without a balance does not rebalance" "$(cat "$calls")"
pass "a grow without a balance only adds the disk"

# A persistent /dev/disk/by-id name is resolved before partition names are made.
mkdir -p "$test_tmp/by-id"
ln -sfn /dev/sdb "$test_tmp/by-id/test-disk"
: >"$calls"
run grow --yes --no-balance "$test_tmp/by-id/test-disk" >"$test_tmp/out" 2>&1 ||
  fail "a by-id disk is accepted" "$(<"$test_tmp/out")"
grep -q '^parted --script /dev/sdb mklabel gpt' "$calls" ||
  fail "the by-id disk is resolved" "$(cat "$calls")"
grep -q '^mkfs.fat .* /dev/sdb1' "$calls" ||
  fail "its partition paths come from the real disk" "$(cat "$calls")"
pass "a by-id disk is resolved before partitioning"

# status reports without changing anything.
: >"$calls"
run status >"$test_tmp/out" 2>&1 || fail "status succeeds"
grep -q 'root: /dev/mapper/omarchy_root0 (btrfs)' "$test_tmp/out" || fail "status names the root" "$(<"$test_tmp/out")"
! grep -qE '^(parted|cryptsetup|btrfs device|btrfs balance)' "$calls" || fail "status changes nothing" "$(cat "$calls")"
pass "status reports without changing anything"
