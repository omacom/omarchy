# Detect MacBook models that need SPI keyboard modules.
# Not every machine has a DMI product name, and under set -e an unguarded read
# of a missing one aborts the hardware pass.
product_name="$(cat /sys/class/dmi/id/product_name 2>/dev/null || true)"
if [[ $product_name =~ MacBook[89],1|MacBook1[02],1|MacBookPro13,[123]|MacBookPro14,[123] ]]; then
  echo "Detected MacBook with SPI keyboard"

  omarchy-pkg-add macbook12-spi-driver-dkms
  sudo mkdir -p /etc/mkinitcpio.conf.d
  if [[ $product_name == "MacBook8,1" ]]; then
    echo "MODULES+=(applespi spi_pxa2xx_platform spi_pxa2xx_pci)" | \
      sudo tee /etc/mkinitcpio.conf.d/macbook_spi_modules.conf >/dev/null
  else
    echo "MODULES+=(applespi intel_lpss_pci spi_pxa2xx_platform)" | \
      sudo tee /etc/mkinitcpio.conf.d/macbook_spi_modules.conf >/dev/null
  fi

  keyboard_hook=/usr/lib/systemd/system-sleep/keyboard-backlight
  if [[ ! -e $keyboard_hook && ! -L $keyboard_hook ]]; then
    install -Dm755 "$OMARCHY_PATH/default/systemd/system-sleep/keyboard-backlight" "$keyboard_hook"
  fi
fi
