echo "Install the Apple Silicon camera filter and let Chrome and Chromium use it"

omarchy-hw-aarch64-apple || exit 0

# Flags come first: an account outside wheel stops at the package install. They
# can also be read-only when dotfiles are managed elsewhere, which mustn't hold
# back later migrations.
if ! omarchy-install-camera; then
  echo "Couldn't update the browser flags. To use the filtered camera, add WebRtcPipeWireCamera to --enable-features in ~/.config/chromium-flags.conf and ~/.config/chrome-flags.conf."
fi

omarchy-pkg-missing aurora-camera-denoise || exit 0

if ! LC_ALL=C pacman -Si aurora-camera-denoise >/dev/null 2>&1; then
  echo "Waiting for aurora-camera-denoise to land in the configured repositories"
  exit 75
fi

omarchy-pkg-add aurora-camera-denoise
