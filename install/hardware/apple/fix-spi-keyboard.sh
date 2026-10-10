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

  # The in-tree applespi keyboard reports vendor 0x0000 on MacBookPro13,3,
  # missing libinput's stock 50-system-apple.quirks rule (vendor 0x05AC).
  if [[ $product_name == "MacBookPro13,3" ]]; then
    quirks=/etc/libinput/local-overrides.quirks
    quirk_src="${OMARCHY_PATH:-/usr/share/omarchy}/default/libinput/99-omarchy-macbookpro13-3.quirks"
    if [[ -f $quirk_src ]] && ! grep -qxF '[Omarchy MacBookPro13,3 SPI Keyboard]' "$quirks" 2>/dev/null; then
      sudo mkdir -p /etc/libinput
      {
        [[ ! -s $quirks ]] || printf '\n'
        cat "$quirk_src"
      } | sudo tee -a "$quirks" >/dev/null
    fi
  fi
fi
