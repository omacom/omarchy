echo "Enable the Microsoft Surface Laptop 8 front camera relay and tuning"

if ! omarchy-hw-aarch64-qualcomm || ! omarchy-hw-match-device-tree microsoft,surface-laptop-8-13p8 microsoft,surface-laptop-8-15; then
  exit 0
fi

# microsoft-surface-laptop-8-support brings the camera plumbing and tuning from 1-9.
# Skip machines where the owner removed it: an update does not bring it back.
omarchy-pkg-present microsoft-surface-laptop-8-support || exit 0
support_version=$(pacman -Q microsoft-surface-laptop-8-support 2>/dev/null | awk '{print $2}')
if (( $(vercmp "$support_version" 1-9) < 0 )); then
  echo "Waiting for microsoft-surface-laptop-8-support 1-9 to land in the repository"
  exit 75
fi

camera_dt_node="/sys/firmware/devicetree/base/soc@0/cci@ac16000/i2c-bus@1/camera@36"
if [[ ! -e $camera_dt_node ]]; then
  # A custom kernel or boot loader never boots linux-omarchy-dtbs's tree.
  omarchy-pkg-present linux-omarchy-dtbs || exit 0
  backends=$(omarchy-boot-backend --managed 2>/dev/null || true)
  [[ -n $backends && $backends != "none" ]] || exit 0

  echo "Waiting for the Surface Laptop 8 front camera device-tree node after reboot"
  omarchy-state set reboot-required
  exit 75
fi

# Don't wait for the loopback device: an owner's own v4l2loopback setup may
# never name one "Front Camera". The relay retries until it appears.
if ! grep -qsx "Front Camera" /sys/devices/virtual/video4linux/*/name; then
  sudo udevadm control --reload-rules || true
  sudo udevadm trigger --subsystem-match=dma_heap || true
  sudo modprobe v4l2loopback || true
  if ! grep -qsx "Front Camera" /sys/devices/virtual/video4linux/*/name; then
    omarchy-state set reboot-required
  fi
fi

if ! omarchy-camera-tuning on; then
  echo "Camera tuning not applied yet. After logging in, run: omarchy camera tuning on" >&2
  exit 1
fi
