#!/bin/bash
#
# Writes a disk image to a removable drive and verifies it byte-for-byte.
# Runs as root through pkexec, driven by the omarchy.usb bar widget.
#
# Usage: usb-write.sh <image> <device>

set -euo pipefail

image=${1:?usage: usb-write.sh <image> <device>}
device=${2:?usage: usb-write.sh <image> <device>}

# Safety rails: whole disks only, and removable ones only.
if [[ ! $device =~ ^/dev/(sd[a-z]+|mmcblk[0-9]+|nvme[0-9]+n[0-9]+)$ ]]; then
  echo "FAIL bad-device"
  exit 1
fi

base=${device#/dev/}
base=${base%%p*}
if [[ $(cat "/sys/block/$base/removable" 2>/dev/null || echo 0) != 1 ]]; then
  echo "FAIL not-removable"
  exit 1
fi

if [[ ! -f $image ]]; then
  echo "FAIL no-image"
  exit 1
fi

# One writer per drive: a second invocation on the same device is refused
# instead of racing the first.
exec 9>"/run/lock/usb-write-${base}.lock"
if ! flock -n 9; then
  echo "FAIL busy"
  exit 1
fi

# Unmount everything on the drive. A busy mount refuses the write rather
# than letting dd cut the filesystem out from under its users.
targets=$(findmnt -rno TARGET -S "$device" || true)
while IFS= read -r name; do
  [[ -n $name ]] || continue
  targets+=$'\n'$(findmnt -rno TARGET -S "/dev/$name" || true)
done < <(lsblk -rno NAME "$device" | tail -n +2)

unmounted=$(printf '%s\n' "$targets" | sed '/^$/d' | sort -u)
if [[ -n $unmounted ]]; then
  while IFS= read -r mount_point; do
    umount "$mount_point" || { echo "FAIL busy-mount $mount_point"; exit 1; }
  done <<< "$unmounted"
fi

dd if="$image" of="$device" bs=4M conv=fsync status=none
sync

# Hash the drive back from the media, not from the page cache the write
# just filled: drop the caches first, then read exactly the image's length.
size=$(stat -c%s "$image")
echo 3 > /proc/sys/vm/drop_caches
readback=$(head -c "$size" "$device" | sha256sum | cut -d' ' -f1)
source_sha=$(sha256sum "$image" | cut -d' ' -f1)

if [[ $readback == "$source_sha" ]]; then
  echo "OK $source_sha"
else
  echo "FAIL mismatch"
  exit 1
fi
