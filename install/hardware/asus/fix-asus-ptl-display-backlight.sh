# Display backlight fix for ASUS Panther Lake / Xe3 iGPU laptops whose panels
# accept intel_backlight PWM writes without changing brightness. Keep the AUX
# mode specific to each verified model: automatic AUX selection (=1) can leave
# the LUKS unlock prompt blank or black-screen unverified models (e.g. GU405AR).

if omarchy-hw-asus-expertbook-b9406 || omarchy-hw-asus-zenbook-ux5406aa; then
  # With an empty eDP-1 EDID, xe falls back to PWM from the VBT.
  omarchy-boot-cmdline set asus-ptl-display-backlight xe.enable_dpcd_backlight=1
elif omarchy-hw-asus-zephyrus-gu606ax; then
  # Force VESA AUX so OLED dimming works while keeping the LUKS unlock prompt visible.
  omarchy-boot-cmdline set asus-ptl-display-backlight xe.enable_dpcd_backlight=2
fi
