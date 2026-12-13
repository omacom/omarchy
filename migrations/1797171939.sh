echo "Recover the IdeaPad Slim 5 14IAH8 (83BF) touchpad when BIOS falls back to COMP0001"

# See install/hardware/lenovo/fix-ideapad-comp0001-touchpad.sh.
source "$OMARCHY_PATH/install/hardware/lenovo/fix-ideapad-comp0001-touchpad.sh"

if omarchy-hw-match "83BF"; then
  sudo systemctl start --no-block omarchy-ideapad-comp0001-touchpad.service || omarchy-state set reboot-required
fi
