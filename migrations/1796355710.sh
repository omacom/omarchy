echo "Show the theme's colors on the drive-unlock splash under Secure Boot"

# The Type 1 entries an x86 machine boots with Secure Boot on now load the boot
# splash's colors as a second initrd. Publish them right away rather than
# waiting for the next snapshot or kernel update.
omarchy-hw-x86 || exit 0

if (( EUID != 0 )) && [[ " $(id -Gn) " != *" wheel "* ]]; then
  exit 0
fi

if omarchy-boot-backend --managed 2>/dev/null | grep -qx 'systemd-boot' &&
  grep -qx 'secure_boot=enabled' /var/lib/omarchy/boot/state 2>/dev/null; then
  # A checkout can run ahead of the package whose omarchy-boot-sync does this.
  if [[ ! -x /usr/bin/omarchy-boot-splash-initrd ]]; then
    echo "Waiting for omarchy update with omarchy-boot-splash-initrd" >&2
    exit 75
  fi

  # Without authorization, as from the login reminder, or when the sync fails, go
  # on: colors the next snapshot or kernel update brings anyway are worth neither
  # a password prompt nor holding back the update and later migrations.
  if sudo -n true 2>/dev/null; then
    sudo -n omarchy-boot-sync sync ||
      echo "Could not publish the splash colors. The next snapshot or kernel update tries again." >&2
  else
    echo "Skipping without sudo authorization. The next snapshot or kernel update brings the splash colors."
  fi
fi
