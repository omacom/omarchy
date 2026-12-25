echo "Install asus-dialpad on ASUS laptops with a touchpad-integrated DialPad"

omarchy-hw-asus-dialpad || exit 0
omarchy-pkg-missing asus-dialpad || exit 0

if ! pacman -Si asus-dialpad &>/dev/null; then
  echo "Waiting for asus-dialpad to be published for this architecture" >&2
  exit 75
fi

omarchy-pkg-add asus-dialpad
