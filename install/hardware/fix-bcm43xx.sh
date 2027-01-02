# Install Wi-Fi drivers for Broadcom chips found in some MacBooks, as well as other systems:
# - BCM4360 (2013–2015 MacBooks)
# - BCM4352 (Dell XPS 13 9343, among others)
# - BCM4331 (2012, early 2013 MacBooks)

if omarchy-hw-pci 14e4:43a0 14e4:43b1 14e4:4331; then
  echo "BCM4360 / BCM4352 / BCM4331 detected"
  OMARCHY_PKG_DEFER=1 omarchy-pkg-add broadcom-wl-dkms
fi
