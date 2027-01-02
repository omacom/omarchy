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

# Refuse an image larger than the drive before touching anything: the write
# would destroy the old contents and still fail at the end of the media.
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

# Collect every mountpoint on the whole disk and each partition below it,
# paired with the device that holds it, before unmounting any, so a protected
# or busy mount refuses the write before earlier mounts are already torn down.
# Read them from lsblk without -r: raw mode escapes spaces and newlines
# ("/run/media/user/My USB" becomes ".../My\x20USB" and two mounts join into
# one cell with \x0a), and that spelling names no real mount, so unmounting
# by it would fail and abort the write. Plain output prints each mountpoint
# on its own line, spaces intact.
mounts=()
collect_mounts() {
  local src=$1 mp
  while IFS= read -r mp; do
    [[ -n $mp ]] || continue
    mounts+=("$src"$'\t'"$mp")
  done < <(lsblk -no MOUNTPOINTS "$src" 2>/dev/null | awk 'NF')
}
# Walk children by PATH, not NAME: for a device-mapper child (an unlocked
# LUKS/LVM mapping) lsblk reports the mapper name (luks-<uuid>) in NAME, but
# the device node lives at /dev/mapper/luks-<uuid> (PATH) and /dev/dm-N
# (KNAME); "/dev/$(NAME)" names no real node, so lsblk on it finds no
# mountpoints and a mounted cleartext filesystem would be missed.
collect_mounts "$device"
while IFS= read -r path; do
  [[ -n $path ]] || continue
  collect_mounts "$path"
done < <(lsblk -rno PATH "$device" | tail -n +2)

