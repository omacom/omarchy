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

# Unmount anything mounted on the drive or its partitions before writing.
umount "$device" 2>/dev/null || true
for part in "/sys/block/$base"/*/; do
  part_name=$(basename "$part")
  umount "/dev/$part_name" 2>/dev/null || true
done

dd if="$image" of="$device" bs=4M conv=fsync status=none
sync

size=$(stat -c%s "$image")
blocks=$(( (size + 4194303) / 4194304 ))
readback=$(dd if="$device" bs=4M count=$blocks 2>/dev/null | head -c "$size" | sha256sum | cut -d' ' -f1)
source_sha=$(sha256sum "$image" | cut -d' ' -f1)

if [[ $readback == "$source_sha" ]]; then
  echo "OK $source_sha"
else
  echo "FAIL mismatch"
  exit 1
fi
