# Sleep and power management for the Acer Swift Spin 14 AI
# (SFSP14-Q51T, Snapdragon X2 Elite / Mahua).
#
# Installs qualcomm-glymur-power (s2idle sleep, USB controller and PHY runtime
# PM, PCIe Wi-Fi wakeup policy, and the sleep hook that drops USB wakeups and
# soft-blocks Bluetooth across s2idle).
#
# Full sync_state() completion and reliable open-lid s2idle require
# linux-omarchy-dtbs >= 7.3-221 (fixes smb2370_k_e2/smb2370_l_e2 USB-C
# repeaters so interconnect-1 syncs, and drops wakeup-event-action from
# switch-lid) both installed and booted on the running kernel.

dt_root=${OMARCHY_ACER_SWIFT_SPIN_14_AI_DT_ROOT:-/sys/firmware/devicetree/base}

if omarchy-hw-aarch64-qualcomm && omarchy-hw-match-device-tree acer,swift-sfsp14-q51t; then
  dtbs_ver=$(pacman -Q linux-omarchy-dtbs 2>/dev/null | awk '{print $2}') || dtbs_ver=""
  if [[ -n $dtbs_ver ]] && (( $(vercmp "$dtbs_ver" 7.3-221) >= 0 )) &&
    [[ -d $dt_root/gpio-keys/switch-lid && ! -e $dt_root/gpio-keys/switch-lid/wakeup-event-action ]]; then
    OMARCHY_PKG_DEFER=1 omarchy-pkg-add qualcomm-glymur-power
  fi
fi
