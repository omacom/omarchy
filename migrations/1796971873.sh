echo "Enable background zram recompression timer"

timer=/etc/systemd/system/omarchy-zram-recompress.timer
if [[ ! -f $timer ]]; then
  echo "Waiting for the omarchy-settings package that ships $timer" >&2
  exit 75
fi

state=$(systemctl is-enabled omarchy-zram-recompress.timer 2>/dev/null || true)
[[ $state == "disabled" ]] || exit 0

sudo systemctl daemon-reload
sudo systemctl enable --now omarchy-zram-recompress.timer
