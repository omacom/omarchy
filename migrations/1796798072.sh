echo "Give the Huawei VGHH-XX working four-channel speakers and a speaker tuning"

# See install/hardware/huawei/fix-huawei-vghh-speakers.sh. The four-channel
# topology loads from the next boot, so the tuning waits for that reboot.
if ! omarchy-hw-match "VGHH-XX"; then
  exit 0
fi

if [[ ! -r $OMARCHY_PATH/default/audio/tunings/huawei-vghh/tuning.conf ]]; then
  echo "Waiting for omarchy-settings to ship the huawei-vghh speaker tuning"
  exit 75
fi

if ! pacman -Q huawei-vghh-audio >/dev/null 2>&1; then
  if ! pacman -Si huawei-vghh-audio >/dev/null 2>&1; then
    echo "Waiting for huawei-vghh-audio to ship before enabling speaker tuning"
    exit 75
  fi
  omarchy-pkg-add huawei-vghh-audio
  omarchy-state set reboot-required
fi

if [[ ! -r /usr/share/wireplumber/wireplumber.conf.d/60-huawei-vghh-pro-audio.conf ]]; then
  echo "Waiting for huawei-vghh-audio's Pro Audio rule before enabling speaker tuning"
  exit 75
fi

# Until the reboot the stock topology is still loaded, and the Pro Audio sink it
# gives has two channels; a tuning switched on now would leave the tweeters out.
if [[ $(cat /sys/module/snd_sof/parameters/tplg_filename 2>/dev/null) != "huawei-vghh-quad.tplg" ]]; then
  omarchy-state set reboot-required
  echo "Waiting for a reboot to load the VGHH-XX four-channel topology before applying speaker tuning"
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

matched_tuning=$(omarchy-audio-tuning match 2>/dev/null || true)
if [[ -z $matched_tuning || $(basename "$matched_tuning") != "huawei-vghh" ]]; then
  echo "Waiting for the huawei-vghh speaker tuning to match before applying"
  exit 75
fi

if ! omarchy-audio-tuning on; then
  if ! pactl list sinks short 2>/dev/null | awk '{print $2}' | grep -Eq '^alsa_output.*skl_hda_dsp_generic.pro-output-0$'; then
    omarchy-state set reboot-required
    echo "Waiting for a reboot to bring up the VGHH-XX four-channel speaker sink before applying speaker tuning"
    exit 75
  fi
  echo "Speaker tuning not applied yet. After logging in or rebooting, run: omarchy audio tuning on" >&2
  exit 1
fi
