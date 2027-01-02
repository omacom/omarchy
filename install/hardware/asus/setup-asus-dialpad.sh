# Touchpad-integrated DialPad support for ASUS ProArt, Zenbook, and Vivobook
# creator laptops (e.g. ProArt PX13 HN7306EA with PixArt ASCP1A03 093A:3034).

if omarchy-hw-asus-dialpad; then
  OMARCHY_PKG_DEFER=1 omarchy-pkg-add asus-dialpad
fi
