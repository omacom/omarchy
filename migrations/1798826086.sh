echo "Enable the Dell Latitude 7455 front camera"

if ! omarchy-hw-aarch64-qualcomm || ! omarchy-hw-match-device-tree dell,latitude-7455; then
  exit 0
fi

camera_node="/sys/firmware/devicetree/base/soc@0/cci@ac16000/i2c-bus@1/camera@10"
if [[ ! -e $camera_node ]]; then
  # A custom kernel or boot loader may never boot the packaged device tree.
  omarchy-pkg-present linux-omarchy-dtbs || exit 0
  backends=$(omarchy-boot-backend --managed 2>/dev/null || true)
  [[ -n $backends && $backends != "none" ]] || exit 0

  # A pinned tree survives every rebuild. Secure Boot uses the signed kernel's embedded trees.
  if ! grep -Fqx '# BEGIN OMARCHY QUALCOMM DEVICE TREES' /etc/kernel/uki.conf 2>/dev/null; then
    [[ $backends == "systemd-boot" ]] && grep -qx 'secure_boot=enabled' /var/lib/omarchy/boot/state 2>/dev/null || exit 0
  fi
fi

# The loopback package is published from omarchy-pkgs. Stay pending, without
# failing the update, until that package can be installed.
if ! omarchy-pkg-present dell-latitude-7455-support && ! omarchy-pkg-add dell-latitude-7455-support; then
  echo "Waiting for dell-latitude-7455-support to reach this machine's package channel." >&2
  exit 75
fi

# omarchy-camera-tuning exits 0 without writing the relay when the sensor
# node is not in the booted tree. Stay pending until a reboot on the
# linux-omarchy-dtbs package that adds it.
if [[ ! -e $camera_node ]]; then
  echo "Waiting for the Latitude 7455 camera device tree. Reboot after linux-omarchy-dtbs with the front-camera patch is installed, then run: omarchy-migrate" >&2
  omarchy-state set reboot-required
  exit 75
fi

if ! systemctl --user show-environment &>/dev/null; then
  echo "Waiting for a user session to enable the Latitude 7455 camera. Run omarchy-migrate after logging in." >&2
  exit 75
fi

sudo modprobe v4l2loopback || true
sudo udevadm control --reload-rules || true
sudo udevadm trigger --subsystem-match=dma_heap || true

omarchy-camera-tuning on
