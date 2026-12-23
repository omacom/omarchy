echo "Enable the Samsung Galaxy Book4 Edge 16 front camera relay and tuning"

if ! omarchy-hw-aarch64-qualcomm || ! omarchy-hw-match-device-tree samsung,galaxy-book4-edge-16; then
  exit 0
fi

# An earlier migration installs the support package, which brings the relay.
# Skip machines where the owner removed it: an update does not bring it back.
if omarchy-pkg-missing samsung-galaxy-book4-edge-16-support; then
  if ! LC_ALL=C pacman -Si samsung-galaxy-book4-edge-16-support >/dev/null 2>&1; then
    echo "Waiting for samsung-galaxy-book4-edge-16-support to land in the configured repositories"
    exit 75
  fi
  exit 0
fi

camera_dt_node="/sys/firmware/devicetree/base/soc@0/cci@ac15000/i2c-bus@0/camera@36"
if [[ ! -e $camera_dt_node ]]; then
  # A custom kernel or unmanaged boot loader never boots linux-omarchy-dtbs's tree.
  omarchy-pkg-present linux-omarchy-dtbs || exit 0
  backends=$(omarchy-boot-backend --managed 2>/dev/null || true)
  [[ -n $backends && $backends != "none" ]] || exit 0

  dtbs_ver=$(pacman -Q linux-omarchy-dtbs 2>/dev/null | awk '{print $2}') || dtbs_ver=""
  if [[ -z $dtbs_ver ]] || (( $(vercmp "$dtbs_ver" 7.3-195) < 0 )); then
    echo "Waiting for linux-omarchy-dtbs >= 7.3-195 before enabling the Samsung Galaxy Book4 Edge 16 front camera"
    exit 75
  fi

  echo "Waiting for the Samsung Galaxy Book4 Edge 16 front camera device-tree node after reboot"
  omarchy-state set reboot-required
  exit 75
fi

if ! omarchy-camera-tuning on; then
  echo "Camera tuning not applied yet. After logging in, run: omarchy camera tuning on" >&2
  exit 1
fi
