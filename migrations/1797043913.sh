echo "Restore the Samsung Galaxy Book4 Edge 16 display and keyboard at disk unlock"

if ! omarchy-hw-aarch64-qualcomm || ! omarchy-hw-match-device-tree samsung,galaxy-book4-edge-16; then
  exit 0
fi

done_marker=/var/lib/omarchy/migrations/1797043913-done
if [[ -e $done_marker ]]; then
  exit 0
fi

sudo bash -euo pipefail "$OMARCHY_PATH/install/hardware/samsung/galaxy-book4-edge-16.sh"
sudo omarchy-boot-rebuild
omarchy-state set reboot-required
sudo install -Dm644 /dev/null "$done_marker"
