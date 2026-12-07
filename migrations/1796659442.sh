echo "Offer the snapshot restore once on Limine: enable omarchy-boot-notify and hide limine-snapper-sync's restore prompt"

# Only a machine that boots Limine lacks the unit: new installs and machines
# moved to systemd-boot already have it, and those never ran limine-snapper-sync.
[[ $(omarchy-boot-backend) == "limine" ]] || exit 0

# As omarchy-boot-switch does: machine-wide, for every user's session.
sudo systemctl --global enable omarchy-boot-notify.service >/dev/null

# limine-snapper-sync's autostart entry would prompt for the same restore.
autostart_file="$HOME/.config/autostart/limine-restore-notify.desktop"

mkdir -p "$(dirname "$autostart_file")"
cat >"$autostart_file" <<'DESKTOP'
[Desktop Entry]
Hidden=true
DESKTOP

systemctl --user stop 'app-limine\x2drestore\x2dnotify@autostart.service' >/dev/null 2>&1 || true
systemctl --user daemon-reload >/dev/null 2>&1 || true
