# Sleep and power management for the HP OmniBook Ultra Laptop 14-kg0xxx
# (Snapdragon X2 Elite).
#
# Selects s2idle (firmware rejects PSCI "deep" with -EOPNOTSUPP), enables USB
# controller and PHY runtime PM, disables PCIe4 Wi-Fi wakeup, and drops USB
# wakeup plus unblocked Bluetooth adapters across s2idle so the SoC reaches
# APSS, CXSD, AOSD and DDR collapse with clean Wi-Fi, Bluetooth and audio
# resume.

if omarchy-hw-aarch64-qualcomm && omarchy-hw-match-device-tree hp,omnibook-ultra-kg0xxx; then
  OMARCHY_PKG_DEFER=1 omarchy-pkg-add hp-omnibook-ultra-14-support
fi
