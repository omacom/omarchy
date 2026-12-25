# Fix audio on Asus ROG laptops. The Realtek codec often starts with its
# Master control muted, so unmute it and let PipeWire's hardware mixer
# switch the speaker and headphone outputs as the jack is plugged and
# unplugged.
#
# Omarchy used to install api.alsa.soft-mixer here instead. Under it,
# PipeWire still turned the inactive output off on every port switch but
# never turned the active one back on, so one headphone plug/unplug cycle
# silenced the laptop (#4801, #4821, #15990).

if omarchy-hw-asus-rog; then
  card=$(aplay -l 2>/dev/null | grep -iE "ALC[0-9]+ Analog" | head -1 | sed 's/card \([0-9]*\).*/\1/')
  if [[ -n $card ]]; then
    amixer -c "$card" set Master 100% unmute >/dev/null 2>&1 || true
  fi
fi
