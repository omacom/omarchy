# These Panther Lake laptops accept intel_backlight writes without dimming
# the panel. Keep the AUX mode specific to each tested model.
if omarchy-hw-asus-expertbook-b9406 || omarchy-hw-asus-zenbook-ux5406aa; then
  # With an empty eDP-1 EDID, xe falls back to PWM from the VBT.
  omarchy-boot-cmdline set asus-ptl-display-backlight xe.enable_dpcd_backlight=1
elif omarchy-hw-asus-zephyrus-gu405ap; then
  # Mode 1 dims the OLED but leaves the disk unlock prompt black. Force VESA AUX.
  omarchy-boot-cmdline set asus-ptl-display-backlight xe.enable_dpcd_backlight=2
fi
