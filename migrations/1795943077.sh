echo "Install the Tiny background and boot entry"

# Tiny shows its background with omarchy-tiny-background, now a base
# package, so it works offline. A checkout can run ahead of the package.
if ! pacman -Si omarchy-tiny-background &>/dev/null; then
  echo "Waiting for the omarchy-tiny-background package to reach the repository" >&2
  exit 75
fi

omarchy-pkg-add omarchy-tiny-background

# Publish the Tiny Omarchy systemd-boot entry right away rather than waiting
# for the next snapshot or kernel update.
if omarchy-boot-backend --managed 2>/dev/null | grep -qx 'systemd-boot' &&
  ! grep -q "^omarchy-tiny"$'\t' /var/lib/omarchy/boot/entries 2>/dev/null; then
  sudo omarchy-boot-sync sync
fi
