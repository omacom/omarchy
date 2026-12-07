# Xiaomi Pad 9 Pro Max (yingtian) device setup: 308 PPI grayscale font/QSG AA,
# NT36536E THP touch and Focus Pencil stylus quirks/hwdb, magnetic cover hall
# wake, sensorhub 4-way auto-rotation, ktz8866b backlight restore, and 8-speaker
# ADSP + 2ch PDM0 UCM2 audio profiles.
if omarchy-hw-aarch64-android && omarchy-hw-match-device-tree "xiaomi,xring_o3-q81a-pad"; then
  src="$OMARCHY_PATH/default/android/xiaomi-yingtian"
  while IFS= read -r -d '' file; do
    rel=${file#"$src/"}
    mode=$(stat -c '%a' "$file")
    install -D -o 0 -g 0 -m "$mode" "$file" "/$rel"
  done < <(find "$src" -type f -print0 | sort -z)

  install -d -o 0 -g 0 -m 0755 /usr/share/alsa/ucm2/conf.d/xr-snd-card
  ln -sfn ../../Xiaomi/yingtian/xr-snd-card.conf /usr/share/alsa/ucm2/conf.d/xr-snd-card/xr-snd-card.conf

  systemctl enable \
    loa-thp.service \
    loa-autorotate.service \
    loa-backlight-watch.service \
    loa-batterysecret.service 2>/dev/null || true

  systemctl --global enable \
    loa-osk.service \
    loa-touch-gestures.service 2>/dev/null || true
fi
