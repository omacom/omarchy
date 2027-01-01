echo "Set the Samsung Galaxy Book4 Edge 16's Bluetooth address and sound topology"

if ! omarchy-hw-aarch64-qualcomm || ! omarchy-hw-match-device-tree samsung,galaxy-book4-edge-16; then
  exit 0
fi

if omarchy-pkg-missing samsung-galaxy-book4-edge-16-support; then
  if ! LC_ALL=C pacman -Si samsung-galaxy-book4-edge-16-support >/dev/null 2>&1; then
    echo "Waiting for samsung-galaxy-book4-edge-16-support to land in the configured repositories"
    exit 75
  fi

  # Record the reboot before an interrupted install can leave the package present.
  omarchy-state set reboot-required
  omarchy-pkg-add samsung-galaxy-book4-edge-16-support
fi
