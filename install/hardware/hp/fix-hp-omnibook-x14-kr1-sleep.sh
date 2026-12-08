# Sleep configuration for the HP OmniBook X Laptop 14-kr1xxx (board 8F46,
# Snapdragon X2 Plus / Kalambo, device tree hp,omnibook-x14-kr1xxx).
#
# Installs the boot-time service (omarchy-hp-omnibook-x14-kr1-sleep.service)
# and systemd sleep hook unconditionally on matching hardware. Both components
# gate activation at runtime on the booted kernel being linux-omarchy >= 7.3.6-23
# (which backports Qualcomm's gcc-glymur PCIe GDSC collapse-voting and pipe
# clock retention fixes; earlier linux-omarchy kernels suffer PS_HOLD resets in
# s2idle CX collapse):
#
# 1. At boot, omarchy-apply-hp-omnibook-x14-kr1-sleep writes runtime drop-ins
#    under /run (/run/systemd/sleep.conf.d/60-hp-omnibook-x14-kr1.conf for
#    MemorySleepMode=s2idle and /run/udev/rules.d/90-hp-omnibook-x14-kr1-sleep.rules
#    to disable PCIe4 Wi-Fi wakeup on 0004:00:00.0 and 0004:01:00.0) only when
#    the running kernel is eligible. Rolling back to Omarchy (previous) or
#    booting an older/alternate kernel on the same root leaves sleep untouched,
#    and an image first boot on an older kernel still installs the service so
#    sleep activates automatically once the patched kernel boots.
# 2. /usr/lib/systemd/system-sleep/hp-omnibook-x14-kr1-sleep (installed from
#    default/systemd/system-sleep/hp-omnibook-x14-kr1-sleep) also checks the
#    running kernel and device tree, keeping PCIe4 Wi-Fi wakeup disabled,
#    unbinding/rebinding the internal USB2 webcam controller (a200000.usb)
#    across s2idle to avoid the Glymur xhci-plat resume state-loss bug
#    (arm-smmu SID=0xce0 context fault, ~16 s resume hang, "HC died"), and
#    disabling/restoring wakeup on a000000/a600000/a800000.usb so
#    dwc3_core_exit() powers down their PHYs during sleep.

systemd_dir=${OMARCHY_HP_OMNIBOOK_X14_KR1_SYSTEMD_DIR:-/etc/systemd/system}
system_sleep_dir=${OMARCHY_HP_OMNIBOOK_X14_KR1_SYSTEM_SLEEP_DIR:-/usr/lib/systemd/system-sleep}
legacy_sleep_conf_dir=${OMARCHY_HP_OMNIBOOK_X14_KR1_LEGACY_SLEEP_CONF_DIR:-/etc/systemd/sleep.conf.d}
legacy_udev_rules_dir=${OMARCHY_HP_OMNIBOOK_X14_KR1_LEGACY_UDEV_RULES_DIR:-/etc/udev/rules.d}
run_udev_dir=${OMARCHY_HP_OMNIBOOK_X14_KR1_RUN_UDEV_DIR:-/run/udev}

if omarchy-hw-aarch64-qualcomm && omarchy-hw-match-device-tree hp,omnibook-x14-kr1xxx; then
  install -Dm644 "$OMARCHY_PATH/default/systemd/system/omarchy-hp-omnibook-x14-kr1-sleep.service" \
    "$systemd_dir/omarchy-hp-omnibook-x14-kr1-sleep.service"
  systemctl enable omarchy-hp-omnibook-x14-kr1-sleep.service

  install -Dm755 "$OMARCHY_PATH/default/systemd/system-sleep/hp-omnibook-x14-kr1-sleep" \
    "$system_sleep_dir/hp-omnibook-x14-kr1-sleep"

  # Remove any persistent static files from earlier revisions so runtime gating
  # under /run is never bypassed across kernel rollbacks.
  removed_legacy_udev=false
  if [[ -e $legacy_udev_rules_dir/90-hp-omnibook-x14-kr1-sleep.rules ]]; then
    removed_legacy_udev=true
  fi
  rm -f "$legacy_sleep_conf_dir/60-hp-omnibook-x14-kr1.conf" \
    "$legacy_udev_rules_dir/90-hp-omnibook-x14-kr1-sleep.rules"

  # On a live booted system (first-boot setup, omarchy-apply-hardware, and
  # upgrades), reload systemd and apply for the currently running kernel now
  # rather than waiting for the next boot. Skip in install chroots.
  if ! systemd-detect-virt --chroot -q 2>/dev/null; then
    systemctl daemon-reload >/dev/null 2>&1 || true
    if [[ $removed_legacy_udev == "true" && -d $run_udev_dir ]]; then
      udevadm control --reload >/dev/null 2>&1 || true
    fi
    "$OMARCHY_PATH/bin/omarchy-apply-hp-omnibook-x14-kr1-sleep"
  fi
fi
