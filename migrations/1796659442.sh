echo "Enable Omarchy's snapshot restore prompt on existing Limine installs"

[[ $(omarchy-boot-backend) == "limine" ]] || exit 0

if ! systemctl --global is-enabled --quiet omarchy-boot-notify.service; then
  sudo systemctl --global enable omarchy-boot-notify.service >/dev/null
fi
