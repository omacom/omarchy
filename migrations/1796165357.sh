echo "Keep USB audio devices on their hardware mixer on ASUS ROG laptops"

# The ASUS ROG soft-mixer rule matched every ALSA card, so USB DACs and docks
# kept whatever hardware gain ALSA started them at (often -20 dB) and the
# system volume could never raise it. The shipped rule now matches only the
# built-in PCI cards. Replace the user's copy only while it is still the
# unedited old one.
user_conf="$HOME/.config/wireplumber/wireplumber.conf.d/alsa-soft-mixer.conf"
shipped="$OMARCHY_PATH/default/wireplumber/wireplumber.conf.d/alsa-soft-mixer.conf"

if [[ ! -f $user_conf ]] || ! omarchy-hw-asus-rog; then
  exit 0
fi

old_sha="47722015cd550d1b54e6e6b21ebee6ebd3e8d35c6d7b388d1dee234b116d4d35"
[[ $(sha256sum "$user_conf" | cut -d' ' -f1) == "$old_sha" ]] || exit 0

if ! shipped_sha=$(sha256sum "$shipped" 2>/dev/null | cut -d' ' -f1) || [[ $shipped_sha == "$old_sha" ]]; then
  echo "Waiting for omarchy-settings to ship the updated alsa-soft-mixer.conf"
  exit 75
fi

cp "$shipped" "$user_conf"
systemctl --user try-restart wireplumber.service 2>/dev/null || true
