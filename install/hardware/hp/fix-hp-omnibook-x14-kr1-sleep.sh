# Sleep configuration for the HP OmniBook X Laptop 14-kr1xxx (board 8F46,
# Snapdragon X2 Plus / Kalambo, device tree hp,omnibook-x14-kr1xxx).
#
# Workarounds required once linux-omarchy >= 7.3.6-23 is installed and booted
# (backports Qualcomm's gcc-glymur PCIe GDSC collapse-voting and pipe clock
# retention fixes; earlier kernels suffer PS_HOLD resets in s2idle CX collapse):
#
# 1. Select s2idle (MemorySleepMode=s2idle): PSCI SYSTEM_SUSPEND ("deep", the
#    firmware default) resets the SoC on resume, whereas s2idle reaches APSS,
#    CXSD, and DDR collapse cleanly.
# 2. Disable wakeup on the PCIe4 Wi-Fi root port (0004:00:00.0) and QCC2072
#    endpoint (0004:01:00.0) so dw_pcie_suspend_noirq() power-cycles WL_EN via
#    pci_pwrctrl across CX collapse instead of setting skip_pwrctrl_off=true
#    (which leaves the Wi-Fi 7 chip failing MHI start with -110 on resume).
# 3. Install default/systemd/system-sleep/hp-omnibook-x14-kr1-sleep, which
#    keeps PCIe4 Wi-Fi wakeup disabled, unbinds and rebinds the internal USB2
#    webcam controller (a200000.usb) across s2idle to avoid the Glymur
#    xhci-plat resume state-loss bug (arm-smmu SID=0xce0 context fault, ~16 s
#    resume hang, "HC died") while keeping idle runtime PM working while awake,
#    and disables/restores wakeup on the remaining DWC3 USB controllers
#    (a000000/a600000/a800000.usb) so dwc3_core_exit() powers down their PHYs
#    during sleep.

sleep_conf_dir=${OMARCHY_HP_OMNIBOOK_X14_KR1_SLEEP_CONF_DIR:-/etc/systemd/sleep.conf.d}
udev_rules_dir=${OMARCHY_HP_OMNIBOOK_X14_KR1_UDEV_RULES_DIR:-/etc/udev/rules.d}
system_sleep_dir=${OMARCHY_HP_OMNIBOOK_X14_KR1_SYSTEM_SLEEP_DIR:-/usr/lib/systemd/system-sleep}
run_udev_dir=${OMARCHY_HP_OMNIBOOK_X14_KR1_RUN_UDEV_DIR:-/run/udev}
pci_devices_dir=${OMARCHY_HP_OMNIBOOK_X14_KR1_PCI_DEVICES_DIR:-/sys/bus/pci/devices}

if omarchy-hw-aarch64-qualcomm && omarchy-hw-match-device-tree hp,omnibook-x14-kr1xxx; then
  kernel_pkg_ver=$(pacman -Q linux-omarchy 2>/dev/null | awk '{print $2}') || kernel_pkg_ver=""
  kernel_ready=false
  if [[ -n $kernel_pkg_ver ]] && (( $(vercmp "$kernel_pkg_ver" 7.3.6-23) >= 0 )); then
    if systemd-detect-virt --chroot -q 2>/dev/null; then
      kernel_ready=true
    else
      running_kernel=${OMARCHY_HP_OMNIBOOK_X14_KR1_RUNNING_KERNEL:-$(uname -r)}
      running_ver=""
      if [[ $running_kernel == *-omarchy ]]; then
        running_ver=${running_kernel%-omarchy}
      fi
      if [[ -n $running_ver ]] && (( $(vercmp "$running_ver" 7.3.6-23) >= 0 )); then
        kernel_ready=true
      fi
    fi
  fi

  if [[ $kernel_ready == "true" ]]; then
    mkdir -p "$sleep_conf_dir"
    cat >"$sleep_conf_dir/60-hp-omnibook-x14-kr1.conf" <<'CONF'
# HP OmniBook X 14-kr1xxx (8F46, Kalambo): suspend with s2idle, which reaches
# the SoC's APSS, CX, and DDR low-power states. PSCI SYSTEM_SUSPEND ("deep",
# the firmware default) resets the SoC on resume.
[Sleep]
MemorySleepMode=s2idle
CONF

    mkdir -p "$udev_rules_dir"
    cat >"$udev_rules_dir/90-hp-omnibook-x14-kr1-sleep.rules" <<'RULES'
# Sleep wakeup configuration for the HP OmniBook X 14-kr1xxx
# (board 8F46, Snapdragon X2 Plus / Kalambo).

# Positive DMI guard so machines without DMI or with another model skip all rules.
ATTR{[dmi/id]sys_vendor}=="HP", ATTR{[dmi/id]board_name}=="8F46", \
  ATTR{[dmi/id]product_name}=="HP OmniBook X Laptop 14-kr1*", \
  GOTO="hp_omnibook_x14_kr1_sleep_start"
GOTO="hp_omnibook_x14_kr1_sleep_end"
LABEL="hp_omnibook_x14_kr1_sleep_start"

# Disable wakeup on the PCIe4 Wi-Fi root port (0004:00:00.0) and QCC2072
# endpoint (0004:01:00.0) so dw_pcie_suspend_noirq() power-cycles WL_EN via
# pci_pwrctrl across CX collapse instead of setting skip_pwrctrl_off=true
# (which leaves the Wi-Fi 7 chip unable to start MHI on resume, -110).
ACTION=="add|bind|change", SUBSYSTEM=="pci", KERNEL=="0004:00:00.0|0004:01:00.0", \
  ATTR{power/wakeup}="disabled"

LABEL="hp_omnibook_x14_kr1_sleep_end"
RULES

    install -Dm755 "$OMARCHY_PATH/default/systemd/system-sleep/hp-omnibook-x14-kr1-sleep" \
      "$system_sleep_dir/hp-omnibook-x14-kr1-sleep"

    # Apply the udev rules immediately on a live booted system (first-boot setup,
    # omarchy-apply-hardware, and upgrades), skipping install chroots where
    # /run/udev is bind-mounted from the live ISO.
    if [[ ($udev_rules_dir == "/etc/udev/rules.d" || -n ${OMARCHY_HP_OMNIBOOK_X14_KR1_RUN_UDEV_DIR:-}) && -d $run_udev_dir ]] &&
      ! systemd-detect-virt --chroot -q 2>/dev/null; then
      udevadm control --reload >/dev/null 2>&1 || true
      for dev in 0004:00:00.0 0004:01:00.0; do
        if [[ -d $pci_devices_dir/$dev ]]; then
          udevadm trigger --action=change --sysname-match="$dev" --subsystem-match=pci >/dev/null 2>&1 || true
        fi
      done
    fi
  fi
fi
