#!/bin/bash
# Prepare / run XRING O3 sensorhub bridge in private /run/loa-sensorhub Bionic chroot.
set -euo pipefail

R=/run/loa-sensorhub

prepare_chroot() {
  for m in shub_sensor shub_boot shub_direct_channel; do
    modprobe "$m" 2>/dev/null || echo "autorotate-run: modprobe $m failed/skipped" >&2
  done
  if [[ -x /usr/lib/loa/busybox ]]; then
    /usr/lib/loa/busybox mdev -s 2>/dev/null || true
  fi

  mkdir -p "$R"/{system,vendor,odm,dev,proc,sys,tmp,bin}
  mountpoint -q "$R/system" || mount --bind /android/system/system "$R/system"
  mountpoint -q "$R/vendor" || mount --bind /android/vendor "$R/vendor"
  mountpoint -q "$R/odm"    || mount --bind /android/odm "$R/odm"
  mountpoint -q "$R/dev"    || mount --bind /dev "$R/dev"
  mountpoint -q "$R/proc"   || mount --bind /proc "$R/proc"
  mountpoint -q "$R/sys"    || mount --bind /sys "$R/sys"
  mountpoint -q "$R/tmp"    || mount --bind /tmp "$R/tmp"

  cp -f /usr/lib/loa/loa-sensorhub-bridge "$R/bin/loa-sensorhub-bridge"
  chmod 755 "$R/bin/loa-sensorhub-bridge"
}

case "${1:---run}" in
  --prepare)
    prepare_chroot
    ;;
  --list|--run)
    prepare_chroot
    cd /
    export LD_LIBRARY_PATH=/odm/lib64:/vendor/lib64:/vendor/lib64/hw:/system/lib64:/system/lib64/bootstrap
    exec chroot "$R" /system/bin/bootstrap/linker64 /bin/loa-sensorhub-bridge "$@"
    ;;
  *)
    echo "usage: $0 --prepare | --list | --run [auto|orient|accel]" >&2
    exit 64
    ;;
esac
