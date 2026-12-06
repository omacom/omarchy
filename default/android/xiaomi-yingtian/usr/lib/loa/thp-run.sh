#!/bin/bash
# Xiaomi THP (touch host processing) for NT36536E (yingtian):
# reads raw SPI frames via /dev/xiaomi-touch and injects processed touch events
# into Xiaomi_Touch_Input_0 using stock Bionic libs in a private /run/loa-thp mount.
set -euo pipefail

R=/run/loa-thp
mkdir -p "$R"/{system,vendor,odm,dev,proc,sys,tmp,bin,data/vendor/touch,data/vendor/bsplog/touch}

mountpoint -q "$R/system" || mount --bind /android/system/system "$R/system"
mountpoint -q "$R/vendor" || mount --bind /android/vendor "$R/vendor"
mountpoint -q "$R/odm"    || mount --bind /android/odm "$R/odm"
mountpoint -q "$R/dev"    || mount --bind /dev "$R/dev"
mountpoint -q "$R/proc"   || mount --bind /proc "$R/proc"
mountpoint -q "$R/sys"    || mount --bind /sys "$R/sys"
mountpoint -q "$R/tmp"    || mount --bind /tmp "$R/tmp"

cp -f /usr/lib/loa/loa-thp-launcher "$R/bin/loa-thp-launcher"
chmod 755 "$R/bin/loa-thp-launcher"

for _ in $(seq 1 150); do
  if [ -e /sys/class/touch/touch_dev/enable_touch_raw ] && [ -e /sys/bus/spi/devices/spi15.0/driver ] && [ -c /dev/xiaomi-touch ]; then
    break
  fi
  sleep 0.2
done

[ -e /sys/class/touch/touch_dev/enable_touch_raw ] && [ -e /sys/bus/spi/devices/spi15.0/driver ] && [ -c /dev/xiaomi-touch ]

cd /
export LD_LIBRARY_PATH=/odm/lib64:/vendor/lib64:/system/lib64:/system/lib64/bootstrap
exec chroot "$R" /system/bin/bootstrap/linker64 /bin/loa-thp-launcher --run
