echo "Enable early i915 KMS on Apple Intel Macs"

"$OMARCHY_PATH/bin/omarchy-hw-apple-intel-only-graphics" || exit 0

mkinit_dropin=/etc/mkinitcpio.conf.d/apple-intel-kms.conf
rebuild_marker=/var/lib/omarchy/migrations/1790599768

if [[ ! -f $mkinit_dropin ]]; then
  sudo rm -f "$rebuild_marker"
  sudo mkdir -p /etc/mkinitcpio.conf.d
  sudo tee "$mkinit_dropin" >/dev/null <<'DROPIN'
# Early KMS so the internal panel is programmed before the LUKS password UI
# and the post-decrypt handoff to the running system (#13510).
MODULES+=(i915)
DROPIN
fi

if [[ ! -f $rebuild_marker ]] && omarchy-cmd-present limine-mkinitcpio; then
  sudo limine-mkinitcpio
  sudo mkdir -p /var/lib/omarchy/migrations
  sudo touch "$rebuild_marker"
fi
