echo "Enable native KMS boot and front camera relay on Samsung Galaxy Book4 Edge 14"

if ! omarchy-hw-aarch64-qualcomm || ! omarchy-hw-match-device-tree samsung,galaxy-book4-edge-14; then
  exit 0
fi

# Switch initramfs from blacklisting msm (choppy simpledrm Plymouth) to loading
# samsung_emuec and aux_hpd_bridge alongside the common Hamoa display modules.
initrd_done="/var/lib/omarchy/migrations/1798501624-initrd-done"
if [[ ! -e $initrd_done ]]; then
  sudo bash -euo pipefail "$OMARCHY_PATH/install/hardware/samsung/galaxy-book4-edge-14.sh"
  sudo omarchy-boot-rebuild
  omarchy-state set reboot-required
  sudo install -Dm644 /dev/null "$initrd_done"
fi

# Respect a user who removed the board support package.
omarchy-pkg-present samsung-galaxy-book4-edge-14-support || exit 0

if ! omarchy-pkg-present qualcomm-camera-relay; then
  echo "Waiting for qualcomm-camera-relay (samsung-galaxy-book4-edge-14-support >= 1-2) before enabling the front camera"
  exit 75
fi

if [[ ! -e /sys/firmware/devicetree/base/soc@0/cci@ac15000/i2c-bus@0/camera@36 ]]; then
  exit 0
fi

sudo modprobe v4l2loopback || true
sudo udevadm control --reload-rules || true
sudo udevadm trigger --subsystem-match=dma_heap || true

if ! omarchy-camera-tuning on; then
  echo "Camera tuning not applied yet. After logging in, run: omarchy camera tuning on" >&2
  exit 1
fi
