echo "Enable wired audio and suspend-to-idle on the ASUS Vivobook S16 S3607NA"

if ! omarchy-hw-aarch64-qualcomm || ! omarchy-hw-match-device-tree asus,vivobook-s16-s3607na; then
  exit 0
fi

if [[ -f /etc/systemd/sleep.conf.d/60-vivobook-s3607na.conf ]] &&
  omarchy-pkg-present asus-zenbook-a14-ux3407na-audio; then
  exit 0
fi

sudo env PATH="$OMARCHY_PATH/bin:/usr/bin" /bin/bash -euo pipefail -c 'source "$1"' bash \
  "$OMARCHY_PATH/install/hardware/asus/vivobook-s16-s3607na.sh"
omarchy-state set reboot-required
