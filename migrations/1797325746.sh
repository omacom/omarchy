echo "Enable wired audio, USB4 and suspend-to-idle on the ASUS Vivobook S16 S3607NA"

if ! omarchy-hw-aarch64-qualcomm || ! omarchy-hw-match-device-tree asus,vivobook-s16-s3607na; then
  exit 0
fi

done_marker=/var/lib/omarchy/migrations/1797325746-done
if [[ -e $done_marker ]]; then
  exit 0
fi

sudo env PATH="$OMARCHY_PATH/bin:/usr/bin" /bin/bash -euo pipefail -c 'source "$1"' bash \
  "$OMARCHY_PATH/install/hardware/asus/vivobook-s16-s3607na.sh"
# A pre-existing firmware package may already be up to date. Rebuild even
# when no package transaction ran, and retry the migration if this fails.
if ! sudo omarchy-boot-rebuild; then
  echo "Could not rebuild the boot image. Run omarchy-migrate again before rebooting." >&2
  exit 1
fi
omarchy-state set reboot-required
sudo install -Dm644 /dev/null "$done_marker"
