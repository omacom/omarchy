echo "Fix ASUS ExpertBook B9406 touchpad quirk (takes effect at next login)"

dropin_quirks=/usr/share/libinput/99-omarchy-asus-b9406-touchpad.quirks

# Skip sudo once the drop-in is in place, even for another user.
if omarchy-hw-asus-expertbook-b9406 && ! grep -qsx 'AttrEventCode=-ABS_MT_PRESSURE;-ABS_PRESSURE;' "$dropin_quirks"; then
  sudo bash -euo pipefail "$OMARCHY_PATH/install/hardware/asus/fix-asus-ptl-b9406-touchpad.sh"
fi
