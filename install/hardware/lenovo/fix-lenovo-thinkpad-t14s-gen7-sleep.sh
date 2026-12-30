# Sleep and power management for the Lenovo ThinkPad T14s Gen 7
# (Snapdragon X2 / Mahua).
#
# Installs qualcomm-glymur-power (s2idle sleep, USB controller and PHY runtime
# PM, PCIe Wi-Fi wakeup policy, and the sleep hook that drops USB wakeups and
# soft-blocks Bluetooth across s2idle).
#
# Full sync_state() completion and reliable open-lid s2idle require
# linux-omarchy-dtbs >= 7.3-208 (disables unused pcie6, fixes usb_2 UTMI pipe
# clock, and drops wakeup-event-action from switch-lid) both installed and
# booted on the running kernel.

dt_root=${OMARCHY_THINKPAD_T14S_GEN7_DT_ROOT:-/sys/firmware/devicetree/base}

if omarchy-hw-aarch64-qualcomm && omarchy-hw-match-device-tree lenovo,thinkpad-t14s-gen7; then
  dtbs_ver=$(pacman -Q linux-omarchy-dtbs 2>/dev/null | awk '{print $2}') || dtbs_ver=""
  if [[ -n $dtbs_ver ]] && (( $(vercmp "$dtbs_ver" 7.3-208) >= 0 )) &&
    [[ -d $dt_root/gpio-keys/switch-lid && ! -e $dt_root/gpio-keys/switch-lid/wakeup-event-action ]]; then
    OMARCHY_PKG_DEFER=1 omarchy-pkg-add qualcomm-glymur-power
  fi
fi
