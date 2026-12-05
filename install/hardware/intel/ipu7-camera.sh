# Install MIPI camera support for Intel IPU7 hardware

# Shared laptop DSDTs (e.g. ThinkPad X1 Carbon Gen 12 USB-camera SKUs) can
# expose an OVTI08F4 ACPI entry with status=0 (_STA=0, not present/disabled).
# Require the ACPI present (0x1) and enabled (0x2) bits when status exists;
# per the ACPI spec, an absent status file implies present and enabled.
_ipu7_ov08x40_present() {
  local acpi_dir="${OMARCHY_ACPI_DEVICES_DIR:-/sys/bus/acpi/devices}"
  local dev hid status

  for dev in "$acpi_dir"/*; do
    [[ -r $dev/hid ]] || continue
    read -r hid <"$dev/hid" || continue
    [[ $hid == "OVTI08F4" ]] || continue

    if [[ -r $dev/status ]]; then
      read -r status <"$dev/status" || continue
      [[ $status =~ ^[0-9]+$ ]] && (( (status & 3) == 3 )) && return 0
    else
      return 0
    fi
  done

  return 1
}

if _ipu7_ov08x40_present; then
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
