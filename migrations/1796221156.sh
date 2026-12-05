echo "Re-apply MacBookPro11,3 gmux PCI unstick after nouveau DRM init"

# Fresh installs get the boot timer from install/hardware/apple/fix-gmux-backlight.sh.
# The first 11,3 oneshot ran before nouveau set VGA Enable, which stuck
# actual_brightness at 0xffffff until setpci ran again.
omarchy-hw-match "MacBookPro11,3" || exit 0

source "$OMARCHY_PATH/install/hardware/apple/fix-gmux-backlight.sh"
