# Detect T2 MacBook models using PCI IDs
# Vendor: 106b (Apple), Device IDs: 1801 or 1802 (T2 Security Chip)
if omarchy-hw-pci 106b:1801 106b:1802; then
  echo "Detected MacBook with T2 chip. Installing support items..."

  # apple-bcm-firmware-fetcher reads its firmware off an on-disk macOS volume —
  # Wi-Fi firmware for T2 Macs is only legally obtainable from there. A
  # single-boot install that wiped macOS has no such volume, so the fetch comes
  # up empty; those machines need the firmware supplied from a macOS copy or a
  # downloaded recovery image instead.
  omarchy-pkg-add \
    linux-t2 \
    linux-t2-headers \
    apple-t2-audio-config \
    apple-bcm-firmware-fetcher \
    t2fanrd

  # Enable T2 fan control
  systemctl enable t2fanrd.service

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

  # On Apple T2 Macs with a Touch Bar, t2bce_vhci enumerates usb port 6
  # (05ac:8302, hid-appletb-kbd) before port 7 (05ac:8102, hid-appletb-bl /
  # appletb_backlight). hid-appletb-kbd logs "error -ENODEV: Failed to get
  # backlight device" and stays bound without a backlight handle, breaking its
  # 60s dim / 75s auto-off timer. Rebind hid-appletb-kbd once appletb_backlight
  # registers so native autodim works at boot and after S3 re-enumeration.
  mkdir -p /etc/udev/rules.d
  cat > /etc/udev/rules.d/90-apple-t2-touchbar.rules <<'EOF'
SUBSYSTEM=="backlight", KERNEL=="appletb_backlight", ACTION=="add", \
  RUN+="/usr/bin/sh -c 'for dev in /sys/bus/hid/drivers/hid-appletb-kbd/0003:05AC:8302.*; do [ -e \"$$dev\" ] || continue; id=$${dev##*/}; printf \"%%s\" \"$$id\" > /sys/bus/hid/drivers/hid-appletb-kbd/unbind 2>/dev/null || true; printf \"%%s\" \"$$id\" > /sys/bus/hid/drivers/hid-appletb-kbd/bind 2>/dev/null || true; done'"
EOF
fi
