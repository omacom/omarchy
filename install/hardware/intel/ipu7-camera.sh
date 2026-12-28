# Install MIPI camera support for Intel IPU7 hardware
#
# intel-ipu7-camera drives the ov08x40 (OVTI08F4) and, on Lunar Lake, the Sony
# IMX471 (SONY471A) fitted to the Lenovo ThinkPad X9 Gen 1. Firmware tables list
# sensors a board does not carry, so the IMX471 counts only when its ACPI _STA
# says the device is present.
acpi_devices="${OMARCHY_ACPI_DEVICES_PATH:-/sys/bus/acpi/devices}"

ipu7_camera_sensor=0
if grep -q "OVTI08F4" "$acpi_devices"/*/hid 2>/dev/null; then
  ipu7_camera_sensor=1
fi
for imx471 in "$acpi_devices"/SONY471A:*; do
  if [[ -r $imx471/status ]] && (( $(<"$imx471/status") & 1 )); then
    ipu7_camera_sensor=1
  fi
done

if (( ipu7_camera_sensor )); then
  _ipu7_sole_linux_omarchy() {
    local found=0 pkgbase
    omarchy-hw-x86 && omarchy-pkg-present linux-omarchy || return 1
    for pkgbase in /usr/lib/modules/*/pkgbase; do
      [[ -f $pkgbase ]] || continue
      [[ $(<"$pkgbase") == "linux-omarchy" ]] || return 1
      found=1
    done
    (( found ))
  }

  if _ipu7_sole_linux_omarchy; then
    ipu7_pkg=linux-omarchy-ipu7
    v4l2_pkg=linux-omarchy-v4l2loopback
    omarchy-pkg-present intel-ipu7-drivers-dkms && ipu7_pkg=intel-ipu7-drivers-dkms
    omarchy-pkg-present v4l2loopback-dkms && v4l2_pkg=v4l2loopback-dkms
  else
    ipu7_pkg=intel-ipu7-drivers-dkms
    v4l2_pkg=v4l2loopback-dkms
  fi

  OMARCHY_PKG_DEFER=1 omarchy-pkg-add "$ipu7_pkg" "$v4l2_pkg" intel-ipu7-camera

  if [[ -z ${OMARCHY_INSTALL_USER:-} ]]; then
    mkdir -p /var/lib/omarchy/provisioning
    grep -qxF video /var/lib/omarchy/provisioning/groups 2>/dev/null || echo video >>/var/lib/omarchy/provisioning/groups
  fi
fi

unset acpi_devices ipu7_camera_sensor imx471
