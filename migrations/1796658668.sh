echo "Enable speaker tuning for the Lenovo Yoga Slim 7x 14Q8X9 (83ED)"

sku=$(cat /sys/class/dmi/id/product_sku 2>/dev/null || true)
if [[ ${sku,,} != "lenovo_mt_83ed_bu_idea_fm_yoga slim 7 14q8x9" ]]; then
  exit 0
fi

# The internal speaker sink is unavailable while Omarchy keeps the DSP off.
if [[ -e /etc/modprobe.d/qualcomm-adsp-nofw.conf ]]; then
  exit 0
fi

tuning_conf="$OMARCHY_PATH/default/audio/tunings/lenovo-yoga-slim7x-14q8x9/tuning.conf"
if [[ ! -r $tuning_conf ]]; then
  echo "Waiting for omarchy-settings to ship the lenovo-yoga-slim7x-14q8x9 speaker tuning"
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
  # Removing the DSP blacklist takes effect after reboot.
  if [[ -f $HOME/.local/state/omarchy/reboot-required ]]; then
    source "$tuning_conf"
    if ! pactl list sinks short 2>/dev/null | awk -v pattern="$sink_pattern" '$2 ~ pattern { found = 1 } END { exit !found }'; then
      echo "Waiting for a reboot to bring up the Yoga Slim 7x speaker sink"
      exit 75
    fi
  fi
  echo "Speaker tuning not applied yet. After logging in or rebooting, run: omarchy audio tuning on" >&2
  exit 1
fi
