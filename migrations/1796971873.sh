echo "Enable background zram recompression timer"

timer=/etc/systemd/system/omarchy-zram-recompress.timer
if [[ ! -f $timer ]]; then
  echo "Waiting for the omarchy-settings package that ships $timer" >&2
  exit 75
fi

if systemctl is-enabled --quiet omarchy-zram-recompress.timer 2>/dev/null; then
  exit 0
fi

sudo systemctl daemon-reload
sudo systemctl enable --now omarchy-zram-recompress.timer
