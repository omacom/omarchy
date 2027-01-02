echo "Install HP EliteBook X G2i speaker and camera support"

# See install/hardware/hp/elitebook-x-g2i.sh and the hp-elitebook-x-g2i
# speaker tuning.
if ! omarchy-hw-hp-elitebook-x-g2i; then
  exit 0
fi

packages=(hp-elitebook-x-g2i-audio)
if omarchy-hw-acpi-present OVTI05C1; then
  packages+=(hp-elitebook-x-g2i-camera)
fi
for package in "${packages[@]}"; do
  if ! omarchy-pkg-present "$package" && ! pacman -Si -- "$package" >/dev/null 2>&1; then
    echo "Waiting for $package to ship"
    exit 75
  fi
done

source "$OMARCHY_PATH/install/hardware/hp/elitebook-x-g2i.sh"

# The four amps only split left from right with the kernel patches in
# linux-omarchy, so the speaker sink appears from the next boot.
omarchy-state set reboot-required

if omarchy-audio-tuning match >/dev/null 2>&1; then
  omarchy-pkg-add lsp-plugins-lv2
  # The speaker sink may only appear after booting the updated kernel.
  omarchy-provision-next-boot add omarchy-provision-speaker-tuning
fi
