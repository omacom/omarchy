#!/bin/bash
set -euo pipefail
K=$(uname -r)
boot_sources=(/proc/cmdline)
if [[ -e /proc/bootconfig ]]; then
  boot_sources+=(/proc/bootconfig)
fi

# /proc/bootconfig puts the same key in a quoted, line-oriented format.
if ! SLOT=$(gawk '
  BEGIN { FPAT = "([^[:space:]\"]|\"[^\"]*\")+" }
  function record(source, value, shown) {
    if (value ~ /^"[^"]*"$/) value = substr(value, 2, length(value) - 2)
    shown = value == "" ? "<empty>" : substr(value, 1, 32)
    gsub(/[[:cntrl:]]/, "?", shown)
    seen[source] = source in seen ? seen[source] ", " shown : shown
    if (value !~ /^_[ab]$/ || (slot != "" && slot != value)) invalid = 1
    slot = value
  }
  FILENAME == ARGV[1] {
    for (i = 1; i <= NF; i++) {
      if ($i ~ /^androidboot[.]slot_suffix=/) {
        sub(/^[^=]*=/, "", $i)
        record("cmdline", $i)
      }
    }
    next
  }
  /^[[:space:]]*androidboot[.]slot_suffix[[:space:]]*=/ {
    sub(/^[^=]*=[[:space:]]*/, "")
    sub(/[[:space:]]*$/, "")
    record("bootconfig", $0)
  }
  END {
    if (invalid || slot == "") {
      printf "Android slot suffix is missing, invalid, or conflicting (cmdline: %s; bootconfig: %s)\n", \
        ("cmdline" in seen ? seen["cmdline"] : "<missing>"), \
        ("bootconfig" in seen ? seen["bootconfig"] : "<missing>") > "/dev/stderr"
      exit 1
    }
    print slot
  }
' "${boot_sources[@]}"); then
  exit 1
fi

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
  echo "super partition not found for Android slot $SLOT" >&2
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
    # ext4 can replay its journal on an ordinary read-only mount.
    blockdev --setro "$NVDATA" || true
    if ! mount -t ext4 -o ro,noload "$NVDATA" /mnt/nvdata; then
      echo "Could not mount nvdata read-only" >&2
    fi
  fi
fi

state_dir=/var/lib/loa
marker="$state_dir/vendor-imported"
imported_kernel=""
if [[ -r $marker ]]; then
  read -r imported_kernel <"$marker" || true
fi

if [[ $imported_kernel != "$K" ]]; then
  echo "Importing vendor modules and firmware for $K..."
  mkdir -p "/usr/lib/modules/$K/vendor" "/usr/lib/modules/$K/system_dlkm" /usr/lib/firmware
  vendor_modules=""
  system_modules=""
  if [[ -d /android/vendor_dlkm/lib/modules ]]; then
    vendor_modules=$(find /android/vendor_dlkm/lib/modules -maxdepth 1 -name '*.ko' -print \
      -exec cp -a -t "/usr/lib/modules/$K/vendor/" {} +)
  fi
  if [[ -d /android/system_dlkm/lib/modules ]]; then
    system_modules=$(find /android/system_dlkm/lib/modules -name '*.ko' -not -path '*/16k-mode/*' -print \
      -exec cp -a -t "/usr/lib/modules/$K/system_dlkm/" {} +)
  fi
  if [[ -z $vendor_modules && -z $system_modules ]]; then
    echo "No Android modules to import for $K from slot $SLOT" >&2
    exit 1
  fi
  cp -an /android/vendor/firmware/. /usr/lib/firmware/ 2>/dev/null || true
  cp -an /android/odm/firmware/. /usr/lib/firmware/ 2>/dev/null || true
  depmod -a "$K"

  mkdir -p "$state_dir"
  marker_tmp=$(mktemp "$marker.XXXXXX")
  trap 'rm -f -- "$marker_tmp"' EXIT
  printf '%s\n' "$K" >"$marker_tmp"
  mv -f -- "$marker_tmp" "$marker"
  sync
  echo "Vendor import complete."
fi
