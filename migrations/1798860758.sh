echo "Install the Apple Silicon camera filter and let Chrome and Chromium use it"

if omarchy-hw-aarch64-apple; then
  if omarchy-pkg-missing aurora-camera-denoise; then
    if ! pacman -Si aurora-camera-denoise &>/dev/null; then
      echo "Waiting for the aurora-camera-denoise package" >&2
      exit 75
    fi
    omarchy-pkg-add aurora-camera-denoise
  fi
  omarchy-install-camera
fi
