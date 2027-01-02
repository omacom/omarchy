echo "Recover the IdeaPad Slim 5 14IAH8 (83BF) touchpad when BIOS falls back to COMP0001"

# See install/hardware/lenovo/fix-ideapad-comp0001-touchpad.sh.
source "$OMARCHY_PATH/install/hardware/lenovo/fix-ideapad-comp0001-touchpad.sh"

if omarchy-hw-match "83BF" && [[ -e /sys/bus/acpi/devices/COMP0001:00 && -e /sys/bus/i2c/devices/i2c-COMP0001:00 ]]; then
  if ! sudo systemctl start omarchy-ideapad-comp0001-touchpad.service; then
    omarchy-state set reboot-required
  fi
fi
