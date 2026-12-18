# Disk unlock on the Raspberry Pi 5.

mkinitcpio_dir=${OMARCHY_RASPBERRY_PI_5_MKINITCPIO_DIR:-/etc/mkinitcpio.conf.d}

# The device tree names the chip on every BCM2712 board. The UEFI firmware's
# ACPI mode has no tree, and a system installed there still has to start in
# Device Tree mode, the only one with Ethernet, Wi-Fi and the GPU, so there the
# DMI name answers for the Pi 5 Model B.
if omarchy-hw-match-device-tree brcm,bcm2712 brcm,bcm2712-d0 || omarchy-hw-match "Raspberry Pi 5 Model B"; then
  # Every USB port sits behind the RP1, a chip on the BCM2712's PCIe bus.
  # rp1_pci binds it, its pin driver follows, and dwc3 starts the two USB
  # controllers. No mkinitcpio hook picks those three, so without them the
  # keyboard is dead at the unlock prompt.
  #
  # The block hook does pick the RP1's clock driver, the microSD slot's
  # sdhci-brcmstb and its two regulators, but only when autodetect sees their
  # devices while the image is built. The firmware's ACPI mode, where an
  # install can run, shows none of them, and an image built there would not
  # find its root in Device Tree mode.
  #
  # sdhci-acpi is the same the other way round. It drives the slot in ACPI
  # mode, which is what a fresh or reset copy of the firmware starts in, and
  # an image built in Device Tree mode would not find its root there. The ?
  # skips a module a kernel builds in or does not have.
  mkdir -p "$mkinitcpio_dir"
  cat >"$mkinitcpio_dir/raspberry-pi-5-initramfs.conf" <<'CONF'
MODULES+=(rp1_pci? pinctrl-rp1? dwc3? clk-rp1? sdhci-brcmstb? sdhci-acpi? fixed? gpio-regulator?)
CONF
fi
