# MacBookPro13,3 always carries Apple's T1 iBridge, but mainline's Touch Bar
# support is T2-only. Install the package-backed, freeze-safe T1 driver when
# the production iBridge USB identity is present. The package pins
# skip_acpi_power=1 before DKMS can load the module and never rebinds USB live.
# shellcheck source=t1-touchbar.sh
source "$OMARCHY_INSTALL/hardware/apple/t1-touchbar.sh"

if t1_touchbar_needed && omarchy-pkg-missing apple-ib-drv-dkms; then
  if pacman -Si apple-ib-drv-dkms &>/dev/null; then
    echo "Installing Touch Bar support for MacBookPro13,3"
    omarchy-pkg-add apple-ib-drv-dkms
  else
    echo "Touch Bar driver unavailable in the configured repositories. Skipping optional setup."
  fi
fi
