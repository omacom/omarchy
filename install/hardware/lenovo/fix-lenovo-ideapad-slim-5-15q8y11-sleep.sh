# Sleep and power management for the Lenovo IdeaPad Slim 5 15Q8Y11
# (83RL, Snapdragon X2 Plus / Kalambo).
#
# Installs qualcomm-glymur-power (s2idle sleep, USB controller and PHY runtime
# PM, PCIe Wi-Fi wakeup policy, and the sleep hook that drops USB wakeups and
# soft-blocks Bluetooth across s2idle).
#
# Reliable open-lid s2idle requires linux-omarchy-dtbs >= 7.3-225 (which drops
# wakeup-event-action from switch-lid) both installed and booted on the running
# kernel.

dt_root=${OMARCHY_LENOVO_IDEAPAD_SLIM_5_15Q8Y11_DT_ROOT:-/sys/firmware/devicetree/base}

if omarchy-hw-aarch64-qualcomm && omarchy-hw-match-device-tree lenovo,ideapad-slim5x-15q8y11; then
  dtbs_ver=$(pacman -Q linux-omarchy-dtbs 2>/dev/null | awk '{print $2}') || dtbs_ver=""
  if [[ -n $dtbs_ver ]] && (( $(vercmp "$dtbs_ver" 7.3-225) >= 0 )) &&
    [[ -d $dt_root/gpio-keys/switch-lid && ! -e $dt_root/gpio-keys/switch-lid/wakeup-event-action ]]; then
    OMARCHY_PKG_DEFER=1 omarchy-pkg-add qualcomm-glymur-power
  fi
fi
