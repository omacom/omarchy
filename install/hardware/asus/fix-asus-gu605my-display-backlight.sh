# Display backlight fix for the ASUS ROG Zephyrus G16 GU605MY (Meteor Lake iGPU).
# Other GU605M variants likely share the panel but need confirmation first.
#
# The OLED panel lacks HDR static metadata, so i915 drives it through PWM and
# brightness changes have no visible effect. The driver itself suggests
# i915.enable_dpcd_backlight=3, which switches to the Intel DPCD interface.

if omarchy-hw-match "GU605MY"; then
  omarchy-boot-cmdline set asus-gu605my-display-backlight i915.enable_dpcd_backlight=3
fi
