echo "Enable the Samsung Galaxy Book4 Edge 16 front camera relay and tuning"

if ! omarchy-hw-aarch64-qualcomm || ! omarchy-hw-match-device-tree samsung,galaxy-book4-edge-16; then
  exit 0
fi

# 1798058880 waits for and installs the support package. Respect a later removal.
omarchy-pkg-present samsung-galaxy-book4-edge-16-support || exit 0

camera_dt_node="/sys/firmware/devicetree/base/soc@0/cci@ac15000/i2c-bus@0/camera@36"
if [[ ! -e $camera_dt_node ]]; then
  # A custom kernel or unmanaged boot loader never boots linux-omarchy-dtbs's tree.
  omarchy-pkg-present linux-omarchy-dtbs || exit 0
  backends=$(omarchy-boot-backend --managed 2>/dev/null || true)
  [[ -n $backends && $backends != "none" ]] || exit 0

  # A pinned tree survives every UKI rebuild. Secure Boot uses the signed
  # kernel's embedded trees instead of uki.conf.
  if ! grep -Fqx '# BEGIN OMARCHY QUALCOMM DEVICE TREES' /etc/kernel/uki.conf 2>/dev/null; then
    [[ $backends == "systemd-boot" ]] && grep -qx 'secure_boot=enabled' /var/lib/omarchy/boot/state 2>/dev/null || exit 0
  fi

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
