# Disable spurious deep-sleep and s2idle wakeup sources common across Qualcomm
# Snapdragon laptops:
#
# 1. Qualcomm PCIe Wi-Fi endpoints (WCN6855 / WCN7850 / QCC2072, vendor 0x17cb,
#    wireless class 0x028000) and their parent PCIe root port: leaving root-port
#    wakeup enabled either storms the level-triggered WAKE# GPIO across
#    suspend/resume (overwriting /sys/power/pm_wakeup_irq) or sets
#    skip_pwrctrl_off=true so WL_EN is not power-cycled across CX collapse
#    (leaving ath12k unable to start MHI on resume).
# 2. Qualcomm ADSP GLINK edge (rpmsg_name == "lpass"): the ADSP fuel gauge
#    pushes pmic_glink battery notifications on every 1% SoC drop (~5-minute
#    cadence), waking closed-lid sleep repeatedly because qcom_battmgr has no
#    suspend hook and qcom_glink_smem leaves the ADSP IPCC IRQ unmasked when
#    wakeup is enabled. When wakeup is disabled, qcom_glink_smem masks the IRQ
#    in suspend_noirq and drains queued messages on resume_noirq.

udev_rules_dir=${OMARCHY_QUALCOMM_SLEEP_UDEV_RULES_DIR:-/etc/udev/rules.d}
run_udev_dir=${OMARCHY_QUALCOMM_SLEEP_RUN_UDEV_DIR:-/run/udev}
pci_devices_dir=${OMARCHY_QUALCOMM_SLEEP_PCI_DEVICES_DIR:-/sys/bus/pci/devices}
wakeup_class_dir=${OMARCHY_QUALCOMM_SLEEP_WAKEUP_CLASS_DIR:-/sys/class/wakeup}

if omarchy-hw-aarch64-qualcomm; then
  mkdir -p "$udev_rules_dir"
  cat >"$udev_rules_dir/90-omarchy-qualcomm-sleep-wakeups.rules" <<'RULES'
# Disable spurious deep-sleep and s2idle wakeup sources on Qualcomm Snapdragon
# machines.

# Disable wakeup on Qualcomm PCIe Wi-Fi endpoints (vendor 0x17cb, wireless
# class 0x028000) and their parent PCIe root port.
ACTION=="add|bind|change", SUBSYSTEM=="pci", ATTR{vendor}=="0x17cb", ATTR{class}=="0x028000", \
  ATTR{power/wakeup}="disabled", ATTR{../power/wakeup}="disabled"

# Disable wakeup on the Qualcomm ADSP GLINK edge (rpmsg_name == "lpass") so 1%
# battery SoC notifications from ADSP/pmic_glink do not wake closed-lid sleep.
ACTION=="add|change", SUBSYSTEM=="wakeup", ATTR{device/rpmsg_name}=="lpass", \
  ATTR{device/power/wakeup}="disabled"
RULES

  # Apply immediately on a live booted system, skipping install chroots where
  # /run/udev is bind-mounted from the live ISO.
  if [[ ($udev_rules_dir == "/etc/udev/rules.d" || -n ${OMARCHY_QUALCOMM_SLEEP_RUN_UDEV_DIR:-}) && -d $run_udev_dir ]] &&
    ! systemd-detect-virt --chroot -q 2>/dev/null &&
    command -v udevadm >/dev/null 2>&1; then
    udevadm control --reload >/dev/null 2>&1 || true
    for pci_dev in "$pci_devices_dir"/*; do
      [[ -r $pci_dev/vendor && -r $pci_dev/class ]] || continue
      [[ $(<"$pci_dev/vendor") == "0x17cb" && $(<"$pci_dev/class") == "0x028000" ]] || continue
      udevadm trigger --action=change --sysname-match="$(basename "$pci_dev")" --subsystem-match=pci >/dev/null 2>&1 || true
    done
    for wakeup_dev in "$wakeup_class_dir"/wakeup*; do
      [[ -r $wakeup_dev/device/rpmsg_name && $(<"$wakeup_dev/device/rpmsg_name") == "lpass" ]] || continue
      udevadm trigger --action=change --sysname-match="$(basename "$wakeup_dev")" --subsystem-match=wakeup >/dev/null 2>&1 || true
    done
  fi
fi
