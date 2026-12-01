echo "Bring up speakers and microphones on SoundWire laptops with rt721+rt1320"

# alsa-ucm-conf 1.2.16.1 fails to load sof-soundwire UCM on cards reporting
# spk:rt721+rt1320 because codecs/rt721+rt1320/init.conf is missing
# (alsa-ucm-conf#851). The init file now ships in omarchy-settings, and
# PipeWire only probes a card's UCM profiles when WirePlumber opens it.
components=$(amixer -c sofsoundwire info 2>/dev/null || true)
if [[ $components == *"spk:rt721+rt1320"* ]]; then
  systemctl --user try-restart wireplumber.service 2>/dev/null || true
fi
