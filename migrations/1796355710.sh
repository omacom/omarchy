echo "Show the theme's colors on the drive-unlock splash under Secure Boot"

# The Type 1 entries a machine boots with Secure Boot on now load the boot
# splash's colors as a second initrd. Publish them right away rather than
# waiting for the next snapshot or kernel update. A sync whose entries are
# current writes nothing, so another user's run changes nothing.
if omarchy-boot-backend --managed 2>/dev/null | grep -qx 'systemd-boot' &&
  grep -qx 'secure_boot=enabled' /var/lib/omarchy/boot/state 2>/dev/null; then
  # A checkout can run ahead of the package whose omarchy-boot-sync does this.
  if [[ ! -x /usr/bin/omarchy-boot-splash-initrd ]]; then
    echo "Waiting for omarchy update with omarchy-boot-splash-initrd" >&2
    exit 75
  fi

  sudo omarchy-boot-sync sync
fi
