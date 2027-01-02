echo "Install fixes for tablets and other input devices that describe themselves wrongly"

# Arch Linux ARM has no build of it.
if omarchy-hw-x86; then
  omarchy-pkg-add udev-hid-bpf
fi
