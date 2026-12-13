# Recover ELAN I2C touchpad on Lenovo IdeaPad Slim 5 14IAH8 (83BF) when the
# BIOS/EC falls back to ACPI COMP0001:00.
#
# After a sudden power-off or warm reboot, the 83BF BIOS TPID probe can fall
# through to its COMP0001 fallback (I2C address 0x2c, HID reg 0x20) instead of
# ELAN06FA (0x15, reg 0x01), causing i2c_hid_acpi to fail with -ENXIO while the
# ELAN controller remains alive at 0x15 on i2c_designware.0. Because
# lockdown=integrity blocks runtime ACPI overrides, bridge HID-over-I2C on 0x15
# to /dev/uhid only when COMP0001:00 is confirmed present and unbound.

if omarchy-hw-match "83BF"; then
  sudo mkdir -p /etc/systemd/system
  sudo tee /etc/systemd/system/omarchy-ideapad-comp0001-touchpad.service >/dev/null <<'EOF'
[Unit]
Description=Bridge Lenovo IdeaPad 83BF ELAN touchpad when BIOS falls back to COMP0001
After=multi-user.target omarchy-ideapad-touchpad-fix.service
ConditionPathExists=/sys/bus/acpi/devices/COMP0001:00
ConditionPathExists=/sys/bus/i2c/devices/i2c-COMP0001:00

[Service]
Type=simple
ExecStart=/usr/bin/python3 /usr/share/omarchy/install/hardware/lenovo/ideapad-comp0001-touchpad-bridge.py

[Install]
WantedBy=multi-user.target
EOF

  sudo systemctl daemon-reload
  sudo systemctl enable omarchy-ideapad-comp0001-touchpad.service

  if [[ ${OMARCHY_IMAGE_DEFERRED_HARDWARE:-} == "1" ]]; then
    sudo systemctl start --no-block omarchy-ideapad-comp0001-touchpad.service || true
  fi
fi
