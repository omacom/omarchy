#!/bin/bash
set -euo pipefail
K=$(uname -r)
SLOT=$(grep -oE 'androidboot\.slot_suffix=_[ab]' /proc/cmdline | cut -d= -f2 || true)
SLOT=${SLOT:-_a}

part_dev() {
  for u in /sys/class/block/*/uevent; do
    if grep -q "^PARTNAME=$1\$" "$u"; then
      echo "/dev/$(sed -n 's/^DEVNAME=//p' "$u")"
      return
    fi
  done
}

SUPER=$(part_dev super)
if [[ ! -b $SUPER ]]; then
  echo "super partition not found" >&2
  exit 1
fi

# Map dynamic partitions from super read-only via dmsetup (no udev sync: no SysV IPC)
mkdir -p /android /dev/mapper
python3 /usr/lib/loa/loa-lpmap.py "$SUPER" "$SLOT" vendor vendor_dlkm system_dlkm odm system | while IFS=$'\t' read -r name segs; do
  dm="android_${name}"
  if ! dmsetup info "$dm" >/dev/null 2>&1; then
    off=0
    tbl=""
    read -ra parts <<<"$segs"
    i=0
    while (( i + 1 < ${#parts[@]} )); do
      len=${parts[i]}
      start=${parts[i + 1]}
      ((i += 2))
      tbl+="${off} ${len} linear ${SUPER} ${start}"$'\n'
      ((off += len))
    done
    printf '%s' "$tbl" | dmsetup create --noudevsync --readonly "$dm"
  fi
  # Create /dev/mapper/$dm block node manually (kernel has no devtmpfs / SysV IPC)
  read -r maj min < <(dmsetup info -c --noheadings -o major,minor --separator ' ' "$dm")
  rm -f "/dev/mapper/$dm"
  mknod -m 660 "/dev/mapper/$dm" b "$maj" "$min"
  base=${name%"$SLOT"}
  mkdir -p "/android/$base"
  if ! mountpoint -q "/android/$base"; then
    mount -t erofs -o ro "/dev/mapper/$dm" "/android/$base" 2>/dev/null \
      || mount -t ext4 -o ro "/dev/mapper/$dm" "/android/$base"
  fi
done

# Mount MT6653 Wi-Fi/BT calibration NVRAM partition read-only
NVDATA=$(part_dev nvdata || true)
if [[ -b ${NVDATA:-} ]]; then
  mkdir -p /mnt/nvdata
  if ! mountpoint -q /mnt/nvdata; then
    mount -t ext4 -o ro "$NVDATA" /mnt/nvdata 2>/dev/null || true
  fi
fi

imported_kernel=""
if [[ -r /usr/lib/loa/vendor-imported ]]; then
  read -r imported_kernel </usr/lib/loa/vendor-imported || true
fi

if [[ $imported_kernel != "$K" ]]; then
  echo "Importing vendor modules and firmware for $K..."
  mkdir -p "/usr/lib/modules/$K/vendor" "/usr/lib/modules/$K/system_dlkm" /usr/lib/firmware
  cp -a /android/vendor_dlkm/lib/modules/*.ko "/usr/lib/modules/$K/vendor/" 2>/dev/null || true
  find /android/system_dlkm/lib/modules -name '*.ko' -not -path '*/16k-mode/*' -exec cp -a {} "/usr/lib/modules/$K/system_dlkm/" \; 2>/dev/null || true
  cp -an /android/vendor/firmware/. /usr/lib/firmware/ 2>/dev/null || true
  cp -an /android/odm/firmware/. /usr/lib/firmware/ 2>/dev/null || true
  depmod -a "$K" || true
  printf '%s\n' "$K" > /usr/lib/loa/vendor-imported
  sync
  echo "Vendor import complete."
fi
