echo "Restore full-RAM zram on Apple Silicon"

omarchy-hw-aarch64-apple || exit 0

zram_conf=/etc/systemd/zram-generator.conf.d/94-omarchy-aarch64-apple.conf
if [[ -f $zram_conf ]] && grep -Fqx 'zram-size = ram' "$zram_conf"; then
  exit 0
fi

sudo bash -e "$OMARCHY_PATH/install/hardware/aarch64-apple-zram.sh"
omarchy-state set reboot-required
