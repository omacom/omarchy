echo "Classify the MacBookPro13,3 SPI keyboard as internal for libinput palm rejection"

# Takes effect at the next login when the compositor reloads libinput.
if omarchy-hw-match '^MacBookPro13,3$'; then
  source "$OMARCHY_PATH/install/helpers/apple-spi-keyboard.sh"
  install_apple_spi_keyboard_quirk /etc/libinput
fi
