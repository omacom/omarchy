echo "Install the CS4208 speaker driver on 12-inch MacBooks"

# Fresh installs get this from install/hardware/apple/fix-cs4208-audio.sh.
# Existing MacBook9,1 / MacBook10,1 installs still have silent speakers:
# mainline detects the codec and PipeWire plays, but the speaker amp is never
# enabled. Skip machines that already have the packaged module or the same
# DKMS driver installed by hand.

product_name="${OMARCHY_MACBOOK12_AUDIO_MODEL:-$(cat /sys/class/dmi/id/product_name 2>/dev/null || true)}"
if [[ $product_name != "MacBook9,1" && $product_name != "MacBook10,1" ]]; then
  exit 0
fi

if omarchy-pkg-present macbook12-audio-driver-dkms; then
  exit 0
fi

if dkms status 2>/dev/null | grep -q '^macbook12-audio-driver/'; then
  exit 0
fi

if ! omarchy-pkg-add macbook12-audio-driver-dkms; then
  package_info=$(LC_ALL=C pacman -Si macbook12-audio-driver-dkms 2>&1) || true
  if [[ $package_info == "error: package 'macbook12-audio-driver-dkms' was not found" ]]; then
    echo "Waiting for macbook12-audio-driver-dkms to reach this machine's packages"
    exit 75
  fi
  exit 1
fi

omarchy-state set reboot-required
