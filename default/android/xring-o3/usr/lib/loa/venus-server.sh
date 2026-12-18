#!/bin/bash
set -euo pipefail

mkdir -p /run/bionic/{system,vendor,odm,dev,proc,sys,tmp,bin,run/venus}
install -d -o 0 -g video -m 2750 /run/venus

mountpoint -q /run/bionic/system    || mount --bind /android/system/system /run/bionic/system
mountpoint -q /run/bionic/vendor    || mount --bind /android/vendor /run/bionic/vendor
mountpoint -q /run/bionic/odm       || mount --bind /android/odm /run/bionic/odm
mountpoint -q /run/bionic/dev       || mount --bind /dev /run/bionic/dev
mountpoint -q /run/bionic/proc      || mount --bind /proc /run/bionic/proc
mountpoint -q /run/bionic/sys       || mount --bind /sys /run/bionic/sys
mountpoint -q /run/bionic/tmp       || mount --bind /tmp /run/bionic/tmp
mountpoint -q /run/bionic/run/venus || mount --bind /run/venus /run/bionic/run/venus

cp -f /usr/lib/loa/virgl_test_server /run/bionic/bin/virgl_test_server
chmod 755 /run/bionic/bin/virgl_test_server
rm -f /run/venus/vtest.sock

# Allow desktop users in the video group to access the Venus socket (0770 in setgid 2750 root:video dir)
umask 0007
export LD_LIBRARY_PATH=/vendor/lib64:/vendor/lib64/egl:/vendor/lib64/hw:/system/lib64:/system/lib64/bootstrap
exec chroot /run/bionic /system/bin/bootstrap/linker64 /bin/virgl_test_server \
    --venus --no-virgl --no-fork --multi-clients --socket-path /run/venus/vtest.sock
