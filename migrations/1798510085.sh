echo "Configure s2idle sleep and speaker crossover for Samsung Galaxy Book4 Edge 14"

if ! omarchy-hw-aarch64-qualcomm || ! omarchy-hw-match-device-tree samsung,galaxy-book4-edge-14; then
  exit 0
fi

sleep_conf="/etc/systemd/sleep.conf.d/60-samsung-galaxy-book4-edge-14-sleep.conf"
if [[ ! -r $sleep_conf ]] || ! grep -qx 'MemorySleepMode=s2idle' "$sleep_conf"; then
  sudo install -d -m 0755 /etc/systemd/sleep.conf.d
  sudo tee "$sleep_conf" >/dev/null <<'CONF'
[Sleep]
MemorySleepMode=s2idle
CONF
  sudo chmod 0644 "$sleep_conf"
fi

tuning_conf="$OMARCHY_PATH/default/audio/tunings/samsung-galaxy-book4-edge-14/tuning.conf"
if [[ ! -r $tuning_conf ]]; then
  echo "Waiting for omarchy-settings to ship the samsung-galaxy-book4-edge-14 speaker tuning"
  exit 75
fi

omarchy-pkg-add lsp-plugins-lv2

# An update from a TTY or SSH has no audio session yet, so keep this migration
# pending for the next graphical login without failing the update.
if ! pactl info >/dev/null 2>&1; then
  echo "Waiting for an audio session to apply speaker tuning"
  exit 75
fi

# Preserve an existing EasyEffects setup rather than failing updates when
# omarchy-audio-tuning refuses to coexist with it.
if pactl list sinks short 2>/dev/null | awk '{print $2}' | grep -qx easyeffects_sink ||
  pgrep -u "$(id -u)" -x easyeffects >/dev/null 2>&1 ||
  systemctl --user is-active --quiet easyeffects.service 2>/dev/null; then
  echo "Skipping automatic speaker tuning while EasyEffects is active. To switch later, stop EasyEffects and run: omarchy audio tuning on"
  exit 0
fi

if ! omarchy-audio-tuning on; then
  if ! pactl list sinks short 2>/dev/null | awk '{print $2}' | grep -Eq '^alsa_output.*platform-sound.*HiFi__Speaker__sink$'; then
    echo "Waiting for a reboot to bring up the Galaxy Book4 Edge 14 speaker sink"
    exit 75
  fi
  echo "Speaker tuning not applied yet. After logging in or rebooting, run: omarchy audio tuning on" >&2
  exit 1
fi
