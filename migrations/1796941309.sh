echo "Classify the MacBookPro13,3 SPI keyboard as internal for libinput palm rejection"

# The in-tree applespi keyboard reports vendor 0x0000 on MacBookPro13,3,
# missing libinput's stock 50-system-apple.quirks rule (MatchVendor=0x05AC)
# so disable-while-typing does not pair the keyboard with the trackpad.
# Takes effect at the next login when the compositor reloads libinput.
product_name="$(cat /sys/class/dmi/id/product_name 2>/dev/null || true)"
if [[ $product_name != "MacBookPro13,3" ]]; then
  exit 0
fi

quirks=/etc/libinput/local-overrides.quirks
quirk_src="${OMARCHY_PATH:-/usr/share/omarchy}/default/libinput/99-omarchy-macbookpro13-3.quirks"

if [[ ! -f $quirk_src ]] || grep -qxF '[Omarchy MacBookPro13,3 SPI Keyboard]' "$quirks" 2>/dev/null; then
  exit 0
fi

sudo mkdir -p /etc/libinput
{
  [[ ! -s $quirks ]] || printf '\n'
  cat "$quirk_src"
} | sudo tee -a "$quirks" >/dev/null
