# Detect T2 MacBook models using PCI IDs
# Vendor: 106b (Apple), Device IDs: 1801 or 1802 (T2 Security Chip)
if omarchy-hw-pci 106b:1801 106b:1802; then
  echo "Detected MacBook with T2 chip. Installing support items..."

  # apple-bcm-firmware-fetcher reads the Wi-Fi firmware off an on-disk macOS
  # volume, the only place Apple licenses it from. A single-boot install has
  # wiped that volume by now, so its service downloads Apple's macOS Recovery
  # image instead, verifies it against Apple's signature and takes the firmware
  # from it, once the Mac is online (a USB Ethernet adapter, a phone's USB
  # tethering or a Wi-Fi dongle is enough).
  omarchy-pkg-add \
    linux-t2 \
    linux-t2-headers \
    apple-t2-audio-config \
    apple-bcm-firmware-fetcher \
    t2fanrd

  # Enable T2 fan control
  systemctl enable t2fanrd.service

  # Not before a fetcher that has the service; a later update's migration enables it then.
  # A service an administrator masked stays off; enabling it would fail the setup.
  if [[ -f /usr/lib/systemd/system/apple-bcm-firmware-fetcher.service ]] &&
    [[ $(systemctl is-enabled apple-bcm-firmware-fetcher.service 2>/dev/null) != masked* ]]; then
    systemctl enable apple-bcm-firmware-fetcher.service

    # An image's first boot runs this after boot queued its units, so the fetch starts now rather than at the next boot.
    if [[ ${OMARCHY_IMAGE_DEFERRED_HARDWARE:-} == "1" ]]; then
      systemctl start --no-block apple-bcm-firmware-fetcher.service || true
    fi
  fi

  mkdir -p /etc/modules-load.d
  {
    echo "t2bce_vhci"
    echo "hci_bcm4377"
  } > /etc/modules-load.d/t2.conf

  # linux-t2 7.1.4 replaced the apple-bce driver with t2bce; t2bce_vhci is the
  # virtual USB host controller the internal keyboard hangs off, and mkinitcpio
  # pulls t2bce_core/t2bce_dma in via module dependencies. Only linux-t2 ships
  # t2bce, so the '?' keeps linux-omarchy's initramfs building next to it.
  mkdir -p /etc/mkinitcpio.conf.d
  echo "MODULES+=(t2bce_vhci? usbhid hid_apple hid_generic xhci_pci xhci_hcd)" > \
    /etc/mkinitcpio.conf.d/apple-t2.conf

  omarchy-boot-cmdline set t2-mac intel_iommu=on iommu=pt pm_async=off mem_sleep_default=deep

  # t2fanrd only reads sections for detected fans, so Fan2 is harmless on
  # single-fan models and required on dual-fan MacBooks. Use a linear 55-80 C
  # curve: the 60-85 C exponential curve let the Apple SMC assert BD PROCHOT (#21739).
  cat > /etc/t2fand.conf <<'EOF'
[Fan1]
low_temp=55
high_temp=80
speed_curve=linear
always_full_speed=false

[Fan2]
low_temp=55
high_temp=80
speed_curve=linear
always_full_speed=false
EOF
fi
