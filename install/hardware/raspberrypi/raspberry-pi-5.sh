# Raspberry Pi 5 family setup: every BCM2712 board (Pi 5, Pi 500, Compute Module 5).

if omarchy-hw-match-device-tree brcm,bcm2712 brcm,bcm2712-d0; then
  echo "Detected a BCM2712 Raspberry Pi, applying board-specific support..."

  # Without access to the HDMI DDC buses, ddcutil fails with EACCES and the
  # brightness keys leave the monitor unchanged.
  sudo install -Dm644 "$OMARCHY_PATH/default/udev/raspberry-pi-5-ddc.rules" \
    /etc/udev/rules.d/70-raspberry-pi-5-ddc.rules

  # An image's first boot runs this after udev has added the I2C devices, so
  # the rule would only apply from the next boot. Only there, as in
  # raspberry-pi-4.sh: an install writes it before the first boot.
  if [[ ${OMARCHY_IMAGE_DEFERRED_HARDWARE:-} == "1" ]]; then
    sudo udevadm control --reload || true
    sudo udevadm trigger --action=add --subsystem-match=i2c-dev || true
  fi
fi
