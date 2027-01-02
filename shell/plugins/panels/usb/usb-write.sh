#!/bin/bash
#
# Writes a disk image to a removable drive and verifies it byte-for-byte.
# Runs as root through pkexec, driven by the omarchy.usb bar widget.
#
# Usage: usb-write.sh <image> <device> [expected-serial]

set -euo pipefail

image=${1:?usage: usb-write.sh <image> <device>}
device=${2:?usage: usb-write.sh <image> <device>}

# Safety rails: whole disks only, and removable ones only.
if [[ ! $device =~ ^/dev/(sd[a-z]+|mmcblk[0-9]+|nvme[0-9]+n[0-9]+)$ ]]; then
  echo "FAIL bad-device"
  exit 1
fi

base=${device#/dev/}
# The pattern above already rejects partitions (mmcblk0p1, sdb1), so keep the
# full disk name: stripping at the first "p" would turn a valid /dev/sdp into
# /dev/sd and check the wrong drive.
removable=$(cat "/sys/block/$base/removable" 2>/dev/null || echo 0)
transport=$(readlink -f "/sys/block/$base/device" 2>/dev/null || echo "")
# USB sticks and portable SSDs often report removable=0. Accept a drive that
# is removable or that sits behind a USB bridge, never an internal disk.
if [[ $removable != 1 && $transport != *"/usb"* ]]; then
  echo "FAIL not-removable"
  exit 1
fi

# The name is only a number the kernel reuses: when a drive is unplugged and
# another takes the same name, the caller passes the serial it picked and we
# refuse to write anything else.
expected_serial=${3:-}
if [[ -z $expected_serial ]]; then
  echo "FAIL missing-serial"
  exit 1
fi
serial=$(lsblk -dn -o SERIAL "$device" 2>/dev/null || echo "")
if [[ $serial != "$expected_serial" ]]; then
  echo "FAIL different-drive"
  exit 1
fi

if [[ ! -f $image ]]; then
  echo "FAIL no-image"
  exit 1
fi

# Open the image once so a download replacing the path cannot change the file
# between the size check, the write and the verification.
exec 3<"$image"
image=/proc/self/fd/3
exec 4<&3

# Refuse an image larger than the drive before touching anything: dd would
# destroy the old contents and still fail at the end of the media.
image_size=$(stat -Lc%s "$image")
drive_size=$(blockdev --getsize64 "$device" 2>/dev/null || echo 0)
if (( image_size > drive_size )); then
  echo "FAIL image-too-big"
  exit 1
fi

# A zero-byte image (a failed download, say) would write nothing and then
# "verify" against an empty readback, reporting success over the old contents.
if (( image_size == 0 )); then
  echo "FAIL empty-image"
  exit 1
fi

# One writer across the desktop: the bar has one widget per monitor, so
# lock the target drive and the single-write flag in the helper.
# One writer per drive: a second invocation on the same device is refused
# instead of racing the first.
exec 8>"/run/lock/usb-write-all.lock"
if ! flock -n 8; then
  echo "FAIL busy"
  exit 1
fi
exec 9>"/run/lock/usb-write-${base}.lock"
if ! flock -n 9; then
  echo "FAIL busy"
  exit 1
fi

# System mountpoints are never unmounted or written over. Keep this list in
# step with is_system_mountpoint in bin/omarchy-drive-unmount.
is_system_mount() {
  case $1 in
    /|"[SWAP]"|/boot|/boot/*|/efi|/efi/*|/home|/var|/var/*|/tmp|/etc|/usr|/nix|/.snapshots) return 0 ;;
    *) return 1 ;;
  esac
}

# Collect every mountpoint on the whole disk and each partition below it
# before unmounting any, so a protected or busy mount refuses the write
# before earlier mounts are already torn down. Read them from lsblk without
# -r: raw mode escapes spaces and newlines ("/run/media/user/My USB" becomes
# ".../My\x20USB" and two mounts join into one cell with \x0a), and that
# spelling names no real mount, so unmounting by it would fail and abort the
# write. Plain output prints each mountpoint on its own line, spaces intact.
mountpoints=()
collect_mountpoints() {
  local src=$1 mp
  while IFS= read -r mp; do
    [[ -n $mp ]] || continue
    mountpoints+=("$mp")
  done < <(lsblk -no MOUNTPOINTS "$src" 2>/dev/null | awk 'NF')
}
collect_mountpoints "$device"
while IFS= read -r name; do
  [[ -n $name ]] || continue
  collect_mountpoints "/dev/$name"
done < <(lsblk -rno NAME "$device" | tail -n +2)

for mp in "${mountpoints[@]}"; do
  if is_system_mount "$mp"; then
    echo "FAIL system-mount $mp"
    exit 1
  fi
done

# Unmount everything on the drive. A busy mount refuses the write rather
# than letting dd cut the filesystem out from under its users.
declare -A mount_seen=()
for mp in "${mountpoints[@]}"; do
  [[ -z ${mount_seen["$mp"]+x} ]] || continue
  mount_seen["$mp"]=1
  umount "$mp" || { echo "FAIL busy-mount $mp"; exit 1; }
done

# A mount that is still there after the attempts above (busy: an application
# holds a file open) must stop the write. Writing anyway would overwrite the
# filesystem those applications are still using.
still_mounted=""
check_mounted() {
  local src=$1 mp
  while IFS= read -r mp; do
    [[ -n $mp ]] || continue
    if is_system_mount "$mp"; then
      echo "FAIL system-mount $mp"
      exit 1
    fi
    still_mounted=$mp
  done < <(lsblk -no MOUNTPOINTS "$src" 2>/dev/null | awk 'NF')
}
check_mounted "$device"
while IFS= read -r name; do
  [[ -n $name ]] || continue
  check_mounted "/dev/$name"
done < <(lsblk -rno NAME "$device" | tail -n +2)
if [[ -n $still_mounted ]]; then
  echo "FAIL busy-mount $still_mounted"
  exit 1
fi

# Lock any encrypted mapping left open after unmounting, so the raw disk is
# not written while a stale mapping still points at it. udisksctl lock takes
# the encrypted backing partition, not the cleartext /dev/mapper node, so
# resolve each open mapping to the device it sits on through sysfs. The
# lock's own chatter goes to stderr: stdout carries only the FAIL/OK result.
while IFS= read -r crypt_name; do
  [[ -n $crypt_name ]] || continue
  backing=""
  for slave in "/sys/block/$crypt_name/slaves/"*; do
    [[ -e $slave ]] || continue
    backing="/dev/${slave##*/}"
    break
  done
  if [[ -z $backing ]]; then
    echo "FAIL lock-mapping $crypt_name"
    exit 1
  fi
  udisksctl lock -b "$backing" >&2 || { echo "FAIL lock-mapping $crypt_name"; exit 1; }
done < <(lsblk -rno NAME,TYPE "$device" 2>/dev/null | awk '$2 == "crypt" { print $1 }')

# Refuse a drive that belongs to a live multi-device btrfs volume. Every
# member shares one filesystem UUID, but lsblk attributes a mount to only the
# member it was mounted from, so the per-device mount checks above cannot see
# a volume that is mounted through a different member; writing this one would
# corrupt the live filesystem. Check the disk and each partition on it.
while IFS= read -r member; do
  [[ -n $member ]] || continue
  [[ $(lsblk -dn -o FSTYPE "$member" 2>/dev/null || echo "") == "btrfs" ]] || continue
  member_uuid=$(lsblk -dn -o UUID "$member" 2>/dev/null || echo "")
  [[ -n $member_uuid ]] || continue
  while IFS= read -r sibling; do
    [[ -n $sibling && $sibling != "$member" ]] || continue
    if [[ -n $(lsblk -no MOUNTPOINTS "$sibling" 2>/dev/null | awk 'NF') ]]; then
      echo "FAIL live-volume $sibling"
      exit 1
    fi
  done < <(lsblk -rno PATH,UUID 2>/dev/null | awk -v uuid="$member_uuid" '$2 == uuid { print $1 }')
done < <(lsblk -rno PATH "$device" 2>/dev/null)

# Refuse a device that is still held open anywhere, including a mount that
# lives only in another process's mount namespace (a container), which lsblk
# cannot see: a mount holds the block device across every namespace, and an
# exclusive open fails with EBUSY while any mount or opener holds it. Retry
# briefly to ride out a transient probe (udisks2, blkid) that opens the disk
# for a moment; a real mount does not clear.
device_held=1
for _ in 1 2 3 4 5; do
  if python3 - "$device" <<'PYEOF'
import errno, os, sys
try:
    fd = os.open(sys.argv[1], os.O_RDWR | os.O_EXCL)
except OSError as e:
    sys.exit(1 if e.errno == errno.EBUSY else 0)
os.close(fd)
PYEOF
  then
    device_held=0
    break
  fi
  sleep 0.2
done
if (( device_held )); then
  echo "FAIL busy-device"
  exit 1
fi

dd if=/proc/self/fd/3 of="$device" bs=4M conv=fsync status=none || { echo "FAIL write-error"; exit 1; }

# Hash the drive back from the media, not from the page cache the write just
# filled. conv=fsync already flushed this device's dirty pages to the media,
# so flush its buffer cache to make the read below reach the device again.
# blockdev --flushbufs is per-device: sync and /proc/sys/vm/drop_caches would
# stall and evict caches for the whole desktop just to verify one USB drive.
blockdev --flushbufs "$device"
size=$image_size
# A normal buffered read is intentional here. O_DIRECT rejects Python's
# unaligned byte buffers with EINVAL; the flush above ensures this read
# reaches the device without relying on alignment-specific APIs.
readback=$(python3 - "$device" "$size" <<'PYEOF'
import hashlib, sys
dev, size = sys.argv[1], int(sys.argv[2])
h = hashlib.sha256()
remaining = size
with open(dev, "rb", buffering=0) as media:
    while remaining > 0:
        chunk = media.read(min(4 * 1024 * 1024, remaining))
        if not chunk:
            break
        h.update(chunk)
        remaining -= len(chunk)
print(h.hexdigest())
PYEOF
)
source_sha=$(sha256sum /proc/self/fd/4 | cut -d' ' -f1)

if [[ $readback == "$source_sha" ]]; then
  echo "OK $source_sha"
else
  echo "FAIL mismatch"
  exit 1
fi
