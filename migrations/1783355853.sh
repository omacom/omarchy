echo "Bundle the console keymap into the initramfs so Plymouth uses the right keyboard layout at the LUKS prompt"

HOOKS_CONF="/etc/mkinitcpio.conf.d/omarchy_hooks.conf"

if [[ -f $HOOKS_CONF ]]; then
  if ! grep -q '/etc/vconsole.conf' "$HOOKS_CONF"; then
    echo "FILES+=(/etc/vconsole.conf)" | sudo tee -a "$HOOKS_CONF" >/dev/null
  fi

  # Rebuild even when the line was already present: a previous run may have
  # appended it and then failed at limine-mkinitcpio (for example when the ESP
  # filled up), leaving the UKI with the old keymap. Only a successful rebuild
  # lets the migration be recorded as done.
  if omarchy-cmd-present limine-mkinitcpio; then
    sudo limine-mkinitcpio
  fi
fi
