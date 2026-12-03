# Sleep and power management for the HP OmniBook Ultra Laptop 14-kg0xxx
# (Snapdragon X2 Elite).
#
# Selects s2idle (firmware rejects PSCI "deep" with -EOPNOTSUPP), enables USB
# controller and PHY runtime PM, disables PCIe4 Wi-Fi wakeup, and drops USB
# wakeup plus unblocked Bluetooth adapters across s2idle so the SoC reaches
# APSS, CXSD, AOSD and DDR collapse with clean Wi-Fi, Bluetooth and audio
# resume.
#
# Reliable open-lid s2idle requires linux-omarchy-dtbs >= 7.3-97 (drops
# wakeup-event-action from switch-lid and disables unused uart21 so sync_state
# completes) both installed and booted on the running kernel.

dt_root=${OMARCHY_HP_OMNIBOOK_ULTRA_14_DT_ROOT:-/sys/firmware/devicetree/base}

if omarchy-hw-aarch64-qualcomm && omarchy-hw-match-device-tree hp,omnibook-ultra-kg0xxx; then
  dtbs_ver=$(pacman -Q linux-omarchy-dtbs 2>/dev/null | awk '{print $2}') || dtbs_ver=""
  if [[ -n $dtbs_ver ]] && (( $(vercmp "$dtbs_ver" 7.3-97) >= 0 )) &&
    [[ -d $dt_root/gpio-keys/switch-lid && ! -e $dt_root/gpio-keys/switch-lid/wakeup-event-action ]]; then
    OMARCHY_PKG_DEFER=1 omarchy-pkg-add hp-omnibook-ultra-14-support
  fi
fi
