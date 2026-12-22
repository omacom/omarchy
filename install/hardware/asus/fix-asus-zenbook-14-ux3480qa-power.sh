# Power management on the ASUS Zenbook 14 UX3480QA/UX3480QAB (Snapdragon X
# X1-26-100):
#
# 1. Internal USB2 webcam controller (a200000.usb) runtime PM & wakeup: Allow
#    a200000.usb and its xhci-hcd child to runtime-suspend so gcc_usb20_prim_gdsc
#    powers down at idle, and disable wakeup (PDC 50 dp_hs_phy_irq) so it does
#    not spuriously wake deep sleep after ~5 minutes.
#    Leave external USB3 controllers (a4/a6/a800000.usb), their xhci-hcd
#    children, and QMP PHYs at default power/control=on: Purwa's DT sets
#    snps,dis_u2_susphy_quirk on all three external controllers, and runtime-
#    suspending them during pmic_glink USB-C negotiation causes "HS-PHY not in
#    L2" / "HC died" with zero wakeup IRQs, killing USB-C docks and Ethernet.
# 2. PCIe4 Wi-Fi root port & endpoint (0004:00:00.0, 0004:01:00.0) wakeup:
#    Disable wakeup on TLMM GPIO 148, whose level-triggered WAKE# line otherwise
#    storms ~960 IRQs across suspend/resume and overwrites pm_wakeup_irq.
# 3. ADSP GLINK edge (6800000.remoteproc:glink-edge) wakeup: Disable wakeup on
#    the ADSP IPCC GLINK IRQ (glink-smem) so 1% battery SoC notifications from
#    ADSP/pmic_glink (5-minute fuel-gauge tick) do not wake closed-lid deep
#    sleep. qcom_glink_smem masks the IRQ in suspend_noirq and drains queued
#    messages in resume_noirq when wakeup is disabled.
# (Wi-Fi 6E power save on WCN6855 is handled dynamically on battery by
# omarchy-network-wifi-powersave.)

udev_rules_dir=${OMARCHY_ZENBOOK_UX3480QA_UDEV_RULES_DIR:-/etc/udev/rules.d}
run_udev_dir=${OMARCHY_ZENBOOK_UX3480QA_RUN_UDEV_DIR:-/run/udev}
platform_devices_dir=${OMARCHY_ZENBOOK_UX3480QA_PLATFORM_DEVICES_DIR:-/sys/bus/platform/devices}
pci_devices_dir=${OMARCHY_ZENBOOK_UX3480QA_PCI_DEVICES_DIR:-/sys/bus/pci/devices}
wakeup_class_dir=${OMARCHY_ZENBOOK_UX3480QA_WAKEUP_CLASS_DIR:-/sys/class/wakeup}

if omarchy-hw-aarch64-qualcomm && omarchy-hw-match "UX3480QA"; then
  mkdir -p "$udev_rules_dir"
  cat >"$udev_rules_dir/90-asus-zenbook-14-ux3480qa-power.rules" <<'RULES'
# Active/idle and deep sleep power management for the ASUS Zenbook 14 (UX3480QA/UX3480QAB, Purwa).

# Positive DMI guard so machines without DMI or with another board skip all rules.
ATTR{[dmi/id]sys_vendor}=="ASUS*", ATTR{[dmi/id]board_name}=="UX3480QA*", GOTO="zenbook_ux3480qa_power_start"
GOTO="zenbook_ux3480qa_power_end"
LABEL="zenbook_ux3480qa_power_start"

# Enable runtime PM auto-suspend and disable spurious deep-sleep wakeup (PDC 50
# dp_hs_phy_irq) on the internal USB2 webcam controller (a200000.usb) and its
# xhci-hcd child so gcc_usb20_prim_gdsc powers down at idle.
# Leave external USB3 controllers (a4/a6/a800000.usb), their xhci-hcd children,
# and QMP PHYs at kernel defaults: Purwa sets snps,dis_u2_susphy_quirk on all
# three external controllers (runtime-suspending them drops USB-C docks/Ethernet
# with "HS-PHY not in L2" / "HC died"), and disabling their wakeup hard-resets
# Purwa in suspend_noirq.
ACTION=="add|bind|change", SUBSYSTEM=="platform", KERNEL=="a200000.usb", DRIVER=="dwc3-qcom", \
  ATTR{power/control}="auto", ATTR{power/wakeup}="disabled"
ACTION=="add|bind|change", SUBSYSTEM=="platform", KERNELS=="a200000.usb", DRIVER=="xhci-hcd", \
  ATTR{power/control}="auto"

# Disable wakeup on the PCIe4 Wi-Fi root port (0004:00:00.0, TLMM GPIO 148) and
# WCN6855 endpoint (0004:01:00.0): the root port WAKE# line otherwise storms
# across suspend/resume and overwrites /sys/power/pm_wakeup_irq.
ACTION=="add|bind|change", SUBSYSTEM=="pci", KERNEL=="0004:00:00.0|0004:01:00.0", \
  ATTR{power/wakeup}="disabled"

# Disable wakeup on the ADSP GLINK edge (6800000.remoteproc:glink-edge, IPCC
# glink-smem): ADSP/pmic_glink sends battery notifications on every 1% SoC drop
# (5-minute fuel-gauge cadence), waking deep sleep repeatedly while closed.
# qcom_glink_smem masks the IRQ in suspend_noirq and drains queued messages on
# resume_noirq when wakeup is disabled.
ACTION=="add|change", SUBSYSTEM=="wakeup", ATTR{name}=="6800000.remoteproc:glink-edge", \
  ATTR{device/power/wakeup}="disabled"

LABEL="zenbook_ux3480qa_power_end"
RULES

  # Apply the rules immediately on a live booted system (first-boot setup,
  # omarchy-apply-hardware, and upgrades), skipping install chroots where
  # /run/udev is bind-mounted from the live ISO.
  if [[ ($udev_rules_dir == "/etc/udev/rules.d" || -n ${OMARCHY_ZENBOOK_UX3480QA_RUN_UDEV_DIR:-}) && -d $run_udev_dir ]] &&
    ! systemd-detect-virt --chroot -q 2>/dev/null &&
    command -v udevadm >/dev/null 2>&1; then
    udevadm control --reload >/dev/null 2>&1 || true
    if [[ -d $platform_devices_dir/a200000.usb ]]; then
      udevadm trigger --action=change --sysname-match="a200000.usb" --subsystem-match=platform >/dev/null 2>&1 || true
      for child in "$platform_devices_dir"/a200000.usb/xhci-hcd.*; do
        [[ -d $child ]] || continue
        udevadm trigger --action=change --sysname-match="$(basename "$child")" --subsystem-match=platform >/dev/null 2>&1 || true
      done
    fi
    for pci_dev in 0004:00:00.0 0004:01:00.0; do
      if [[ -d $pci_devices_dir/$pci_dev ]]; then
        udevadm trigger --action=change --sysname-match="$pci_dev" --subsystem-match=pci >/dev/null 2>&1 || true
      fi
    done
    for wakeup_dev in "$wakeup_class_dir"/wakeup*; do
      [[ -r $wakeup_dev/name && $(<"$wakeup_dev/name") == "6800000.remoteproc:glink-edge" ]] || continue
      udevadm trigger --action=change --sysname-match="$(basename "$wakeup_dev")" --subsystem-match=wakeup >/dev/null 2>&1 || true
    done
  fi
fi
