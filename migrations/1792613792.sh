echo "Install the Broadcom wl driver on existing BCM4352 systems"

# Other adapters already got wl at install and may have removed it to avoid freezes (#7593).
if omarchy-hw-pci 14e4:43b1 && omarchy-pkg-missing broadcom-wl-dkms; then
  omarchy-pkg-add broadcom-wl-dkms
  omarchy-state set reboot-required
fi
