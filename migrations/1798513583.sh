echo "Publish the Safe graphics boot entry"

# Publish the Safe graphics systemd-boot entry right away rather than waiting
# for the next snapshot or kernel update.
if [[ $(omarchy-boot-backend --managed 2>/dev/null || true) == "systemd-boot" ]] &&
  ! grep -q "^omarchy-safe-graphics"$'\t' /var/lib/omarchy/boot/entries 2>/dev/null; then
  sudo omarchy-boot-sync sync
fi
