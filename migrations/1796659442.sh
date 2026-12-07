echo "Offer the snapshot restore once on Limine: enable omarchy-boot-notify and hide limine-snapper-sync's restore prompt"

# A machine on systemd-boot has the unit already (first-run or omarchy-boot-switch)
# and no limine-snapper-sync prompt to hide. An upgraded Limine install lacks the unit
# and shows the prompt; on a new Limine install the steps below repeat first-run's.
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
