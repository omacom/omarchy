echo "Enable 4-speaker crossover tuning on Dell XPS 13 9345"

if ! omarchy-hw-aarch64-qualcomm || ! omarchy-hw-match-device-tree dell,xps13-9345; then
  exit 0
fi

# Skip speaker tuning when the ADSP is blacklisted (e.g. missing ADSP firmware).
if [[ -e /etc/modprobe.d/qualcomm-adsp-nofw.conf ]]; then
  exit 0
fi

tuning_conf="$OMARCHY_PATH/default/audio/tunings/dell-xps-13-9345/tuning.conf"
if [[ ! -r $tuning_conf ]]; then
  echo "Waiting for omarchy-settings to ship the dell-xps-13-9345 speaker tuning"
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
    if [[ -f $HOME/.local/state/omarchy/reboot-required ]]; then
      echo "Waiting for a reboot to bring up the Dell XPS 13 9345 speaker sink"
      exit 75
    fi
    echo "Skipping automatic speaker tuning because the internal speaker sink is not active. After enabling it, run: omarchy audio tuning on"
    exit 0
  fi
  echo "Speaker tuning not applied yet. After logging in or rebooting, run: omarchy audio tuning on" >&2
  exit 1
fi
