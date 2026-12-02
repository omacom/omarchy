echo "Bring up speakers and microphones on SoundWire laptops with rt721+rt1320"

# alsa-ucm-conf 1.2.16.1 fails to load sof-soundwire UCM on cards reporting
# spk:rt721+rt1320 because codecs/rt721+rt1320/init.conf is missing
# (alsa-ucm-conf#851). The init file now ships in omarchy-settings, and
# PipeWire only probes a card's UCM profiles when WirePlumber opens it.
card=sofsoundwire
[[ -e ${OMARCHY_PROC_ROOT:-/proc}/asound/$card ]] || exit 0

components=$(amixer -c "$card" info)
[[ $components == *"spk:rt721+rt1320"* ]] || exit 0

# A linked checkout can be ahead of omarchy-settings. Defer only when ALSA
# still needs this include, so a newer upstream profile can run without it.
ucm_init=/usr/share/alsa/ucm2/codecs/rt721+rt1320/init.conf
if [[ ! -r $ucm_init ]] &&
   ! ucm_output=$(LC_ALL=C alsaucm -c "hw:$card" list _verbs 2>&1) &&
   [[ $ucm_output == *"$ucm_init"* ]]; then
  echo "Waiting for omarchy-settings to ship $ucm_init"
  exit 75
fi

systemctl --user try-restart wireplumber.service 2>/dev/null || true
