# Sleep power management on the Dell XPS 13 9345 Googlebook (google,mica,
# Snapdragon X Elite X1E-80-100).
#
# Disable spurious s2idle wakeup (PDC 54 / IRQ 196 dp_hs_phy_2) on the
# multi-port USB controller (a400000.usb), which hosts only the internal
# ChromeOS FPMCU (18d1:5406) on port 2. While the system sleeps, dwc3-qcom arms
# a USB2 D+ falling-edge interrupt for any full- or high-speed device on a
# wake-enabled controller regardless of the attached device's own power/wakeup
# setting, causing a 30-31 s closed-lid wake loop in s2idle.
#
# External USB-C ports live on a600000.usb and a800000.usb and lid-open wake is
# handled by chromeos-ec, so neither is affected. Leave power/control at kernel
# defaults.

udev_rules_dir=${OMARCHY_DELL_XPS_13_GOOGLEBOOK_UDEV_RULES_DIR:-/etc/udev/rules.d}
run_udev_dir=${OMARCHY_DELL_XPS_13_GOOGLEBOOK_RUN_UDEV_DIR:-/run/udev}
platform_devices_dir=${OMARCHY_DELL_XPS_13_GOOGLEBOOK_PLATFORM_DEVICES_DIR:-/sys/bus/platform/devices}

if omarchy-hw-aarch64-qualcomm &&
  omarchy-hw-match-device-tree "google,mica"; then
  mkdir -p "$udev_rules_dir"
  cat >"$udev_rules_dir/90-dell-xps-13-googlebook-sleep.rules" <<'RULES'
# Sleep power management for the Dell XPS 13 9345 Googlebook (google,mica).
#
# Disable spurious s2idle wakeup (PDC 54 / dp_hs_phy_2) on the multi-port USB
# controller (a400000.usb) hosting the internal ChromeOS FPMCU (18d1:5406).
# External USB-C controllers (a600000.usb, a800000.usb) and chromeos-ec lid
# wake are untouched.
ACTION=="add|bind|change", SUBSYSTEM=="platform", KERNEL=="a400000.usb", DRIVER=="dwc3-qcom", \
  TEST=="power/wakeup", ATTR{power/wakeup}="disabled"
RULES

  # Apply the rule immediately on a live booted system (first-boot setup,
  # omarchy-apply-hardware, and upgrades), skipping install chroots where
  # /run/udev is bind-mounted from the live ISO.
  if [[ ($udev_rules_dir == "/etc/udev/rules.d" || -n ${OMARCHY_DELL_XPS_13_GOOGLEBOOK_RUN_UDEV_DIR:-}) && -d $run_udev_dir ]] &&
    ! systemd-detect-virt --chroot -q 2>/dev/null &&
    command -v udevadm >/dev/null 2>&1; then
    udevadm control --reload >/dev/null 2>&1 || true
    if [[ -d $platform_devices_dir/a400000.usb ]]; then
      udevadm trigger --action=change --sysname-match="a400000.usb" --subsystem-match=platform >/dev/null 2>&1 || true
    fi
  fi
fi
