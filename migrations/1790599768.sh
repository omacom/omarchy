echo "Enable early i915 KMS on Apple Intel Macs"

"$OMARCHY_PATH/bin/omarchy-hw-apple-intel-only-graphics" || exit 0

mkinit_dropin=/etc/mkinitcpio.conf.d/apple-intel-kms.conf
rebuild_marker=/var/lib/omarchy/migrations/1790599768

# If an administrator removed the drop-in after a successful migration,
# leave that choice intact when another user runs their pending migrations.
[[ ! -f $rebuild_marker ]] || exit 0

if [[ ! -f $mkinit_dropin ]]; then
  sudo mkdir -p /etc/mkinitcpio.conf.d
  sudo tee "$mkinit_dropin" >/dev/null <<'DROPIN'
# Early KMS so the internal panel is programmed before the LUKS password UI
# and the post-decrypt handoff to the running system (#13510).
MODULES+=(i915)
DROPIN
fi

# omarchy-boot-rebuild covers Limine and systemd-boot, and fails when Limine reports
# a kernel it could not rebuild but exits 0. The marker keeps a second user's run from
# rebuilding again, while a missing marker still retries an interrupted rebuild.
if ! sudo omarchy-boot-rebuild; then
  echo "A boot image was not rebuilt. Fix the error above, then run omarchy-migrate again before rebooting." >&2
  exit 1
fi
sudo mkdir -p /var/lib/omarchy/migrations
sudo touch "$rebuild_marker"
