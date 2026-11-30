# Dell XPS 13 9345 Googlebook (X1E-80-100, board "mica") board setup. Its boot
# images come from omarchy-googlebook-boot, which the Googlebook package list
# installs, and its unlock-prompt drivers from that package's initramfs config.

if omarchy-hw-aarch64-googlebook && omarchy-hw-match-device-tree google,mica; then
  echo "Detected Dell XPS 13 Googlebook, applying board-specific support..."

  # The sound card's topology and UCM profile, and the DSP firmware copied from
  # the laptop's own factory partition.
  omarchy-pkg-add dell-xps-13-googlebook-support
fi
