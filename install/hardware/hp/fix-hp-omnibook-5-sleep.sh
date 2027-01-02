# On the HP OmniBook 5 Laptop 16-bf0xxx, disabling USB wake alone stopped the loop.
# The following power measurements and additional tuning apply to the 14-he0xxx (board 8E33,
# Snapdragon X Plus X1P-42-100 / Purwa, Qualcomm WCN6855).
#
# 1. Internal USB2 webcam controller (a200000.usb) runtime PM & wakeup: Allow
#    a200000.usb and its xhci-hcd child to runtime-suspend so gcc_usb20_prim_gdsc
#    powers down at idle, and disable wakeup (PDC 50 dp_hs_phy_irq).
# 2. USB-A multi-port controller (a400000.usb) wakeup: Disable wakeup (PDC 52
#    dp_hs_phy_1) which otherwise wakes deep sleep every ~8.5 seconds. Leave
#    power/control at kernel default "on" on all external USB3 controllers
#    (a4/a6/a800000.usb), their xhci-hcd children, and QMP PHYs, and keep
#    wakeup enabled on the two Type-C controllers (a6/a800000.usb).
# 3. PCIe4 Wi-Fi root port & endpoint (0004:00:00.0, 0004:01:00.0) wakeup:
#    Disable wakeup on TLMM GPIO 148, which otherwise storms and wakes deep
#    sleep after ~13 seconds.
# 4. Sleep mode: On this Purwa board, /sys/power/mem_sleep already defaults to
#    "s2idle [deep]" and systemd's MemorySleepMode= is unset (respecting the
#    kernel default), so no /etc/systemd/sleep.conf.d/ override is written and
#    hibernation policy remains owned by install/hardware/qualcomm/hibernation.sh.
#    With these wakeup rules, closed-lid deep sleep reaches ~99.5-99.9% APSS,
#    CXSD, AOSD and DDR collapse (~0.35 W / 0.57%/hr across an 8h 43m overnight
#    test) with clean Wi-Fi, Bluetooth, audio and webcam resume; reliable
#    open-lid deep sleep additionally requires linux-omarchy-dtbs >= 7.3-125
#    (omacom/omarchy-pkgs#4689, drops wakeup-event-action from switch-lid).

dmi_dir=${OMARCHY_HP_OMNIBOOK_5_DMI_DIR:-/sys/class/dmi/id}
udev_rules_dir=${OMARCHY_HP_OMNIBOOK_5_UDEV_RULES_DIR:-/etc/udev/rules.d}
run_udev_dir=${OMARCHY_HP_OMNIBOOK_5_RUN_UDEV_DIR:-/run/udev}
platform_devices_dir=${OMARCHY_HP_OMNIBOOK_5_PLATFORM_DEVICES_DIR:-/sys/bus/platform/devices}
pci_devices_dir=${OMARCHY_HP_OMNIBOOK_5_PCI_DEVICES_DIR:-/sys/bus/pci/devices}

if omarchy-hw-aarch64-qualcomm &&
  [[ -r $dmi_dir/sys_vendor && $(<"$dmi_dir/sys_vendor") == "HP" ]] &&
  [[ -r $dmi_dir/board_name && $(<"$dmi_dir/board_name") == "8E33" ]]; then
  if omarchy-hw-match "OmniBook 5 Laptop 16-bf0"; then
    usb_wake_only=true
  elif omarchy-hw-match "OmniBook 5 Laptop 14-he0"; then
    usb_wake_only=false
  else
    return 0
  fi

  mkdir -p "$udev_rules_dir"
  if [[ $usb_wake_only == "true" ]]; then
    cat >"$udev_rules_dir/90-hp-omnibook-5-power.rules" <<'RULES'
ACTION=="add|bind|change", SUBSYSTEM=="platform", KERNEL=="a[24]00000.usb", \
  ATTR{[dmi/id]sys_vendor}=="HP", ATTR{[dmi/id]board_name}=="8E33", ATTR{power/wakeup}="disabled"