for entry in "${mounts[@]}"; do
  mp=${entry#*$'\t'}
  if is_system_mount "$mp"; then
    echo "FAIL system-mount $mp"
    exit 1
  fi
done

# Refuse a drive that belongs to a live multi-device btrfs volume. Every
# member shares one filesystem UUID, but lsblk attributes a mount to only the
# member it was mounted from, so the per-device mount checks above cannot see
# a volume that is mounted through a different member; writing this one would
# corrupt the live filesystem. Check the disk and each partition on it. This
# runs before any unmount so a refusal leaves every mount in place.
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

# Resolve every open encrypted mapping to its backing partition before
# unmounting anything, so an unresolvable mapping refuses the write before
# earlier mounts are torn down. The lock itself happens after unmounting:
# udisksctl lock needs the cleartext filesystem unmounted first. udisksctl
# lock takes the encrypted backing partition, not the cleartext /dev/mapper
# node, so resolve each open mapping through sysfs. Use KNAME, not NAME: the
# mapper name (luks-<uuid>) that lsblk prints in NAME has no /sys/block entry
# (sysfs knows the device as dm-N), so a NAME-based slaves lookup comes up
# empty and refuses every unlocked drive.
crypt_backings=()
while IFS= read -r crypt_kname; do
  [[ -n $crypt_kname ]] || continue
  backing=""
  for slave in "/sys/block/$crypt_kname/slaves/"*; do
    [[ -e $slave ]] || continue
    backing="/dev/${slave##*/}"
    break
  done
  if [[ -z $backing ]]; then
    echo "FAIL lock-mapping $crypt_kname"
    exit 1
  fi
  crypt_backings+=("$backing")
done < <(lsblk -rno KNAME,TYPE "$device" 2>/dev/null | awk '$2 == "crypt" { print $1 }')

# Build the set of devices on this drive for the over-mount check below. Use
# PATH so a mapper child appears as /dev/mapper/luks-<uuid>, matching the
# source findmnt reports for a filesystem mounted through that mapping.
# Canonicalize every entry with readlink -f: a device-mapper node has two
# spellings, /dev/mapper/<name> and /dev/dm-N, and mountinfo records
# whichever the mounter passed, so both sides of the comparison below are
# reduced to the same node first.
declare -A drive_devices=()
drive_devices["$(readlink -f "$device")"]=1
while IFS= read -r path; do
  [[ -n $path ]] || continue
  drive_devices["$(readlink -f "$path")"]=1
done < <(lsblk -rno PATH "$device" | tail -n +2)

# Unmount everything on the drive. A busy mount refuses the write rather
# than letting the write cut the filesystem out from under its users. Check the
# filesystem actually at each mountpoint before unmounting: when another
# filesystem is mounted over the USB partition's mountpoint, lsblk still
# reports the USB partition's path, but umount "$mp" removes the top mount
# (e.g., an NFS share) and leaves the USB partition mounted underneath.
# Refuse rather than tear down a filesystem that does not belong to this drive.
declare -A mount_seen=()
for entry in "${mounts[@]}"; do
  src=${entry%%$'\t'*}
  mp=${entry#*$'\t'}
  [[ -z ${mount_seen["$mp"]+x} ]] || continue
  mount_seen["$mp"]=1
  # findmnt lists every filesystem stacked on the mountpoint, bottom first,
  # so the last line is the topmost mount — the one umount would remove. An
  # automount keeps its autofs trigger (source "systemd-1") stacked below the
  # real filesystem; taking the whole listing as one name would match no
  # drive device and refuse a mount that belongs to this drive.
  # bin/omarchy-boot-partitions reads the same stack the same way. An
  # unrelated filesystem on top still matches no drive device and refuses.
  top_source=$(findmnt -no SOURCE --mountpoint "$mp" 2>/dev/null | tail -n 1 || true)
  # An empty result means nothing is mounted at the mountpoint anymore (it
  # vanished between the lsblk listing and this check): there is nothing to
  # unmount, and the still-mounted re-check below catches anything that
  # remains. An empty key would also be an illegal associative-array
  # subscript, so do not look it up.
  [[ -n $top_source ]] || continue
  # Strip a btrfs subvolume suffix ([/@], [/home], ...) so the source matches
  # the plain device path lsblk reports for the same filesystem.
  top_source=${top_source%%\[*}
  # Reduce a device source to the canonical node drive_devices holds (see
  # above): findmnt reports whichever spelling the mounter passed. A source
  # that is not a device node (an autofs trigger, say) is left as it is and
  # simply matches nothing.
  if [[ $top_source == /dev/* ]]; then
    top_source=$(readlink -f "$top_source" 2>/dev/null || echo "$top_source")
  fi
  if [[ -z ${drive_devices["$top_source"]+x} ]]; then
    echo "FAIL busy-mount $mp"
    exit 1
  fi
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
while IFS= read -r path; do
  [[ -n $path ]] || continue
  check_mounted "$path"
done < <(lsblk -rno PATH "$device" | tail -n +2)
if [[ -n $still_mounted ]]; then
  echo "FAIL busy-mount $still_mounted"
  exit 1
fi

# Lock the encrypted mappings resolved before unmounting, now that their
# cleartext filesystems are unmounted, so the raw disk is not written while
# a stale mapping still points at it. The lock's own chatter goes to stderr:
# stdout carries only the FAIL/OK result.
for backing in "${crypt_backings[@]}"; do
  udisksctl lock -b "$backing" >&2 || { echo "FAIL lock-mapping $backing"; exit 1; }
done

# Open the target device exclusively and hold the descriptor across the
# entire write and verification. A preflight probe that closes its descriptor
# before dd starts leaves a window where a systemd automount or another
# opener can reach sectors being replaced, and a close between write and
# readback lets udev reprobe and automount change filesystem data mid-verify.
# Holding O_EXCL blocks new mounts and openers until the last byte is read
# back. The retry rides out a transient probe (udisks2, blkid) that opens
# the disk for a moment; a real mount does not clear.
status=0
readback=$(python3 - "$device" "$image_size" <<'PYEOF'
import errno, fcntl, hashlib, os, sys, time

dev, size = sys.argv[1], int(sys.argv[2])
BLKFLSBUF = 0x1261

fd = None
for _ in range(5):
    try:
        fd = os.open(dev, os.O_RDWR | os.O_EXCL)
        break
    except OSError as e:
        if e.errno != errno.EBUSY:
            raise
        time.sleep(0.2)
if fd is None:
    sys.exit(3)  # still held after retries: caller reports busy-device

try:
    # Write the image through the exclusively-held descriptor.
    with open("/proc/self/fd/3", "rb") as src:
        while True:
            chunk = src.read(4 * 1024 * 1024)
            if not chunk:
                break
            view = memoryview(chunk)
            while view:
                view = view[os.write(fd, view):]
    os.fsync(fd)
    # Flush this device's buffer cache so the readback reaches the media,
    # not the page cache the write just filled. Done through our own
    # descriptor: the exclusive open refuses a separate blockdev --flushbufs.
    # Per-device, so the whole desktop's caches are left alone.
    fcntl.ioctl(fd, BLKFLSBUF)
    # Read back and hash from the media through the same descriptor.
    os.lseek(fd, 0, os.SEEK_SET)
    h = hashlib.sha256()
    remaining = size
    while remaining > 0:
        chunk = os.read(fd, min(4 * 1024 * 1024, remaining))
        if not chunk:
            break
        h.update(chunk)
        remaining -= len(chunk)
    print(h.hexdigest())
finally:
    os.close(fd)
PYEOF
) || status=$?

if (( status == 3 )); then
  echo "FAIL busy-device"
  exit 1
elif (( status != 0 )); then
  echo "FAIL write-error"
  exit 1
fi

source_sha=$(sha256sum /proc/self/fd/4 | cut -d' ' -f1)

if [[ $readback == "$source_sha" ]]; then
  echo "OK $source_sha"
else
  echo "FAIL mismatch"
  exit 1
fi
