echo "Remove the ASUS ROG audio soft mixer so switching outputs no longer silences them"

# Omarchy installed api.alsa.soft-mixer on every ASUS ROG laptop. It moves
# volume and mute into software, but PipeWire still applies its mixer paths
# on a port switch, and those turn the inactive output off. Under the soft
# mixer nothing turned the active output back on, so one headphone plug/unplug
# cycle left the speakers, the headphones, or both silent, and the hardware
# Master stayed frozen at the level the install wrote. The install step no
# longer installs it; take it off existing installs too.
user_conf="$HOME/.config/wireplumber/wireplumber.conf.d/alsa-soft-mixer.conf"

if [[ ! -f $user_conf ]] || ! omarchy-hw-asus-rog; then
  exit 0
fi

# Only a copy Omarchy installed, in either shipped revision: the rule for every
# ALSA card, and the PCI-only rule from #21206 if that lands first. A copy the
# user edited is theirs to keep.
shipped_shas="
47722015cd550d1b54e6e6b21ebee6ebd3e8d35c6d7b388d1dee234b116d4d35
6035ac689c7dc858de805531a16a6c6d53954e9401f1b7a0cc35defc0ad7407b
"
sha=$(sha256sum "$user_conf" | cut -d' ' -f1)
grep -qx "$sha" <<<"$shipped_shas" || exit 0

rm "$user_conf"

# WirePlumber reads the rule when it opens the card.
systemctl --user try-restart wireplumber.service 2>/dev/null || true
