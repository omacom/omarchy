# The Marvell Wi-Fi firmware is for x86 Surfaces only; Snapdragon Surfaces use Qualcomm Wi-Fi.
if omarchy-hw-surface && omarchy-hw-x86; then
  OMARCHY_PKG_DEFER=1 omarchy-pkg-add linux-firmware-marvell
fi
