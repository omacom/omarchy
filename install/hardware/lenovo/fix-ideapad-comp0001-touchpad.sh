# Recover ELAN I2C touchpad on Lenovo IdeaPad Slim 5 14IAH8 (83BF) when the
# BIOS/EC falls back to ACPI COMP0001:00.
#
# After a sudden power-off or warm reboot, the 83BF BIOS TPID probe can fall
# through to its COMP0001 fallback (I2C address 0x2c, HID reg 0x20) instead of
# ELAN06FA (0x15, reg 0x01), causing i2c_hid_acpi to fail with -ENXIO while the
# ELAN controller remains alive at 0x15 on i2c_designware.0. Because
# lockdown=integrity blocks runtime ACPI overrides, install a root-owned
# service that bridges HID-over-I2C on 0x15 to /dev/uhid only when COMP0001:00
# is confirmed present and unbound.

systemd_dir=${OMARCHY_IDEAPAD_COMP0001_SYSTEMD_DIR:-/etc/systemd/system}

if omarchy-hw-match "83BF"; then
  sudo install -Dm644 "$OMARCHY_PATH/default/systemd/system/omarchy-ideapad-comp0001-touchpad.service" \
    "$systemd_dir/omarchy-ideapad-comp0001-touchpad.service"

  sudo systemctl daemon-reload
  sudo systemctl enable omarchy-ideapad-comp0001-touchpad.service

  if [[ ${OMARCHY_IMAGE_DEFERRED_HARDWARE:-} == "1" ]]; then
    sudo systemctl start --no-block omarchy-ideapad-comp0001-touchpad.service || true
  fi
fi