RULES
  else
    cat >"$udev_rules_dir/90-hp-omnibook-5-power.rules" <<'RULES'
# Active/idle and deep sleep power management for the HP OmniBook 5 Laptop 14-he0xxx (8E33, Purwa).

# Positive DMI guard so machines without DMI or with another board skip all rules.
ATTR{[dmi/id]sys_vendor}=="HP", ATTR{[dmi/id]board_name}=="8E33", GOTO="hp_omnibook_5_power_start"
GOTO="hp_omnibook_5_power_end"
LABEL="hp_omnibook_5_power_start"

# Enable runtime PM auto-suspend and disable spurious deep-sleep wakeup (PDC 50
# dp_hs_phy_irq) on the internal USB2 webcam controller (a200000.usb) and its
# xhci-hcd child so gcc_usb20_prim_gdsc powers down at idle.
ACTION=="add|bind|change", SUBSYSTEM=="platform", KERNEL=="a200000.usb", DRIVER=="dwc3-qcom", \
  ATTR{power/control}="auto", ATTR{power/wakeup}="disabled"
ACTION=="add|bind|change", SUBSYSTEM=="platform", KERNELS=="a200000.usb", DRIVER=="xhci-hcd", \
  ATTR{power/control}="auto"

# Disable spurious deep-sleep wakeup (PDC 52 dp_hs_phy_1) on the USB-A multi-port
# controller (a400000.usb), which otherwise wakes deep sleep every ~8.5 seconds.
# Leave power/control at kernel default "on" on all external USB3 controllers
# (a4/a6/a800000.usb), their xhci-hcd children, and QMP PHYs, and keep wakeup
# enabled on the two Type-C controllers (a6/a800000.usb).
ACTION=="add|bind|change", SUBSYSTEM=="platform", KERNEL=="a400000.usb", DRIVER=="dwc3-qcom", \
  ATTR{power/wakeup}="disabled"

# Disable wakeup on the PCIe4 Wi-Fi root port (0004:00:00.0, TLMM GPIO 148) and
# WCN6855 endpoint (0004:01:00.0), whose wake line otherwise storms and wakes
# deep sleep after ~13 seconds.
ACTION=="add|bind|change", SUBSYSTEM=="pci", KERNEL=="0004:00:00.0|0004:01:00.0", \
  ATTR{power/wakeup}="disabled"

LABEL="hp_omnibook_5_power_end"
RULES
  fi

  # Apply the rules immediately on a live booted system (first-boot setup,
  # omarchy-apply-hardware, and upgrades), skipping install chroots where
  # /run/udev is bind-mounted from the live ISO.
  if [[ ($udev_rules_dir == "/etc/udev/rules.d" || -n ${OMARCHY_HP_OMNIBOOK_5_RUN_UDEV_DIR:-}) && -d $run_udev_dir ]] &&
    ! systemd-detect-virt --chroot -q 2>/dev/null &&
    command -v udevadm >/dev/null 2>&1; then
    udevadm control --reload >/dev/null 2>&1 || true
    for controller in a200000.usb a400000.usb; do
      if [[ -d $platform_devices_dir/$controller ]]; then
        udevadm trigger --action=change --sysname-match="$controller" --subsystem-match=platform >/dev/null 2>&1 || true
      fi
    done
    if [[ $usb_wake_only == "false" ]]; then
      for child in "$platform_devices_dir"/a200000.usb/xhci-hcd.*; do
        [[ -d $child ]] || continue
        udevadm trigger --action=change --sysname-match="$(basename "$child")" --subsystem-match=platform >/dev/null 2>&1 || true
      done
      for pci_dev in 0004:00:00.0 0004:01:00.0; do
        if [[ -d $pci_devices_dir/$pci_dev ]]; then
          udevadm trigger --action=change --sysname-match="$pci_dev" --subsystem-match=pci >/dev/null 2>&1 || true
        fi
      done
    fi
  fi
fi
