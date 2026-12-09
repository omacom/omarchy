echo "Enable the Microsoft Surface Laptop 8 front camera relay and tuning"

if ! omarchy-hw-aarch64-qualcomm || ! omarchy-hw-match-device-tree microsoft,surface-laptop-8-13p8 microsoft,surface-laptop-8-15; then
  exit 0
fi

# microsoft-surface-laptop-8-support brings the camera plumbing and tuning from 1-9.
support_version=$(pacman -Q microsoft-surface-laptop-8-support 2>/dev/null | awk '{print $2}' || true)
if [[ -z $support_version ]] || (( $(vercmp "$support_version" 1-9) < 0 )); then
  echo "Waiting for microsoft-surface-laptop-8-support 1-9 to land in the repository"
  exit 75
fi

if ! grep -qsx "Front Camera" /sys/devices/virtual/video4linux/*/name; then
  sudo udevadm control --reload-rules || true
  sudo udevadm trigger --subsystem-match=dma_heap || true
  if ! sudo modprobe v4l2loopback || ! grep -qsx "Front Camera" /sys/devices/virtual/video4linux/*/name; then
    echo "Waiting for a reboot to load the Front Camera loopback device"
    omarchy-state set reboot-required
    exit 75
  fi
fi

camera_dt_node="/sys/firmware/devicetree/base/soc@0/cci@ac16000/i2c-bus@1/camera@36"
if [[ ! -e $camera_dt_node ]]; then
  echo "Waiting for the Surface Laptop 8 front camera device-tree node after reboot"
  omarchy-state set reboot-required
  exit 75
fi

if ! omarchy-camera-tuning on; then
  echo "Camera tuning not applied yet. After logging in, run: omarchy camera tuning on" >&2
  exit 1
fi
