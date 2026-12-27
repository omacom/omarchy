echo "Install the Broadcom wl driver on existing BCM4352 systems"

# Other adapters already got wl at install and may have removed it to avoid freezes (#7593).
omarchy-hw-x86 || exit 0
omarchy-hw-pci 14e4:43b1 || exit 0
omarchy-pkg-missing broadcom-wl || exit 0

# Older installs may have kept the stock kernel without the headers DKMS needs.
packages=(broadcom-wl-dkms)
if omarchy-pkg-present linux; then
  packages+=(linux-headers)
fi

if omarchy-pkg-missing "${packages[@]}"; then
  omarchy-pkg-add "${packages[@]}"
  omarchy-state set reboot-required
fi
