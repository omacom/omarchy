echo "Enable the Lenovo Yoga Slim 7 14Q8Y11 front camera relay and tuning"

if ! omarchy-hw-aarch64-qualcomm || ! omarchy-hw-match-device-tree lenovo,yoga-slim7x-gen11-kalambo; then
  exit 0
fi

camera_dt_node="/sys/firmware/devicetree/base/soc@0/cci@ac16000/i2c-bus@1/camera@10"
if [[ ! -e $camera_dt_node ]]; then
  # A custom kernel or unmanaged boot loader never boots linux-omarchy-dtbs's tree.
  omarchy-pkg-present linux-omarchy-dtbs || exit 0
  backends=$(omarchy-boot-backend --managed 2>/dev/null || true)
  [[ -n $backends && $backends != "none" ]] || exit 0

  dtbs_ver=$(pacman -Q linux-omarchy-dtbs 2>/dev/null | awk '{print $2}') || dtbs_ver=""
  if [[ -z $dtbs_ver ]] || (( $(vercmp "$dtbs_ver" 7.3-192) < 0 )); then
    echo "Waiting for linux-omarchy-dtbs >= 7.3-192 before enabling the Lenovo Yoga Slim 7 14Q8Y11 front camera"
    exit 75
  fi
fi

if omarchy-pkg-missing lenovo-yoga-slim-7-14q8y11-support; then
  if ! LC_ALL=C pacman -Si lenovo-yoga-slim-7-14q8y11-support >/dev/null 2>&1; then
    echo "Waiting for lenovo-yoga-slim-7-14q8y11-support to land in the configured repositories"
    exit 75
  fi

  # Record the reboot before an interrupted install can leave the package present.
  omarchy-state set reboot-required
  omarchy-pkg-add lenovo-yoga-slim-7-14q8y11-support
  sudo modprobe v4l2loopback || true
  sudo udevadm control --reload-rules || true
  sudo udevadm trigger --subsystem-match=dma_heap || true
fi

if [[ ! -e $camera_dt_node ]]; then
  echo "Waiting for the Lenovo Yoga Slim 7 14Q8Y11 front camera device-tree node after reboot"
  omarchy-state set reboot-required
  exit 75
fi

if ! omarchy-camera-tuning on; then
  echo "Camera tuning not applied yet. After logging in, run: omarchy camera tuning on" >&2
  exit 1
fi
